unit GC3160T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   Grids,
   ComCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   Mask,
   DBCtrls,
   MaskUtils,
   DB,
   ADODB;

type
   TGC3160S = class(TForm)
      pn_input: TPanel;
      Panel4: TPanel;
      Label9: TLabel;
      dtp_from: TDateTimePicker;
      dtp_to: TDateTimePicker;
      Panel3: TPanel;
      bbt_close: TBitBtn;
      Label1: TLabel;
      Label8: TLabel;
      combx_kbn: TComboBox;
      bbt_select: TBitBtn;
      Label17: TLabel;
      ed_Kind: TEdit;
      dblcombx_funds_knd: TDBLookupComboBox;
      Label2: TLabel;
      ed_Save: TEdit;
      dblcombx_save: TDBLookupComboBox;
      Label35: TLabel;
      ed_Bank: TEdit;
      dblcombx_Bank: TDBLookupComboBox;
      CDSet1: TADOQuery;
      Panel5: TPanel;
      Panel1: TPanel;
      Label3: TLabel;
      pn_pretot: TPanel;
      Panel2: TPanel;
      Label5: TLabel;
      pn_dsum: TPanel;
      pn_csum: TPanel;
      pn_tot_amt: TPanel;
      sgd_data: TStringGrid;
      bbtnDateSelector: TBitBtn;
      procedure FormShow(Sender: TObject);
      procedure bbt_selectClick(Sender: TObject);
      procedure sgd_dataDrawCell(Sender: TObject; Col, Row: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure bbt_closeClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure ed_kindChange(Sender: TObject);
      procedure combx_kbnChange(Sender: TObject);
      procedure dtp_fromChange(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dblcombx_funds_kndClick(Sender: TObject);
      procedure ed_SaveChange(Sender: TObject);
      procedure dblcombx_saveClick(Sender: TObject);
      procedure ed_BankChange(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3160S: TGC3160S;

implementation

uses mUtils,
   GCCommon,
   GCCmnDMT;

{$R *.DFM}

procedure TGC3160S.FormCreate(Sender: TObject);
begin
   with GCCmnDMS do
   begin
      CDSet01.Close;
      CDSet01.Open;
      CDSet08.Close;
      CDSet08.Open;
      CDSet09.Close;
      CDSet09.Open;
   end;
end;

procedure TGC3160S.FormShow(Sender: TObject);
begin
   dtp_from.Date := StrToDate(Copy(gSysDate_1, 1, 8) + '01');
   dtp_to.Date := StrToDate(gSysDate_1);
   //일자별로 Setting
   combx_kbn.ItemIndex := 0;
   sgd_data.Cells[1, 0] := '결의일자';
   sgd_data.Cells[2, 0] := '';
   sgd_data.Cells[3, 0] := '수입금액';
   sgd_data.Cells[4, 0] := '지출금액';
   sgd_data.Cells[5, 0] := '잔액';
end;

procedure TGC3160S.bbt_selectClick(Sender: TObject);
var
   iLp: Integer;
begin
   try
      Screen.Cursor := crHourGlass;

      ClearStringGrid(sgd_data, 2);

      with CDSet1 do
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT '''' FIS_DTE,                                                                        '
            + '        '''' GUBUN,                                                                          '
            + '        0    DSUM,                                                                           '
            + '        0    CSUM,                                                                           '
            + '        ISNULL(SUM(TOT_DSUM - TOT_CSUM), 0)  TOT_SUM                                         '
            + '   FROM GCMSVDYT                                                                             '
            + '  WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE) IN                                '
            + '( SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)                               '
            + '    FROM GCMSVDYT                                                                            '
            + '   WHERE FIS_DTE < ''' + FormatDateTime('YYYYMMDD', dtp_from.date) + '''                         '
            + '     AND FUNDS_KND_CD LIKE rtrim(''' + ed_kind.Text + ''') + ''%''                               '
            + '     AND SVG_CD       LIKE rtrim(''' + ed_save.Text + ''') + ''%''                               '
            + '     AND BNK_CD       LIKE rtrim(''' + ed_bank.Text + ''') + ''%''                               '
            + '   GROUP BY FUNDS_KND_CD, SVG_CD, BNK_CD, SEQNO )                                            '
            + '   UNION ALL                                                                                 '
            + '  SELECT A.FIS_DTE  FIS_DTE,                                                                 '
            + '         (CASE ' + IntToStr(combx_kbn.ItemIndex) + ' WHEN 1 THEN C.CODNAME WHEN 2 THEN B.CODNAME ELSE '''' END) GUBUN, '
            + '         SUM(A.CASH_DSUM + A.TRANS_DSUM) DSUM,                                               '
            + '         SUM(A.CASH_CSUM + A.TRANS_CSUM) CSUM,                                               '
            + '         SUM(A.CASH_DSUM + A.TRANS_DSUM) - SUM(A.CASH_CSUM + A.TRANS_CSUM) TOT_SUM           '
            + '    FROM GCMSVDYT  A, CCCODEST B, CCCODEST C                                                 '
            + '   WHERE A.FUNDS_KND_CD LIKE rtrim(''' + ed_kind.Text + ''') + ''%''                             '
            + '     AND A.SVG_CD       LIKE rtrim(''' + ed_save.Text + ''') + ''%''                             '
            + '     AND A.BNK_CD       LIKE rtrim(''' + ed_bank.Text + ''') + ''%''                             '
            + '     AND A.FIS_DTE   BETWEEN ''' + FormatDateTime('YYYYMMDD', dtp_from.date) + ''' AND ''' + FormatDateTime('YYYYMMDD', dtp_to.date) + ''' '
            + '     AND C.CCD = A.SVG_CD                                                                    '
            + '     AND C.CODEGUBN = ''108''                                                                '
            + '     AND B.CCD  = A.BNK_CD                                                                   '
            + '     AND B.CODEGUBN = ''107''                                                                '
            + ' GROUP BY A.FIS_DTE, (CASE ' + IntToStr(combx_kbn.ItemIndex) + ' WHEN 1 THEN C.CODNAME WHEN 2 THEN B.CODNAME ELSE '''' END) ';

         Open;
         if RecordCount = 0 then
         begin
            MessageDlg('자료가 존재하지 않습니다', mtWarning, [mbOK], 0);
            Exit;
         end;

         First;

         (*전월이월 = 기간의 첫째날 누계 - 첫째날 당일수입 + 첫째날 당일 지출*)
         pn_pretot.Caption := FormatFloat('#,##0', FieldByName('TOT_SUM').AsFloat); //전월(일)이월
         pn_dsum.Caption := '0';
         pn_csum.Caption := '0';
         pn_tot_amt.Caption := pn_pretot.Caption;

         if RecordCount <= 1 then
         begin
            sgd_data.RowCount := 2;
            exit;
         end
         else
            sgd_data.RowCount := RecordCount;

         Next;
         iLp := 1;
         while not eof do
         begin
            if Trim(FieldByName('FIS_DTE').AsString) = '' then
            begin
               Continue;
               Next;
            end;

            //순수당월발생내역만 그리드에 출력함.
            sgd_data.Cells[1, iLp] := FormatMaskText('####-##-##;0;', FieldByName('FIS_DTE').AsString);
            sgd_data.Cells[2, iLp] := FieldByName('GUBUN').AsString;
            sgd_data.Cells[3, iLp] := FormatFloat('#,##0', FieldByName('DSUM').AsFloat);
            sgd_data.Cells[4, iLp] := FormatFloat('#,##0', FieldByName('CSUM').AsFloat);

            if iLp <> 1 then
               sgd_data.Cells[5, iLp] := FormatFloat('#,##0', To_Number(sgd_data.Cells[5, iLp - 1]) + FieldByName('TOT_SUM').AsFloat)
            else
               if iLp = 1 then
               sgd_data.Cells[5, iLp] := FormatFloat('#,##0', To_Number(pn_pretot.Caption) + FieldByName('TOT_SUM').AsFloat);

            pn_dsum.Caption := FormatFloat('#,##0', To_Number(pn_dsum.Caption) + FieldByName('DSUM').AsFloat);
            pn_csum.Caption := FormatFloat('#,##0', To_Number(pn_csum.Caption) + FieldByName('CSUM').AsFloat);

            Inc(iLp);
            Next;
         end;

         pn_tot_amt.Caption := FormatFloat('#,##0', To_Number(sgd_data.Cells[5, RecordCount - 1]));
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC3160S.sgd_dataDrawCell(Sender: TObject; Col, Row: Integer;
   Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   (* 컬럼들의 left, center, right 정렬하기 *)
   with sgd_data.Canvas do
   begin
      FillRect(Rect);
      TW := TextWidth(sgd_data.Cells[Col, Row]);

      if Row = 0 then                             //title행은 중앙 정렬
         TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_data.Cells[Col, Row])
      else
      begin
         if Col in [3, 4, 5] then                 //차변/대변/누계는 오른쪽 정렬
            TextOut(Rect.Right - TW - 2, Rect.Top + 2, sgd_data.Cells[Col, Row])
         else
            if Col = 1 then                       //날짜 는 중앙정렬
            TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_data.Cells[Col, Row])
         else
            TextOut(Rect.Left + 2, Rect.Top + 2, sgd_data.Cells[Col, Row])
      end;
   end;
end;

procedure TGC3160S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGC3160S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC3160S := nil;
end;

procedure TGC3160S.ed_kindChange(Sender: TObject);
begin
   dblCombx_funds_knd.KeyValue := ed_Kind.Text;
   ClearStringGrid(sgd_data, 2);
   pn_dsum.Caption := '';
   pn_csum.Caption := '';
   pn_tot_amt.Caption := ''
end;

procedure TGC3160S.combx_kbnChange(Sender: TObject);
begin
   if combx_kbn.ItemIndex = 1 then
      sgd_data.Cells[2, 0] := '예금종목'
   else
      if combx_kbn.ItemIndex = 2 then
      sgd_data.Cells[2, 0] := '예치기관'
   else
      sgd_data.Cells[2, 0] := '';

   ClearStringGrid(sgd_data, 2);
   pn_pretot.Caption := '';
   pn_dsum.Caption := '';
   pn_csum.Caption := '';
   pn_tot_amt.Caption := ''
end;

procedure TGC3160S.dtp_fromChange(Sender: TObject);
begin
   ClearStringGrid(sgd_data, 2);
   pn_pretot.Caption := '';
   pn_dsum.Caption := '';
   pn_csum.Caption := '';
   pn_tot_amt.Caption := ''
end;

procedure TGC3160S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC3160S.dblcombx_funds_kndClick(Sender: TObject);
begin
   ed_kind.text := dblCombx_funds_knd.KeyValue;
end;

procedure TGC3160S.ed_SaveChange(Sender: TObject);
begin
   dblCombx_Save.KeyValue := ed_Save.Text;
   ClearStringGrid(sgd_data, 2);
   pn_pretot.Caption := '';
   pn_dsum.Caption := '';
   pn_csum.Caption := '';
   pn_tot_amt.Caption := ''
end;

procedure TGC3160S.dblcombx_saveClick(Sender: TObject);
begin
   ed_Save.Text := dblCombx_Save.KeyValue;
end;

procedure TGC3160S.ed_BankChange(Sender: TObject);
begin
   dblCombx_Bank.KeyValue := ed_Bank.Text;
   ClearStringGrid(sgd_data, 2);
   pn_pretot.Caption := '';
   pn_dsum.Caption := '';
   pn_csum.Caption := '';
   pn_tot_amt.Caption := ''
end;

procedure TGC3160S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_from, dtp_to);
end;

end.
