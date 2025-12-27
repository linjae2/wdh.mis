//--------------------------------------------------------------------------------//
//  Form Id     : GE4609S1
//  Description : 계정별 불출부서 소모실절  현황
//  Remark      :
//  DATE        : 2005.4.22
//  AUTHOR      : 심 재 철
//--------------------------------------------------------------------------------//
unit GE4609T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, ADODB, ShellAPI;

type
  TGE4609S1 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    Label13: TLabel;
    combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    Bbt_Excel: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4609S1: TGE4609S1;

implementation

uses  DBT1, DBT9, GEFunc, DBT0, GEWait, GE4609B1;


{$R *.DFM}

procedure TGE4609S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGE4609S1.BitBtn1Click(Sender: TObject);
begin
  release;
  GE4609S1 := nil;
end;

procedure TGE4609S1.Bbt_PreviewClick(Sender: TObject);
var
Sum_Index, sum_mony : String;
sXLS : String;
begin

  ShowWait(1);
  Application.ProcessMessages;

  GE4609R1 := TGE4609R1.Create(Application);

  with GE4609R1 do
  begin
    CDSet_OutDept.Active := False;
    with CDSet_OutDept.SQL do
    begin
     	Clear;
      ADD('SELECT H.DEPT_CD, H.DEPT_NM, H.SUM21, H.SUM22, H.SUM23, H.SUM24, H.SUM25, H.SUM28, H.SUM29, H.SUM42, H.TOTAL ');
      ADD('  FROM (SELECT G.DEPT_CD, G.DEPT_NM, G.SUM21, G.SUM22, G.SUM23, G.SUM24, G.SUM25, G.SUM28, G.SUM29, G.SUM42, ');
      ADD('               (ISNULL(G.SUM21,0) + ISNULL(G.SUM22,0) + ISNULL(G.SUM23,0) + ISNULL(G.SUM24,0) +              ');
      ADD('                ISNULL(G.SUM25,0) + ISNULL(G.SUM28,0) + ISNULL(G.SUM29,0) + ISNULL(G.SUM42,0)) TOTAL         ');
      ADD('          FROM (SELECT E.DEPT_CD, E.DEPT_NM,                                                                 ');
      ADD('                       SUM(CASE WHEN C.ACCT_CD = ''11321'' THEN ROUND(B.QTY * D.AVE_PRC,0) END) SUM21,       ');
      ADD('                       SUM(CASE WHEN C.ACCT_CD = ''11322'' THEN ROUND(B.QTY * D.AVE_PRC,0) END) SUM22,       ');
      ADD('                       SUM(CASE WHEN C.ACCT_CD = ''11323'' THEN ROUND(B.QTY * D.AVE_PRC,0) END) SUM23,       ');
      ADD('                       SUM(CASE WHEN C.ACCT_CD = ''11324'' THEN ROUND(B.QTY * D.AVE_PRC,0) END) SUM24,       ');
      ADD('                       SUM(CASE WHEN C.ACCT_CD = ''11325'' THEN ROUND(B.QTY * D.AVE_PRC,0) END) SUM25,       ');
      ADD('                       SUM(CASE WHEN C.ACCT_CD = ''11328'' THEN ROUND(B.QTY * D.AVE_PRC,0) END) SUM28,       ');
      ADD('                       SUM(CASE WHEN C.ACCT_CD = ''11329'' THEN ROUND(B.QTY * D.AVE_PRC,0) END) SUM29,       ');
      ADD('                       SUM(CASE WHEN C.ACCT_CD = ''11342'' THEN ROUND(B.QTY * D.AVE_PRC,0) END) SUM42        ');
      ADD('                  FROM GEMDPOCT A, GEMDPODT B, GEMTCDIT C, GEMAVPRT D, CCDEPART E, GCCACCTT F                ');
      ADD('                 WHERE ((A.DEPT_CD = '''+combx_MgtDept.TEXT+''') OR (A.DEPT_CD = ''21CA''))                  ');
      ADD('                   AND A.TOUT_DTE BETWEEN '''+FormatDateTime('YYYY-MM-DD', DTP_F.Date)+''' AND               ');
      ADD('                                          '''+FormatDateTime('YYYY-MM-DD', DTP_T.Date)+'''                   ');
      ADD('                   AND A.TOUT_CLS     <> ''C''                                                               ');
      ADD('                   AND A.TOUT_CLS     = B.TOUT_CLS                                                           ');
      ADD('                   AND A.DEPT_CD      = B.DEPT_CD                                                            ');
      ADD('                   AND A.YR           = B.YR                                                                 ');
      ADD('                   AND A.SEQ          = B.SEQ                                                                ');
      ADD('                   AND B.ASSET_CLS    = C.ASSET_CLS                                                          ');
      ADD('                   AND B.MTR_CD       = C.MTR_CD                                                             ');
      ADD('                   AND B.MTR_SUBCD    = C.MTR_SUBCD                                                          ');
      ADD('                   AND C.BUY_REQ_YN   = ''Y''                                                                ');
//    ADD('                   AND C.ACCT_CD BETWEEN ISNULL(RTRIM('''+DBLCBx_ACCT_F.Text+'''), C.ACCT_CD) AND            ');
//    ADD('                                         ISNULL(RTRIM('''+DBLCBx_ACCT_T.Text+'''), C.ACCT_CD)                ');
      ADD('                   AND C.ACCT_CD      = F.ACCT_CD                                                            ');
      ADD('                   AND D.ASSET_CLS    = C.ASSET_CLS                                                          ');
      ADD('                   AND D.MTR_CD       = C.MTR_CD                                                             ');
      ADD('                   AND D.MTR_SUBCD    = C.MTR_SUBCD                                                          ');
      ADD('                   AND D.OCC_DTE      = A.TOUT_DTE                                                           ');
      ADD('                   AND A.RECE_DEPT_CD = E.DEPT_CD                                                            ');
      ADD('              GROUP BY E.DEPT_CD, E.DEPT_NM                                                                  ');
//      ADD('                HAVING E.DEPT_CD <> ''22BB'' ) G                                                             ');
      ADD('       ) G                                                                                                   ');
      ADD('       ) H                                                                                                   ');
      ADD(' WHERE H.TOTAL <> 0                                                                                          ');
      ADD(' ORDER BY H.DEPT_CD                                                                                          ');
    end;
    CDSet_OutDept.Active := True;
  end;

  HideWait;
  if TBitBtn(Sender).Name = 'Bbt_Excel' then
  begin{ 엑셀저장버튼클릭시... }
     AddTitle(GE4609R1.CDSet_OutDept);

     sXLS := '과별 진료재료 소모실적';

     PutData(GE4609R1.CDSet_OutDept, sXLS);
     if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
         ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
  end
  else if TBitBtn(Sender).Name = 'Bbt_Preview' then     // 미리보기 버튼 클릭...
     GE4609R1.QuickRep1.PreviewModal
  else
     GE4609R1.QuickRep1.Print;

  GE4609R1.Close;
end;

procedure TGE4609S1.FormCreate(Sender: TObject);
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

procedure TGE4609S1.combx_MgtDeptClick(Sender: TObject);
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

procedure TGE4609S1.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

procedure TGE4609S1.FormShow(Sender: TObject);
begin
  DTP_F.Date := date;
  DTP_T.Date := date;
end;

procedure TGE4609S1.FormDestroy(Sender: TObject);
begin
  GE4609S1 := nil;
end;

procedure TGE4609S1.BitBtn9Click(Sender: TObject);
begin
  Close;
end;

end.
procedure TGE4609S1.combx_MgtDeptChange(Sender: TObject);
begin

end;


