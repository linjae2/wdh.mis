unit GC3210T;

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
   StdCtrls,
   Buttons,
   ComCtrls,
   ExtCtrls,
   Db,
   DBGrids,
   DBClient,
   ADODB;

type
   TGC3210S = class(TForm)
      Panel1: TPanel;
      bbt_select: TBitBtn;
      Panel3: TPanel;
      bbt_close: TBitBtn;
      DS1: TDataSource;
      bbt_print: TBitBtn;
      CDSet1: TADOQuery;
      CDSet1SVG_NM: TStringField;
      CDSet1BNK_NM: TStringField;
      CDSet1FUND1: TBCDField;
      CDSet1FUND2: TBCDField;
      CDSet1FUND3: TBCDField;
      CDSet1FUND4: TBCDField;
      CDSet1FUND_TOT: TBCDField;
      Label1: TLabel;
      DTP1: TDateTimePicker;
      CDSet1FUND6: TBCDField;
      cbx_zero: TCheckBox;
      Panel2: TPanel;
      DBGrid1: TDBGrid;
      pn_funds_tot: TPanel;
      Label2: TLabel;
      pn_fund_tot: TPanel;
      pn_fund4: TPanel;
      pn_fund2: TPanel;
      pn_fund3: TPanel;
      pn_fund1: TPanel;
      pn_Fund6: TPanel;
      procedure bbt_selectClick(Sender: TObject);
      procedure bbt_closeClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_printClick(Sender: TObject);
      procedure DTP1Change(Sender: TObject);
      procedure DBGrid1TitleClick(Column: TColumn);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3210S: TGC3210S;

implementation

uses GCCMNDMT,
   mUtils,
   GCCommon,
   GC3210B;

{$R *.DFM}

procedure TGC3210S.bbt_selectClick(Sender: TObject);
var
   wFund1, wFund2, wFund3, wFund4, wFund6, wFundTot: Double;
