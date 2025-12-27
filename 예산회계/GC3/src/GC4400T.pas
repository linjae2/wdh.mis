unit GC4400T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Db, DBClient, StdCtrls, Grids, DBGrids, Buttons, Mask,
  DBCtrls, ComCtrls, ExtCtrls, ADODB;

type
  TGC4400S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    BitBtnEnd: TBitBtn;
    Panel4: TPanel;
    Label4: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label12: TLabel;
    st_TotCnt: TStaticText;
    st_SupMony: TStaticText;
    st_Tax: TStaticText;
    st_Mony: TStaticText;
    Label11: TLabel;
    st_VendorCnt: TStaticText;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    UpDown1: TUpDown;
    Label3: TLabel;
    DBCHospi: TDBLookupComboBox;
    Med_FisYr: TMaskEdit;
    Med_Quarter: TEdit;
    Med_Vendor: TMaskEdit;
    DBCVendor: TDBLookupComboBox;
    BitBtnSel: TBitBtn;
    bbt_Excel: TBitBtn;
    CDSet1: TADOQuery;
    CDSet1BOOK_NO: TIntegerField;
    CDSet1SEQNO: TIntegerField;
    CDSet1MTR_CLS_CD: TStringField;
    CDSet1ISSUE_DTE: TStringField;
    CDSet1TEXT: TStringField;
    CDSet1SUP_MONY: TBCDField;
    CDSet1TAX: TBCDField;
    CDSet1MONY: TBCDField;
    CDSet1COST_UNT: TStringField;
    CDSet1VENDOR_CD: TStringField;
    CDSet1VENDOR_NM: TStringField;
    CDSet1LuMTR_CLS_CD: TStringField;
    CDSetVendor: TADOQuery;
    procedure BitBtnSelClick(Sender: TObject);
    procedure BitBtnEndClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure EnterKeyPress(Sender: TObject; var Key: Char);
    procedure BackKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure bbt_ExcelClick(Sender: TObject);
    procedure Med_VendorChange(Sender: TObject);
    procedure DBCVendorClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    procedure DisplaySumMony;
  public
    { Public declarations }
  end;

var
  GC4400S: TGC4400S;

implementation

uses GCCmnDMT, GCCommon;

{$R *.DFM}

