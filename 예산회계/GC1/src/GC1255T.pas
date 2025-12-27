unit GC1255T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, ComCtrls, StdCtrls, Buttons, DBCtrls,
  ExtCtrls, DB, ADODB, AdvCGrid, ComObj;

type
  TGC1255S = class(TForm)
    Panel1: TPanel;
    edt_DeptCD: TEdit;
    Label2: TLabel;
    bbtnDateSelector: TBitBtn;
    dtp_to: TDateTimePicker;
    Label3: TLabel;
    dtp_from: TDateTimePicker;
    Label4: TLabel;
    BitBtnSel: TBitBtn;
    Panel2: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    cmb_DeptCD: TComboBox;
    CDSet1: TADOQuery;
    AdvColumnGrid1: TAdvColumnGrid;
    bbt_RPC: TBitBtn;
    BitBtnEnd: TBitBtn;
    Label8: TLabel;
    lblCount: TLabel;
    Memo1: TMemo;
    bbt_ToExcel: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure cmb_DeptCDChange(Sender: TObject);
    procedure edt_DeptCDChange(Sender: TObject);
    procedure BitBtnSelClick(Sender: TObject);
    procedure AdvColumnGrid1ClickCell(Sender: TObject; ARow,
      ACol: Integer);
    procedure AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
      ACol: Integer; var CanEdit: Boolean);
    procedure BitBtnEndClick(Sender: TObject);
    procedure bbt_RPCClick(Sender: TObject);
    procedure bbtnDateSelectorClick(Sender: TObject);
    procedure AdvColumnGrid1GetCellColor(Sender: TObject; ARow,
      ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure AdvColumnGrid1SelectCell(Sender: TObject; ACol,
      ARow: Integer; var CanSelect: Boolean);
    procedure bbt_ToExcelClick(Sender: TObject);
  private
    { Private declarations }
    procedure InitControl;
    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure InitDeptCD(cmbDept: TComboBox);
    procedure SetQry(aQry: TADOQuery);
    procedure DispGrid(aQry: TAdOQuery; aGrid: TAdvColumnGrid);
    procedure SetDeptCD(aDeptCD: String; cmbDept: TComboBox);
    function  GetDeptCD(cmbDept: TComboBox): String;
    procedure ClickCheckBox(IsAll: Boolean);
    function  InsertGCTAXBLT(aGrid: TAdvColumnGrid): Boolean;
    function  IsSavedBillInfo(aGrid: TAdvColumnGrid): Integer;
  public
    { Public declarations }
  end;

procedure CDSetToExcel(ACDS : TADOQuery);  

var
  GC1255S: TGC1255S;

const
  DEPTCDLEN = 5;

implementation

uses GCCMNDMT, GCCommon, mutils, gca_p_30;

{$R *.dfm}


procedure TGC1255S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC1255S := nil;
end;

procedure TGC1255S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC1255S.InitControl;
begin
   dtp_from.Date := Date;
   dtp_to.Date   := Date;
   edt_DeptCD.Text := '';
//   InitDeptCD(cmb_DeptCD);
   InitGrid(AdvColumnGrid1);

end;

procedure TGC1255S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount);
   aGrid.Row := 1;
   aGrid.RowCount := 2;
   aGrid.AddCheckBox(0, 0, False, False);
   aGrid.CellProperties[0, 0].Alignment := taCenter;
{
   aGrid.ColCount := 21;
   aGrid.Cells[0, 0]  := '';
   aGrid.Cells[1, 0]  := '사업장구분';
   aGrid.Cells[2, 0]  := '회계년도';
   aGrid.Cells[3, 0]  := '분기';
   aGrid.Cells[4, 0]  := '검수일자';
   aGrid.Cells[5, 0]  := '등록일자';
   aGrid.Cells[6, 0]  := '유효여부';
   aGrid.Cells[7, 0]  := '자료구분코드';
   aGrid.Cells[8, 0]  := '세금계산서코드';
   aGrid.Cells[9, 0]  := '매입여부';
   aGrid.Cells[10, 0] := '거래처코드';
   aGrid.Cells[11, 0] := '공급가액';
   aGrid.Cells[12, 0] := '세액';
   aGrid.Cells[13, 0] := '금액';
   aGrid.Cells[14, 0] := '품명';
   aGrid.Cells[15, 0] := '책임회계코드';
   aGrid.Cells[16, 0] := '입고번호';
   aGrid.Cells[17, 0] := '결의서번호';
   aGrid.Cells[18, 0] := '결의요청서번호';
   aGrid.Cells[19, 0] := '계정코드';
   aGrid.Cells[20, 0] := '계정명';
}
end;

