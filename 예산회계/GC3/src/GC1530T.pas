unit GC1530T;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics,
   Controls, Forms   , Dialogs , myDialogs, Grids   ,
   DBGrids , ComCtrls, StdCtrls, Buttons  , DBCtrls ,
   ExtCtrls, Db      , DBClient, ADODB    , Variants,
   Menus;

type
   TGC1530S = class(TForm)
      Panel5: TPanel;
      ps_Data: TPageControl;
      ts_Pout: TTabSheet;
      Panel8: TPanel;
      Panel3: TPanel;
      Label7: TLabel;
      Label2: TLabel;
      dtp_FisDte: TDateTimePicker;
      sttxt_totACE: TStaticText;
      sttxt_totTrs: TStaticText;
      sttxt_totReturn: TStaticText;
      ts_Trs: TTabSheet;
      DBGrid2: TDBGrid;
      Panel4: TPanel;
      Label3: TLabel;
      PnlD_MONY: TPanel;
      PnlC_MONY: TPanel;
      pn_SlpNo: TPanel;
      Panel1: TPanel;
      Label1: TLabel;
      Label5: TLabel;
      dtp_FisMonth: TDateTimePicker;
      ed_Hospi: TEdit;
      dblcombx_hospi: TDBLookupComboBox;
      bbt_select: TBitBtn;
      Panel2: TPanel;
      bbt_exit: TBitBtn;
      bbt_trs: TBitBtn;
      bbt_Delete: TBitBtn;
      bbt_Excel: TBitBtn;
      DataSource1: TDataSource;
      DS_Trs: TDataSource;
      CDSetPout: TADOQuery;
      CDSetPoutACCT_CD: TStringField;
      CDSetPoutPRE_TOT: TBCDField;
      CDSetPoutCURR_ADD: TBCDField;
      CDSetPoutCURR_DIS: TBCDField;
      CDSetPoutAVE_PRC: TBCDField;
      CDSetPoutAVE_RETURN: TBCDField;
      CDSetPoutAVE_RETURN1: TBCDField;
      CDSetPoutSLPNO: TStringField;
      CDSetPoutROWNO: TIntegerField;
      CDSetPoutCURR_TOT: TBCDField;
      CDSetPoutAVE_MONY: TBCDField;
      CDSetPoutFLAG: TStringField;
      CDSetPoutLuAcct_cd: TStringField;
      CDSetPoutDEPT_CD: TStringField;
      CDSetPoutDEPT_NM: TStringField;
      CDSetTrs: TADOQuery;
      CDSetTrsCaRowNo: TIntegerField;
      CDSetTrsLuHOSPI: TStringField;
      CDSetTrsLuACCT_CD: TStringField;
      CDSetTrsFIS_DTE: TStringField;
      CDSetTrsSLP_CD: TStringField;
      CDSetTrsSEQNO: TStringField;
      CDSetTrsROWNO: TIntegerField;
      CDSetTrsHOSPI: TStringField;
      CDSetTrsVALID: TStringField;
      CDSetTrsDET_REQ_NO: TStringField;
      CDSetTrsBUD_AGRE_NO: TStringField;
      CDSetTrsACCT_CD: TStringField;
      CDSetTrsDEPT_CD: TStringField;
      CDSetTrsCOST_UNT: TStringField;
      CDSetTrsOCC_DTE: TStringField;
      CDSetTrsREGDTE: TStringField;
      CDSetTrsREG_USR: TStringField;
      CDSetTrsUPDT_DTE: TStringField;
      CDSetTrsUPDTPS: TStringField;
      CDSetTrsFUNDS_KND_CD: TStringField;
      CDSetTrsD_MONY: TBCDField;
      CDSetTrsC_MONY: TBCDField;
      CDSetTrsFUNDS_CD: TStringField;
      CDSetTrsRPLC_SLPNO: TStringField;
      CDSetTrsSLP_ACT_CD: TStringField;
      CDSetTrsTITLE: TStringField;
      CDSetTrsVENDOR: TStringField;
      CDSetTrsBNK_CD: TStringField;
      CDSetTrsACCNO: TStringField;
      CDSetTrsMGTNO: TStringField;
      CDSetTrsBIL_CD: TStringField;
      CDSetTrsBIL_NO: TStringField;
      CDSetTrsCUR_CD: TStringField;
      CDSetTrsEXC_RAT: TBCDField;
      CDSetTrsSDTE: TStringField;
      CDSetTrsEDTE: TStringField;
      CDSetTrsCOMMENTS: TStringField;
      CDSetTrsSVG_TRS_CD: TStringField;
      CDSetTrsMGTITEM1: TStringField;
      CDSetTrsMGTITEM2: TStringField;
      CDSetTrsMGTITEM3: TStringField;
      CDSetTrsCHECK_NO: TStringField;
      CDSetDisp: TADOQuery;
      StringField1: TStringField;
      BCDField1: TBCDField;
      BCDField2: TBCDField;
      BCDField3: TBCDField;
      BCDField4: TBCDField;
      BCDField5: TBCDField;
      BCDField6: TBCDField;
      StringField2: TStringField;
      IntegerField1: TIntegerField;
      BCDField7: TBCDField;
      BCDField8: TBCDField;
      StringField3: TStringField;
      StringField4: TStringField;
      DBGrid1: TDBGrid;
      DataSource2: TDataSource;
      pl_deptmony: TPanel;
      DBGrid5: TDBGrid;
      Panel7: TPanel;
      Panel9: TPanel;
      BitBtn1: TBitBtn;
    CDSetDispAVE_MOVE: TBCDField;
    CDSetPoutAVE_PRC2: TBCDField;
    sttxt_totReturn1: TStaticText;
    sttxt_totmov: TStaticText;
    CDSetDispAVE_MONY_TO: TBCDField;
    sttxt_totMony: TStaticText;
      procedure CDSetTrsCalcFields(DataSet: TDataSet);
      procedure CDSetTrsAfterOpen(DataSet: TDataSet);
      procedure bbt_selectClick(Sender: TObject);
      procedure bbt_trsClick(Sender: TObject);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure CDSetPoutAfterClose(DataSet: TDataSet);
      procedure FormShow(Sender: TObject);
      procedure bbt_exitClick(Sender: TObject);
      procedure dtp_FisMonthKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure ed_HospiChange(Sender: TObject);
      procedure dblcombx_hospiClick(Sender: TObject);
      procedure dtp_FisMonthChange(Sender: TObject);
      procedure CDSetPoutAfterOpen(DataSet: TDataSet);
      procedure CDSetPoutave_monySetText(Sender: TField; const Text: string);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure CDSetPoutave_prcSetText(Sender: TField; const Text: string);
      procedure CDSetPoutave_prcChange(Sender: TField);
      procedure CDSetPoutBeforeInsert(DataSet: TDataSet);
      procedure FormCreate(Sender: TObject);
      procedure CDSetPoutAfterEdit(DataSet: TDataSet);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
      procedure DBGrid1ColEnter(Sender: TObject);
      procedure DBGrid5ColEnter(Sender: TObject);
      procedure DBGrid5KeyPress(Sender: TObject; var Key: Char);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
    procedure CDSetDispCalcFields(DataSet: TDataSet);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC1530S: TGC1530S;

implementation

uses GCCMNDMT, GCCommon, mUtils, gca_p_20;

