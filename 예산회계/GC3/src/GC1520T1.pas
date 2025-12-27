unit GC1520T1;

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
   DBGrids,
   Db,
   DBClient,
   StdCtrls,
   Buttons,
   ComCtrls,
   ExtCtrls,
   ADODB;

type
   TGC1520S1 = class(TForm)
      Panel1: TPanel;
      Label1: TLabel;
      Panel2: TPanel;
      bbt_exit: TBitBtn;
      DS_Pay: TDataSource;
      DBGrid1: TDBGrid;
      sttxt_totPyAmt: TStaticText;
      sttxt_totInWon: TStaticText;
      bbt_trs: TBitBtn;
      Label9: TLabel;
      dtp_PyDt: TDateTimePicker;
      combx_JobType: TComboBox;
      bbt_select: TBitBtn;
      CDSetPay: TADOQuery;
      CDSetPayPY_DT: TStringField;
      CDSetPayPY_YYMM: TStringField;
      CDSetPayACCT_CD: TStringField;
      CDSetPayCD_YN: TStringField;
      CDSetPayTITLE: TStringField;
      CDSetPayINWON: TBCDField;
      CDSetPayPY_AMT: TBCDField;
      CDSetPayAC_AMT: TBCDField;
      CDSetPayAC_ROW: TIntegerField;
      CDSetPayCC_ACCT: TStringField;
      CDSetPayCC_AMT: TBCDField;
      CDSetPayCC_ROW: TIntegerField;
      CDSetPayDD_ACCT: TStringField;
      CDSetPayDD_AMT: TBCDField;
      CDSetPayDD_ROW: TIntegerField;
      CDSetPaySLPNO: TStringField;
      CDSetPaySLP_REGDTE: TStringField;
      CDSetPayHOSPI: TStringField;
      CDSetPayPART: TStringField;
      CDSetPaycahospi: TStringField;
      CDSetPayLuhospi: TStringField;
      CDSetPayLuCC_Acct: TStringField;
      CDSetPayLuAcct_cd: TStringField;
      CDSetPayLuDD_Acct: TStringField;
      procedure bbt_selectClick(Sender: TObject);
      procedure CDSetPayAfterOpen(DataSet: TDataSet);
      procedure CDSetPayAfterClose(DataSet: TDataSet);
      procedure bbt_trsClick(Sender: TObject);
      procedure bbt_exitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC1520S1: TGC1520S1;

implementation

uses GCCommon,
   mUtils,
   GC1520T,
   gca_p_20,
   GCCmnDMT;

{$R *.DFM}

