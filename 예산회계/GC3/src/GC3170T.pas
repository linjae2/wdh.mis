unit GC3170T;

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
   DBCtrls,
   Db,
   DBClient,
   DBGrids,
   mask,
   QuickRpt,
   ADODB,
   MaskUtils;

type
   TGC3170S = class(TForm)
      Panel3: TPanel;
      bbt_close: TBitBtn;
      pn_input: TPanel;
      DataSource1: TDataSource;
      Label6: TLabel;
      Label17: TLabel;
      Label2: TLabel;
      Label4: TLabel;
      ed_hospi: TEdit;
      ed_Kind: TEdit;
      ed_Save: TEdit;
      ed_Bank: TEdit;
      bbt_Select: TBitBtn;
      bbt_Print1: TBitBtn;
      dblcombx_funds_knd: TDBLookupComboBox;
      dblcombx_save: TDBLookupComboBox;
      dblcombx_Bank: TDBLookupComboBox;
      dblcombx_hospi: TDBLookupComboBox;
      bbt_print2: TBitBtn;
      Label3: TLabel;
      dtp_fisdte: TDateTimePicker;
      bbt_Excel: TBitBtn;
      BitBtn1: TBitBtn;
      CDSet1: TADOQuery;
      CDSet1ACCNO: TStringField;
      CDSet1FUNDS_KND_CD: TStringField;
      CDSet1FUNDS_KND_NM: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1SVG_CD: TStringField;
      CDSet1SVG_NM: TStringField;
      CDSet1BNK_CD: TStringField;
      CDSet1BNK_NM: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1CONT_DTE: TStringField;
      CDSet1EDTE: TStringField;
      CDSet1CLOSE_DTE: TStringField;
      CDSet1YR_RAT: TBCDField;
      CDSet1IJA_CLS_CD: TStringField;
      CDSet1IJA_CLS_NM: TStringField;
      CDSet1CONT_MONY: TBCDField;
      CDSet1TOT_AMT: TBCDField;
      CDSet1COMMENTS: TStringField;
      CDSet1ACC_DTE: TIntegerField;
      pn_kbn: TPanel;
      Label9: TLabel;
      Label1: TLabel;
      dtp_from: TDateTimePicker;
      dtp_to: TDateTimePicker;
      combx_prnKbn: TComboBox;
      lbl_sort: TLabel;
      Panel1: TPanel;
      DBGrid1: TDBGrid;
      pl_infomsg: TPanel;
      bbtnDateSelector: TBitBtn;
    Label5: TLabel;
    Pnl_FYBDS1: TPanel;
    Label7: TLabel;
    Pnl_FYBDS2: TPanel;
    Label8: TLabel;
    Pnl_FYBDS3: TPanel;
    Label10: TLabel;
    Pnl_FYBDS4: TPanel;
    Label11: TLabel;
    Pnl_FYBDS0: TPanel;
    Lb_cnt: TLabel;
      procedure bbt_closeClick(Sender: TObject);
      procedure bbt_SelectClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_Print1Click(Sender: TObject);
      procedure CDSet1cont_dteSetText(Sender: TField; const Text: string);
      procedure ed_kindChange(Sender: TObject);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure combx_prnKbnChange(Sender: TObject);
      procedure ed_SaveChange(Sender: TObject);
      procedure ed_BankChange(Sender: TObject);
      procedure ed_hospiChange(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dtp_fromChange(Sender: TObject);
      procedure combx_kindKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dblcombx_hospiClick(Sender: TObject);
      procedure dblcombx_funds_kndClick(Sender: TObject);
      procedure dblcombx_saveClick(Sender: TObject);
      procedure dblcombx_BankClick(Sender: TObject);
      procedure dtp_fisdteChange(Sender: TObject);
      procedure bbt_print2Click(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure bitbtn1print(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure DBGrid1TitleClick(Column: TColumn);
      procedure bbtnDateSelectorClick(Sender: TObject);
      procedure GetSlipSum(Sender: TObject);
   private
      fs_Title: string;                           //레포트 출력시 레포트 타이틀
      fs_SortField: string;                       //정렬기준 필드명
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3170S: TGC3170S;

implementation

uses GCCMNDMT,
   mUtils,
   GCCommon,
   GC3170B,
   GC3170B2,
   GC3170B3;

{$R *.DFM}

procedure TGC3170S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGC3170S.bbt_SelectClick(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT A.ACCNO                   ACCNO,                                             '
            + '        A.FUNDS_KND_CD            FUNDS_KND_CD,                                      '
            + '        B.CODNAME                 FUNDS_KND_NM,                                      '
            + '        A.ACCT_CD                 ACCT_CD,                                           '
            + '        C.ACCT_NM                 ACCT_NM,                                           '
            + '        A.SVG_CD                  SVG_CD,                                            '
            + '        D.CODNAME                 SVG_NM,                                            '
            + '        A.BNK_CD                  BNK_CD,                                            '
            + '        E.CODNAME                 BNK_NM,                                            '
            + '        A.SEQNO                   SEQNO ,                                            '
            + '        A.CONT_DTE                CONT_DTE,                                          '
            + '        A.EDTE                    EDTE,                                              '
            + '        A.CLOSE_DTE               CLOSE_DTE,                                         '
            + '        A.YR_RAT                  YR_RAT,                                            '
            + '        A.IJA_CLS_CD              IJA_CLS_CD,                                        '
            + '        F.CODNAME                 IJA_CLS_NM,                                        '
            + '        ISNULL(A.CONT_MONY,0)     CONT_MONY,                                         '
            + '        ISNULL(G.TOTAMT,0)        TOT_AMT,                                           '
            + '        A.COMMENTS                COMMENTS,                                          '
            + '        DATEDIFF(DAY, CONVERT(DATE, ISNULL(A.CLOSE_DTE, ISNULL(EDTE, :i_FIS_DTE))),  '
            + '                      CONVERT(DATE, A.CONT_DTE) )   ACC_DTE                          '
            + '   FROM CCCODEST B, GCCACCTT C, CCCODEST D, CCCODEST E, CCCODEST F,                  '
            + '       (                                                                             '
            + '         SELECT FUNDS_KND_CD,                                                        '
            + '                SVG_CD,                                                              '
            + '                BNK_CD,                                                              '
            + '                SEQNO,                                                               '
            + '                ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0) TOTAMT                       '
            + '           FROM GCMSVDYT                                                             '
            + '          WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE)                   '
            + '             IN (SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)        '
            + '                   FROM GCMSVDYT                                                     '
            + '                  WHERE FIS_DTE <= :i_FIS_DTE1                                       '
            + '                  GROUP BY FUNDS_KND_CD,SVG_CD,BNK_CD, SEQNO)                        '
            + '            AND (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO) NOT IN (''1PA00002'',''1QA00002'')'
            + '         UNION ALL                                                                   '
            + '         SELECT H.FUNDS_KND_CD, H.SVG_CD, H.BNK_CD, H.SEQNO, SUM(H.TOTAMT) TOTAMT FROM '
            + '         (                                                                           '
            + '               SELECT FUNDS_KND_CD,                                                  '
            + '                      ''Q'' SVG_CD,                                                  '
            + '                      BNK_CD,                                                        '
            + '                      SEQNO,                                                         '
            + '                      ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0) TOTAMT                 '
            + '                 FROM GCMSVDYT                                                       '
            + '                WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE)             '
            + '                   IN (SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)  '
            + '                         FROM GCMSVDYT                                               '
            + '                        WHERE FIS_DTE <= :i_FIS_DTE3                                 '
            + '                        GROUP BY FUNDS_KND_CD,SVG_CD,BNK_CD, SEQNO)                  '
            + '               AND (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO) IN (''1PA00002'',''1QA00002'') '
            + '         ) H                                                                         '
            + '         GROUP BY H.FUNDS_KND_CD, H.SVG_CD, H.BNK_CD, H.SEQNO                        '
            + '       )  G,                                                                         '
            + '          GCMSVMBT A                                                                 '
            + '  WHERE A.FUNDS_KND_CD LIKE rtrim(:i_FUNDS_KND_CD) + ''%''                           '
            + '    AND A.SEQNO        LIKE rtrim(:i_SEQNO) + ''%''                                  '
            + '    AND A.SVG_CD       LIKE rtrim(:i_SVG_CD) + ''%''                                 '
            + '    AND A.BNK_CD       LIKE rtrim(:i_BNK_CD) + ''%''                                 '
            + '    AND A.HOSPI        LIKE rtrim(:i_HOSPI) + ''%''                                  '
            + '    AND A.CONT_DTE    <= :i_FIS_DTE2                                                 '
            + '    AND B.CCD          = A.FUNDS_KND_CD                                              '
            + '    AND B.CODEGUBN     = ''106''                                                     '
            + '    AND C.ACCT_CD      = A.ACCT_CD                                                   '
            + '    AND D.CCD          = A.SVG_CD                                                    '
            + '    AND D.CODEGUBN     = ''108''                                                     '
            + '    AND E.CCD          = A.BNK_CD                                                    '
            + '    AND E.CODEGUBN     = ''107''                                                     '
            + '    AND F.CCD          =* A.IJA_CLS_CD                                               '
            + '    AND F.CODEGUBN     = ''110''                                                     '
            + '    AND G.SEQNO        =* A.SEQNO                                                    '
            + '    AND G.BNK_CD       =* A.BNK_CD                                                   '
            + '    AND G.SVG_CD       =* A.SVG_CD                                                   '
            + '    AND G.FUNDS_KND_CD =* A.FUNDS_KND_CD                                             ';

         Parameters.ParamByName('i_FUNDS_KND_CD').Value := ed_kind.Text;
         Parameters.ParamByName('i_SVG_CD').Value := ed_save.Text;
         Parameters.ParamByName('i_BNK_CD').Value := ed_bank.Text;
         Parameters.ParamByName('i_FIS_DTE').Value := FormatDateTIme('YYYYMMDD', dtp_fisdte.Date);
         Parameters.ParamByName('i_FIS_DTE1').Value := FormatDateTIme('YYYYMMDD', dtp_fisdte.Date);
         Parameters.ParamByName('i_FIS_DTE2').Value := FormatDateTIme('YYYYMMDD', dtp_fisdte.Date);
         Parameters.ParamByName('i_FIS_DTE3').Value := FormatDateTIme('YYYYMMDD', dtp_fisdte.Date);
         Parameters.ParamByName('i_SEQNO').Value := '';
         Parameters.ParamByName('i_HOSPI').Value := Trim(ed_hospi.Text);
         Open;
         EnableControls;

         if RecordCount = 0 then
         begin
            MessageDlg('조회자료가 없습니다.', mtWarning, [mbOK], 0);
            Exit;
         end;

//         pl_infomsg.Caption := '총 조회건수 - ' + IntToStr(RecordCount) + ' 건';

         Lb_cnt.Caption := '총 조회건수 - ' + IntToStr(RecordCount) + ' 건';

         dtp_from.Date := StrToDate('1990-01-01');
         dtp_to.Date := StrToDate('9999-12-31');
         combx_prnKbnChange(Sender);

         bbt_Select.Enabled := False;
         bbt_Print1.Enabled := True;
         bbt_Print2.Enabled := True;
         pn_kbn.Visible := True;
         bbt_Excel.Enabled := True;
         BitBtn1.Enabled := True;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC3170S.FormCreate(Sender: TObject);
begin
   with GCCmnDMS do
   begin
      CDSet01.Close;
      CDSet01.Open;
      CDSet08.Close;
      CDSet08.Open;
      CDSet09.Close;
      CDSet09.Open;
      CDSet18.Close;
      CDSet18.Open;
   end;
   combx_prnKbn.ItemIndex := 0;
end;

procedure TGC3170S.FormShow(Sender: TObject);
begin
   CDSet1.Close;
   //  pn_kbn.Visible  := False;
   dtp_fisdte.Date := StrToDate(gSysdate_1);
   ed_hospi.Text := gUserHospi;
   ed_hospi.SetFocus;

end;

procedure TGC3170S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GC3170S := nil;
end;

procedure TGC3170S.bbt_Print1Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      GC3170R := TGC3170R.Create(Application);
      GC3170R.CDSet1.Clone(CDSet1);

      (*기본적인 정렬 예금종목 순서*)
      if fs_title = '' then
         GC3170R.qrlbl_title.Caption := '예금종목'
      else
         GC3170R.qrlbl_title.Caption := fs_title;

      (* 출력폼의 두번째 GRoupHeader의 Expression을 현재 정렬하고자 선택한 컬럼으로 설정*)
      GC3170R.QRGroup2.Expression := 'CDSet1.' + fs_SortField;
      (* 출력폼의 두번째 GroupFooder에 현재 그룹설정한 컬럼의 값들로 설정 *)
      GC3170R.qrex_group2.Expression := 'CDSet1.' + fs_SortField;

      (* 조회기간 표시 *)
      GC3170R.qrlbl_fisdte.Caption := DateToStr(dtp_fisdte.Date) + ' 현재';
      GC3170R.qrme_term.Lines.Clear;

      if combx_prnkbn.ItemIndex = 0 then
         GC3170R.qrme_term.Lines.Text := DateToStr(dtp_fisdte.Date) + ' 현재'
      else
         GC3170R.qrme_term.Lines.Text := DateToStr(dtp_from.Date) + ' ~ ' + DateToStr(dtp_to.Date);

      Screen.Cursor := crDefault;

      if not (GC3170R.CDSet1.Eof) then
         GC3170R.QuickRep1.PreViewModal;

   finally
      GC3170R.Free;
      GC3170R := nil;
      Application.ProcessMessages;
   end;
end;

procedure TGC3170S.CDSet1cont_dteSetText(Sender: TField; const Text: string);
begin
   Sender.Value := FormatMaskText('####-##-##;0;', Text);
end;

procedure TGC3170S.ed_kindChange(Sender: TObject);
begin
   dblCombx_funds_knd.KeyValue := ed_kind.Text;
   CDSet1.Close;
end;

procedure TGC3170S.CDSet1AfterClose(DataSet: TDataSet);
begin
   (* DataSet 닫혔을때는 출력 비활성화*)
   bbt_Print1.Enabled := False;
   bbt_Print2.Enabled := False;
   bbt_Excel.Enabled := False;
   bbt_Select.Enabled := True;
   //  pn_kbn.Visible        := False;
   dtp_from.Date := StrToDate('1990-01-01');
   dtp_to.Date := StrToDate('9999-12-31');
   pl_infomsg.Caption := '';
   lbl_sort.Caption := '';
end;

procedure TGC3170S.combx_prnKbnChange(Sender: TObject);
var
   sFrom_dte, sTo_dte: string;
begin
   if not CDSet1.Active then
      Exit;

   dtp_From.Visible := True;
   dtp_To.Visible := True;
   dtp_To.Enabled := True;

   if combx_prnkbn.ItemIndex = 1 then
   begin
      dtp_To.Date := dtp_fisdte.Date;
      dtp_To.Enabled := False;
   end;

   with CDSet1 do
   begin
      DisableControls;

      sFrom_dte := FormatDateTIme('YYYYMMDD', dtp_From.Date);
      sTo_dte := FormatDateTIme('YYYYMMDD', dtp_To.Date);

      Filtered := False;
      Filter := '';

      (* 조회조건별로 DataSet을 Filtering한다 *)
      case combx_prnKbn.ItemIndex of
         0, 1:                                    (* 전체자료- 정렬기준(예금종목)*)
            begin
               dtp_from.Visible := False;
               dtp_to.Visible := False;
               fs_SortField := 'SVG_NM';
               (*해지제외*)
               if combx_prnKbn.ItemIndex = 1 then
                  Filter := ' CLOSE_DTE = NULL';
               fs_title := '예금종목';
            end;
         2:                                       (* 개설일별 *)
            begin
               fs_SortField := 'CONT_DTE';
               Filter := ' CONT_DTE >= ''' + sFrom_dte + ''' and CONT_DTE <= ''' + sTo_dte + ''' ';
               fs_title := '개설일';
            end;

         3:                                       (* 만기일별 *)
            begin
               fs_SortField := 'EDTE';
               Filter := ' EDTE >= ''' + sFrom_dte + ''' and EDTE <= ''' + sTo_dte + ''' ';
               fs_title := '만기일';
            end;

         4:                                       (* 해지일별 *)
            begin
               fs_SortField := 'CLOSE_DTE';
               Filter := ' CLOSE_DTE >= ''' + sFrom_dte + ''' and CLOSE_DTE <= ''' + sTo_dte + ''' ';
               fs_title := '해지일';
            end;
      end;

      Filtered := True;
      EnableControls;
   end;

   lbl_sort.Caption := '정렬기준 : ' + fs_title;
//   pl_infomsg.Caption := '총 조회건수 - ' + IntToStr(CDSet1.RecordCount) + ' 건';
   // 2020.12.17 혜지샘 요청건으로 라벨로 바꿔서 처리
   Lb_cnt.Caption := '총 조회건수 - ' + IntToStr(CDSet1.RecordCount) + ' 건';
   GetSlipSum(Sender);
end;

procedure TGC3170S.ed_SaveChange(Sender: TObject);
begin
   dblCombx_Save.KeyValue := ed_Save.Text;
   CDSet1.Close;
end;

procedure TGC3170S.ed_BankChange(Sender: TObject);
begin
   dblCombx_Bank.KeyValue := ed_Bank.Text;
   CDSet1.Close;
end;

procedure TGC3170S.ed_hospiChange(Sender: TObject);
begin
   dblCombx_hospi.KeyValue := ed_hospi.Text;
   CDSet1.Close;
end;

procedure TGC3170S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   (*  ENTER키를 쳤을 경우 TAB키처럼 이동*)
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);

end;

procedure TGC3170S.dtp_fromChange(Sender: TObject);
begin
   (* Filtering 조건에 맞게 DataSet을 다시 Filtering한다. *)
   combx_prnKbnChange(Sender);
end;

procedure TGC3170S.combx_kindKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   (* 아래 화살표 누르면 콤보박스 DrowDown되게 함*)
   if Key = VK_DOWN then
      SendMessage(ActiveControl.Handle, CB_SHOWDROPDOWN, Integer(True), 0);
end;

procedure TGC3170S.dblcombx_hospiClick(Sender: TObject);
begin
   ed_hospi.Text := dblCombx_hospi.KeyValue;
end;

procedure TGC3170S.dblcombx_funds_kndClick(Sender: TObject);
begin
   ed_kind.Text := dblCombx_funds_knd.KeyValue;
end;

procedure TGC3170S.dblcombx_saveClick(Sender: TObject);
begin
   ed_Save.Text := dblCombx_save.KeyValue;
end;

procedure TGC3170S.dblcombx_BankClick(Sender: TObject);
begin
   ed_Bank.Text := dblCombx_Bank.KeyValue;
end;

procedure TGC3170S.dtp_fisdteChange(Sender: TObject);
begin
   CDSet1.Close;
end;

procedure TGC3170S.bbt_print2Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      GC3170R2 := TGC3170R2.Create(Application);

      with GC3170R2 do
      begin
         CDSet1.Close;
         CDSet1.Sql.Clear;
         CDSet1.SQL.Text := ' SELECT A.ACCNO                   ACCNO,                                             '
            + '        A.FUNDS_KND_CD            FUNDS_KND_CD,                                      '
            + '        B.CODNAME                 FUNDS_KND_NM,                                      '
            + '        A.ACCT_CD                 ACCT_CD,                                           '
            + '        C.ACCT_NM                 ACCT_NM,                                           '
            + '        A.SVG_CD                  SVG_CD,                                            '
            + '        D.CODNAME                 SVG_NM,                                            '
            + '        A.BNK_CD                  BNK_CD,                                            '
            + '        E.CODNAME                 BNK_NM,                                            '
            + '        A.SEQNO                   SEQNO ,                                            '
            + '        A.CONT_DTE                CONT_DTE,                                          '
            + '        A.EDTE                    EDTE,                                              '
            + '        A.CLOSE_DTE               CLOSE_DTE,                                         '
            + '        A.YR_RAT                  YR_RAT,                                            '
            + '        A.IJA_CLS_CD              IJA_CLS_CD,                                        '
            + '        F.CODNAME                 IJA_CLS_NM,                                        '
            + '        ISNULL(A.CONT_MONY,0)     CONT_MONY,                                         '
            + '        ISNULL(G.TOTAMT,0)        TOT_AMT,                                           '
            + '        A.COMMENTS                COMMENTS,                                          '
            + '        DATEDIFF(DAY, CONVERT(DATE, ISNULL(A.CLOSE_DTE, ISNULL(EDTE, :i_FIS_DTE))),  '
            + '                      CONVERT(DATE, A.CONT_DTE) )   ACC_DTE                          '
            + '   FROM CCCODEST B, GCCACCTT C, CCCODEST D, CCCODEST E, CCCODEST F,                  '
            + '       (                                                                             '
            + '         SELECT FUNDS_KND_CD,                                                        '
            + '                SVG_CD,                                                              '
            + '                BNK_CD,                                                              '
            + '                SEQNO,                                                               '
            + '                ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0) TOTAMT                       '
            + '           FROM GCMSVDYT                                                             '
            + '          WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE)                   '
            + '             IN (SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)        '
            + '                   FROM GCMSVDYT                                                     '
            + '                  WHERE FIS_DTE <= :i_FIS_DTE1                                       '
            + '                  GROUP BY FUNDS_KND_CD,SVG_CD,BNK_CD, SEQNO)                        '
            + '       )  G,                                                                         '
            + '          GCMSVMBT A                                                                 '
            + '  WHERE A.FUNDS_KND_CD LIKE rtrim(:i_FUNDS_KND_CD) + ''%''                           '
            + '    AND A.SEQNO        LIKE rtrim(:i_SEQNO) + ''%''                                  '
            + '    AND A.SVG_CD       LIKE rtrim(:i_SVG_CD) + ''%''                                 '
            + '    AND A.BNK_CD       LIKE rtrim(:i_BNK_CD) + ''%''                                 '
            + '    AND A.HOSPI        LIKE rtrim(:i_HOSPI) + ''%''                                  '
            + '    AND A.CONT_DTE    <= :i_FIS_DTE2                                                 '
            + '    AND B.CCD          = A.FUNDS_KND_CD                                              '
            + '    AND B.CODEGUBN     = ''106''                                                     '
            + '    AND C.ACCT_CD      = A.ACCT_CD                                                   '
            + '    AND D.CCD          = A.SVG_CD                                                    '
            + '    AND D.CODEGUBN     = ''108''                                                     '
            + '    AND E.CCD          = A.BNK_CD                                                    '
            + '    AND E.CODEGUBN     = ''107''                                                     '
            + '    AND F.CCD          =* A.IJA_CLS_CD                                               '
            + '    AND F.CODEGUBN     = ''110''                                                     '
            + '    AND G.SEQNO        =* A.SEQNO                                                    '
            + '    AND G.BNK_CD       =* A.BNK_CD                                                   '
            + '    AND G.SVG_CD       =* A.SVG_CD                                                   '
            + '    AND G.FUNDS_KND_CD =* A.FUNDS_KND_CD                                             '
            + '  ORDER BY D.CODNAME, E.CODNAME, A.CONT_DTE                                          ';

         CDSet1.Parameters.ParamByName('i_FUNDS_KND_CD').Value := ed_kind.Text;
         CDSet1.Parameters.ParamByName('i_SVG_CD').Value := ed_save.Text;
         CDSet1.Parameters.ParamByName('i_BNK_CD').Value := ed_bank.Text;
         CDSet1.Parameters.ParamByName('i_FIS_DTE').Value := FormatDateTIme('YYYYMMDD', dtp_fisdte.Date);
         CDSet1.Parameters.ParamByName('i_FIS_DTE1').Value := FormatDateTIme('YYYYMMDD', dtp_fisdte.Date);
         CDSet1.Parameters.ParamByName('i_FIS_DTE2').Value := FormatDateTIme('YYYYMMDD', dtp_fisdte.Date);
         CDSet1.Parameters.ParamByName('i_SEQNO').Value := '';
         CDSet1.Parameters.ParamByName('i_HOSPI').Value := Trim(ed_hospi.Text);
         CDSet1.Open;

         CDSet1.Filtered := False;
         CDSet1.Filter := 'TOT_AMT <> 0 ';
         CDSet1.Filtered := True;

         qrme_term.Lines.Clear;
         if combx_prnkbn.ItemIndex <> 0 then
            qrme_term.Lines.Text := combx_prnkbn.Text + ' : ' +
               DateToStr(dtp_from.Date)
               + ' ~ ' + DateToStr(dtp_to.Date);
         qrlbl_fisdte.Caption := DateToStr(dtp_fisdte.Date) + ' 현재';
         QRGroup1.Expression := 'CDSet1.SVG_NM';
         QRGroup2.Expression := 'CDSet1.BNK_NM';
         qrex_field1.Expression := QRGroup1.Expression;
         qrex_field2.Expression := QRGroup2.Expression;
         qrlbl_field1_title.Caption := '예금종목';
         qrlbl_field2_title.Caption := '예치기관';
         qrlbl_title.Caption := '예금종목';
         qrme_term.Lines.Clear;

         if combx_prnkbn.ItemIndex <> 0 then
            qrme_term.Lines.Text := combx_prnKbn.Text + ' : '
               + DateToStr(dtp_from.Date)
               + ' ~ ' + DateToStr(dtp_to.Date);
      end;

      Screen.Cursor := crDefault;
      GC3170R2.QuickRep1.PreView;

   finally
      GC3170R2.Free;
      GC3170R2 := nil;
      Application.ProcessMessages;
   end;
end;

procedure TGC3170S.bbt_ExcelClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;
   CDSToExcel(CDSet1);
end;

procedure TGC3170S.bitbtn1print(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      GC3170R3 := TGC3170R3.Create(Application);
      GC3170R3.CDSet1.Clone(CDSet1);

      GC3170R3.CDSet1.Filtered := False;
      GC3170R3.CDSet1.Filter := 'TOT_AMT <> 0 ';
      GC3170R3.CDSet1.Filtered := True;

      (* 출력폼의 두번째 GRoupHeader의 Expression을 현재 정렬하고자 선택한 컬럼으로 설정*)
      GC3170R3.QRGroup2.Expression := 'CDSet1.' + fs_SortField;
      (* 출력폼의 두번째 GroupFooder에 현재 그룹설정한 컬럼의 값들로 설정 *)
      GC3170R3.qrex_group2.Expression := 'CDSet1.' + fs_SortField;

      (* 조회기간 표시 *)
      GC3170R3.qrlbl_fisdte.Caption := DateToStr(dtp_fisdte.Date) + ' 현재';

      //GC3170R3.CDSet1.IndexFieldNames     := 'svg_nm;accno';

      GC3170R3.qrme_term.Lines.Clear;
      if combx_prnkbn.ItemIndex = 0 then
         GC3170R3.qrme_term.Lines.Text := DateToStr(dtp_fisdte.Date) + ' 현재'
      else
         GC3170R3.qrme_term.Lines.Text := DateToStr(dtp_from.Date)
            + ' ~ ' + DateToStr(dtp_to.Date);

      Screen.Cursor := crDefault;
      if not (GC3170R3.CDSet1.Eof) then
         GC3170R3.QuickRep1.PreViewModal;

   finally
      GC3170R3.Free;
      GC3170R3 := nil;
      Application.ProcessMessages;
   end;
end;

procedure TGC3170S.DBGrid1TitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

procedure TGC3170S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_from, dtp_to);
end;

procedure TGC3170S.GetSlipSum(Sender: TObject);
var
   FYBDS0_SUM: Double;
   FYBDS1_SUM, FYBDS2_SUM, FYBDS3_SUM, FYBDS4_SUM: Double;
begin

   if (not CDSet1.Active) then
      exit;

   FYBDS0_SUM := 0;
   FYBDS1_SUM := 0;
   FYBDS2_SUM := 0;
   FYBDS3_SUM := 0;
   FYBDS4_SUM := 0;

   CDSet1.First;

   while not CDSet1.EOF do 
   BEGIN
      FYBDS0_SUM := FYBDS0_SUM + CDSet1.FieldByName('TOT_AMT').AsFloat;
      IF CDSet1.FieldByName('FUNDS_KND_CD').AsString = '1' THEN
      BEGIN
          FYBDS1_SUM := FYBDS1_SUM + CDSet1.FieldByName('TOT_AMT').AsFloat;
      END
      ELSE IF CDSet1.FieldByName('FUNDS_KND_CD').AsString = '2' THEN
      BEGIN
          FYBDS2_SUM := FYBDS2_SUM + CDSet1.FieldByName('TOT_AMT').AsFloat;
      END
      ELSE IF CDSet1.FieldByName('FUNDS_KND_CD').AsString = '3' THEN
      BEGIN
          FYBDS3_SUM := FYBDS3_SUM + CDSet1.FieldByName('TOT_AMT').AsFloat;
      END
      ELSE
      BEGIN
          FYBDS4_SUM := FYBDS4_SUM + CDSet1.FieldByName('TOT_AMT').AsFloat;
      END;
      CDSet1.Next;
   END;

   Pnl_FYBDS0.Caption := FloatToStrF(FYBDS0_SUM, ffCurrency, 15, 0);  // 0:전체 합계
   Pnl_FYBDS1.Caption := FloatToStrF(FYBDS1_SUM, ffCurrency, 15, 0);  // 1:자체자금
   Pnl_FYBDS2.Caption := FloatToStrF(FYBDS2_SUM, ffCurrency, 15, 0);  // 2:출연금
   Pnl_FYBDS3.Caption := FloatToStrF(FYBDS3_SUM, ffCurrency, 15, 0);  // 3:보조금
   Pnl_FYBDS4.Caption := FloatToStrF(FYBDS4_SUM, ffCurrency, 15, 0);  // 4:그외    (요청은 없었으나 혹시 몰라 1,2,3 을 제외한 항목 따로 뺌)
end;

end.