{$R *.DFM}

procedure TGC1530S.CDSetTrsCalcFields(DataSet: TDataSet);
begin
   if CDSetTrs.RecNo > 0 then
      CDSetTrs.FieldByName('CaRowNo').Value := CDSetTrs.RecNo
   else
      CDSetTrs.FieldByName('CaRowNo').Value := CDSetTrs.RecordCount;
end;

procedure TGC1530S.CDSetTrsAfterOpen(DataSet: TDataSet);
var
   wADOQuery: TADOQuery;
   totDAmt, totCAmt: Double;
begin
   wADOQuery := nil;
   try
      if CDSetTrs.Eof then
         Exit;

      (* 가전표 차변/대변 합계 구하기 *)
      wADOQuery := TADOQuery.Create(CDSetTrs);
      wADOQuery.Clone(CDSetTrs);
      wADOQuery.First;
      totDAmt := 0;
      totCAmt := 0;
      while not wADOQuery.Eof do
      begin
         totDAmt := totDAmt + wADOQuery.FieldByName('d_mony').AsFloat;
         totCAmt := totCAmt + wADOQuery.FieldByName('c_mony').AsFloat;
         wADOQuery.Next;
      end;

      pnlD_Mony.Caption := FloatToStrF(totDAmt, ffCurrency, 16, 0);
      pnlC_Mony.Caption := FloatToStrF(totCAmt, ffCurrency, 16, 0);

   finally
      wADOQuery := nil;
   end;
end;

procedure TGC1530S.bbt_selectClick(Sender: TObject);
var
   wFIS_YR, wFIS_MON, wS_DTE, wE_DTE, wHOSPI: string;
