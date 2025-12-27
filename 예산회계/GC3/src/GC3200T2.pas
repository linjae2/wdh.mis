unit GC3200T2;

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
   Menus,
   Db,
   DBGrids,
   Variants,
   ADODB;

type
   TGC3200S2 = class(TForm)
      Panel3: TPanel;
      bbt_exit: TBitBtn;
      Label1: TLabel;
      dtp_from_dte: TDateTimePicker;
      bbt_select: TBitBtn;
      DS1: TDataSource;
      DBGrid1: TDBGrid;
      BitBtnReg: TBitBtn;
      BitBtnNew: TBitBtn;
      BitBtnDel: TBitBtn;
      BitBtnSav: TBitBtn;
      DBGrid2: TDBGrid;
      Panel1: TPanel;
      Label3: TLabel;
      dtp_from_dte1: TDateTimePicker;
      DS2: TDataSource;
      Panel2: TPanel;
      Panel4: TPanel;
      Panel5: TPanel;
      Panel6: TPanel;
      Panel7: TPanel;
      Panel8: TPanel;
      Panel9: TPanel;
      Panel10: TPanel;
      Panel11: TPanel;
      Panel12: TPanel;
      Panel13: TPanel;
      Panel14: TPanel;
      CDSet1: TADOQuery;
      CDSet1CCD: TStringField;
      CDSet1FUNDS_KND_NM: TStringField;
      CDSet1PRE_TOTSUM: TBCDField;
      CDSet1CASH_DSUM: TBCDField;
      CDSet1CASH_CSUM: TBCDField;
      CDSet1TRANS_DSUM: TBCDField;
      CDSet1TRANS_CSUM: TBCDField;
      CDSet1CURR_TOTSUM: TBCDField;
      CDSet1FLAG: TStringField;
      CDSet3: TADOQuery;
      CDSet3PRE_TOT_SUM: TBCDField;
      CDSet5: TADOQuery;
      CDSet5IMPORT_AMT: TBCDField;
      CDSet5EXPEND_AMT: TBCDField;
      CDSet5IM_TOT_AMT: TBCDField;
      CDSet5EX_TOT_AMT: TBCDField;
      CDSet4: TADOQuery;
      CDSet4FUNDS_CD: TStringField;
      CDSet4IM_TOT_AMT: TBCDField;
      CDSet4EX_TOT_AMT: TBCDField;
      CDSet2: TADOQuery;
      CDSet2FUNDS_CD: TStringField;
      CDSet2FIS_DTE: TStringField;
      CDSet2FUNDS_KND_NM: TStringField;
      CDSet2IMPORT_AMT: TBCDField;
      CDSet2EXPEND_AMT: TBCDField;
      CDSet2IM_TOT_AMT: TBCDField;
      CDSet2EX_TOT_AMT: TBCDField;
      CDSet2FLAG: TStringField;
      CDSet2FUNDS_NM: TStringField;
      procedure FormShow(Sender: TObject);
      procedure bbt_exitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure dtp_from_dteChange(Sender: TObject);
      procedure bbt_selectClick(Sender: TObject);
      procedure BitBtnRegClick(Sender: TObject);
      procedure BitBtnNewClick(Sender: TObject);
      procedure BitBtnSavClick(Sender: TObject);
      procedure BitBtnDelClick(Sender: TObject);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure DBGrid2KeyPress(Sender: TObject; var Key: Char);
      procedure CDSet2BeforePost(DataSet: TDataSet);
      procedure CDSet2NewRecord(DataSet: TDataSet);
      procedure FormCreate(Sender: TObject);
      procedure CDSet2AfterEdit(DataSet: TDataSet);
   private
      procedure GetSlipSum(Sender: TObject);
      procedure preview_Sum(Sender: TObject);
      procedure preview_Sum1(Sender: TObject);
   public
      { Public declarations }
   end;

var
   GC3200S2: TGC3200S2;

implementation

