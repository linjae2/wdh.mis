unit GC4200T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, DBClient,
  DBCtrls, Mask, ADODB;

type
  TGC4200S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Label1: TLabel;
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    Label3: TLabel;
    Label4: TLabel;
    UpDown1: TUpDown;
    BitBtnEnd: TBitBtn;
    DBCHospi: TDBLookupComboBox;
    Med_FisYr: TMaskEdit;
    Med_Quarter: TEdit;
    BitBtnSel: TBitBtn;
    CDSet1: TADOQuery;
    CDSet1HOSPI: TStringField;
    CDSet1BOOK_NO: TIntegerField;
    CDSet1BUY_YN: TStringField;
    CDSet1TOT_CNT: TIntegerField;
    CDSet1VENDOR_CD: TIntegerField;
    CDSet1T1: TIntegerField;
    CDSet1T2: TIntegerField;
    CDSet1T3: TIntegerField;
    CDSet1T4: TIntegerField;
    CDSet1SUP_MONY: TBCDField;
    CDSet1TAX: TBCDField;
    CDSet1MONY: TBCDField;
    CDSet1LuHospi: TStringField;
    procedure BitBtnSelClick(Sender: TObject);
    procedure BitBtnEndClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure EnterKeyPress(Sender: TObject; var Key: Char);
    procedure BackKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC4200S: TGC4200S;

implementation

uses GCCmnDMT, GCCommon, mUtils;

{$R *.DFM}

procedure TGC4200S.FormCreate(Sender: TObject);
begin
  GCCmnDMS.CDSet07.Close;
  GCCmnDMS.CDSet07.Open;
end;

procedure TGC4200S.FormShow(Sender: TObject);
var
  iYear, iMonth, iDay: Word;
begin
  //화면의 초기값을 세팅한다.
  DecodeDate(StrToDate(gSysDate_1), iYear, iMonth, iDay);
  Med_FisYr.Text      := IntToStr(iYear);
  Med_Quarter.Text    := IntToStr((iMonth-1) div 3 + 1);
  UpDown1.Position    := StrToInt(Med_Quarter.Text);
  DBCHospi.KeyValue   := DBCHospi.ListSource.DataSet.FieldByName('CCD').Value;
end;

// 조회
procedure TGC4200S.BitBtnSelClick(Sender: TObject);
begin
  try
    ShowWait(001);
    Application.ProcessMessages;

    with CDSet1 do begin
      DisableControls;
      Close;
      Sql.Clear;
      SQL.Text := ' select /*+ rule */                                                                           '
                + '        HOSPI,                                                                                '
                + '        BOOK_NO ,                                                                             '
                + '        (case BUY_YN WHEN ''1'' THEN ''매출'' WHEN ''2'' THEN ''매입'' else '''' END) BUY_YN, '
                + '        COUNT(1)                                            TOT_CNT,                          '
                + '        COUNT(DISTINCT VENDOR_CD)                           VENDOR_CD,                        '
                + '        SUM(CASE WHEN MTR_CLS_CD = ''1'' THEN 1 ELSE 0 END) T1,                               '
                + '        SUM(CASE WHEN MTR_CLS_CD = ''2'' THEN 1 ELSE 0 END) T2,                               '
                + '        SUM(CASE WHEN MTR_CLS_CD = ''3'' THEN 1 ELSE 0 END) T3,                               '
                + '        SUM(CASE WHEN MTR_CLS_CD = ''4'' THEN 1 ELSE 0 END) T4,                               '
                + '        ISNULL(SUM(SUP_MONY), 0)  SUP_MONY ,                                                  '
                + '        ISNULL(SUM(TAX),  0)      TAX ,                                                       '
                + '        ISNULL(SUM(MONY), 0)      MONY                                                        '
                + '   from GCTAXBLT                                                                              '
                + '  where HOSPI like rtrim('''+DBCHospi.KeyValue+''') + ''%''                                   '
                + '    and FIS_YR  = ''' + Med_FisYr.Text   + '''                                                '
                + '    and QUARTER = ''' + Med_Quarter.Text + '''                                                '
                + '    and BOOK_NO > 0                                                                           '
                + '    and SEQNO   > 0                                                                           '
                + '  group by HOSPI, BOOK_NO, BUY_YN                                                             ';
      Open;
      First;
      EnableControls;
    end;

  finally
    HideWait;
    DBGrid1.SetFocus;
  end;
end;

procedure TGC4200S.BitBtnEndClick(Sender: TObject);
begin
  Close;
end;

procedure TGC4200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GC4200S := NIL;
end;

procedure TGC4200S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then PostMessage(TWinControl(Sender).Handle,WM_KeyDown,VK_Tab,VK_Tab);
end;

procedure TGC4200S.BackKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_Back) or (Key = VK_Delete) then TDBLookupComboBox(Sender).KeyValue := '';
end;

end.