begin
   try
      Screen.Cursor := crHourGlass;

      wFund1 := 0;
      wFund2 := 0;
      wFund3 := 0;
      wFund4 := 0;
      wFund6 := 0;
      wFundTot := 0;
      pn_fund1.Caption := FormatFloat('#,##0', wFund1);
      pn_fund2.Caption := FormatFloat('#,##0', wFund2);
      pn_fund3.Caption := FormatFloat('#,##0', wFund3);
      pn_fund4.Caption := FormatFloat('#,##0', wFund4);
      pn_fund6.Caption := FormatFloat('#,##0', wFund6);
      pn_fund_tot.Caption := FormatFloat('#,##0', wFundTot);

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT B.CODNAME          SVG_NM,                                                         '
            + '        E.CODNAME          BNK_NM,                                                         '
            + '        (CASE A.FUNDS_KND_CD WHEN ''1'' THEN SUM(ISNULL(A.TOTAMT,0)) ELSE 0 END)  FUND1,   '
            + '        (CASE A.FUNDS_KND_CD WHEN ''2'' THEN SUM(ISNULL(A.TOTAMT,0)) ELSE 0 END)  FUND2,   '
            + '        (CASE A.FUNDS_KND_CD WHEN ''3'' THEN SUM(ISNULL(A.TOTAMT,0)) ELSE 0 END)  FUND3,   '
            + '        (CASE A.FUNDS_KND_CD WHEN ''4'' THEN SUM(ISNULL(A.TOTAMT,0)) ELSE 0 END)  FUND4,   '
            + '        (CASE A.FUNDS_KND_CD WHEN ''6'' THEN SUM(ISNULL(A.TOTAMT,0)) ELSE 0 END)  FUND6,   '
            + '        SUM(A.TOTAMT)      FUND_TOT                                                        '
            + '   FROM CCCODEST B, CCCODEST E,                                                            '
            + '       (                                                                                   '
            + '         SELECT FUNDS_KND_CD,                                                              '
            + '                SVG_CD,BNK_CD,                                                             '
            + '                SEQNO,                                                                     '
            + '                ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0) TOTAMT                             '
            + '           FROM GCMSVDYT                                                                   '
            + '          WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE)                         '
            + '             IN (SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)              '
            + '                   FROM GCMSVDYT                                                           '
            + '                  WHERE FIS_DTE <= ''' + FormatDateTime('YYYYMMDD', DTP1.Date) + '''           '
            + '                  GROUP BY FUNDS_KND_CD,SVG_CD,BNK_CD, SEQNO)                              '
            + '        ) A                                                                                '
            + '  WHERE A.SVG_CD     = B.CCD                                                               '
            + '    AND A.BNK_CD     = E.CCD                                                               '
            + '    AND B.CODEGUBN   = ''108''                                                             '
            + '    AND E.CODEGUBN   = ''107''                                                             '
            + '  GROUP BY A.SVG_CD, B.CODNAME, A.BNK_CD, E.CODNAME, A.FUNDS_KND_CD                        ';

         Open;
         if eof then
         begin
            MessageDlg('자료가 존재하지 않습니다.', mtWarning, [mbOK], 0);
            EnableControls;
            bbt_print.Enabled := False;
            Exit;
         end;

         if cbx_zero.Checked then
         begin
            Filtered := False;
            Filter := 'FUND_TOT <> 0';
            Filtered := True;
         end;

         First;
         while not eof do
         begin
            wFund1 := wFund1 + FieldByName('FUND1').AsFloat;
            wFund2 := wFund2 + FieldByName('FUND2').AsFloat;
            wFund3 := wFund3 + FieldByName('FUND3').AsFloat;
            wFund4 := wFund4 + FieldByName('FUND4').AsFloat;
            // 재정투융자 추가 (2004-07-20)
            wFund6 := wFund4 + FieldByName('FUND6').AsFloat;
            wFundTot := wFundTot + FieldByName('FUND_TOT').AsFloat;

            Next;
         end;

         EnableControls;
      end;

      pn_fund1.Caption := FormatFloat('#,##0', wFund1);
      pn_fund2.Caption := FormatFloat('#,##0', wFund2);
      pn_fund3.Caption := FormatFloat('#,##0', wFund3);
      pn_fund4.Caption := FormatFloat('#,##0', wFund4);
      pn_fund6.Caption := FormatFloat('#,##0', wFund6);
      pn_fund_tot.Caption := FormatFloat('#,##0', wFundTot);

      bbt_print.Enabled := True;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC3210S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGC3210S.FormShow(Sender: TObject);
begin
   CDSet1.Close;
   DTP1.Date := StrToDate(gSysDate_1);            //서버의 현재일자를 Default로함
end;

procedure TGC3210S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GC3210S := nil;
end;

procedure TGC3210S.bbt_printClick(Sender: TObject);
begin
   try
      GC3210R := TGC3210R.Create(Application);
      with GC3210R do
      begin
         qrme_term.Lines.Clear;
         qrme_term.Lines.Text := '기준년월일 : ' + DateToStr(DTP1.Date);

         with CDSet1 do
         begin
            DisableControls;
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT B.CODNAME          SVG_NM,                                                         '
               + '        E.CODNAME          BNK_NM,                                                         '
               + '        (CASE A.FUNDS_KND_CD WHEN ''1'' THEN SUM(ISNULL(A.TOTAMT,0)) ELSE 0 END)  FUND1,   '
               + '        (CASE A.FUNDS_KND_CD WHEN ''2'' THEN SUM(ISNULL(A.TOTAMT,0)) ELSE 0 END)  FUND2,   '
               + '        (CASE A.FUNDS_KND_CD WHEN ''3'' THEN SUM(ISNULL(A.TOTAMT,0)) ELSE 0 END)  FUND3,   '
               + '        (CASE A.FUNDS_KND_CD WHEN ''4'' THEN SUM(ISNULL(A.TOTAMT,0)) ELSE 0 END)  FUND4,   '
               + '        (CASE A.FUNDS_KND_CD WHEN ''6'' THEN SUM(ISNULL(A.TOTAMT,0)) ELSE 0 END)  FUND6,   '
               + '        SUM(A.TOTAMT)      FUND_TOT                                                        '
               + '   FROM CCCODEST B, CCCODEST E,                                                            '
               + '       (                                                                                   '
               + '         SELECT FUNDS_KND_CD,                                                              '
               + '                SVG_CD,BNK_CD,                                                             '
               + '                SEQNO,                                                                     '
               + '                ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0) TOTAMT                             '
               + '           FROM GCMSVDYT                                                                   '
               + '          WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE)                         '
               + '             IN (SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)              '
               + '                   FROM GCMSVDYT                                                           '
               + '                  WHERE FIS_DTE <= ''' + FormatDateTime('YYYYMMDD', DTP1.Date) + '''           '
               + '                  GROUP BY FUNDS_KND_CD,SVG_CD,BNK_CD, SEQNO)                              '
               + '        ) A                                                                                '
               + '  WHERE A.SVG_CD     = B.CCD                                                               '
               + '    AND A.BNK_CD     = E.CCD                                                               '
               + '    AND B.CODEGUBN   = ''108''                                                             '
               + '    AND E.CODEGUBN   = ''107''                                                             '
               + '  GROUP BY A.SVG_CD, B.CODNAME, A.BNK_CD, E.CODNAME, A.FUNDS_KND_CD                        ';

            Open;

            if cbx_zero.Checked then
            begin
               Filtered := False;
               Filter := 'FUND_TOT <> 0';
               Filtered := True;
            end;

            if Eof then
               MessageDlg('자료가 존재하지 않습니다.', mtWarning, [mbOK], 0)
            else
               QuickRep1.PreviewModal;
         end;
      end;

   finally
      GC3210R.QuickRep1.Free;
      GC3210R.Free;
      GC3210R := nil;
      Application.ProcessMessages;
   end;
end;

procedure TGC3210S.DTP1Change(Sender: TObject);
begin
   CDset1.Close;
   bbt_print.Enabled := False;
   pn_fund1.Caption := FormatFloat('#,##0', 0);
   pn_fund2.Caption := FormatFloat('#,##0', 0);
   pn_fund3.Caption := FormatFloat('#,##0', 0);
   pn_fund4.Caption := FormatFloat('#,##0', 0);
   pn_fund6.Caption := FormatFloat('#,##0', 0);
   pn_fund_tot.Caption := FormatFloat('#,##0', 0);
end;

procedure TGC3210S.DBGrid1TitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

end.