procedure TGC4400S.BitBtnSelClick(Sender: TObject);
begin
  try
    ShowWait(001);
    Application.ProcessMessages;

    with CDSet1 do begin
      DisableControls;
      Close;
      Sql.Clear;
      SQL.Text := ' select /*+ rule */                                                                         '
                + '        a.BOOK_NO       BOOK_NO,                                                            '
                + '        a.SEQNO         SEQNO,                                                              '
                + '        a.MTR_CLS_CD        MTR_CLS_CD,                                                     '
                + '        a.ISSUE_DTE     ISSUE_DTE,                                                          '
                + '        a.TEXT          TEXT,                                                               '
                + '        a.SUP_MONY      SUP_MONY,                                                           '
                + '        a.TAX           TAX,                                                                '
                + '        a.MONY          MONY,                                                               '
                + '        a.COST_UNT      COST_UNT,                                                           '
                + '        a.VENDOR_CD     VENDOR_CD,                                                          '
                + '        b.VENDOR_NM     VENDOR_NM                                                           '
                + '   from GCTAXBLT a,                                                                         '
                + '        (                                                                                   '
                + '          select a.VENDOR_CD,                                                               '
                + '                 a.VENDOR_NM,                                                               '
                + '                 a.BIZSNO,                                                                  '
                + '                 Str_replace(b.CODNAME,''은행'','''')+'' ''+a.ACCNO   ACCNO,                '
                + '                 a.PRESI,                                                                   '
                + '                 a.PHONE1                                                                   '
                + '            from GEVNDIFT a, (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''107'') b '
                + '           where ISNULL(a.VALID, ''Y'') != ''N''                                            '
                + '             and a.BNK_CD *= b.CCD                                                          '
                + '        ) b                                                                                 '
                + '  where a.HOSPI      = ''' + DBCHospi.KeyValue  + '''                                       '
                + '    and a.FIS_YR     = ''' + Med_FisYr.Text     + '''                                       '
                + '    and a.QUARTER    = ''' + Med_Quarter.Text   + '''                                       '
                + '    and a.VENDOR_CD like rtrim('''+Med_Vendor.Text+''') + ''%''                             '
                + '    and a.VENDOR_CD *= b.BIZSNO                                                             '
                + '    and a.BOOK_NO    > 0                                                                    '
                + '    and a.SEQNO      > 0                                                                    '
                + '  order by a.BOOK_NO, a.SEQNO, a.BUY_YN, a.ISSUE_DTE                                        ';
      Open;
      First;
      EnableControls;
    end;

    DisplaySumMony;

  finally
    HideWait;
    DBGrid1.SetFocus;
  end;
end;

procedure TGC4400S.BitBtnEndClick(Sender: TObject);
begin
  Close;
end;

procedure TGC4400S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GC4400S := NIL;
end;

procedure TGC4400S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then PostMessage(TWinControl(Sender).Handle,WM_KeyDown,VK_Tab,VK_Tab);
end;

procedure TGC4400S.BackKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_Back) or (Key = VK_Delete) then TDBLookupComboBox(Sender).KeyValue := '';
end;

procedure TGC4400S.FormShow(Sender: TObject);
var
   iYear, iMonth, iDay : Word;
begin
  //화면의 초기값을 세팅한다.
  DecodeDate(Now, iYear, iMonth, iDay);
  Med_FisYr.Text    := IntToStr(iYear);
  Med_Quarter.Text  := IntToStr((iMonth-1) div 3 + 1);
  UpDown1.Position  := StrToInt(Med_Quarter.Text);
  DBCHospi.KeyValue := DBCHospi.ListSource.DataSet.FieldByName('CCD').Value;
end;

procedure TGC4400S.FormCreate(Sender: TObject);
begin
  with GCCmnDMS do begin
    CDSet07.Close;
    CDSet07.Open;
    CDSetVC.Close;
    CDSetVC.Open;
    CDSet15.Close;
    CDSet15.Open;
  end;
end;

procedure TGC4400S.bbt_ExcelClick(Sender: TObject);
begin
  if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then exit;
  CDSToExcel(CDSet1);
end;

// 조회건수, 업체수, 공급가액, 세액, 합계의 합계를 구한다.
procedure TGC4400S.DisplaySumMony;
begin
  // 업체수와 총금액을 구한다.
  with CDSetVendor do begin
    Close;
    Sql.Clear;
    SQL.Text := ' select COUNT(1)                    CNT,                                                       '
              + '        COUNT(DISTINCT a.VENDOR_CD) VENDOR_CNT,                                                '
              + '        SUM(a.SUP_MONY)             SUP_MONY,                                                  '
              + '        SUM(a.MONY)                 MONY,                                                      '
              + '        SUM(a.TAX)                  TAX                                                        '
              + '   from GCTAXBLT a,                                                                            '
              + '       (                                                                                       '
              + '         select a.VENDOR_CD,                                                                   '
              + '                a.VENDOR_NM,                                                                   '
              + '                a.BIZSNO,                                                                      '
              + '                Str_replace(b.CODNAME,''은행'','''')+'' ''+a.ACCNO ACCNO,                      '
              + '                a.PRESI,                                                                       '
              + '                a.PHONE1                                                                       '
              + '           from GEVNDIFT a, (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''107'') b     '
              + '          where ISNULL(VALID, ''Y'') != ''N''                                                  '
              + '            and a.BNK_CD *= b.CCD                                                              '
              + '        ) b                                                                                    '
              + '  where a.HOSPI      = ''' + DBCHospi.KeyValue  + '''                                          '
              + '    and a.FIS_YR     = ''' + Med_FisYr.Text     + '''                                          '
              + '    and a.QUARTER    = ''' + Med_Quarter.Text   + '''                                          '
              + '    and a.VENDOR_CD like rtrim('''+Med_Vendor.Text+''') + ''%''                                '
              + '    and a.VENDOR_CD *= b.BIZSNO                                                                ';
    Open;

    // 총건수, 업체수, 공급가액, 세액, 금액을 Display
    st_TotCnt.Caption    := InsertComma(IntToStr(FieldByName('CNT').AsInteger));
    st_VendorCnt.Caption := InsertComma(IntToStr(FieldByName('VENDOR_CNT').AsInteger));
    st_SupMony.Caption   := Format('%m', [FieldByName('SUP_MONY').AsFloat]);
    st_Tax.Caption       := Format('%m', [FieldByName('TAX').AsFloat]);
    st_Mony.Caption      := Format('%m', [FieldByName('MONY').AsFloat]);
    
    Close;
  end;
end;

procedure TGC4400S.Med_VendorChange(Sender: TObject);
begin
  DBCVendor.KeyValue := Med_Vendor.Text;
end;

procedure TGC4400S.DBCVendorClick(Sender: TObject);
begin
  Med_Vendor.Text := DBCVendor.KeyValue;
end;

end.
