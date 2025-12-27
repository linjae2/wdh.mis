unit OutMonyYearSum;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, DBCtrls, ExtCtrls, ComCtrls, DateUtils, DB,
  ADODB, ShellAPI;

type
  TOutMonyYearForm = class(TForm)
    Panel7: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label13: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    DBLCBx_ACCT_F: TDBLookupComboBox;
    DBLCBx_ACCT_T: TDBLookupComboBox;
    combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    Bbt_Preview: TBitBtn;
    Bbt_Excel: TBitBtn;
    BitBtn2: TBitBtn;
    procedure DTP_FChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure stx_MgtDeptNmClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn9Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  OutMonyYearForm: TOutMonyYearForm;

implementation

uses DBT9, DBT1, DBT0, GEFunc, GEWait, OutMonyYearPrt;

{$R *.dfm}

procedure TOutMonyYearForm.DTP_FChange(Sender: TObject);
begin
  DTP_T.DateTime := IncMonth(DTP_F.DateTime, 11);
end;

procedure TOutMonyYearForm.FormCreate(Sender: TObject);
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

procedure TOutMonyYearForm.Bbt_PreviewClick(Sender: TObject);
var
  buf: String;
  sXLS : String;

  Year, Month, Day: Word;
  idx: Integer;
begin

  //ShowWait(1);
  //Application.ProcessMessages;

  OutMonyYearPrtForm := TOutMonyYearPrtForm.Create(Application);
  with OutMonyYearPrtForm do
  begin
    adoquery.Active := False;
    with adoquery.SQL do begin
      Clear;
      BeginUpdate;


      buf := 'SELECT C.ACCT_CD ACCT_CD, E.ACCT_NM     ACCT_NM'
        +#13#10'  ,  F.DEPT_NM     DEPT_NM, "00" etc';
        //+#13#10'  ,  "' + buf + '" MODIFY etc INVISIBLE';

      DecodeDate(DTP_F.Date, Year, Month, Day);

      for idx := 0 to 11 do
      begin
        buf := buf
        +#13#10'  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "' + IntToStr(Year) + '-' + FormatFloat('00', Month) + '" then'
        +#13#10'          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.AVE_PRC) END else 0 end)   "' + IntToStr(Year) + '-' + FormatFloat('00', Month) + '"';
        //+#13#10'          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.AVE_PRC) END else 0 end)   "F_' + FormatFloat('00', idx) + '"';

        //Month := Month + 1;

        adoquery.Fields[4 + idx].FieldName := IntToStr(Year) + '-' + FormatFloat('00', Month);
        adoquery.Fields[4 + idx].DisplayLabel := IntToStr(Year) + '년 ' + FormatFloat('00', Month) + '월';
        Inc(Month);
        if (Month > 12) then begin
          Month := 1;
          Inc(Year);
        end;
      end;
      buf := buf
        +#13#10'  , SUM(A.QTY * floor(D.AVE_PRC)) DSUM'

        //'ALTER TABLE '|| OWNER ||'.'|| TABLE_NAME||' MODIFY '|| COLUMN_NAME ||'  INVISIBLE ;' SQL
        //+#13#10'  , ALTER etc MODIFY etc'

        +#13#10'FROM GEMDPODT A, GEMDPOCT B, GEMTCDIT C, GCCACCTT E, CCDEPART F, GEMAVPRT D'
        +#13#10'WHERE A.TOUT_CLS     = B.TOUT_CLS'
        +#13#10'  AND A.DEPT_CD      = B.DEPT_CD'
        +#13#10'  AND A.DEPT_CD      = '''+combx_MgtDept.TEXT+''' '
        +#13#10'  AND A.YR           = B.YR'
        +#13#10'  AND A.SEQ          = B.SEQ'
        +#13#10'  AND A.ASSET_CLS    = C.ASSET_CLS'
        +#13#10'  AND A.MTR_CD       = C.MTR_CD'
        +#13#10'  AND A.MTR_SUBCD    = C.MTR_SUBCD'
        +#13#10'  AND C.BUY_REQ_YN   = "Y"'
        +#13#10'  AND B.RECE_DEPT_CD = F.DEPT_CD'
        +#13#10'  AND C.ACCT_CD      = E.ACCT_CD'
        +#13#10'  AND C.ACCT_CD between isnull(rtrim('''+DBLCBx_ACCT_F.Text+'''), C.ACCT_CD) and isnull(rtrim('''+DBLCBx_ACCT_T.Text+'''), C.ACCT_CD)'
        +#13#10'  AND B.TOUT_DTE  BETWEEN "' + FormatDateTime('YYYY-MM-01', DTP_F.DateTime) + '" AND "' + FormatDateTime('YYYY-MM-99', DTP_T.DateTime) + '"'
        //+#13#10'  AND B.TOUT_DTE  BETWEEN CAST(CONVERT(''' + FormatDateTime('yyyy-MM-01', DTP_F.DateTime) + ''', CHAR) + "-01" AND CONVERT('''+DTP_T.DateTime+''', CHAR) + "-01") AS DATE) '
        +#13#10'  AND D.OCC_DTE      = B.TOUT_DTE'
        +#13#10'  AND D.ASSET_CLS    = C.ASSET_CLS'
        +#13#10'  AND D.MTR_CD       = C.MTR_CD'
        +#13#10'  AND D.MTR_SUBCD    = C.MTR_SUBCD'
        +#13#10'GROUP BY C.ACCT_CD, E.ACCT_NM, F.DEPT_NM, B.RECE_DEPT_CD';

      buf := buf
        +#13#10'UNION ALL'
        +#13#10'SELECT C.ACCT_CD ACCOUNT_CD, E.ACCT_NM    ACCT_NM'
        +#13#10'  ,  "계정별 소계" DEPT_NM, "99" etc';
        //+#13#10'  ,  ALTER"' + buf + '" MODIFY etc INVISIBLE';

      DecodeDate(DTP_F.Date, Year, Month, Day);

      for idx := 0 to 11 do
      begin
        buf := buf
        +#13#10'  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "' + IntToStr(Year) + '-' + FormatFloat('00', Month) + '" then'
        +#13#10'          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.AVE_PRC) END else 0 end)   "' + IntToStr(Year) + '-' + FormatFloat('00', Month) + '"';
        Inc(Month);
        if (Month > 12) then begin
          Month := 1;
          Inc(Year);
        end;
      end;

      buf := buf
        +#13#10'  , SUM(A.QTY * floor(D.AVE_PRC)) DSUM'

        +#13#10'FROM GEMDPODT A, GEMDPOCT B, GEMTCDIT C, GCCACCTT E, CCDEPART F, GEMAVPRT D'
        +#13#10'WHERE A.TOUT_CLS     = B.TOUT_CLS'
        +#13#10'  AND A.DEPT_CD      = B.DEPT_CD'
        +#13#10'  AND A.DEPT_CD      = '''+combx_MgtDept.TEXT+''' '
        +#13#10'  AND A.YR           = B.YR'
        +#13#10'  AND A.SEQ          = B.SEQ'
        +#13#10'  AND A.ASSET_CLS    = C.ASSET_CLS'
        +#13#10'  AND A.MTR_CD       = C.MTR_CD'
        +#13#10'  AND A.MTR_SUBCD    = C.MTR_SUBCD'
        +#13#10'  AND C.BUY_REQ_YN   = "Y"'
        +#13#10'  AND B.RECE_DEPT_CD = F.DEPT_CD'
        +#13#10'  AND C.ACCT_CD      = E.ACCT_CD'
        +#13#10'  AND C.ACCT_CD between isnull(rtrim('''+DBLCBx_ACCT_F.Text+'''), C.ACCT_CD) and isnull(rtrim('''+DBLCBx_ACCT_T.Text+'''), C.ACCT_CD)'
        +#13#10'  AND B.TOUT_DTE  BETWEEN "' + FormatDateTime('YYYY-MM-01', DTP_F.DateTime) + '" AND "' + FormatDateTime('YYYY-MM-99', DTP_T.DateTime) + '"'
        //+#13#10'  AND B.TOUT_DTE  BeETWEEN CAST(CONVERT(''' + FormatDateTime('yyyy-MM-01', DTP_F.DateTime) + ''', CHAR) + "-01" AND CONVERT('''+DTP_T.DateTime+''', CHAR) + "-01") AS DATE) '
        +#13#10'  AND D.OCC_DTE      = B.TOUT_DTE'
        +#13#10'  AND D.ASSET_CLS    = C.ASSET_CLS'
        +#13#10'  AND D.MTR_CD       = C.MTR_CD'
        +#13#10'  AND D.MTR_SUBCD    = C.MTR_SUBCD'
        +#13#10'GROUP BY C.ACCT_CD, E.ACCT_NM--, F.DEPT_NM, B.RECE_DEPT_CD'
        +#13#10'ORDER BY C.ACCT_CD, etc, DEPT_NM';

      adoquery.SQL.Text := buf;
      EndUpdate;

      adoquery.Active := True;
    end;
    adoquery.FieldByName('etc').Visible := False;
    HideWait;
    if TBitBtn(Sender).Name = 'Bbt_Excel' then
    begin{ 엑셀저장버튼클릭시... }
      AddTitle(OutMonyYearPrtForm.adoquery);

      sXLS := '계정별 불출금액 (1개년도)월별 합계 출력';

      PutData(OutMonyYearPrtForm.adoquery, sXLS);
      if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
           ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
    end else
    if TBitBtn(Sender).Name = 'Bbt_Preview' then     // 미리보기 버튼 클릭...
    begin
      OutMonyYearPrtForm.QuickRep1.PreviewModal;
    end else
    begin
      OutMonyYearPrtForm.QuickRep1.Print;
    end;

    OutMonyYearPrtForm.Close;
  end;
end;

procedure TOutMonyYearForm.stx_MgtDeptNmClick(Sender: TObject);
begin
{  if combx_MgtDept.Text = '' then exit;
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
      CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value   := '';
      CDSet_ACCT_CD.Active := True;
    end; }
end;

procedure TOutMonyYearForm.combx_MgtDeptKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

procedure TOutMonyYearForm.FormShow(Sender: TObject);
begin
  DTP_T.DateTime := now;
  DTP_F.DateTime := IncMonth(DTP_T.DateTime, -11);
end;

procedure TOutMonyYearForm.combx_MgtDeptClick(Sender: TObject);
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
      CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value   := '';
      CDSet_ACCT_CD.Active := True;
    end;
end;

procedure TOutMonyYearForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TOutMonyYearForm.BitBtn9Click(Sender: TObject);
begin
  release;
  OutMonyYearForm := nil;
end;

end.