procedure TGC1255S.SetQry(aQry: TADOQuery);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text :=
                  '    SELECT aa.HOSPI,                                                                                                             ' + #13#10
                + '           aa.FIS_YR,                                                                                                            ' + #13#10
                + '           aa.QUARTER,                                                                                                           ' + #13#10
                + '           aa.ISSUE_DTE,                                                                                                         ' + #13#10
                + '           aa.REG_DTE,                                                                                                           ' + #13#10
                + '           aa.VENDOR_CD,                                                                                                         ' + #13#10
                + '           aa.VENDOR_NM,                                                                                                         ' + #13#10
                + '           ''Y''                 AS VLID,                                                                                        ' + #13#10
                + '           ''2''                 AS BUY_YN,                                                                                      ' + #13#10
                + '           CASE WHEN QUARTER = ''0'' THEN ''1'' ELSE ''4'' END AS MTR_CLS_CD,                                                    ' + #13#10
                + '           CASE WHEN QUARTER = ''0'' THEN ''1'' ELSE ''4'' END AS TAXBIL_CD,                                                     ' + #13#10
                + '           CASE WHEN QUARTER = ''0'' THEN ''9901'' ELSE ''9501'' END AS BOOK_NO,                                                 ' + #13#10
                + '           CASE WHEN QUARTER = ''0'' THEN aa.MONY                                                                                ' + #13#10
                + '                                     ELSE ROUND(ISNULL(aa.MONY, 0) / 1.1, 0)                                                     ' + #13#10
                + '                                     END AS  SUP_MONY,                                                                           ' + #13#10
                + '           CASE WHEN QUARTER = ''0'' THEN 0                                                                                      ' + #13#10
                + '                                     ELSE aa.MONY - ROUND(ISNULL(aa.MONY, 0) / 1.1, 0)                                           ' + #13#10
                + '                                     END AS TAX,                                                                                 ' + #13#10
                + '           aa.MONY,                                                                                                              ' + #13#10
                + '           aa.TEXT,                                                                                                              ' + #13#10
                + '           aa.COST_UNT,                                                                                                          ' + #13#10
                + '           aa.PUTIN_NO,                                                                                                          ' + #13#10
                + '           aa.SLIPFT_NO,                                                                                                         ' + #13#10
                + '           aa.ACCT_CD,                                                                                                           ' + #13#10
                + '           aa.ACCT_NM                                                                                                            ' + #13#10
                + '       FROM (                                                                                                                    ' + #13#10
                + '           SELECT                                                                                                                ' + #13#10
                + '                  a.HOSPI,                                                                                                       ' + #13#10
                + '                  SUBSTRING(b.FIS_DTE, 1, 4)    AS FIS_YR,                                                                       ' + #13#10
                + '                  CASE WHEN EXISTS (SELECT *                                                                                     ' + #13#10
                + '                                      FROM CCCODEST                                                                              ' + #13#10
                + '                                     WHERE CODEGUBN = ''990''                                                                    ' + #13#10
                + '                                       AND RTRIM(CCD) = a.VENDOR) THEN ''0''                                                     ' + #13#10
                + '                                                           ELSE CONVERT(VARCHAR(1), DATEPART(QUARTER, CONVERT(DATE, b.FIS_DTE))) ' + #13#10
                + '                                                            END AS QUARTER,                                                      ' + #13#10
                + '                  b.FIS_DTE                     AS ISSUE_DTE,                                                                    ' + #13#10
                + '                  SUBSTRING(ISNULL(b.RPLC_SLPNO, ''''), 1, 8) AS REG_DTE,                                                        ' + #13#10
                + '                  a.VENDOR                      AS VENDOR_CD,                                                                    ' + #13#10
                + '                 (SELECT VENDOR_NM FROM GEVNDIFT WHERE ISNULL(VALID, ''Y'') <> ''N'' AND BIZSNO = a.VENDOR) AS VENDOR_NM,        ' + #13#10
                + '                  b.MONY,                                                                                                        ' + #13#10
                + '                  b.TEXT,                                                                                                        ' + #13#10
                + '                  a.COST_UNT,                                                                                                    ' + #13#10
                + '                  b.PUTIN_NO,                                                                                                    ' + #13#10
                + '                  a.REGDTE  + ''-'' + a.SLP_CD + ''-'' + a.SEQNO                     AS SLIPFT_NO,                               ' + #13#10
                + '                  a.FIS_DTE + ''-'' + a.SLP_CD + ''-'' + ISNULL(a.BIL_NO, a.SEQNO)   AS PSLPFT_NO,                               ' + #13#10
                + '                  b.ACCT_CD,                                                                                                     ' + #13#10
                + '                  (SELECT ACCT_NM FROM GCCACCTT WHERE ACCT_CD = b.ACCT_CD)           AS ACCT_NM,                                 ' + #13#10
                + '                  CASE WHEN RTRIM(c.HOSPI) IS NULL THEN ''Y'' ELSE ''N'' END         AS CHK_VALID                                ' + #13#10
                + '            FROM GCSLIPFT a, GCSLNPYT b, GCTAXBLT c                                                                              ' + #13#10
                + '           WHERE a.FIS_DTE BETWEEN :fromdate AND :todate                                                                         ' + #13#10
                + '             AND a.SLP_CD    = ''6'' AND a.ACCT_CD IN (''21110'', ''21300'', ''21690'')                                          ' + #13#10
                + '             AND b.PUTIN_NO  = RTRIM(a.DET_REQ_NO)                                                                               ' + #13#10
                + '             AND b.MONY      = a.C_MONY                                                                                          ' + #13#10
                + '             AND c.ISSUE_DTE =* b.FIS_DTE                                                                                        ' + #13#10
                + '             AND c.MONY      =* b.MONY                                                                                           ' + #13#10
                + '             AND c.VENDOR_CD =* RTRIM(a.VENDOR)                                                                                  ' + #13#10
                + '            ) aa                                                                                                                 ' + #13#10
                + '    WHERE aa.CHK_VALID = ''Y''                                                                                                   ' ;


      Parameters.ParamByName('fromdate').Value := DateToStr2(dtp_From.Date);
      Parameters.ParamByName('todate').Value   := DateToStr2(dtp_To.Date);
      memo1.Lines.Text := aqry.SQL.Text;
      Open;
   end;

end;

procedure TGC1255S.DispGrid(aQry: TAdOQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount <= 0 then exit;
   aGrid.RowCount := aQry.RecordCount + 1;

   aQry.First;

   for i:=0 to aQry.RecordCount-1 do
   begin
      aGrid.AddCheckBox(0, i+1, False, False);
      aGrid.CellProperties[0, i+1].Alignment := taCenter;

      aGrid.Cells[1, i+1]  := Trim(aQry.FieldByName('HOSPI').AsString);
      aGrid.Cells[2, i+1]  := Trim(aQry.FieldByName('FIS_YR').AsString);
      aGrid.Cells[3, i+1]  := Trim(aQry.FieldByName('QUARTER').AsString);
      aGrid.Cells[4, i+1]  := Trim(aQry.FieldByName('ISSUE_DTE').AsString);
      aGrid.Cells[5, i+1]  := Trim(aQry.FieldByName('REG_DTE').AsString);
      aGrid.Cells[6, i+1]  := Trim(aQry.FieldByName('VENDOR_CD').AsString);
      aGrid.Cells[7, i+1]  := Trim(aQry.FieldByName('VENDOR_NM').AsString);
      aGrid.Cells[8, i+1]  := Trim(aQry.FieldByName('VLID').AsString);
      aGrid.Cells[9, i+1]  := Trim(aQry.FieldByName('BUY_YN').AsString);
      aGrid.Cells[10, i+1] := Trim(aQry.FieldByName('MTR_CLS_CD').AsString);

      if (Trim(aQry.FieldByName('MTR_CLS_CD').AsString) = '4') then
         aGrid.Cells[11, i+1]  := '불공제'
      else
         aGrid.Cells[11, i+1]  := '정상';

      aGrid.Cells[12, i+1]  := Trim(aQry.FieldByName('TAXBIL_CD').AsString);
      aGrid.Cells[13, i+1]  := Trim(aQry.FieldByName('BOOK_NO').AsString);
      aGrid.Cells[14, i+1]  := FormatFloat('#,##0', aQry.FieldByName('SUP_MONY').AsInteger);
      aGrid.Cells[15, i+1]  := FormatFloat('#,##0', aQry.FieldByName('TAX').AsInteger);
      aGrid.Cells[16, i+1]  := FormatFloat('#,##0', aQry.FieldByName('MONY').asInteger);
      aGrid.Cells[17, i+1]  := Trim(aQry.FieldByName('TEXT').AsString);
      aGrid.Cells[18, i+1]  := Trim(aQry.FieldByName('COST_UNT').AsString);
      aGrid.Cells[19, i+1]  := Trim(aQry.FieldByName('PUTIN_NO').AsString);
      aGrid.Cells[20, i+1]  := Trim(aQry.FieldByName('SLIPFT_NO').AsString);
      aGrid.Cells[21, i+1]  := Trim(aQry.FieldByName('ACCT_CD').AsString);
      aGrid.Cells[22, i+1]  := Trim(aQry.FieldByName('ACCT_NM').AsString);

      aQry.Next;
   end;
   lblCount.Caption := IntToStr(aQry.RecordCount) + ' 건 ';
end;

procedure TGC1255S.InitDeptCD(cmbDept: TComboBox);
var
  i: Integer;
begin
   cmbDept.Clear;
   with GCCmnDMS.CDSetCU do
   begin
      Close;
      Open;

      if not Active then exit;

      First;
      for i:=0 to RecordCount-1 do
      begin
         cmbDept.Items.Add(Format('%-40s %5s', [Trim(FieldByName('DEPT_NM').AsString),
                                               Trim(FieldByName('DEPT_CD').AsString)]));
         Next;
      end;
   end;
end;

function TGC1255S.GetDeptCD(cmbDept: TComboBox): String;
begin
   if cmb_DeptCD.ItemIndex < 0 then
   begin
      Result := '';
      exit;
   end;

   Result := Trim(cmbDept.Items.Strings[cmbDept.ItemIndex]);
   Result := Trim(Copy(Result, Length(Result) - DEPTCDLEN+1, DEPTCDLEN));
end;

procedure TGC1255S.SetDeptCD(aDeptCD: String; cmbDept: TComboBox);
var
  i: Integer;
  tmpStr: String;
begin
   if Trim(aDeptCd) = '' then
   begin
      cmbDept.ItemIndex := -1;
      exit;
   end;

   for i:=0 to cmbDept.Items.Count-1 do
   begin
      tmpStr := Trim(cmbDept.Items.Strings[i]);
      tmpStr := Trim(Copy(tmpStr, Length(tmpStr) - DEPTCDLEN+1, DEPTCDLEN));

      if AnsiCompareText(aDeptCD, tmpStr) = 0 then
      begin
         cmbDept.ItemIndex := i;
         exit;
      end;
   end;
   cmbDept.ItemIndex := -1;
end;

procedure TGC1255S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGC1255S.cmb_DeptCDChange(Sender: TObject);
begin
//   edt_DeptCD.Text := GetDeptCD(cmb_DeptCD);
end;

procedure TGC1255S.edt_DeptCDChange(Sender: TObject);
begin
   if not(Sender is TEdit) then exit;
   if Length(Trim((Sender as TEdit).Text)) < 4 then
   begin
      cmb_DeptCD.ItemIndex := -1;
      exit;
   end;

   SetDeptCD(Trim(edt_DeptCD.Text), cmb_DeptCD);
end;

procedure TGC1255S.BitBtnSelClick(Sender: TObject);
begin
   try
     Screen.Cursor := crHourGlass;
     InitGrid(AdvColumnGrid1);
     SetQry(CDSet1);
     DispGrid(CDSet1, AdvColumnGrid1);
     Screen.Cursor := crDefault;
   except
     Screen.Cursor := crDefault;
   end;
end;

procedure TGC1255S.AdvColumnGrid1ClickCell(Sender: TObject; ARow,
  ACol: Integer);
var
  bState: Boolean;
begin
   if (ARow = 0) and (ACol = 0) then
   begin
      AdvColumnGrid1.GetCheckBoxState(ACol, ARow, bState);
      AdvColumnGrid1.SetCheckBoxState(ACol, ARow, not(bState));
      ClickCheckBox(not(bState));
      AdvColumnGrid1.Repaint;
   end;
end;

procedure TGC1255S.ClickCheckBox(IsAll: Boolean);
var
  i: Integer;
begin
   for i:=0 to AdvColumnGrid1.RowCount-1 do
      AdvColumnGrid1.SetCheckBoxState(0, i+1, IsAll);
end;

procedure TGC1255S.AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := ACol = 0;
end;

procedure TGC1255S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

function  TGC1255S.InsertGCTAXBLT(aGrid: TAdvColumnGrid): Boolean;
   function DelComma(aStr: String): String;
   begin
      if aStr = '' then
      begin
         Result := aStr;
         exit;
      end;

      while Pos(',', aStr) > 0 do
         delete(aStr, Pos(',', aStr), 1);
      Result := aStr;
   end;

var
   FLAG:        Variant;
   NEW_HOSPI:   Variant;
   NEW_FIS_YR:  Variant;
   NEW_QUARTER: Variant;
   SEQ:         Variant;
   ISSUE_DTE:   Variant;
   REGDTE:      Variant;
   REG_USR:     Variant;
   VALID:       Variant;
   BOOK_NO:     Variant;
   SEQNO:       Variant;
   MTR_CLS_CD:  Variant;
   TAXBIL_CD:   Variant;
   NEW_BUY_YN:  Variant;
   VENDOR_CD:   Variant;
   SUP_MONY:    Variant;
   TAX:         Variant;
   TEXT:        Variant;
   COST_UNT:    Variant;
   MONY:        Variant;
   OLD_HOSPI:   Variant;
   OLD_FIS_YR:  Variant;
   OLD_QUARTER: Variant;
   OLD_BUY_YN:  Variant;
   OLD_BOOK_NO: Variant;
   ACCT_CD:     Variant;
   ACCT_NM:     Variant;
   SLIPFT_NO:   Variant;

   rv:     Integer;
   Rows:   Integer;
   i, j:   LongInt;
   bState: Boolean;
begin
   Result := False;
   Rows := IsSavedBillInfo(AdvColumnGrid1);
   if Rows < 1 then
   begin
      MessageDlg('선택된 내역이 없습니다.', mtInformation, [mbOk], 0);
      exit;
   end;

   try
      FLAG        := VarArrayCreate([0, Rows - 1], VarOleStr);
      NEW_HOSPI   := VarArrayCreate([0, Rows - 1], VarOleStr);
      NEW_FIS_YR  := VarArrayCreate([0, Rows - 1], VarOleStr);
      NEW_QUARTER := VarArrayCreate([0, Rows - 1], VarOleStr);
      SEQ         := VarArrayCreate([0, Rows - 1], VarOleStr);
      ISSUE_DTE   := VarArrayCreate([0, Rows - 1], VarOleStr);
      REGDTE      := VarArrayCreate([0, Rows - 1], VarOleStr);
      REG_USR     := VarArrayCreate([0, Rows - 1], VarOleStr);
      VALID       := VarArrayCreate([0, Rows - 1], VarOleStr);
      BOOK_NO     := VarArrayCreate([0, Rows - 1], VarOleStr);
      SEQNO       := VarArrayCreate([0, Rows - 1], VarOleStr);
      MTR_CLS_CD  := VarArrayCreate([0, Rows - 1], VarOleStr);
      TAXBIL_CD   := VarArrayCreate([0, Rows - 1], VarOleStr);
      NEW_BUY_YN  := VarArrayCreate([0, Rows - 1], VarOleStr);
      VENDOR_CD   := VarArrayCreate([0, Rows - 1], VarOleStr);
      SUP_MONY    := VarArrayCreate([0, Rows - 1], VarOleStr);
      TAX         := VarArrayCreate([0, Rows - 1], VarOleStr);
      TEXT        := VarArrayCreate([0, Rows - 1], VarOleStr);
      COST_UNT    := VarArrayCreate([0, Rows - 1], VarOleStr);
      MONY        := VarArrayCreate([0, Rows - 1], VarOleStr);
      OLD_HOSPI   := VarArrayCreate([0, Rows - 1], VarOleStr);
      OLD_FIS_YR  := VarArrayCreate([0, Rows - 1], VarOleStr);
      OLD_QUARTER := VarArrayCreate([0, Rows - 1], VarOleStr);
      OLD_BUY_YN  := VarArrayCreate([0, Rows - 1], VarOleStr);
      OLD_BOOK_NO := VarArrayCreate([0, Rows - 1], VarOleStr);
      ACCT_CD     := VarArrayCreate([0, Rows - 1], VarOleStr);
      ACCT_NM     := VarArrayCreate([0, Rows - 1], VarOleStr);
      SLIPFT_NO   := VarArrayCreate([0, Rows - 1], VarOleStr);

      i := 0;
      for j:=0 to aGrid.RowCount-2 do
      begin
         aGrid.GetCheckBoxState(0, j+1, bState);
         if not bState then Continue;

         FLAG[i]        := 'I';
         NEW_HOSPI[i]   := Trim(aGrid.Cells[1, j+1]);
         NEW_FIS_YR[i]  := Trim(aGrid.Cells[2, j+1]);
         NEW_QUARTER[i] := Trim(aGrid.Cells[3, j+1]);
         ISSUE_DTE[i]   := Trim(aGrid.Cells[4, j+1]);
         REGDTE[i]      := Trim(aGrid.Cells[5, j+1]);
         REG_USR[i]     := s_USERID;
         VENDOR_CD[i]   := Trim(aGrid.Cells[6, j+1]);

         VALID[i]       := Trim(aGrid.Cells[8, j+1]);
         NEW_BUY_YN[i]  := Trim(aGrid.Cells[9, j+1]);
         MTR_CLS_CD[i]  := Trim(aGrid.Cells[10, j+1]);
         TAXBIL_CD[i]   := Trim(aGrid.Cells[12, j+1]);

         BOOK_NO[i]     := Trim(aGrid.Cells[13, j+1]);

         SUP_MONY[i]    := DelComma(Trim(aGrid.Cells[14, j+1]));
         TAX[i]         := DelComma(Trim(aGrid.Cells[15, j+1]));
         MONY[i]        := DelComma(Trim(aGrid.Cells[16, j+1]));
         TEXT[i]        := Trim(aGrid.Cells[17, j+1]);

         COST_UNT[i]    := Trim(aGrid.Cells[18, j+1]);

         OLD_HOSPI[i]   := '';
         OLD_FIS_YR[i]  := '';
         OLD_QUARTER[i] := '';
         OLD_BUY_YN[i]  := '';
         OLD_BOOK_NO[i] := '';
         ACCT_CD[i]     := Trim(aGrid.Cells[21, j+1]);
         ACCT_NM[i]     := Trim(aGrid.Cells[22, j+1]);
         SLIPFT_NO[i]   := Trim(aGrid.Cells[20, i+1]);

         Inc(i);
      end;

      // gca_p_30_c.pas (gca_p_36.pc)
      rv := gca_p_regGCTAXBLT(FLAG,
                              NEW_HOSPI,
                              NEW_FIS_YR,
                              NEW_QUARTER,
                              SEQ,
                              ISSUE_DTE,
                              REGDTE,
                              REG_USR,
                              VALID,
                              BOOK_NO,
                              SEQNO,
                              MTR_CLS_CD,
                              TAXBIL_CD,
                              NEW_BUY_YN,
                              VENDOR_CD,
                              SUP_MONY,
                              TAX,
                              TEXT,
                              COST_UNT,
                              MONY,
                              OLD_HOSPI,
                              OLD_FIS_YR,
                              OLD_QUARTER,
                              OLD_BUY_YN,
                              OLD_BOOK_NO,
                              ACCT_CD,
                              ACCT_NM,
                              SLIPFT_NO,
                              i);

      if rv > 0 then
      begin
         Result := True;
         MessageDlg('계산서의 저장이 완료되었습니다.', mtInformation, [mbOK], 0);
      end;

   finally
      VarClear(FLAG);
      VarClear(NEW_HOSPI);
      VarClear(NEW_FIS_YR);
      VarClear(NEW_QUARTER);
      VarClear(SEQ);
      VarClear(ISSUE_DTE);
      VarClear(REGDTE);
      VarClear(REG_USR);
      VarClear(VALID);
      VarClear(BOOK_NO);
      VarClear(SEQNO);
      VarClear(MTR_CLS_CD);
      VarClear(TAXBIL_CD);
      VarClear(NEW_BUY_YN);
      VarClear(VENDOR_CD);
      VarClear(SUP_MONY);
      VarClear(TAX);
      VarClear(TEXT);
      VarClear(COST_UNT);
      VarClear(MONY);
      VarClear(OLD_HOSPI);
      VarClear(OLD_FIS_YR);
      VarClear(OLD_QUARTER);
      VarClear(OLD_BUY_YN);
      VarClear(SLIPFT_NO);
   end;
end;

function TGC1255S.IsSavedBillInfo(aGrid: TAdvColumnGrid): Integer;
var
  i: Integer;
  bState: Boolean;
begin
   Result := -1;

   if aGrid.RowCount < 2 then exit;

   Result := 0;
   for i:=0 to aGrid.RowCount-2 do
   begin
      aGrid.GetCheckBoxState(0, i+1, bState);
      if bState then Inc(Result);
   end;
end;

procedure TGC1255S.bbt_RPCClick(Sender: TObject);
begin
   Screen.Cursor := crHourGlass;
   if InsertGCTAXBLT(AdvColumnGrid1) then
   begin
      InitGrid(AdvColumnGrid1);
      SetQry(CDSet1);
      DispGrid(CDSet1, AdvColumnGrid1);
   end;

   Screen.Cursor := crDefault;
end;

procedure TGC1255S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_from, dtp_to);
end;

procedure TGC1255S.AdvColumnGrid1GetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
var
  IsChecked: Boolean;
begin
   if ARow = 0 then exit;

   AdvColumnGrid1.GetCheckBoxState(0, ARow, IsChecked);
   if IsChecked then
      ABrush.Color := clInfoBk
   else
      ABrush.Color := clWhite;

   if Trim(AdvColumnGrid1.Cells[3, ARow]) = '0' then
      AFont.Color := $004080FF
   else
      AFont.Color := clBlack;

end;

procedure TGC1255S.AdvColumnGrid1SelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
   if Trim(AdvColumnGrid1.Cells[3, ARow]) = '0' then
      AdvColumnGrid1.SelectionTextColor := $001E67FF
   else
      AdvColumnGrid1.SelectionTextColor := clBlack;
end;

procedure TGC1255S.bbt_ToExcelClick(Sender: TObject);
begin
   try
     Screen.Cursor := crHourGlass;
     SetQry(CDSet1);
     CDSetToExcel(CDSet1);
     Screen.Cursor := crDefault;
   except
     Screen.Cursor := crDefault;
   end;

end;

procedure CDSetToExcel(ACDS : TADOQuery);
var
  Excel: OleVariant;
  Row, i : integer;
begin
   //엑셀을 실행
   try
      Excel := CreateOLEObject('Excel.Application');
      Excel.Visible := False; // Hide Excel
      Excel.Workbooks.Add;
   except
   end;

   if VarIsEmpty(Excel) then                         {현재 Excel이 실행되어 있지 않을경우 생성 }
   begin
      try
         Excel := CreateOLEObject('Excel.Application');
      except
         MessageDlg('Excel이 설치되어 있지 않습니다.', MtWarning, [mbok], 0);
         Exit;
      end;
   end;

   with ACDS do
   begin
      Row := 1;

      for i:=0 to FieldCount-1 do
      begin
         Excel.Cells[Row, i+1].Value := Fields[i].DisplayName;
         if Fields[i].DataType = ftBCD then
            Excel.Range[Excel.Cells.Item[1,i+1], Excel.Cells.Item[RecordCount+1,i+1]].NumberFormat := '#,##0';
      end;

      Excel.Range[Excel.Cells.Item[1,1], Excel.Cells.Item[1,FieldCount]].Interior.ColorIndex := 36;
      Excel.Range[Excel.Cells.Item[1,1], Excel.Cells.Item[1,FieldCount]].Font.Bold := True;

      First;
      while not Eof do begin
         inc(Row);
         for i := 0 to (FieldCount - 1) do
            Excel.Cells[Row, i + 1].Value := Fields[i].Value;
         Next;
      end;
      Excel.Range[Excel.Cells.Item[1,1], Excel.Cells.Item[RecordCount+1,FieldCount]].Select;
      Excel.Selection.Columns.AutoFit;
      Excel.Visible := true;
   end;

end;

end.