procedure TGC1520S1.bbt_selectClick(Sender: TObject);
var
   rc: Longint;
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      (* RPC위치 : gca_p_20_c.pas  (gca_p_22.pc)  *)
      rc := gca_p_selGCSLPAYT(DateToStr2(dtp_PyDt.Date),
         '',                                      (*전체사업장 *)
         IntToStr(combx_JobType.ItemIndex + 1));

      if rc = (-1403) then
         dtp_PyDt.SetFocus
      else
         if rc = 0 then
      begin
         MessageDlgTimer('급여자료 조회시 오류가 발생하였습니다.');
         Exit;
      end
      else
      begin
         with CDSetPay do
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT A.PY_DT                             PY_DT   ,                           '
               + '        A.PY_YYMM                           PY_YYMM ,                           '
               + '        A.ACCT_CD                           ACCT_CD ,                           '
               + '        (case A.ACCT_CD WHEN ''11113'' THEN ''C'' else MAX(B.CD_YN) END) CD_YN, '
               + '        (case (SIGN(SUM(A.INWON)-1))  WHEN 1 THEN MIN(A.TITLE) + ''외'' + CONVERT(VARCHAR,SUM(A.INWON)-1) + ''건'' '
               + '                                             else MIN(A.TITLE) END) TITLE ,     '
               + '        SUM(A.INWON)                        INWON   ,                           '
               + '        ISNULL(SUM(A.PY_AMT), 0)            PY_AMT  ,                           '
               + '        ISNULL(SUM(A.AC_AMT), 0)            AC_AMT  ,                           '
               + '        MAX(A.AC_ROW    )                   AC_ROW  ,                           '
               + '        MAX(A.CC_ACCT   )                   CC_ACCT ,                           '
               + '        ISNULL(SUM(A.CC_AMT), 0)            CC_AMT  ,                           '
               + '        MAX(A.CC_ROW)                       CC_ROW  ,                           '
               + '        MAX(A.DD_ACCT)                      DD_ACCT ,                           '
               + '        ISNULL(SUM(A.DD_AMT), 0)            DD_AMT  ,                           '
               + '        MAX(A.DD_ROW)                       DD_ROW  ,                           '
               + '        MAX(A.SLPNO)                        SLPNO   ,                           '
               + '        MAX(A.SLP_REGDTE)                   SLP_REGDTE,                         '
               + '        MAX(A.HOSPI)                        HOSPI,                              '
               + '        (case MAX(A.PART) WHEN ''1'' THEN ''일반직''                            '
               + '                          WHEN ''2'' THEN ''전공직''                            '
               + '                          WHEN ''3'' THEN ''교수직''                            '
               + '                          WHEN ''4'' THEN ''단시간'' END) PART                  '
               + '   FROM GCSLPAYT A, GCCACCTT B                                                  '
               + '  WHERE A.PY_DT  LIKE rtrim(''' + DateToStr2(dtp_PyDt.Date) + ''') + ''%''          '
               + '    AND A.PART   LIKE rtrim(''' + IntToStr(combx_JobType.ItemIndex + 1) + ''')+''%'' '
               + '    AND ISNULL(A.SLPNO, ''0'') > (case (''*'') WHEN '''' THEN ''0'' else '' '' END) '
               + '    AND B.ACCT_CD  = A.ACCT_CD                                                  '
               + '  GROUP BY A.PY_DT, A.PY_YYMM, A.ACCT_CD                                        ';
            Open;
         end;
      end;

   finally
      HideWait;
   end;
end;

procedure TGC1520S1.CDSetPayAfterOpen(DataSet: TDataSet);
var
   tmpCDSet: TADOQuery;
   totPyAmt, totInWon: Double;
begin
   tmpCDSet := nil;
   totPyAmt := 0;
   totInWon := 0;

   try
      if CDSetPay.Eof then
         Exit;

      (* 총급여정산액과 급여에 대한 당좌예산 정산금액 계산하여 하단에 보여준다 *)
      tmpCDSet := TADOQuery.Create(CDSetPay);
      tmpCDSet.Clone(CDSetPay);
      tmpCDSet.First;
      while not (tmpCDSet.EOF) do
      begin
         if tmpCDSet.FieldByName('CD_YN').AsString = 'D' then
            totInWon := totInWon + To_Number(tmpCDSet.FieldByName('INWON').AsString);

         if tmpCDSet.FieldByName('CD_YN').AsString = 'D' then
            totPyAmt := totPyAmt + tmpCDSet.FieldByName('PY_AMT').AsFloat
         else
            if tmpCDSet.FieldByName('CD_YN').AsString = 'C' then
            totPyAmt := totPyAmt - tmpCDSet.FieldByName('PY_AMT').AsFloat;

         tmpCDSet.Next;
      end;

      sttxt_totInWon.Caption := FormatFloat('#,##0', totInWon) + '명';
      sttxt_totPyAmt.Caption := FloatToStrF(totPyAmt, ffCurrency, 16, 0);

   finally
      tmpCDSet := nil;
   end;
end;

procedure TGC1520S1.CDSetPayAfterClose(DataSet: TDataSet);
begin
   sttxt_totInWon.Caption := '';
   sttxt_totPyAmt.Caption := '';
end;

procedure TGC1520S1.bbt_trsClick(Sender: TObject);
begin
   Close;
   (* 급여자동결의  *)
   CreateChildForm(TForm(GC1520S), TGC1520S);
end;

procedure TGC1520S1.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1520S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

end.