begin
   // 계정별 조회화면과.
   // 계정별, 부서별 데이터 편집화면을 별도로 쿼리함.
   // 회계쪽데이터는 계정별로만 display하고..
   // 구매재고쪽자료와 예산쪽 자료는 부서별 관리를 해야하므로....
   try
      Showwait(001);
      Application.ProcessMessages;

      // 조건값
      wFIS_YR  := Copy(DateToStr2(dtp_FisMonth.Date), 1, 4);
      wFIS_MON := Copy(DateToStr2(dtp_FisMonth.Date), 5, 2);
      wS_DTE := wFIS_YR + '-' + wFIS_MON + '-' + '01';
      wE_DTE := wFIS_YR + '-' + wFIS_MON + '-' + '31';
      wHOSPI := ed_Hospi.Text;

      with CDSetPout do
      begin
         if ed_Hospi.Text = '' then
            LockType := ltReadOnly
         else
            LockType := ltBatchOptimistic;

         DisableControls;
         Close;
         Sql.Clear;  //DBGrid5
         SQL.Text := 'SELECT ISNULL(AA.ACCT_CD, '' '')                                           ACCT_CD     ,    ' + #13#10
            + '       ISNULL(AA.PRE_TOT ,0)                                                      PRE_TOT     ,    ' + #13#10
            + '       ISNULL(AA.CURR_ADD,0)                                                      CURR_ADD    ,    ' + #13#10
            + '       ISNULL(AA.CURR_DIS,0)                                                      CURR_DIS    ,    ' + #13#10
            //2017.04.21 이동불출액이 분리되지않는 본원형태
            + '       ISNULL(BB.AVE_PRC,     ISNULL(ROUND(FF.AVE_PRC,0),0))                      AVE_PRC     ,    '  + #13#10
            //2017.04.25 이동불출액을 뺀금액을 표기해보자 단위가 안맞는다 시도하지말자.-start
            //+ '        ISNULL(ROUND(FF.AVE_PRC,0),0) -ISNULL(FF.AVE_MOVE, 0)                   AVE_PRC     ,    '  + #13#10
            //+ '       ISNULL(FF.AVE_PRC , 0) -ISNULL(FF.AVE_MOVE, 0)                           AVE_PRC     ,    '  + #13#10
            //+ '       ISNULL(AA.CURR_DIS,0) - ISNULL(FF.AVE_MOVE, 0)                           AVE_PRC     ,    '  + #13#10
            //2017.04.25 이동불출액을 뺀금액을 표기해보자 단위가 안맞는다 시도하지말자.-end
            + '       ISNULL(FF.AVE_MOVE, 0)                                                     AVE_MOVE    ,    ' + #13#10
            + '       ISNULL(BB.AVE_RETURN,  ISNULL(ROUND(FF.AVE_RETURN,0),0))                   AVE_RETURN  ,    ' + #13#10
            + '       ISNULL(BB.AVE_RETURN1, ISNULL(GG.AVE_RETURN1,0))                           AVE_RETURN1 ,    ' + #13#10
            + '       BB.SLPNO                                                                   SLPNO       ,    ' + #13#10
            + '       BB.ROWNO                                                                   ROWNO       ,    ' + #13#10
            + '       ISNULL(case BB.SLPNO WHEN NULL THEN (AA.CURR_TOT + ISNULL(BB.AVE_PRC, 0))                   ' + #13#10
            + '                                      else  AA.CURR_TOT END, 0)                   CURR_TOT    ,    ' + #13#10
            //2017.04.21 이동불출액이 분리되지않는 본원형태
            //+ '       ISNULL(BB.CALC_AVE, ISNULL(ROUND(FF.AVE_PRC,0)+ROUND(FF.AVE_RETURN,0)+GG.AVE_RETURN1, 0))    AVE_MONY    ,    ' + #13
            //2017.04.25 이동불출액을 뺀금액을 표기해보자  원단위가 안맞음..시도하지말자.. -start
            //+ '      ISNULL(BB.CALC_AVE, ISNULL(FF.AVE_PRC,0) - ISNULL(FF.AVE_MOVE, 0)+ROUND(FF.AVE_RETURN,0)+GG.AVE_RETURN1, 0))        AVE_MONY    ,    ' + #13#10
            //2017.04.25 이동불출액을 뺀금액을 표기해보자  원단위가 안맞음..시도하지말자.. -end
            //+ '       ISNULL(BB.CALC_AVE, ISNULL(ROUND(ISNULL(AA.CURR_DIS,0) - ISNULL(FF.AVE_MOVE, 0),0)+ROUND(FF.AVE_RETURN,0)+GG.AVE_RETURN1, 0))    AVE_MONY    ,    ' + #13
            + '       ISNULL(BB.CALC_AVE, ISNULL(ROUND(FF.AVE_PRC,0) - ISNULL(FF.AVE_MOVE, 0) +ROUND(FF.AVE_RETURN,0)+GG.AVE_RETURN1, 0))    AVE_MONY    ,    ' + #13
            + '       FF.DEPT_CD                                                                 DEPT_CD     ,    ' + #13#10
            + '       CC.DEPT_NM                                                                 DEPT_NM     ,    ' + #13#10
            + '       '' '' FLAG                                                                                  ' + #13#10
            + '     FROM CCDEPART CC,                                                                             ' + #13#10
            + '      (                                                                                            ' + #13#10
            + '        SELECT ISNULL(B.ACCT_CD, '' '')                                                  ACCT_CD,  ' + #13#10
            + '   	          SUM(case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MONTH,''0''))-CONVERT(NUMERIC,''' + wFIS_MON + ''')) WHEN -1 THEN ISNULL(A.MD_SUM,0)-ISNULL(A.MC_SUM, 0) else 0 END) PRE_TOT, ' + #13#10
            + '   	          SUM(case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MONTH,''0''))-CONVERT(NUMERIC,''' + wFIS_MON + ''')) WHEN  0 THEN ISNULL(A.MD_SUM,0) else 0 END)  CURR_ADD, ' + #13#10
            + '   	          SUM(case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MONTH,''0''))-CONVERT(NUMERIC,''' + wFIS_MON + ''')) WHEN  0 THEN ISNULL(A.MC_SUM,0) else 0 END)  CURR_DIS, ' + #13#10
            + '   	          SUM(ISNULL(A.MD_SUM,0) - ISNULL(A.MC_SUM,0))                              CURR_TOT  ' + #13#10
            + '   	     FROM GCSSSMNT A, (                                                                       ' + #13#10
            + '                             SELECT AA.ACCT_CD                                                     ' + #13#10
            + '                               FROM GCCACCTT_CON AA, ( SELECT ACCT_CD, LEVL                        ' + #13#10
            + '                                                         FROM GCCACCTT                             ' + #13#10
            + '                                                        WHERE ACCT_CD = ''11300''                  ' + #13#10
            + '                                                      ) BB, GCCACCTT CC                            ' + #13#10
            + '                              WHERE BB.ACCT_CD = (CASE BB.LEVL WHEN 0 THEN AA.ACCT0                ' + #13#10
            + '                                                               WHEN 1 THEN AA.ACCT1                ' + #13#10
            + '                                                               WHEN 2 THEN AA.ACCT2                ' + #13#10
            + '                                                               WHEN 3 THEN AA.ACCT3                ' + #13#10
            + '                                                               WHEN 4 THEN AA.ACCT4                ' + #13#10
            + '                                                               WHEN 5 THEN AA.ACCT5 END)           ' + #13#10
            + '                                and AA.ACCT_CD <> ''11300''                                        ' + #13#10
            + '                                and AA.ACCT_CD = CC.ACCT_CD                                        ' + #13#10
            + '                                and CC.IN_ACCT_YN = ''Y''                                          ' + #13#10
            + '                            ) B                                                                    ' + #13#10
            + '         WHERE A.FIS_YR       = ''' + wFIS_YR + '''                                                ' + #13#10
            + '           AND A.FIS_MONTH   <= ''' + wFIS_MON + '''                                               ' + #13#10
            + '           AND A.HOSPI     LIKE rtrim(''' + wHOSPI + ''') + ''%''                                  ' + #13#10
            + '           AND A.MGTITEM1  IS NULL                                                                 ' + #13#10
            + '           AND A.MGTITEM2  IS NULL                                                                 ' + #13#10
            + '           AND A.MGTITEM3  IS NULL                                                                 ' + #13#10
            + '           AND A.ACCT_CD =* B.ACCT_CD                                                              ' + #13#10
            + '         GROUP BY B.ACCT_CD                                                                        ' + #13#10
            + '      )  AA,                                                                                       ' + #13#10
            + '      (                                                                                            ' + #13#10
            + '        SELECT ISNULL(ACCT_CD, '' '')              ACCT_CD                                         ' + #13#10
            + '              ,ISNULL(DEPT_CD, ''22BB'')           DEPT_CD                                         ' + #13#10
            + '              ,ISNULL(MAX(SLPNO), ''0'')           SLPNO                                           ' + #13#10
            + '              ,ISNULL(MAX(ROWNO), 0)               ROWNO                                           ' + #13#10
            + '              ,ISNULL(SUM(AVE_PRC), 0)             AVE_PRC                                         ' + #13#10
            + '              ,ISNULL(SUM(AVE_RETURN), 0)          AVE_RETURN                                      ' + #13#10
            + '              ,ISNULL(SUM(AVE_RETURN1), 0)         AVE_RETURN1                                     ' + #13#10
            + '              ,ISNULL(SUM(CALC_AVE), 0)            CALC_AVE                                        ' + #13#10
            + '         FROM GCSLPOUT                                                                             ' + #13#10
            + '        WHERE FIS_YR    = ''' + wFIS_YR + '''                                                      ' + #13#10
            + '          AND FIS_MONTH = ''' + wFIS_MON + '''                                                     ' + #13#10
            + '          AND HOSPI LIKE rtrim(''' + wHOSPI + ''') + ''%''                                         ' + #13#10
            + '        GROUP BY ACCT_CD,DEPT_CD                                                                   ' + #13#10
            + '      ) BB ,                                                                                       ' + #13#10
            + '  (                                                                                                ' + #13#10
            + '    SELECT ISNULL(D.ACCT_CD, '' '')   ACCT_CD,                                                     ' + #13#10
            // 재고자산의 비용계정(113%)의 집행액과 추산액을 넣기 위해선 해당 부서를 알아야 하므로 추가함 (04-12-07)
            // 약국일때는 'B','D' 다 가져와야함 (04-11-23)
            + '       A.DEPT_CD                  DEPT_CD,                                                         ' + #13#10
            + '    SUM(CASE WHEN A.DEPT_CD = ''14AA'' THEN (CASE WHEN A.TOUT_CLS in (''B'', ''D'')                ' + #13#10
            + '                                       THEN (B.QTY * P.AVE_PRC) ELSE 0 END)                        ' + #13#10
            + '             ELSE (CASE WHEN A.TOUT_CLS = ''B'' THEN (B.QTY * P.AVE_PRC) ELSE 0 END) END) AVE_PRC, ' + #13#10  //전체 불출액
            + '    SUM(CASE WHEN A.RECE_DEPT_CD = ''11A0'' THEN (CASE WHEN A.TOUT_CLS in (''B'', ''D'')           ' + #13#10
           // + '                 THEN (B.QTY * P.AVE_PRC) ELSE 0 END) ELSE 0 END) AVE_MOVE,                        ' + #13#10  //공공이동 불출액
           //2017.11.16 //공공이동 불출액 (2017.11.17 GE1.계정별하고 맞춤)-start
            + '         THEN Convert(Float,Convert(Integer, isNull(P.AVE_PRC, 0) * isNull(B.QTY, 0)))  ELSE 0 END) ELSE 0 END) AVE_MOVE, ' + #13#10  //공공이동 불출액
           //2017.11.16 //공공이동 불출액 (2017.11.17 GE1.계정별하고 맞춤)-end

            + '    SUM(case A.TOUT_CLS WHEN ''C'' THEN (B.QTY * P.AVE_PRC) ELSE 0 END) AVE_RETURN                 ' + #13#10
            + '   FROM GEMDPOCT A,                                                                                ' + #13#10
            + '        GEMDPODT B,                                                                                ' + #13#10
            + '        GEMTCDIT D,                                                                                ' + #13#10
            + '        GEMAVPRT P                                                                                 ' + #13#10
            + '   WHERE A.TOUT_DTE  BETWEEN ''' + wS_DTE + ''' AND ''' + wE_DTE + '''                             ' + #13#10
            + '     AND B.TOUT_CLS     = A.TOUT_CLS                                                               ' + #13#10
            + '     AND B.DEPT_CD      = A.DEPT_CD                                                                ' + #13#10
            + '     AND B.YR           = A.YR                                                                     ' + #13#10
            + '     AND B.SEQ          = A.SEQ                                                                    ' + #13#10
            + '     AND D.ASSET_CLS    = B.ASSET_CLS                                                              ' + #13#10
            + '     AND D.MTR_CD       = B.MTR_CD                                                                 ' + #13#10
            + '     AND D.MTR_SUBCD    = B.MTR_SUBCD                                                              ' + #13#10
            + '     AND P.ASSET_CLS    = B.ASSET_CLS                                                              ' + #13#10
            + '     AND P.MTR_CD       = B.MTR_CD                                                                 ' + #13#10
            + '     AND P.OCC_DTE      = A.TOUT_DTE                                                               ' + #13#10
            + '   GROUP BY D.ACCT_CD, A.DEPT_CD                                                                   ' + #13#10
            + '      )  FF,                                                                                       ' + #13#10
            // 도매상반납 쿼리문 수정 (2005-02-24)
            + '      (                                                                                            ' + #13#10
            + '        SELECT ISNULL(D.ACCT_CD, '' '')   ACCT_CD,                                                 ' + #13#10
            // 재고자산의 비용계정(113%)의 집행액과 추산액을 넣기 위해선 해당 부서를 알아야 하므로 추가함 (04-12-07)
            + '               A.DEPT_CD                  DEPT_CD,                                                 ' + #13#10
            + '               SUM(case A.PUTIN_CLS WHEN ''C'' THEN ISNULL(B.PUTIN_MONY, 0) ELSE 0 END) AVE_RETURN1' + #13#10
            + '          FROM GEMDPICT A,                                                                         ' + #13#10
            + '               GEMDPIDT B,                                                                         ' + #13#10
            + '               GEMTCDIT D                                                                          ' + #13#10
            + '         WHERE A.PUTIN_DTE  BETWEEN ''' + wS_DTE + ''' AND ''' + wE_DTE + '''                      ' + #13#10
            + '           AND B.PUTIN_CLS    = A.PUTIN_CLS                                                        ' + #13#10
            + '           AND B.DEPT_CD      = A.DEPT_CD                                                          ' + #13#10
            + '           AND B.YR           = A.YR                                                               ' + #13#10
            + '           AND B.SEQ          = A.SEQ                                                              ' + #13#10
            + '           AND D.ASSET_CLS    = B.ASSET_CLS                                                        ' + #13#10
            + '           AND D.MTR_CD       = B.MTR_CD                                                           ' + #13#10
            + '           AND D.MTR_SUBCD    = B.MTR_SUBCD                                                        ' + #13#10
            + '         GROUP BY D.ACCT_CD, A.DEPT_CD                                                             ' + #13#10
            + '      )  GG                                                                                        ' + #13#10
            + '   WHERE BB.ACCT_CD =* AA.ACCT_CD                                                                  ' + #13#10
            + '     AND FF.ACCT_CD =* AA.ACCT_CD                                                                  ' + #13#10
            + '     AND GG.ACCT_CD =* AA.ACCT_CD                                                                  ' + #13#10
            + '     AND BB.DEPT_CD =* FF.DEPT_CD                                                                  ' + #13#10
            + '     AND GG.DEPT_CD =* FF.DEPT_CD                                                                  ' + #13#10
            + '     AND CC.DEPT_CD =* FF.DEPT_CD                                                                  ';

         SQLWriter(CDSetPout);

         Open;
        // CDSetPout.SQL.SaveToFile('C:\20170424.TXT');

         Filter := ' AVE_PRC <> 0 OR AVE_RETURN <> 0 OR AVE_RETURN1 <> 0 OR PRE_TOT <> 0 OR CURR_ADD <> 0 OR CURR_DIS <> 0 ';

         Filtered := True;
         EnableControls;
      end;

      with CDSetDisp do
      begin
         if ed_Hospi.Text = '' then
            LockType := ltReadOnly
         else
            LockType := ltBatchOptimistic;

         DisableControls;
         Close;
         Sql.Clear; //DBGrid1
         SQL.Text := 'SELECT ISNULL(AA.ACCT_CD, '' '')                                           ACCT_CD     ,    ' + #13#10
            + '       ISNULL(AA.PRE_TOT ,0)                                                      PRE_TOT     ,    ' + #13#10
            + '       ISNULL(AA.CURR_ADD,0)                                                      CURR_ADD    ,    ' + #13#10
            + '       ISNULL(AA.CURR_DIS,0)                                                      CURR_DIS    ,    ' + #13#10
            + '       ISNULL(AA.CURR_DIS,0) - ISNULL(FF.AVE_MOVE, 0)                             AVE_PRC     ,    ' + #13#10  //불출결의액
           //+ '       ISNULL(FF.AVE_PRC,0) - ISNULL(FF.AVE_MOVE, 0)                            AVE_PRC     ,    ' + #13#10   //*인재쌤 불출결의액표기(2017.04.24) 원단위가 안 맞음*//
            + '       ISNULL(FF.AVE_MOVE, 0)                                                     AVE_MOVE    ,    ' + #13#10  //이동진료
            + '       ISNULL(BB.AVE_RETURN,  ISNULL(ROUND(FF.AVE_RETURN,0),0))                   AVE_RETURN  ,    ' + #13#10
            + '       ISNULL(BB.AVE_RETURN1, ISNULL(GG.AVE_RETURN1,0))                           AVE_RETURN1 ,    ' + #13#10
            + '       BB.SLPNO                                                                   SLPNO       ,    ' + #13#10
            + '       BB.ROWNO                                                                   ROWNO       ,    ' + #13#10
            + '       ISNULL(case BB.SLPNO WHEN NULL THEN (AA.CURR_TOT + ISNULL(BB.AVE_PRC, 0))                   ' + #13#10
            + '                                      else  AA.CURR_TOT END, 0)                   CURR_TOT    ,    ' + #13#10
            //2017.04.21 이동불출액이 분리되지않는 본원형태
            //+ '       ISNULL(BB.CALC_AVE, ISNULL(ROUND(FF.AVE_PRC,0)+ROUND(FF.AVE_RETURN,0)+GG.AVE_RETURN1, 0))    AVE_MONY    ,    ' + #13#10
            + '       ISNULL(BB.CALC_AVE, ISNULL(ROUND(ISNULL(AA.CURR_DIS,0) - ISNULL(FF.AVE_MOVE, 0),0)+ROUND(FF.AVE_RETURN,0)+GG.AVE_RETURN1, 0))    AVE_MONY    ,    ' + #13#10  //불출계산액
            //2017.04.21 전체불출금액
            //+ '       ISNULL(AA.CURR_DIS,0)   AVE_MONY_TO ,                                                       ' + #13#10 //불출전체금액
            + '       '' '' FLAG                                                                                  ' + #13#10
            + '     FROM                                                                                          ' + #13#10
            + '      (                                                                                            ' + #13#10
            + '        SELECT ISNULL(B.ACCT_CD, '' '')                                                  ACCT_CD,  ' + #13#10
            + '   	          SUM(case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MONTH,''0''))-CONVERT(NUMERIC,''' + wFIS_MON + ''')) WHEN -1 THEN ISNULL(A.MD_SUM,0)-ISNULL(A.MC_SUM, 0) else 0 END) PRE_TOT, ' + #13#10
            + '   	          SUM(case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MONTH,''0''))-CONVERT(NUMERIC,''' + wFIS_MON + ''')) WHEN  0 THEN ISNULL(A.MD_SUM,0) else 0 END)  CURR_ADD, ' + #13#10
            + '   	          SUM(case SIGN(CONVERT(NUMERIC,ISNULL(A.FIS_MONTH,''0''))-CONVERT(NUMERIC,''' + wFIS_MON + ''')) WHEN  0 THEN ISNULL(A.MC_SUM,0) else 0 END)  CURR_DIS, ' + #13#10
            + '   	          SUM(ISNULL(A.MD_SUM,0) - ISNULL(A.MC_SUM,0))                              CURR_TOT  ' + #13#10
            + '   	     FROM GCSSSMNT A, (                                                                       ' + #13#10
            + '                             SELECT AA.ACCT_CD                                                     ' + #13#10
            + '                               FROM GCCACCTT_CON AA, ( SELECT ACCT_CD, LEVL                        ' + #13#10
            + '                                                         FROM GCCACCTT                             ' + #13#10
            + '                                                        WHERE ACCT_CD = ''11300''                  ' + #13#10
            + '                                                      ) BB, GCCACCTT CC                            ' + #13#10
            + '                              WHERE BB.ACCT_CD = (CASE BB.LEVL WHEN 0 THEN AA.ACCT0                ' + #13#10
            + '                                                               WHEN 1 THEN AA.ACCT1                ' + #13#10
            + '                                                               WHEN 2 THEN AA.ACCT2                ' + #13#10
            + '                                                               WHEN 3 THEN AA.ACCT3                ' + #13#10
            + '                                                               WHEN 4 THEN AA.ACCT4                ' + #13#10
            + '                                                               WHEN 5 THEN AA.ACCT5 END)           ' + #13#10
            + '                                and AA.ACCT_CD <> ''11300''                                        ' + #13#10
            + '                                and AA.ACCT_CD = CC.ACCT_CD                                        ' + #13#10
            + '                                and CC.IN_ACCT_YN = ''Y''                                          ' + #13#10
            + '                            ) B                                                                    ' + #13#10
            + '         WHERE A.FIS_YR       = ''' + wFIS_YR + '''                                                ' + #13#10
            + '           AND A.FIS_MONTH   <= ''' + wFIS_MON + '''                                               ' + #13#10
            + '           AND A.HOSPI     LIKE rtrim(''' + wHOSPI + ''') + ''%''                                  ' + #13#10
            + '           AND A.MGTITEM1  IS NULL                                                                 ' + #13#10
            + '           AND A.MGTITEM2  IS NULL                                                                 ' + #13#10
            + '           AND A.MGTITEM3  IS NULL                                                                 ' + #13#10
            + '           AND A.ACCT_CD =* B.ACCT_CD                                                              ' + #13#10
            + '         GROUP BY B.ACCT_CD                                                                        ' + #13#10
            + '      )  AA,                                                                                       ' + #13#10
            + '      (                                                                                            ' + #13#10
            + '        SELECT ISNULL(ACCT_CD, '' '')              ACCT_CD                                         ' + #13#10
            + '              ,ISNULL(MAX(SLPNO), ''0'')           SLPNO                                           ' + #13#10
            + '              ,ISNULL(MAX(ROWNO), 0)               ROWNO                                           ' + #13#10
            + '              ,ISNULL(SUM(AVE_PRC), 0)             AVE_PRC                                         ' + #13#10
            + '              ,ISNULL(SUM(AVE_RETURN), 0)          AVE_RETURN                                      ' + #13#10
            + '              ,ISNULL(SUM(AVE_RETURN1), 0)         AVE_RETURN1                                     ' + #13#10
            + '              ,ISNULL(SUM(CALC_AVE), 0)            CALC_AVE                                        ' + #13#10
            + '         FROM GCSLPOUT                                                                             ' + #13#10
            + '        WHERE FIS_YR    = ''' + wFIS_YR + '''                                                      ' + #13#10
            + '          AND FIS_MONTH = ''' + wFIS_MON + '''                                                     ' + #13#10
            + '          AND HOSPI LIKE rtrim(''' + wHOSPI + ''') + ''%''                                         ' + #13#10
            + '        GROUP BY ACCT_CD                                                                           ' + #13#10
            + '      ) BB ,                                                                                       ' + #13#10
            + '      (                                                                                            ' + #13#10
            + '        SELECT ISNULL(D.ACCT_CD, '' '')   ACCT_CD,                                                 ' + #13#10
            // 재고자산의 비용계정(113%)의 집행액과 추산액을 넣기 위해선 해당 부서를 알아야 하므로 추가함 (04-12-07)
            // 약국일때는 'B','D' 다 가져와야함 (04-11-23)
            + '               SUM(CASE WHEN A.DEPT_CD = ''14AA'' THEN (CASE WHEN A.TOUT_CLS in (''B'', ''D'')               ' + #13#10
            + '                                                             THEN (B.QTY * P.AVE_PRC) ELSE 0 END)            ' + #13#10
            + '                        ELSE (CASE WHEN A.TOUT_CLS = ''B'' THEN (B.QTY * P.AVE_PRC) ELSE 0 END) END) AVE_PRC,' + #13#10
            + '            SUM(CASE WHEN A.RECE_DEPT_CD = ''11A0'' THEN (CASE WHEN A.TOUT_CLS in (''B'', ''D'')             ' + #13#10
            //2017.11.16 //공공이동 불출액 (2017.11.17 GE1.계정별하고 맞춤)-start
            //+ '                         THEN (B.QTY * P.AVE_PRC) ELSE 0 END) ELSE 0 END) AVE_MOVE,                          ' + #13#10
            + '              THEN Convert(Float,Convert(Integer, isNull(P.AVE_PRC, 0) * isNull(B.QTY, 0))) ELSE 0 END) ELSE 0 END) AVE_MOVE,' + #13#10
            //2017.11.16 //공공이동 불출액 (2017.11.17 GE1.계정별하고 맞춤)-end

            + '               SUM(case A.TOUT_CLS WHEN ''C'' THEN (B.QTY * P.AVE_PRC) ELSE 0 END) AVE_RETURN      ' + #13#10
            + '          FROM GEMDPOCT A,                                                                         ' + #13#10
            + '               GEMDPODT B,                                                                         ' + #13#10
            + '               GEMTCDIT D,                                                                         ' + #13#10
            + '               GEMAVPRT P                                                                          ' + #13#10
            + '         WHERE A.TOUT_DTE  BETWEEN ''' + wS_DTE + ''' AND ''' + wE_DTE + '''                       ' + #13#10
            + '           AND B.TOUT_CLS     = A.TOUT_CLS                                                         ' + #13#10
            + '           AND B.DEPT_CD      = A.DEPT_CD                                                          ' + #13#10
            + '           AND B.YR           = A.YR                                                               ' + #13#10
            + '           AND B.SEQ          = A.SEQ                                                              ' + #13#10
            + '           AND D.ASSET_CLS    = B.ASSET_CLS                                                        ' + #13#10
            + '           AND D.MTR_CD       = B.MTR_CD                                                           ' + #13#10
            + '           AND D.MTR_SUBCD    = B.MTR_SUBCD                                                        ' + #13#10
            + '           AND P.ASSET_CLS    = B.ASSET_CLS                                                        ' + #13#10
            + '           AND P.MTR_CD       = B.MTR_CD                                                           ' + #13#10
            + '           AND P.OCC_DTE      = A.TOUT_DTE                                                         ' + #13#10
            + '         GROUP BY D.ACCT_CD                                                                        ' + #13#10
            + '      )  FF,                                                                                       ' + #13#10
            // 도매상반납 쿼리문 수정 (2005-02-24)
            + '      (                                                                                            ' + #13#10
            + '        SELECT ISNULL(D.ACCT_CD, '' '')   ACCT_CD,                                                 ' + #13#10
            + '               SUM(case A.PUTIN_CLS WHEN ''C'' THEN ISNULL(B.PUTIN_MONY, 0) ELSE 0 END) AVE_RETURN1' + #13#10
            + '          FROM GEMDPICT A,                                                                         ' + #13#10
            + '               GEMDPIDT B,                                                                         ' + #13#10
            + '               GEMTCDIT D                                                                          ' + #13#10
            + '         WHERE A.PUTIN_DTE  BETWEEN ''' + wS_DTE + ''' AND ''' + wE_DTE + '''                      ' + #13#10
            + '           AND B.PUTIN_CLS    = A.PUTIN_CLS                                                        ' + #13#10
            + '           AND B.DEPT_CD      = A.DEPT_CD                                                          ' + #13#10
            + '           AND B.YR           = A.YR                                                               ' + #13#10
            + '           AND B.SEQ          = A.SEQ                                                              ' + #13#10
            + '           AND D.ASSET_CLS    = B.ASSET_CLS                                                        ' + #13#10
            + '           AND D.MTR_CD       = B.MTR_CD                                                           ' + #13#10
            + '           AND D.MTR_SUBCD    = B.MTR_SUBCD                                                        ' + #13#10
            + '         GROUP BY D.ACCT_CD                                                                        ' + #13#10
            + '      )  GG                                                                                        ' + #13#10
            + '   WHERE BB.ACCT_CD =* AA.ACCT_CD                                                                  ' + #13#10
            + '     AND FF.ACCT_CD =* AA.ACCT_CD                                                                  ' + #13#10
            + '     AND GG.ACCT_CD =* AA.ACCT_CD                                                                  ';

         SQLWriter(CDSetDisp);

         Open;
         //CDSetDisp.SQL.SaveToFile('C:\20170424.TXT');

         Filter := ' AVE_PRC <> 0 OR AVE_RETURN <> 0 OR AVE_RETURN1 <> 0 OR PRE_TOT <> 0 OR CURR_ADD <> 0 OR CURR_DIS <> 0 ';

         Filtered := True;
         EnableControls;
      end;

   finally
      HideWait;
   end;
end;

procedure TGC1530S.bbt_trsClick(Sender: TObject);
var
   rc: LongInt;
   iCnt: Integer;
   sSlpNo: string;
   vacct_cd, vtitle  ,
   vave_prc, vave_mov, vrowno, vcalc_ave, vave_return, vave_return1, vdept_cd: Variant;
begin
   CDSetPout.Filter   := EmptyStr;
   CDSetPout.Filtered := False;

   try
      ShowWait(112);
      Application.ProcessMessages;

      vacct_cd     := VarArrayCreate([0, CDSetPout.RecordCount], VarOleStr);
      vdept_cd     := VarArrayCreate([0, CDSetPout.RecordCount], VarOleStr);
      vtitle       := VarArrayCreate([0, CDSetPout.RecordCount], VarOleStr);
      vave_prc     := VarArrayCreate([0, CDSetPout.RecordCount], VarOleStr);
      vave_mov     := VarArrayCreate([0, CDSetPout.RecordCount], VarOleStr);
      vave_return  := VarArrayCreate([0, CDSetPout.RecordCount], VarOleStr);
      vave_return1 := VarArrayCreate([0, CDSetPout.RecordCount], VarOleStr);
      vrowno       := VarArrayCreate([0, CDSetPout.RecordCount], VarOleStr);
      vcalc_ave    := VarArrayCreate([0, CDSetPout.RecordCount], VarOleStr);

      if CDSetPout.State in [dsInsert, dsEdit] then
         CDSetPout.Post;

      CDSetPout.DisableControls;
      CDSetPout.First;
      iCnt := 0;

      while not CDSetPout.EOF do
      begin
         // 이미 처리된 전표이고 입력이나 수정이 아닌 경우엔 처리하지 않는다.
         if (Trim(Replace(pn_SlpNo.Caption, '-', '')) <> '') and (CDSetPout.FieldByName('FLAG').AsString = ' ') then
         begin
            CDSetPout.Next;
            Continue;
         end;

         vacct_cd[icnt]    := CDSetPout.FieldByName('ACCT_CD').AsString;
         vdept_cd[iCnt]    := CDSetPout.FieldByName('DEPT_CD').AsString;
         vtitle[iCnt]      := CDSetPout.FieldByName('LuAcct_cd').AsString;
         vave_prc[iCnt]    := CDSetPout.FieldByName('AVE_PRC').AsString;
         vave_mov[iCnt]    := CDSetPout.FieldByName('AVE_MOVE' ).AsString;
         vave_return[iCnt] := CDSetPout.FieldByName('AVE_RETURN').AsString;
         vave_return1[iCnt]:= CDSetPout.FieldByName('AVE_RETURN1').AsString;
         vrowno[iCnt]      := CDSetPout.FieldByName('ROWNO').AsString;
         vcalc_ave[iCnt]   := CDSetPout.FieldByName('AVE_MONY').AsString;

         iCnt := iCnt + 1;
         CDSetPout.Next;
      end;

      CDSetPout.First;
      CDSetPout.EnableControls;

      if iCnt = 0 then
         Exit;

      (*서버위치 : gca_p_20_c.pas  (gca_p_27.pc)  *)
      rc := gca_p_saveGCSLPOUT(sSlpNO
                              , gUserid
                              , gsAC
                              , gsAC
                              , Copy(DateToStr2(dtp_FisMonth.Date), 1, 4)
                              , Copy(DateToStr2(dtp_FisMonth.Date), 5, 2)
                              , DateToStr2(dtp_FisDte.Date)
                              , Trim(Replace(pn_SlpNo.Caption, '-', ''))
                              , ed_Hospi.Text
                              , IntToStr(iCnt)
                              , vacct_cd
                              , vtitle
                              , vave_prc
                              , vave_mov
                              , vave_return
                              , vave_return1
                              , vrowno
                              , vcalc_ave
                              , vdept_cd);
      if rc > 0 then
      begin
         CDSetPout.DisableControls;
         CDSetPout.Close;
         CDSetPout.Open;
         CDSetPout.EnableControls;
         MessageDlgTimer('대체전표 생성이 완료되었습니다.');
      end;

   finally
      HideWait;
   end;
end;

procedure TGC1530S.bbt_DeleteClick(Sender: TObject);
var
   rc: Integer;
begin
   CDSetPout.Filter   := EmptyStr;
   CDSetPout.Filtered := False;

   if (not CDSetPout.Active) or (CDSetPout.RecordCount = 0) then
      exit;

   if MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   try
      ShowWait(103);
      Application.ProcessMessages;

      // 전표,불출결의,예산추산정보 삭제 (04-12-22)
      rc := gca_p_delGCSLPOUT( DateToStr2(dtp_FisDte.Date)
                             , Trim(Replace(pn_SlpNo.Caption, '-', ''))
                             , ed_Hospi.Text);

      if rc > 0 then
      begin
         MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
         bbt_selectClick(Sender);
      end;

   finally
      HideWait;
   end;

end;

procedure TGC1530S.CDSetPoutAfterClose(DataSet: TDataSet);
begin
   CDSetPout.Close;
   ps_Data.ActivePage := ts_Pout;
   ts_Trs.TabVisible  := False;
   bbt_Trs.Enabled    := False;
   bbt_Delete.Enabled := False;
   PnlD_Mony.Caption  := '';
   PnlC_Mony.Caption  := '';
end;

procedure TGC1530S.FormCreate(Sender: TObject);
begin
   with GCCmnDMS do
   begin
      CDSetAC.Close;
      CDSetAC.Open;
      CDSet07.Close;
      CDSet07.Open;
      CDSet18.Close;
      CDSet18.Open;
   end;
end;

procedure TGC1530S.CDSetPoutAfterEdit(DataSet: TDataSet);
begin
   CDSetPout.Edit;
   if CDSetPout.FieldByName('FLAG').AsString = ' ' then
      CDSetPout.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC1530S.FormShow(Sender: TObject);
begin
   ps_Data.ActivePage := ts_Pout;
   dtp_FisMonth.Date  := StrToDate(gSysDate_1);
   dtp_FisDte.Date    := StrToDate2(GetLastDate(dtp_FisMonth.Date));
   if DayOfWeek(dtp_Fisdte.Date) = 1 then
      dtp_FisDte.Date := dtp_FisDte.Date - 1;

   dblcombx_hospi.KeyValue := '1';
   dblcombx_hospiClick(dblcombx_hospi);
end;

procedure TGC1530S.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1530S.dtp_FisMonthKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC1530S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action  := caFree;
   GC1530S := nil;
end;

procedure TGC1530S.ed_HospiChange(Sender: TObject);
begin
   CDSetPout.Close;
   CDSetDisp.Close;

   sttxt_totAce.Caption    := FormatFloat('#,##0', 0);
   sttxt_totTrs.Caption    := FormatFloat('#,##0', 0);
   sttxt_totmov.Caption    := FormatFloat('#,##0', 0);
   sttxt_totMony.Caption   := FormatFloat('#,##0', 0);
   sttxt_totReturn.Caption := FormatFloat('#,##0', 0);
   sttxt_totReturn1.Caption:= FormatFloat('#,##0', 0);
   dblcombx_Hospi.KeyValue := ed_Hospi.Text;
end;

procedure TGC1530S.dblcombx_hospiClick(Sender: TObject);
begin
   ed_Hospi.Text := dblcombx_Hospi.KeyValue;
end;

procedure TGC1530S.dtp_FisMonthChange(Sender: TObject);
begin
   sttxt_totAce.Caption    := FormatFloat('#,##0', 0);
   sttxt_totTrs.Caption    := FormatFloat('#,##0', 0);
   sttxt_totmov.Caption    := FormatFloat('#,##0', 0);
   sttxt_totMony.Caption   := FormatFloat('#,##0', 0);
   sttxt_totReturn.Caption := FormatFloat('#,##0', 0);
   sttxt_totReturn1.Caption:= FormatFloat('#,##0', 0);

   CDSetPout.Close;
   CDSetDisp.Close;

   dtp_FisDte.Date := StrToDate2(GetLastDate(dtp_FisMonth.Date));
   if DayOfWeek(dtp_Fisdte.Date) = 1 then
      dtp_FisDte.Date := dtp_FisDte.Date - 1;
end;

procedure TGC1530S.CDSetPoutAfterOpen(DataSet: TDataSet);
var
   wADOQuery: TADOQuery;
   totAce, totTrs, totReturn, totReturn1 ,totMov, totMony: Double;
begin
   if CDSetPout.Eof then
      Exit;

   wADOQuery := nil;
   totAce     := 0;
   totTrs     := 0;
   totReturn  := 0;
   totReturn1 := 0;
   totMov     := 0;
   totMony    := 0;

   pn_SlpNo.Caption := '';
   bbt_Trs.Enabled := (ed_Hospi.Text <> '');

   try
      wADOQuery := TADOQuery.Create(Application);
      wADOQuery.Clone(CDSetPout);
      wADOQuery.First;

      while not wADOQuery.Eof do
      begin
         if (Trim(pn_slpno.Caption) = EmptyStr) and (Trim(wADOQuery.FieldByName('SLPNO').AsString) <> EmptyStr) then
         begin
            wADOQuery.FieldByName('SLPNO').EditMask := '########-#-###;0;';
            pn_slpno.Caption := wADOQuery.FieldByName('SLPNO').DisplayText;
         end;

         totTrs     := totTrs     + wADOQuery.FieldByname('AVE_PRC').AsFloat;
         //totAce     := totAce     + wADOQuery.FieldByname('AVE_MONY').AsFloat;
         totReturn  := totReturn  + wADOQuery.FieldByname('AVE_RETURN').AsFloat;
         totReturn1 := totReturn1 + wADOQuery.FieldByname('AVE_RETURN1').AsFloat;
         totMov     := totMov     + wADOQuery.FieldByname('AVE_MOVE').AsFloat;   //2017.04.24 이동값 추가

         if wADOQuery.FieldByname('AVE_MONY').AsFloat  = 0 then
         begin
         totAce     := totAce     + wADOQuery.FieldByname('AVE_PRC').AsFloat + wADOQuery.FieldByname('AVE_MOVE').AsFloat ;
         totMony    := totMony    + wADOQuery.FieldByname('AVE_PRC').AsFloat  ;  //2017.04.25 불출계산금액 추가
         end
         else
         begin
         totAce     := totAce     + wADOQuery.FieldByname('AVE_MONY').AsFloat + wADOQuery.FieldByname('AVE_MOVE').AsFloat ;
         totMony    := totMony    + wADOQuery.FieldByname('AVE_MONY').AsFloat;   //2017.04.25 불출계산금액 추가
         end;

         wADOQuery.Next;
      end;

      if (pn_SlpNo.Caption <> '') and (ed_Hospi.Text <> '') then
      begin
         CDSetTrs.Close;
         ts_Trs.TabVisible := True;
         bbt_Delete.Enabled := True;

         //전표테이블의 조회조건 세팅
         with CDSetTrs do
         begin
            DisableControls;
            Close;
            Sql.Clear;
            SQL.Text :=' select  FIS_DTE                      '
                    +  '        ,SLP_CD                       '
                    +  '        ,BIL_NO	SEQNO                 '
                    +  '        ,ROWNO                        '
                    +  '        ,HOSPI                        '
                    +  '        ,VALID                        '
                    +  '        ,DET_REQ_NO                   '
                    +  '        ,BUD_AGRE_NO                  '
                    +  '        ,ACCT_CD                      '
                    +  '        ,DEPT_CD                      '
                    +  '        ,COST_UNT                     '
                    +  '        ,OCC_DTE                      '
                    +  '        ,REGDTE                       '
                    +  '        ,REG_USR                      '
                    +  '        ,UPDT_DTE                     '
                    +  '        ,UPDTPS                       '
                    +  '        ,FUNDS_KND_CD                 '
                    +  '        ,D_MONY                       '
                    +  '        ,C_MONY                       '
                    +  '        ,FUNDS_CD                     '
                    +  '        ,RPLC_SLPNO                   '
                    +  '        ,SLP_ACT_CD                   '
                    +  '        ,TITLE                        '
                    +  '        ,VENDOR                       '
                    +  '        ,BNK_CD                       '
                    +  '        ,ACCNO                        '
                    +  '        ,MGTNO                        '
                    +  '        ,BIL_CD                       '
                    +  '        ,BIL_NO                       '
                    +  '        ,CUR_CD                       '
                    +  '        ,ISNULL(EXC_RAT,0)	EXC_RAT   '
                    +  '        ,SDTE                         '
                    +  '        ,EDTE                         '
                    +  '        ,COMMENTS                     '
                    +  '        ,SVG_TRS_CD                   '
                    +  '        ,MGTITEM1                     '
                    +  '        ,MGTITEM2                     '
                    +  '        ,MGTITEM3                     '
                    +  '        ,CHECK_NO                     '
                    +  ' from GCSLIPFT                        '
                    +  '  where FIS_DTE = :iFIS_DTE                   '
                    +  '    and SLP_CD  = :iSLP_CD                    '
                    +  '    and BIL_NO  = :iSEQNO                     '
                    +  '    and DEPT_CD LIKE rtrim(:iDEPT_CD) + ''%'' '
                    +  '  order by FIS_DTE,SLP_CD,BIL_NO,ROWNO        ' ;

            Parameters.ParamByName('iDEPT_CD').Value := gsAC;
            Parameters.ParamByName('iFIS_DTE').Value := Copy(Replace(pn_SlpNo.Caption, '-', ''), 1, 8);
            Parameters.ParamByName('iSLP_CD').Value  := Copy(Replace(pn_SlpNo.Caption, '-', ''), 9, 1);
            Parameters.ParamByName('iSEQNO').Value   := Copy(Replace(pn_SlpNo.Caption, '-', ''), 10, 3);
            Open;
            Last;
            EnableControls;
         end;
      end;

      sttxt_totAce.Caption     := FormatFloat('#,##0', totAce);    //전체금액
      sttxt_totTrs.Caption     := FormatFloat('#,##0', totTrs);    //이동제외불출금액
      sttxt_totmov.Caption     := FormatFloat('#,##0', totMov);    //이동불출금액
      sttxt_totMony.Caption    := FormatFloat('#,##0', totMony);   //불출계산금액
      sttxt_totReturn.Caption  := FormatFloat('#,##0', totReturn);
      sttxt_totReturn1.Caption := FormatFloat('#,##0', totReturn1);

   finally
      bbt_Excel.Enabled := not (CDSetPout.Eof);
      wADOQuery := nil;
   end;
end;

procedure TGC1530S.CDSetPoutave_monySetText(Sender: TField;
   const Text: string);
begin
   sttxt_totTrs.Caption := FormatFloat('#,##0', To_Number(sttxt_totTrs.Caption)
                                              + To_Number(Text)
                                              - CDSetPout.FieldByname('AVE_MONY').AsFloat);

   CDSetPout.FieldByName('AVE_MONY').AsFloat := To_Number(Text);

end;

procedure TGC1530S.bbt_ExcelClick(Sender: TObject);
begin
   if (not CDSetPout.Active) or (CDSetPout.RecordCount = 0) then
      exit;
   CDSToExcel(CDSetPout);
end;

procedure TGC1530S.CDSetPoutave_prcSetText(Sender: TField;
   const Text: string);
begin
   sttxt_totTrs.Caption := FormatFloat('#,##0', To_Number(sttxt_totTrs.Caption)
                                              + To_Number(Text)
                                              - CDSetPout.FieldByname('ave_prc').AsFloat);
   CDSetPout.FieldByName('ave_prc').AsFloat := To_Number(Text);

end;

procedure TGC1530S.CDSetPoutave_prcChange(Sender: TField);
var
   sv_mony: Double;
begin
   sv_mony := CDSetPout.FieldByName('AVE_PRC').AsFloat    +
              CDSetPout.FieldByName('AVE_RETURN').AsFloat +
              CDSetPout.FieldByName('AVE_RETURN1').AsFloat;

   CDSetPout.Edit;
   CDSetPout.FieldByName('AVE_MONY').AsFloat := sv_mony;
end;

procedure TGC1530S.CDSetPoutBeforeInsert(DataSet: TDataSet);
begin
   Abort;                                         //신규등록불가능
end;

procedure TGC1530S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_DOWN, 0);
   end;
end;

procedure TGC1530S.DBGrid1ColEnter(Sender: TObject);
begin
   if DBGrid1.SelectedIndex <> 6 then
      DBGrid1.SelectedIndex := 6;
end;

procedure TGC1530S.DBGrid5ColEnter(Sender: TObject);
begin
   if DBGrid5.SelectedIndex <> 4 then
      DBGrid5.SelectedIndex := 4;
end;

procedure TGC1530S.DBGrid5KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if DBGrid5.DataSource.DataSet.RecordCount = DBGrid5.DataSource.DataSet.RecNo then
         BitBtn1.SetFocus
      else
         PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_DOWN, 0);
   end;
end;

procedure TGC1530S.DBGrid1DblClick(Sender: TObject);
begin
   // 계정과목별로 관리부서가 2개이상인경우에도 화면상에는 게정별로만 보여주기위해
   // 부서별 금액편집은 별도화면에서 처리하도록 변경.
   if DBGrid1.SelectedIndex = 6 then
   begin
      CDSetPout.Filter   := ' ACCT_CD = ' + CDSetDisp.FieldByName('ACCT_CD').AsString;
      CDSetPout.Filtered := True;
      pl_deptmony.BringToFront;
      pl_deptmony.Visible := True;
      DBGrid5.SetFocus;
      DBGrid5.SelectedIndex := 2;
   end;
end;

procedure TGC1530S.BitBtn1Click(Sender: TObject);
var
   i: integer;
   i_AvePrc, i_AveMony: Double;
begin
   try
      i_AvePrc  := 0;
      i_AveMony := 0;
      CDSetPout.First;
      for i := 0 to CDSetPout.RecordCount - 1 do
      begin
         i_AvePrc  := i_AvePrc  + CDSetPout.FieldByName('AVE_PRC').AsFloat;
         i_AveMony := i_AveMony + CDSetPout.FieldByName('AVE_MONY').AsFloat;
         CDSetPout.Next;
      end;

      CDSetDisp.Edit;
      CDSetDisp.FieldByName('AVE_PRC').AsFloat  := i_AvePrc;
      if   i_AveMony = 0 then
      CDSetDisp.FieldByName('AVE_MONY').AsFloat := i_AvePrc
      else
      CDSetDisp.FieldByName('AVE_MONY').AsFloat := i_AveMony;

   finally
      CDSetPout.Filter    := EmptyStr;
      CDSetPout.Filtered  := False;
      pl_deptmony.Visible := false;

      try
         CDSetDisp.DisableControls;

         CDSetPoutAfterOpen(CDSetPout);
      finally
         CDSetDisp.EnableControls;
      end;
   end;

end;

procedure TGC1530S.CDSetDispCalcFields(DataSet: TDataSet);
begin
      CDSetDisp.FieldByName('AVE_MONY_TO').AsFloat := CDSetDisp.FieldByName('AVE_PRC').AsFloat +
                                                      CDSetDisp.FieldByName('AVE_MOVE').AsFloat ;

end;

end.