uses GCCMNDMT,
   mUtils,
   GCCommon,
   GC3200T;

{$R *.DFM}

procedure TGC3200S2.FormShow(Sender: TObject);
begin
   dtp_from_dte.Date := StrToDate(gSysDate_1);
   dtp_from_dte1.Date := StrToDate(gSysDate_1);
   dtp_from_dte.Setfocus;
end;

procedure TGC3200S2.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC3200S2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC3200S2 := nil;
end;

procedure TGC3200S2.dtp_from_dteChange(Sender: TObject);
begin
   if Sender = dtp_from_dte then
      dtp_from_dte1.Date := dtp_from_dte.Date;
   if Sender = dtp_from_dte1 then
      dtp_from_dte.Date := dtp_from_dte1.Date;
end;

procedure TGC3200S2.bbt_selectClick(Sender: TObject);
var
   PRE_SUM, CASHD_SUM, CASHC_SUM, CURR_SUM: string;
   dPRE_SUM, dCASHD_SUM, dCASHC_SUM, dCURR_SUM: Double;
   wFIS_SDTE, wFIS_EDTE: string;
begin
   Panel4.Caption := '0';
   Panel5.Caption := '0';
   Panel6.Caption := '0';
   Panel7.Caption := '0';
   Panel11.Caption := '0';
   Panel12.Caption := '0';
   Panel13.Caption := '0';
   Panel14.Caption := '0';
   wFIS_SDTE := DateToStr2(dtp_from_dte.Date);

   try
      ShowWait(001);
      Application.ProcessMessages;

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT A.FUNDS_CD                       CCD,							                                               	'
            + '        B.CODNAME                        FUNDS_KND_NM,                                                     '
            + '        MAX(ISNULL(D.PRE_TOT_SUM ,0))    PRE_TOTSUM,                                                       '
            + '        MAX(ISNULL(E.IMPORT_AMT  ,0))    CASH_DSUM,                                                        '
            + '        MAX(ISNULL(E.EXPEND_AMT  ,0))    CASH_CSUM,                                                        '
            + '        MAX(ISNULL(E.IM_TOT_AMT  ,0))    TRANS_DSUM,                                                       '
            + '        MAX(ISNULL(E.EX_TOT_AMT  ,0))    TRANS_CSUM,                                                       '
            + '        MAX((ISNULL(D.PRE_TOT_SUM,0)) + (ISNULL(E.IMPORT_AMT,0)) - (ISNULL(E.EXPEND_AMT,0))) CURR_TOTSUM,  '
            + '        '' ''                            FLAG                                                              '
            + '   FROM GCMNDAYS  A , CCCODEST B,                                                                          '
            // 전일잔고를 구하는 INLINE VIEW
         + '        (                                                                                                  '
            + '           SELECT FUNDS_CD,                                                                                '
            + '                  ISNULL(IM_TOT_AMT,0) - ISNULL(EX_TOT_AMT,0) PRE_TOT_SUM                                  '
            + '             FROM GCMNDAYS                                                                                 '
            + '            WHERE (FUNDS_CD + FIS_DTE)                                                                     '
            + '               IN (SELECT FUNDS_CD + MAX(FIS_DTE)                                                          '
            + '                     FROM GCMNDAYS                                                                         '
            + '                    WHERE FIS_DTE < ''' + wFIS_SDTE + '''                                                  '
            + '                    GROUP BY FUNDS_CD                                                                      '
            + '                  )                                                                                        '
            + '        ) D,                                                                                               '
            // 당일발생내역을 구하는 INLINE VIEW
         + '        (                                                                                                  '
            + '           SELECT FUNDS_CD,                                                                                '
            + '                 IMPORT_AMT,                                                                               '
            + '                 EXPEND_AMT,                                                                               '
            + '                 IM_TOT_AMT,                                                                               '
            + '                 EX_TOT_AMT,                                                                               '
            + '                 ISNULL(IM_TOT_AMT,0) - ISNULL(EX_TOT_AMT,0) TOT_SUM                                       '
            + '            FROM GCMNDAYS                                                                                  '
            + '           WHERE FIS_DTE = ''' + wFIS_SDTE + '''                                                           '
            + '        )  E                                                                                               '
            + '  WHERE B.CCD      = A.FUNDS_CD                                                                            '
            + '    AND B.CODEGUBN = ''106''                                                                               '
            + '    AND E.FUNDS_CD =* A.FUNDS_CD                                                                           '
            + '    AND D.FUNDS_CD =* A.FUNDS_CD                                                                           '
            + '  GROUP BY A.FUNDS_CD, B.CODNAME                                                                           ';
         Open;
         EnableControls;
      end;

      with CDSet3 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT SUM(ISNULL(A.IM_TOT_AMT,0) - ISNULL(A.EX_TOT_AMT,0))   PRE_TOT_SUM '
            + '   FROM GCMNDAYS A, CCCODEST B                                             '
            + '  WHERE (A.FUNDS_CD + A.FIS_DTE)                                           '
            + '     IN (SELECT FUNDS_CD + MAX(FIS_DTE)                                    '
            + '           FROM GCMNDAYS                                                   '
            + '          WHERE FIS_DTE < ''' + wFIS_SDTE + '''                            '
            + '           GROUP BY FUNDS_CD                                               '
            + '        )                                                                  '
            + '    AND B.CCD      = A.FUNDS_CD                                            '
            + '    AND B.CODEGUBN = ''106''                                               ';
         Open;
         EnableControls;
      end;

      with CDSet5 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT ISNULL(SUM(IMPORT_AMT),0) IMPORT_AMT,   '
            + '        ISNULL(SUM(EXPEND_AMT),0) EXPEND_AMT,   '
            + '        ISNULL(SUM(IM_TOT_AMT),0) IM_TOT_AMT,   '
            + '        ISNULL(SUM(EX_TOT_AMT),0) EX_TOT_AMT    '
            + '   FROM GCMNDAYS                                '
            + '  WHERE FIS_DTE = ''' + wFIS_SDTE + '''         '
            + '  GROUP BY FIS_DTE                              ';
         Open;
         EnableControls;
      end;

   finally
      HideWait;
   end;

   dPRE_SUM := 0;
   dCASHD_SUM := 0;
   dCASHC_SUM := 0;
   PRE_SUM := CDSet3.FieldByName('PRE_TOT_SUM').AsString;
   CASHD_SUM := CDSet5.FieldByName('IMPORT_AMT').AsString;
   CASHC_SUM := CDSet5.FieldByName('EXPEND_AMT').AsString;

   if (PRE_SUM = '') or (PRE_SUM = null) then
      PRE_SUM := '0';
   if (CASHD_SUM = '') or (CASHD_SUM = null) then
      CASHD_SUM := '0';
   if (CASHC_SUM = '') or (CASHC_SUM = null) then
      CASHC_SUM := '0';

   dPRE_SUM := StrTofloat(PRE_SUM);
   dCASHD_SUM := StrTofloat(CASHD_SUM);
   dCASHC_SUM := StrTofloat(CASHC_SUM);
   Panel4.Caption := FormatFloat('\#,##0', dPRE_SUM);
   Panel5.Caption := FormatFloat('\#,##0', dCASHD_SUM);
   Panel6.Caption := FormatFloat('\#,##0', dCASHC_SUM);
   Panel7.Caption := FormatFloat('\#,##0', (dPRE_SUM + dCASHD_SUM) - dCASHC_SUM);
end;

// 신규등록

procedure TGC3200S2.BitBtnRegClick(Sender: TObject);
begin
   // 신규등록위해 빈쿼리 오픈한다.
   with CDSet2 do
   begin
      DisableControls;
      Close;
      LockType := ltBatchOptimistic;
      Sql.CLear;
      SQL.Text := ' SELECT A.FUNDS_CD                    FUNDS_CD,       '
         + '        A.FIS_DTE                     FIS_DTE,        '
         + '        B.CODNAME                     FUNDS_KND_NM,   '
         + '        ISNULL(A.IMPORT_AMT ,0)       IMPORT_AMT,     '
         + '        ISNULL(A.EXPEND_AMT ,0)       EXPEND_AMT,     '
         + '        ISNULL(A.IM_TOT_AMT ,0)       IM_TOT_AMT,     '
         + '        ISNULL(A.EX_TOT_AMT ,0)       EX_TOT_AMT,     '
         + '        '' ''                         FLAG            '
         + '   FROM GCMNDAYS A, CCCODEST B                        '
         + '  WHERE B.CCD      = A.FUNDS_CD                       '
         + '    AND B.CODEGUBN = ''106''                          '
         + '    AND A.FIS_DTE  = ''99999''                        '
         + '  ORDER BY A.FUNDS_CD                                 ';
      Open;
      EnableControls;
   end;

   CDSet2.Append;
   DBGrid2.SelectedIndex := 0;
   DBGrid2.SetFocus;
end;

procedure TGC3200S2.BitBtnNewClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (not CDSet2.Active) then
      exit;

   CDSet2.Append;
   DBGrid2.SelectedIndex := 0;
   DBGrid2.SetFocus;
end;

procedure TGC3200S2.BitBtnSavClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc: Integer;
begin
   if (not CDSet2.Active) then
      exit;

   if CDSet2.State in [dsEdit, dsInsert] then
      CDSet2.Post;

   try
      with CDSet2 do
      begin
         DisableControls;
         First;

         wQuery := TADOQuery.Create(Application);
         wQuery.Connection := GCCmnDMS.ADOConnection1;
         wRc := begin_work(wQuery);

         while not EOF do
         begin
            wQuery.SQL.Clear;

            if FieldByName('FLAG').AsString = 'I' then
            begin
               wQuery.SQL.Text := ' insert into GCMNDAYS  	'
                  + ' (    FUNDS_CD          '
                  + '    , FIS_DTE           '
                  + '    , IMPORT_AMT        '
                  + '    , EXPEND_AMT        '
                  + '    , IM_TOT_AMT        '
                  + '    , EX_TOT_AMT   )    '
                  + ' Values                 '
                  + '  (   rtrim(''' + FieldByName('FUNDS_CD').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('FIS_DTE').AsString + ''') '
                  + '    , ' + FieldByName('IMPORT_AMT').AsString
                  + '    , ' + FieldByName('EXPEND_AMT').AsString
                  + '    , ' + FieldByName('IM_TOT_AMT').AsString
                  + '    , ' + FieldByName('EX_TOT_AMT').AsString
                  + ' ) ';
               wQuery.ExecSQL;
            end
            else
               if FieldByName('FLAG').AsString = 'U' then
            begin
               wQuery.SQL.Text := ' update GCMNDAYS  '
                  + '    set IMPORT_AMT = ' + FieldByName('IMPORT_AMT').AsString
                  + '      , EXPEND_AMT = ' + FieldByName('EXPEND_AMT').AsString
                  + '      , IM_TOT_AMT = ' + FieldByName('IM_TOT_AMT').AsString
                  + '      , EX_TOT_AMT = ' + FieldByName('EX_TOT_AMT').AsString
                  + '  where FUNDS_CD	 = rtrim(''' + FieldByName('FUNDS_CD').AsString + ''') '
                  + '    and FIS_DTE	   = rtrim(''' + FieldByName('FIS_DTE').AsString + ''') ';
               wQuery.ExecSQL;
            end;

            Next;
         end;
      end;
   except
      on E: Exception do
      begin
         wRc := rollback_work(wQuery);
         wQuery.Destroy;
         CDSet1.EnableControls;
         MessageDlgTimer('저장 중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
         Exit;
      end;
   end;
   CDSet2.EnableControls;

   wRc := commit_work(wQuery);
   wQuery.Destroy;
   MessageDlg('저장이 완료되었습니다.', mtInformation, [mbOK], 0);
   bbt_selectClick(Sender);
   GetSlipSum(Sender);
end;

procedure TGC3200S2.GetSlipSum(Sender: TObject);
var
   f_IMPORT, fD_IMPORT,
      f_EXPEND, fD_EXPEND,
      f_IM_TOT, fD_IM_TOT,
      f_EX_TOT, fD_EX_TOT: Double;
begin
   //전표값을 표현하는 로직. 총계에서 빼주고 다시 값을 세팅한다.
   if (CDSet2.State = dsEdit) or (CDSet2.State = dsInsert) then
   begin
      f_IMPORT := f_IMPORT + CDSet2.FieldByName('IMPORT_AMT').AsFloat - fD_IMPORT;
      f_EXPEND := f_EXPEND + CDSet2.FieldByName('EXPEND_AMT').AsFloat - fD_EXPEND;
      f_IM_TOT := f_IM_TOT + CDSet2.FieldByName('IM_TOT_AMT').AsFloat - fD_IM_TOT;
      f_EX_TOT := f_EX_TOT + CDSet2.FieldByName('EX_TOT_AMT').AsFloat - fD_EX_TOT;
   end;

   Panel11.Caption := FloatToStrF(f_IMPORT, ffCurrency, 15, 0);
   Panel12.Caption := FloatToStrF(f_EXPEND, ffCurrency, 15, 0);
   Panel13.Caption := FloatToStrF(f_IM_TOT, ffCurrency, 15, 0);
   Panel14.Caption := FloatToStrF(f_EX_TOT, ffCurrency, 15, 0);

   fD_IMPORT := CDSet2.FieldByName('IMPORT_AMT').AsFloat;
   fD_EXPEND := CDSet2.FieldByName('EXPEND_AMT').AsFloat;
   fD_IM_TOT := CDSet2.FieldByName('IM_TOT_AMT').AsFloat;
   fD_EX_TOT := CDSet2.FieldByName('EX_TOT_AMT').AsFloat;

   if CDSet2.State = dsBrowse then
   begin
      CDSet2.DisableControls;
      fD_IMPORT := 0;
      fD_EXPEND := 0;
      fD_IM_TOT := 0;
      fD_EX_TOT := 0;
      CDSet2.First;
      while not CDSet2.EOF do
      begin
         fD_IMPORT := fD_IMPORT + CDSet2.FieldByName('IMPORT_AMT').AsFloat;
         fD_EXPEND := fD_EXPEND + CDSet2.FieldByName('EXPEND_AMT').AsFloat;
         fD_IM_TOT := fD_IM_TOT + CDSet2.FieldByName('IM_TOT_AMT').AsFloat;
         fD_EX_TOT := fD_EX_TOT + CDSet2.FieldByName('EX_TOT_AMT').AsFloat;
         CDSet2.Next;
      end;
      CDSet2.EnableControls;
   end;

   Panel11.Caption := FloatToStrF(fD_IMPORT, ffCurrency, 15, 0);
   Panel12.Caption := FloatToStrF(fD_EXPEND, ffCurrency, 15, 0);
   Panel13.Caption := FloatToStrF(fD_IM_TOT, ffCurrency, 15, 0);
   Panel14.Caption := FloatToStrF(fD_EX_TOT, ffCurrency, 15, 0);
end;

procedure TGC3200S2.BitBtnDelClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   // 기존자료 삭제시
   if CDSet1.FieldByName('FLAG').AsString <> 'I' then
   begin
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      try
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCMNDAYS  '
            + '  where FUNDS_CD	= ''' + CDSet2.FieldByName('FUNDS_CD').AsString + ''''
            + '    and FIS_DTE  = ''' + CDSet2.FieldByName('FIS_DTE').AsString + '''';
         wQuery.ExecSQL;

      except
         on E: Exception do
         begin
            wRc := rollback_work(wQuery);
            wQuery.Destroy;
            MessageDlgTimer('삭제중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      wRc := commit_work(wQuery);
      wQuery.Destroy;
   end;

   CDSet2.Delete;
   bbt_selectClick(Sender);
   MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);

   GetSlipSum(Sender);
end;

procedure TGC3200S2.DS1DataChange(Sender: TObject; Field: TField);
begin
   try
      Screen.Cursor := crHourGlass;

      with CDSet2 do
      begin
         DisableControls;
         Close;
         Sql.CLear;
         SQL.Text := ' SELECT A.FUNDS_CD                    FUNDS_CD,                     '
            + '        A.FIS_DTE                     FIS_DTE,                      '
            + '        B.CODNAME                     FUNDS_KND_NM,                 '
            + '        ISNULL(A.IMPORT_AMT ,0)       IMPORT_AMT,                   '
            + '        ISNULL(A.EXPEND_AMT ,0)       EXPEND_AMT,                   '
            + '        ISNULL(A.IM_TOT_AMT ,0)       IM_TOT_AMT,                   '
            + '        ISNULL(A.EX_TOT_AMT ,0)       EX_TOT_AMT,                   '
            + '        '' ''                         FLAG                          '
            + '   FROM GCMNDAYS A, CCCODEST B                                      '
            + '  WHERE B.CCD      = A.FUNDS_CD                                     '
            + '    AND B.CODEGUBN = ''106''                                        '
            + '    AND A.FIS_DTE  = ''' + DateToStr2(dtp_from_dte.Date) + '''      '
            + '    AND A.FUNDS_CD = ''' + CDSet1.FieldByName('CCD').AsString + ''' '
            + '  ORDER BY A.FUNDS_CD                                               ';
         Open;
         EnableControls;
      end;

      GetSlipSum(Sender);

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC3200S2.preview_Sum1(Sender: TObject);
begin
   with CDSet4 do
   begin
      DisableControls;
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT FUNDS_CD               FUNDS_CD,                             '
         + '        ISNULL(IM_TOT_AMT,0)   IM_TOT_AMT,                           '
         + '        ISNULL(EX_TOT_AMT,0)   EX_TOT_AMT                            '
         + '   FROM GCMNDAYS                                                     '
         + '  WHERE (FUNDS_CD + FIS_DTE)                                         '
         + '     IN (SELECT FUNDS_CD + MAX(FIS_DTE)                              '
         + '           FROM GCMNDAYS                                             '
         + '          WHERE FIS_DTE < ''' + DateToStr2(dtp_from_dte1.Date) + ''' '
         + '          GROUP BY FUNDS_CD                                          '
         + '        )                                                            '
         + '    AND FUNDS_CD = ''' + CDSet2.FieldByName('FUNDS_CD').AsString + ''' ';
      Open;
      EnableControls;
   end;

   CDSet2.Edit;
   CDSet2.FieldByName('EX_TOT_AMT').Value := CDSet4.FieldByName('EX_TOT_AMT').AsFloat + CDSet2.FieldByName('EXPEND_AMT').AsFloat;
end;

procedure TGC3200S2.preview_Sum(Sender: TObject);
begin
   with CDSet4 do
   begin
      DisableControls;
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT FUNDS_CD               FUNDS_CD,                             '
         + '        ISNULL(IM_TOT_AMT,0)   IM_TOT_AMT,                           '
         + '        ISNULL(EX_TOT_AMT,0)   EX_TOT_AMT                            '
         + '   FROM GCMNDAYS                                                     '
         + '  WHERE (FUNDS_CD + FIS_DTE)                                         '
         + '     IN (SELECT FUNDS_CD + MAX(FIS_DTE)                              '
         + '           FROM GCMNDAYS                                             '
         + '          WHERE FIS_DTE < ''' + DateToStr2(dtp_from_dte1.Date) + ''' '
         + '          GROUP BY FUNDS_CD                                          '
         + '        )                                                            '
         + '    AND FUNDS_CD = ''' + CDSet2.FieldByName('FUNDS_CD').AsString + ''' ';
      Open;
      EnableControls;
   end;

   CDSet2.Edit;
   CDSet2.FieldByName('IM_TOT_AMT').Value := CDSet4.FieldByName('IM_TOT_AMT').AsFloat + CDSet2.FieldByName('IMPORT_AMT').AsFloat;
end;

procedure TGC3200S2.DBGrid2KeyPress(Sender: TObject; var Key: Char);
begin
   if (Key = #13) then
   begin
      if (DBGrid2.SelectedIndex) < (DBGrid2.Columns.Count - 1) then
         DBGrid2.SelectedIndex := DBGrid2.SelectedIndex + 1
      else
         SelectNext(TWinControl(Sender), True, True);
   end;

   if (Key = #13) or (Key = #9) then
   begin
      if (DBGrid2.SelectedIndex = 3) then
      begin
         preview_sum(Sender)
      end
      else
         if (DBGrid2.SelectedIndex = 4) then
      begin
         preview_sum1(Sender);
      end
   end;

   if (Key = #13) or (Key = #9) then
   begin
      if DBGrid2.SelectedIndex = 5 then
      begin
         if not CDSet2.Eof then
            CDSet2.Next
         else
            CDSet2.Append;
         DBGrid2.SelectedIndex := 0;
         DBGrid2.SetFocus;
         Exit;
      end;
   end;
end;

procedure TGC3200S2.CDSet2BeforePost(DataSet: TDataSet);
begin
   CDSet2.FieldByName('FIS_DTE').AsString := DateToStr2(dtp_from_dte1.Date);

   if CDSet2.FieldByName('FUNDS_CD').AsString = '' then
   begin
      MessageDlgTimer('자금구분을 등록 하십시요!...');
      DBGrid2.SelectedIndex := 1;
      DBGrid2.SetFocus;
      Abort;
   end;

   if CDSet2.FieldByName('FIS_DTE').AsString = '' then
   begin
      MessageDlgTimer('일자를 등록 하십시요!...');
      DBGrid2.SelectedIndex := 1;
      DBGrid2.SetFocus;
      Abort;
   end;

   preview_sum(nil);
   preview_sum1(nil);

   if CDSet2.FieldByName('IMPORT_AMT').AsString = '' then
      CDSet2.FieldByName('IMPORT_AMT').Value := 0;
   if CDSet2.FieldByName('EXPEND_AMT').AsString = '' then
      CDSet2.FieldByName('EXPEND_AMT').Value := 0;
   if CDSet2.FieldByName('IM_TOT_AMT').AsString = '' then
      CDSet2.FieldByName('IM_TOT_AMT').Value := 0;
   if CDSet2.FieldByName('EX_TOT_AMT').AsString = '' then
      CDSet2.FieldByName('EX_TOT_AMT').Value := 0;
end;

procedure TGC3200S2.CDSet2NewRecord(DataSet: TDataSet);
begin
   CDSet2.FieldByName('FLAG').AsString := 'I';
   CDSet2.FieldByName('FIS_DTE').AsString := DateToStr2(dtp_from_dte1.Date);
   CDSet2.FieldByName('IMPORT_AMT').AsFloat := 0;
   CDSet2.FieldByName('EXPEND_AMT').AsFloat := 0;
   CDSet2.FieldByName('IM_TOT_AMT').AsFloat := 0;
   CDSet2.FieldByName('EX_TOT_AMT').AsFloat := 0;
end;

procedure TGC3200S2.FormCreate(Sender: TObject);
begin
   GCCmnDMS.CDSet01.Close;
   GCCmnDMS.CDSet01.Open;
end;

procedure TGC3200S2.CDSet2AfterEdit(DataSet: TDataSet);
begin
   if CDSet2.FieldByName('FLAG').AsString = ' ' then
      CDSet2.FieldByName('FLAG').AsString := 'U';
end;

end.
