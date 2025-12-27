unit GC3150T;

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
   Db,
   DBClient,
   StdCtrls,
   ExtCtrls,
   Grids,
   DBGrids,
   ComCtrls,
   Buttons,
   DBCtrls,
   ShellAPI,
   ADODB, RzButton, BaseGrid, AdvGrid, AdvCGrid, AdvObj;

type
   TGC3150S = class(TForm)
      pn_input: TPanel;
      Panel2: TPanel;
      BitBtn1: TBitBtn;
      DS2: TDataSource;
      DS1: TDataSource;
      Label1: TLabel;
      Label9: TLabel;
      Label17: TLabel;
      Label2: TLabel;
      Label4: TLabel;
      Label6: TLabel;
      combx_accno: TComboBox;
      dtp_from: TDateTimePicker;
      dtp_to: TDateTimePicker;
      ed_Kind: TEdit;
      dblcombx_funds_knd: TDBLookupComboBox;
      ed_Save: TEdit;
      dblcombx_save: TDBLookupComboBox;
      ed_Bank: TEdit;
      dblcombx_Bank: TDBLookupComboBox;
      ed_Seqno: TEdit;
      bbt_select: TBitBtn;
      Bevel1: TBevel;
      CDSet1: TADOQuery;
      CDSet1FUNDS_KND_CD: TStringField;
      CDSet1SVG_CD: TStringField;
      CDSet1BNK_CD: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1ACCNO: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1SLPNO: TStringField;
      CDSet1SVG_TRSNM: TStringField;
      CDSet1D_MONY: TBCDField;
      CDSet1C_MONY: TBCDField;
      CDSet2: TADOQuery;
      CDSet2FIS_DTE: TStringField;
      CDSet2SLP_CD: TStringField;
      CDSet2SEQNO: TStringField;
      CDSet2ROWNO: TIntegerField;
      CDSet2ACCT_CD: TStringField;
      CDSet2D_MONY: TBCDField;
      CDSet2C_MONY: TBCDField;
      CDSet2FUNDS_CD: TStringField;
      CDSet2ACCNO: TStringField;
      CDSet2SLP_ACT_CD: TStringField;
      CDSet2SDTE: TStringField;
      CDSet2EDTE: TStringField;
      CDSet2COMMENTS: TStringField;
      CDSet2SVG_TRS_CD: TStringField;
      CDSet2MGTITEM1: TStringField;
      CDSet2ACC_FUNDS_KND_CD: TStringField;
      CDSet2ACC_ACCT_CD: TStringField;
      CDSet2ACC_SVG_CD: TStringField;
      CDSet2ACC_BANK_CD: TStringField;
      CDSet2ACC_SEQNO: TStringField;
      CDSet2HOSPI: TStringField;
      CDSet2DEPT_CD: TStringField;
      CDSet2acct_cdnm_lk: TStringField;
      CDSet2svg_trs_cdnm_lk: TStringField;
      CDSet2hospi_nm_lk: TStringField;
      CDSet2acc_funds_kndnm_lk: TStringField;
      CDSet2acc_svg_nm_lk: TStringField;
      CDSet2acc_banknm_lk: TStringField;
      Label3: TLabel;
      Panel3: TPanel;
      DBGrid1: TDBGrid;
      Panel4: TPanel;
      Panel5: TPanel;
      Panel1: TPanel;
      Static1: TStaticText;
      Static2: TStaticText;
      DBGrid2: TDBGrid;
      sgd_accnolist: TStringGrid;
      Splitter1: TSplitter;
      bbtnDateSelector: TBitBtn;
    AdvColumnGrid1: TAdvColumnGrid;
    RzBitBtn1: TRzBitBtn;
    SaveDialog1: TSaveDialog;
    CDSet1COMMENTS: TStringField;
      procedure FormShow(Sender: TObject);
      procedure bbt_selectClick(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure ed_kindChange(Sender: TObject);
      procedure combx_accnoDropDown(Sender: TObject);
      procedure combx_accnoKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure combx_accnoChange(Sender: TObject);
      procedure sgd_accnolistDblClick(Sender: TObject);
      procedure sgd_accnolistKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure dtp_fromChange(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed_BankChange(Sender: TObject);
      procedure ed_SaveChange(Sender: TObject);
      procedure dblcombx_funds_kndClick(Sender: TObject);
      procedure dblcombx_saveClick(Sender: TObject);
      procedure dblcombx_BankClick(Sender: TObject);
      procedure sgd_accnolistExit(Sender: TObject);
      procedure CDSet1AfterOpen(DataSet: TDataSet);
      procedure FormCreate(Sender: TObject);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure DBGrid2DblClick(Sender: TObject);
      procedure DBGrid2TitleClick(Column: TColumn);
      procedure DBGrid1TitleClick(Column: TColumn);
      procedure bbtnDateSelectorClick(Sender: TObject);
    procedure RzBitBtn1Click(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3150S: TGC3150S;

implementation

uses mUtils,
   GCCommon,
   GCCMNDMT,
   GC1100T;

{$R *.DFM}

procedure TGC3150S.FormShow(Sender: TObject);
begin
   dtp_from.Date := StrToDate(Copy(gSysDate_1, 1, 8) + '01');
   dtp_to.Date := StrToDate(gSysDate_1);
   combx_accno.SetFocus;
end;

procedure TGC3150S.bbt_selectClick(Sender: TObject);
var
   sPreAccno: string;
begin
   CDSet2.Close;                                  //상세내역 ClientDataSet Close
   CDSet1.Close;                                  //요약내역    "            "

   if dtp_From.Date > dtp_To.Date then
   begin
      MessageDlg('조회기간을 확인하십시오.', mtWarning, [mbOK], 0);
      dtp_To.SetFocus;
      Abort;
   end;

   if (Trim(ed_kind.Text) <> '') and (Trim(ed_Save.Text) <> '') and (Trim(ed_Bank.Text) <> '') and (Trim(ed_Seqno.Text) <> '') then
   begin
      (* SelectAccnoList 위치 - mUtils.Pas *)
      sPreAccno := SelectAccnoList(combx_accno,
         Trim(ed_kind.Text),
         Trim(ed_save.Text),
         Trim(ed_bank.Text),
         ed_seqno.Text);

      if (sPreAccno <> Trim(combx_accno.Text)) and (sPreAccno <> '') and (Trim(combx_accno.Text) <> '') then
      begin
         if MessageDlg('해당관리번호는 ' + chr(13) + sPreAccno + chr(13) +
            '로 등록된 계좌입니다. 기존계좌로 조회하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
         begin
            combx_accno.SetFocus;
            Abort;
         end;
      end;

      if sPreAccno <> '' then
         combx_accno.Text := sPreAccno;
   end;

   if (Trim(combx_accno.Text) = '') or (ed_seqno.Text = '') then
   begin
      MessageDlg('계좌번호가 등록되지 않았습니다.', mtWarning, [mbOK], 0);
      combx_accno.SetFocus;
      Abort;
   end;

   Screen.Cursor := crHourGlass;

   with CDSet1 do
   begin
      DisableControls;
      Close;
      Sql.Clear;

      // 2020.05.14 쿼달 선경 Chance~
      SQL.Text := ' SELECT AA.FUNDS_KND_CD                                                                                          '
                + '      , AA.SVG_CD                                                                                                '
                + '      , AA.BNK_CD                                                                                                '
                + '      , AA.SEQNO                                                                                                 '
                + '      , AA.ACCNO                                                                                                 '
                + '      , AA.FIS_DTE                                                                                               '
                + '      , AA.SLP_CD                                                                                                '
                + '      , AA.BIL_NO                                                                                                '
                + '      , AA.SLPNO                                                                                                 '
                + '      , AA.SVG_TRSNM                                                                                             '
                + '      , AA.D_MONY                                                                                                '
                + '      , AA.C_MONY                                                                                                '
                + '      , BB.TITLE AS COMMENTS                                                                                     '
                + ' FROM                                                                                                            '
                + ' (SELECT A.FUNDS_KND_CD           FUNDS_KND_CD,                                                                  '
                + '         A.SVG_CD                 SVG_CD      ,                                                                  '
                + '         A.BNK_CD                 BNK_CD      ,                                                                  '
                + '         A.SEQNO                  SEQNO    ,                                                                     '
                + '         C.ACCNO                  ACCNO    ,                                                                     '
                + '         A.FIS_DTE                FIS_DTE  ,                                                                     '
                + '         SUBSTRING(A.SLPNO, 9, 1) SLP_CD,                                                                        '
                + '         SUBSTRING(A.SLPNO,10, 3) BIL_NO,                                                                        '
                + '         A.SLPNO                  SLPNO    ,                                                                     '
                + '         B.CODNAME                SVG_TRSNM,                                                                     '
                + '         SUM(ISNULL(A.D_MONY,0))  D_MONY,                                                                        '
                + '         SUM(ISNULL(A.C_MONY,0))  C_MONY                                                                         '
                + '    FROM GCMSVTMT A, CCCODEST B, GCMSVMBT C                                                                      '
                + '   WHERE A.FUNDS_KND_CD LIKE rtrim(:i_FUNDS_KND_CD) + ''%''                                                      '
                + '     AND A.SVG_CD       LIKE rtrim(:i_SVG_CD      ) + ''%''                                                      '
                + '     AND A.BNK_CD       LIKE rtrim(:i_BNK_CD      ) + ''%''                                                      '
                + '     AND A.SEQNO        LIKE rtrim(:i_SEQNO       ) + ''%''                                                      '
                + '     AND ((CONVERT(NUMERIC, A.SVG_TRS_CD) <= 4) OR                                                               '
                + '          (CONVERT(NUMERIC, A.SVG_TRS_CD) IN (8, 11)))                                                           '
                + '     AND A.FIS_DTE BETWEEN :i_FROM_DTE AND :i_TO_DTE                                                             '
                + '     AND A.SLPNO  > ''0''                                                                                        '
                + '     AND B.CCD          = A.SVG_TRS_CD                                                                           '
                + '     AND B.CODEGUBN     = ''109''                                                                                '
                + '     AND C.FUNDS_KND_CD = A.FUNDS_KND_CD                                                                         '
                + '     AND C.SVG_CD       = A.SVG_CD                                                                               '
                + '     AND C.BNK_CD       = A.BNK_CD                                                                               '
                + '     AND C.SEQNO        = A.SEQNO                                                                                '
                + 'GROUP BY A.FUNDS_KND_CD, A.SVG_CD, A.BNK_CD, A.SEQNO,                                                            '
                + '         C.ACCNO, A.FIS_DTE , SUBSTRING(A.SLPNO, 9, 1), SUBSTRING(A.SLPNO,10, 3), A.SLPNO, B.CODNAME) AA,        '
                + ' (                                                                                                               '
                + 'SELECT Y.FIS_DTE, Y.SLP_CD, Y.BIL_NO                                                                             '
                + '      ,CASE WHEN X.CO =1 THEN Y.TITLE ELSE Y.TITLE +'' 외 ''+ CONVERT(VARCHAR(3), (X.CO -1)) +''건''END TITLE    '
                + '      , Y.FUNDS_KND_CD, Y.BNK_CD, Y.ACCNO                                                                        '
                + 'FROM  GCSLIPFT Y ,                                                                                               '
                + '(SELECT FIS_DTE, SLP_CD, BIL_NO, count(*) CO ,MIN(ROWNO)  ROWNO                                                  '
                + ' FROM GCSLIPFT                                                                                                   '
                + ' WHERE FIS_DTE BETWEEN :i_FROM_DTE1 AND :i_TO_DTE1                                                               '
                + ' AND ACCT_CD IN (''11113'',''11121'')                                                                            ' // 11121 정기예금계좌 추가..
                + ' GROUP BY FIS_DTE, SLP_CD, BIL_NO                                                                                '
                + ' HAVING ROWNO = MIN(ROWNO) ) X                                                                                   '
                + 'WHERE Y.FIS_DTE =X.FIS_DTE                                                                                       '
                + 'AND   Y.SLP_CD  =X.SLP_CD                                                                                        '
                + 'AND   Y.BIL_NO  =X.BIL_NO                                                                                        '
                + 'AND   Y.ROWNO   =X.ROWNO  ) BB                                                                                   '
                + 'WHERE AA.FIS_DTE = BB.FIS_DTE                                                                                    '
                + 'AND AA.SLP_CD = BB.SLP_CD                                                                                        '
                + 'AND AA.BIL_NO = BB.BIL_NO                                                                                        ';
//                + 'AND AA.FUNDS_KND_CD = BB.FUNDS_KND_CD                                                                            '
//                + 'AND AA.BNK_CD = BB.BNK_CD                                                                                        '
//                + 'AND AA.ACCNO = BB.ACCNO                                                                                          ';

      // 2020.05.14 쿼달 선경 Chance~
{
      SQL.Text := ' SELECT AA.FUNDS_KND_CD          FUNDS_KND_CD                                                                '
                + '      , AA.SVG_CD                SVG_CD                                                                      '
                + '      , AA.BNK_CD                BNK_CD                                                                      '
                + '      , AA.SEQNO                 SEQNO                                                                       '
                + '      , AA.ACCNO                 ACCNO                                                                       '
                + '      , AA.FIS_DTE               FIS_DTE                                                                     '
//              + '      , AA.SLP_CD                                                                                            '
//              + '      , AA.BIL_NO                                                                                            '
                + '      , AA.SLPNO                 SLPNO                                                                       '
                + '      , AA.SVG_TRSNM             SVG_TRSNM                                                                   '
                + '      , AA.D_MONY                D_MONY                                                                      '
                + '      , AA.C_MONY                C_MONY                                                                      '
                + '      , BB.TITLE                 COMMENTS                                                                    '
                + '  FROM                                                                                                       '
                + ' (SELECT A.FUNDS_KND_CD           FUNDS_KND_CD,                                                              '
                + '         A.SVG_CD                 SVG_CD      ,                                                              '
                + '         A.BNK_CD                 BNK_CD      ,                                                              '
                + '         A.SEQNO                  SEQNO    ,                                                                 '
                + '         C.ACCNO                  ACCNO    ,                                                                 '
                + '         A.FIS_DTE                FIS_DTE  ,                                                                 '
                + '         SUBSTRING(A.SLPNO, 9, 1) SLP_CD,                                                                    '
                + '         SUBSTRING(A.SLPNO,10, 3) BIL_NO,                                                                    '
                + '         A.SLPNO                  SLPNO    ,                                                                 '
                + '         B.CODNAME                SVG_TRSNM,                                                                 '
                + '         SUM(ISNULL(A.D_MONY,0))  D_MONY,                                                                    '
                + '         SUM(ISNULL(A.C_MONY,0))  C_MONY                                                                     '
                + '    FROM GCMSVTMT A, CCCODEST B, GCMSVMBT C                                                                  '
                + '   WHERE A.FUNDS_KND_CD LIKE rtrim(:i_FUNDS_KND_CD) + ''%''                                                  '
                + '     AND A.SVG_CD       LIKE rtrim(:i_SVG_CD      ) + ''%''                                                  '
                + '     AND A.BNK_CD       LIKE rtrim(:i_BNK_CD      ) + ''%''                                                  '
                + '     AND A.SEQNO        LIKE rtrim(:i_SEQNO       ) + ''%''                                                  '
                + '     AND ( (CONVERT(NUMERIC, A.SVG_TRS_CD) <= 4) OR                                                          '
                + '           (CONVERT(NUMERIC, A.SVG_TRS_CD) IN (8, 11)))                                                      '
                + '     AND A.FIS_DTE BETWEEN :i_FROM_DTE AND :i_TO_DTE                                                         '
                + '     AND A.SLPNO  > ''0''                                                                                    '
                + '     AND B.CCD          = A.SVG_TRS_CD                                                                       '
                + '     AND B.CODEGUBN     = ''109''                                                                            '
                + '     AND C.FUNDS_KND_CD = A.FUNDS_KND_CD                                                                     '
                + '     AND C.SVG_CD       = A.SVG_CD                                                                           '
                + '     AND C.BNK_CD       = A.BNK_CD                                                                           '
                + '     AND C.SEQNO        = A.SEQNO                                                                            '
                + 'GROUP BY A.FUNDS_KND_CD, A.SVG_CD, A.BNK_CD, A.SEQNO,                                                        '
                + '         C.ACCNO, A.FIS_DTE , SUBSTRING(A.SLPNO, 9, 1), SUBSTRING(A.SLPNO,10, 3), A.SLPNO, B.CODNAME) AA, (  '
                + 'SELECT A.FIS_DTE, A.SLP_CD, A.BIL_NO, B.TITLE, A.FUNDS_KND_CD, A.BNK_CD, A.ACCNO                             '
                + 'FROM GCSLIPFT AS A ,                                                                                         '
                + '(  SELECT FIS_DTE, SLP_CD, BIL_NO, MAX(TITLE) AS TITLE FROM GCSLIPFT                                         '
                + '    WHERE FIS_DTE BETWEEN :i_FROM_DTE1 AND :i_TO_DTE1                                                          '
                + '      AND ACCT_CD = ''11113''                                                                                '
                + ' GROUP BY FIS_DTE, SLP_CD, BIL_NO) AS B                                                                      '
                + 'WHERE A.FIS_DTE = B.FIS_DTE                                                                                  '
                + '  AND A.SLP_CD = B.SLP_CD                                                                                    '
                + '  AND A.BIL_NO = B.BIL_NO                                                                                    '
                + '  AND A.FIS_DTE BETWEEN :i_FROM_DTE2 AND :i_TO_DTE2                                                            '
                + '  AND A.ACCT_CD = ''11113''                                                                                  '
                + 'GROUP BY A.FIS_DTE, A.SLP_CD, A.BIL_NO, B.TITLE, A.FUNDS_KND_CD, A.BNK_CD, A.ACCNO ) BB                      '
                + 'WHERE AA.FIS_DTE = BB.FIS_DTE                                                                                '
                + 'AND AA.SLP_CD = BB.SLP_CD                                                                                    '
                + 'AND AA.BIL_NO = BB.BIL_NO                                                                                    '
                + 'AND AA.FUNDS_KND_CD = BB.FUNDS_KND_CD                                                                        '
                + 'AND AA.BNK_CD = BB.BNK_CD                                                                                    '
                + 'AND AA.ACCNO = BB.ACCNO                                                                                      ';
}

{ // 2020.05.14 품명(COMMENTS)은 전표를 뒤져서 해당 전표의 건명을 가져오는것으로 변경
      SQL.Text := ' SELECT    A.FUNDS_KND_CD           FUNDS_KND_CD,             '
         + '           A.SVG_CD                 SVG_CD      ,             '
         + '           A.BNK_CD                 BNK_CD      ,             '
         + '           A.SEQNO                  SEQNO    ,                '
         + '           C.ACCNO                  ACCNO    ,                '
         + '           A.FIS_DTE                FIS_DTE  ,                '
         + '           A.SLPNO                  SLPNO    ,                '
         + '           B.CODNAME                SVG_TRSNM,                '
         + '           SUM(ISNULL(A.D_MONY,0))  D_MONY,                   '
         + '           SUM(ISNULL(A.C_MONY,0))  C_MONY,                   '
         + '           A.COMMENTS               COMMENTS                  '   // 2020.05.06 세미샘 요청....품명 추가.....
         + '      FROM GCMSVTMT A, CCCODEST B, GCMSVMBT C                 '
         + '     WHERE A.FUNDS_KND_CD LIKE rtrim(:i_FUNDS_KND_CD) + ''%'' '
         + '       AND A.SVG_CD       LIKE rtrim(:i_SVG_CD      ) + ''%'' '
         + '       AND A.BNK_CD       LIKE rtrim(:i_BNK_CD      ) + ''%'' '
         + '       AND A.SEQNO        LIKE rtrim(:i_SEQNO       ) + ''%'' '
         + '       AND ( (CONVERT(NUMERIC, A.SVG_TRS_CD) <= 4) OR         '
         + '             (CONVERT(NUMERIC, A.SVG_TRS_CD) IN (8, 11)))     '
         + '       AND A.FIS_DTE BETWEEN :i_FROM_DTE AND :i_TO_DTE        '
         + '       AND A.SLPNO  > ''0''                                   '
         + '       AND B.CCD          = A.SVG_TRS_CD                      '
         + '       AND B.CODEGUBN     = ''109''                           '
         + '       AND C.FUNDS_KND_CD = A.FUNDS_KND_CD                    '
         + '       AND C.SVG_CD       = A.SVG_CD                          '
         + '       AND C.BNK_CD       = A.BNK_CD                          '
         + '       AND C.SEQNO        = A.SEQNO                           '
         + '     GROUP BY A.FUNDS_KND_CD, A.SVG_CD, A.BNK_CD, A.SEQNO,    '
         + '              C.ACCNO, A.FIS_DTE , A.SLPNO, B.CODNAME, A.COMMENTS ';
}

      Parameters.ParamByName('i_FUNDS_KND_CD').Value := ed_Kind.Text;
      Parameters.ParamByName('i_SVG_CD').Value       := ed_save.Text;
      Parameters.ParamByName('i_BNK_CD').Value       := ed_bank.Text;
      Parameters.ParamByName('i_SEQNO').Value        := ed_seqno.Text;
      Parameters.ParamByName('i_FROM_DTE').Value     := FormatDateTime('YYYYMMDD', dtp_from.Date);
      Parameters.ParamByName('i_TO_DTE').Value       := FormatDateTime('YYYYMMDD', dtp_to.Date);
      Parameters.ParamByName('i_FROM_DTE1').Value    := FormatDateTime('YYYYMMDD', dtp_from.Date);
      Parameters.ParamByName('i_TO_DTE1').Value      := FormatDateTime('YYYYMMDD', dtp_to.Date);
//      Parameters.ParamByName('i_FROM_DTE2').Value := FormatDateTime('YYYYMMDD', dtp_from.Date);
//      Parameters.ParamByName('i_TO_DTE2').Value := FormatDateTime('YYYYMMDD', dtp_to.Date);

      Open;
      First;
      EnableControls;
   end;

   Screen.Cursor := crDefault;

   if CDSet1.Eof then
   begin
      MessageDlg('거래내역이 없습니다.', mtWarning, [mbOK], 0);
      CDSet1.Close;
   end;

   combx_accno.SetFocus;
end;

procedure TGC3150S.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGC3150S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC3150S := nil;
end;

procedure TGC3150S.ed_kindChange(Sender: TObject);
begin
   dblCombx_funds_knd.KeyValue := ed_Kind.Text;
end;

procedure TGC3150S.combx_accnoDropDown(Sender: TObject);
begin
   (*자금종류, 계정과목, 예금종목, 예치기관입력에 해당되는
     모든 계좌번호를 계좌번호 콤보박스에 보여준다
     - 함수위치 : mUtils *)
   ed_seqno.Text := '';
   SelectAccnoList(combx_accno,
      Trim(ed_kind.Text),
      Trim(ed_save.Text),
      Trim(ed_bank.Text),
      ed_seqno.Text);

end;

procedure TGC3150S.combx_accnoKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      bbt_selectClick(Sender);
end;

procedure TGC3150S.combx_accnoChange(Sender: TObject);
begin
   CDSet2.Close;
   CDSet1.Close;

   ed_seqno.Text := '';
   if Trim(combx_accno.Text) = '' then
   begin
      ed_kind.Text := '';
      ed_save.Text := '';
      ed_bank.Text := '';
      Exit;
   end;

   (*DisplayAccInfo 함수 - mUtil에 선언
     계좌번호에 대한 계좌 등록내역을 조회하여
     1건이면 바로 콤보박스에 셋팅하고, 여러건일 경우 그리드에 표시한다*)
   DisplayAccInfo(Self,
      combx_accno.Text,
      ed_kind,
      ed_Save,
      ed_Bank,
      ed_seqno,
      nil,
      sgd_accnolist,
      '',
      True);
end;

procedure TGC3150S.sgd_accnolistDblClick(Sender: TObject);
begin
   with sgd_accnolist do
   begin
      ed_kind.Text := Cells[6, Row];
      ed_save.Text := Cells[8, Row];
      ed_bank.Text := Cells[9, Row];
      ed_seqno.Text := Cells[5, Row];
      sgd_accnolist.Visible := False;
   end;
end;

procedure TGC3150S.sgd_accnolistKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      sgd_accnolistDblClick(Sender);
end;

procedure TGC3150S.CDSet1AfterClose(DataSet: TDataSet);
begin
   CDSet2.Close;
end;

procedure TGC3150S.dtp_fromChange(Sender: TObject);
begin
   CDSet2.Close;
   CDSet1.Close;
end;

procedure TGC3150S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   (* Enter 키를 Down시 TAB키처럼 이동함..
        (단, 계좌번호그리드는 제외함.... )    *)
   if Key = VK_RETURN then
      if ActiveControl.Handle <> sgd_accnolist.Handle then
         PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC3150S.ed_BankChange(Sender: TObject);
begin
   dblCombx_Bank.KeyValue := ed_Bank.Text;
end;

procedure TGC3150S.ed_SaveChange(Sender: TObject);
begin
   dblCombx_Save.KeyValue := ed_Save.Text;
end;

procedure TGC3150S.dblcombx_funds_kndClick(Sender: TObject);
begin
   ed_Kind.Text := dblCombx_funds_knd.KeyValue;
end;

procedure TGC3150S.dblcombx_saveClick(Sender: TObject);
begin
   ed_Save.Text := dblCombx_Save.KeyValue;
end;

procedure TGC3150S.dblcombx_BankClick(Sender: TObject);
begin
   ed_Bank.Text := dblCombx_Bank.KeyValue;
end;

procedure TGC3150S.sgd_accnolistExit(Sender: TObject);
begin
   sgd_accnoList.Visible := False;
end;

// 금액합계

procedure TGC3150S.CDSet1AfterOpen(DataSet: TDataSet);
var
   tempData: TADOQuery;
   iLp: Integer;
   C_sum, D_sum: Double;
begin
   C_sum := 0;
   D_sum := 0;

   Static1.Caption := Format('%m', [D_sum]);
   Static2.Caption := Format('%m', [C_sum]);

   if CDSet1.Eof then
      Exit;

   try
      tempData := TADOQuery.Create(CDSet1);
      tempData.Clone(CDSet1);

      tempData.First;
      for iLp := 1 to tempData.RecordCount do
      begin
         C_sum := C_sum + tempData.FieldByName('C_mony').AsFloat;
         D_sum := D_sum + tempData.FieldByName('D_mony').AsFloat;
         tempData.Next;
      end;

   finally
      tempData.Destroy;
      Static1.Caption := Format('%m', [D_sum]);
      Static2.Caption := Format('%m', [C_sum]);
   end;
end;

procedure TGC3150S.FormCreate(Sender: TObject);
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

procedure TGC3150S.DS1DataChange(Sender: TObject; Field: TField);
begin
   if CDSet1.Eof then
      Exit;

   with CDSet2 do
   begin
      DisableControls;
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT A.FIS_DTE             FIS_DTE ,                   '
         + '        A.SLP_CD              SLP_CD  ,                   '
         + '        A.BIL_NO              SEQNO   ,                   '
         + '        A.ROWNO               ROWNO   ,                   '
         + '        A.ACCT_CD             ACCT_CD,                    '
         + '        ISNULL(A.D_MONY, 0)   D_MONY  ,                   '
         + '        ISNULL(A.C_MONY, 0)   C_MONY  , 		               '
         + '        A.FUNDS_CD            FUNDS_CD,                   '
         + '        A.ACCNO               ACCNO   ,                   '
         + '        A.SLP_ACT_CD          SLP_ACT_CD, 		             '
         + '        A.SDTE                SDTE    ,                   '
         + '        A.EDTE                EDTE    ,                   '
         + '        A.COMMENTS            COMMENTS ,                  '
         + '        A.SVG_TRS_CD          SVG_TRS_CD,                 '
         + '        A.MGTITEM1            MGTITEM1  ,                 '
         + '        B.FUNDS_KND_CD        ACC_FUNDS_KND_CD,           '
         + '        B.ACCT_CD             ACC_ACCT_CD,                '
         + '        B.SVG_CD              ACC_SVG_CD  ,               '
         + '        B.BNK_CD              ACC_BANK_CD ,               '
         + '        B.SEQNO               ACC_SEQNO   ,               '
         + '        A.HOSPI               HOSPI       ,               '
         + '        A.DEPT_CD             DEPT_CD                     '
         + '   FROM GCSLIPFT A, GCMSVMBT B                            '
         + '  WHERE B.FUNDS_KND_CD =* A.FUNDS_KND_CD	                 '
         + '    AND B.ACCNO        =* A.ACCNO                         '
         + '    AND B.BNK_CD       =* A.BNK_CD                        '
         + '    AND B.SEQNO        =* A.MGTNO    	                   '
         + '    AND B.ACCT_CD      =* A.ACCT_CD   	                   '
         + '    AND A.FIS_DTE      = :i_FIS_DTE                       '
         + '    AND A.SLP_CD       = :i_SLP_CD                        '
         + '    AND A.BIL_NO    BETWEEN :i_FROM_SEQNO AND :i_TO_SEQNO '
         + '  ORDER BY FIS_DTE, SLP_CD, SEQNO, ROWNO	                 ';

      Parameters.ParamByName('i_FIS_DTE').Value := CDSet1.FieldByName('FIS_DTE').Value;
      Parameters.ParamByName('i_SLP_CD').Value := Copy(CDSet1.FieldByName('SLPNO').Value, 9, 1);
      Parameters.ParamByName('i_FROM_SEQNO').Value := Copy(CDSet1.FieldByName('SLPNO').Value, 10, 3);
      Parameters.ParamByName('i_TO_SEQNO').Value := Copy(CDSet1.FieldByName('SLPNO').Value, 10, 3);
      Open;
      EnableControls;
   end;
end;

procedure TGC3150S.DBGrid2DblClick(Sender: TObject);
begin
   if Self.CDSet1.Active then
      GC1100S.GCSLIPFTView(CDSet1.FieldByName('SLPNO').AsString);
end;

procedure TGC3150S.DBGrid2TitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

procedure TGC3150S.DBGrid1TitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

procedure TGC3150S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_from, dtp_to);
end;

procedure TGC3150S.RzBitBtn1Click(Sender: TObject);
var
   r, c: Integer;

   x_filename: string;
begin

   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;
   CDSToExcel(CDSet1);
     //
     //
     //
{
     try
        Screen.Cursor := crHourglass;     
        bbt_select.Click;

        Sleep(1000);
     finally
            Screen.Cursor := crDefault;
     end;



     AdvColumnGrid1.RowCount := CDSet1.RecordCount + 1;
     AdvColumnGrid1.ColCount := DBGrid2.Columns.Count;

     for c := 1 to DBGrid2.Columns.Count - 1 do begin
         AdvColumnGrid1.Cells[c, 0] := DBGrid2.Columns[c].Title.Caption;
     end;

     CDSet1.First;
     for r := 1 to CDSet1.RecordCount - 1 do begin
         for c := 0 to DBGrid2.Columns.Count - 1 do begin
             AdvColumnGrid1.Cells[c, r] := DBGrid2.Columns[c].Field.AsString;
         end;

         CDSet1.Next;
     end;


     SaveDialog1.FileName := combx_accno.Text + '(' + FormatDateTime('YYYYMMDD', dtp_from.Date) + '~' + FormatDateTime('YYYYMMDD', dtp_to.Date) + ').xls';
     if SaveDialog1.Execute then begin

        x_filename := SaveDialog1.FileName;

        try
           AdvColumnGrid1.SaveToXLS(x_filename);
        finally
        end;

        ShellExecute(handle, PChar('OPEN'), PChar(x_filename), '', '', SW_SHOW);
     end;
}
end;

end.
