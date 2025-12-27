unit GC1100T;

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
   StdCtrls,
   ComCtrls,
   ExtCtrls,
   Grids,
   DBGrids,
   Buttons,
   Mask,
   DBCtrls,
   Db,
   DBClient,
   ADODB,
   MaskUtils, AdvObj, BaseGrid, AdvGrid, ComObj, Variants, ActiveX;

type
   TGC1100S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Panel3: TPanel;
      Label2: TLabel;
      Label3: TLabel;
      Label10: TLabel;
      DS1: TDataSource;
      DS3: TDataSource;
      Label8: TLabel;
      Label21: TLabel;
      Label24: TLabel;
      Label30: TLabel;
      BTn_PrintAll: TBitBtn;
      btn_Close: TBitBtn;
      bbt_Print: TBitBtn;
      Label1: TLabel;
      DBLCBox07: TDBLookupComboBox;
      DTP1: TDateTimePicker;
      DTP5: TDateTimePicker;
      DBLCBox06: TDBLookupComboBox;
      Edit1: TEdit;
      DBLCBoxCU: TDBLookupComboBox;
      Edit3: TEdit;
      DBLookupComboBox1: TDBLookupComboBox;
      MEdit1: TMaskEdit;
      MEdit2: TMaskEdit;
      chkSum: TCheckBox;
      BitBtnSel: TBitBtn;
      BBt_AllDelete: TBitBtn;
      Panel5: TPanel;
      Label11: TLabel;
      Label12: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      DBEdit1: TDBEdit;
      DBLCBox08: TDBLookupComboBox;
      DBEdit4: TDBEdit;
      lbl_Contactno: TLabel;
      DBE_ContactNo: TDBEdit;
      lbl_FundsCd: TLabel;
      DBE_FundsCd: TDBEdit;
      lbl_SubmDte: TLabel;
      DBE_SubmDte: TDBEdit;
      DBEdit5: TDBEdit;
      DBLC_FundsCd: TDBEdit;
      DBLCBoxVC: TDBLookupComboBox;
      Label9: TLabel;
      DBEdit2: TDBEdit;
      Label23: TLabel;
      DBLCBoxHOSPI: TDBLookupComboBox;
      Label25: TLabel;
      Edit2: TDBEdit;
      DBLCBoxCU0: TDBLookupComboBox;
      Label22: TLabel;
      DTP6: TDateTimePicker;
      Label7: TLabel;
      DBLCBox01: TDBLookupComboBox;
      Bevel1: TBevel;
      DBLCBoxCU1: TDBLookupComboBox;
      CDSet3: TADOQuery;
      CDSet3DEPT_CD: TStringField;
      CDSet3REGDTE: TStringField;
      CDSet3FIS_DTE: TStringField;
      CDSet3SLP_CD: TStringField;
      CDSet3SEQNO: TStringField;
      CDSet3FUNDS_KND_CD: TStringField;
      CDSet3TITLE: TStringField;
      CDSet3D_SUM: TBCDField;
      CDSet3C_SUM: TBCDField;
      CDSet3VENDOR: TStringField;
      CDSet3CHECK_NO: TStringField;
      CDSet3c_MONEY: TStringField;
      CDSet3c_TITLE: TStringField;
      CDSet3c_DEPT: TStringField;
      CDSet3c_SheetNo: TStringField;
      CDSet3LuDEPT_CD: TStringField;
      CDSet3LuFKC: TStringField;
      CDSet3LuSLP_CD: TStringField;
      CDSet1: TADOQuery;
      CDSet1FIS_DTE: TStringField;
      CDSet1SLP_CD: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1ROWNO: TIntegerField;
      CDSet1HOSPI: TStringField;
      CDSet1VALID: TStringField;
      CDSet1DET_REQ_NO: TStringField;
      CDSet1BUD_AGRE_NO: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1OCC_DTE: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1REG_USR: TStringField;
      CDSet1UPDT_DTE: TStringField;
      CDSet1UPDTPS: TStringField;
      CDSet1FUNDS_KND_CD: TStringField;
      CDSet1D_MONY: TBCDField;
      CDSet1C_MONY: TBCDField;
      CDSet1FUNDS_CD: TStringField;
      CDSet1RPLC_SLPNO: TStringField;
      CDSet1SLP_ACT_CD: TStringField;
      CDSet1TITLE: TStringField;
      CDSet1VENDOR: TStringField;
      CDSet1BNK_CD: TStringField;
      CDSet1ACCNO: TStringField;
      CDSet1MGTNO: TStringField;
      CDSet1BIL_CD: TStringField;
      CDSet1BIL_NO: TStringField;
      CDSet1CUR_CD: TStringField;
      CDSet1EXC_RAT: TBCDField;
      CDSet1SDTE: TStringField;
      CDSet1EDTE: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1SVG_TRS_CD: TStringField;
      CDSet1MGTITEM1: TStringField;
      CDSet1MGTITEM2: TStringField;
      CDSet1MGTITEM3: TStringField;
      CDSet1CHECK_NO: TStringField;
      CDSet1LuFUNDS_CD: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet1LuVENDOR: TStringField;
      CDSet1LuHOSPI: TStringField;
      CDSet1CaRowNo: TIntegerField;
      CDSetCU: TADOQuery;
      CDSetVC: TADOQuery;
      CDSetAC: TADOQuery;
      CDSetACCNO: TADOQuery;
      DSCU: TDataSource;
      DSVC: TDataSource;
      CDSet_Rplcot: TADOQuery;
      DSRplcot: TDataSource;
      CDSet3PRESI: TStringField;
      CDSetSLP_CD: TADOQuery;
      DSSLP_CD: TDataSource;
      RBtn1: TRadioButton;
      RBtn2: TRadioButton;
      rbtn4: TRadioButton;
      RBtn3: TRadioButton;
      CDSet3LuDEPT_NM: TStringField;
      CDSet3LuVENDOR_NM: TStringField;
      CDSet3CaVENDOR_NM: TStringField;
      CDSet3BIL_CD: TStringField;
      chk_Bujang: TCheckBox;
      Panel6: TPanel;
      DBGrid1: TDBGrid;
      DBMemo1: TDBMemo;
      Panel7: TPanel;
      DBGrid3: TDBGrid;
      Panel8: TPanel;
      Panel4: TPanel;
      Label5: TLabel;
      Label31: TLabel;
      Label29: TLabel;
      PnlD_MONY: TPanel;
      PnlC_MONY: TPanel;
      PnlSEQNO: TPanel;
      StaticText1: TPanel;
      DBLCBoxSLP_CD: TDBLookupComboBox;
      Splitter1: TSplitter;
      bbtnDateSelector: TBitBtn;
    bbt_Excel: TBitBtn;
    stgd_Data: TAdvStringGrid;
      procedure BitBtnSelClick(Sender: TObject);
      procedure DS3DataChange(Sender: TObject; Field: TField);
      procedure btn_CloseClick(Sender: TObject);
      procedure bbt_PrintClick(Sender: TObject);
      procedure BackKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
      procedure DBLCBox06Click(Sender: TObject);
      procedure BTn_PrintAllClick(Sender: TObject);
      procedure RBtn1Click(Sender: TObject);
      procedure DBGrid1Enter(Sender: TObject);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure DBLCBoxCUClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure CDSet3CalcFields(DataSet: TDataSet);
      procedure BBt_AllDeleteClick(Sender: TObject);
      procedure Edit1Change(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure Edit2Change(Sender: TObject);
      procedure DBEdit2Change(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure CDSet3AfterClose(DataSet: TDataSet);
      procedure Edit3Change(Sender: TObject);
      procedure DBLookupComboBox1Click(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
      procedure DBGrid3TitleClick(Column: TColumn);
    procedure bbt_ExcelClick(Sender: TObject);
   private
      procedure GetSlipSum(Sender: TObject);
      procedure CheckSLP_CD;
      procedure CheckRPLCOT;
   public
      { Public declarations }
      fList, fAList: TStringList;                 // 결재라인용, 합의라인용

      procedure GCSLIPFTView(asSHEET_NO: string);
   end;

var
   GC1100S: TGC1100S;

implementation

uses GCCMNDMT,
   GCCommon,
   mUtils,
   gca_p_30,
   GC1100T1,
   GC1111T,
   GC1100T2,
   GC8000T
, DebugPrint, uLoggerConst, uLogger;

var
   fD_SUM, fC_SUM: Extended;

   {$R *.DFM}

procedure TGC1100S.GCSLIPFTView(asSHEET_NO: string);
var
   i, li_Hospi, SLIP_SEQNO, SLP_CD: integer;
   ls_Hospi: string;
   ld_FisDate: TDateTime;
begin
  try
    asSHEET_NO := GetNumber(asSHEET_NO);
    TryStrToInt(Copy(asSHEET_NO, 9, 1), SLP_CD);

    if not TryStrToDateTime(FormatMaskText('####-##-##;0;', Copy(asSHEET_NO, 1, 8)), ld_FisDate) or
       not (SLP_CD in [1..9]) or
       not TryStrToint(Copy(asSHEET_NO, 10, 3), SLIP_SEQNO) then
    begin
         MessageDlgTimer('정상적인 결의서 번호가 아닙니다.');
         Exit;
      end;

      CreateChildForm(TForm(GC1100S), TGC1100S);

      with GC1100S do
      begin
         // 회계일자
         dtp1.Date := StrToDateTime(FormatMaskText('####-##-##;0;', Copy(asSHEET_NO, 1, 8)));
         dtp5.Date := StrToDateTime(FormatMaskText('####-##-##;0;', Copy(asSHEET_NO, 1, 8)));

         // 결의구분
         DBLCBox06.KeyValue := Copy(asSHEET_NO, 9, 1);

         // 일련번호
         MEdit1.Text := Copy(asSHEET_NO, 10, 3);
         MEdit2.Text := Copy(asSHEET_NO, 10, 3);

         //작성부서
         Edit1.Text := EmptyStr;

         // 사업장
         {
         ls_Hospi := Self.sgd_data.Rows[Self.sgd_data.Row].Strings[9];
         for i := 0 to Self.combx_hospi.Items.Count - 1 do
         begin
           if SameText(ls_Hospi, Trim(Copy(Self.combx_hospi.Text,1,50))) then
           begin
             ls_Hospi := Trim(Copy(Self.combx_hospi.Text,51,3));
             Break;
           end;
         end;

         if TryStrToint(ls_Hospi, li_Hospi) then DBLCBox07.KeyValue := ls_Hospi;
         }
         DBLCBox07.KeyValue := EmptyStr;

         BitBtnSel.Click;

         Panel1.Enabled := False;
         bbt_Print.Enabled := False;
         BTn_PrintAll.Enabled := False;

      end;

   except
      GC1100S.Close;
   end;
end;

procedure TGC1100S.FormCreate(Sender: TObject);
begin
   // 공통코드오픈
   with GCCmnDMS do
   begin
      // 부서코드
      CDSetCU.Close;
      CDSetCU.Open;
      // 자금종류코드
      CDSet01.Close;
      CDSet01.Open;
      // 전표처리단계코드
      CDSet04.Close;
      CDSet04.Open;
      // 전표구분코드
      CDSet06.Close;
      CDSet06.Open;
      // 사업장코드
      CDSet07.Close;
      CDSet07.Open;
      // 금융기관코드
      CDSet08.Close;
      CDSet08.Open;
   end;

   // 결의구분조회
   CDSetSLP_CD.Close;
   CDSetSLP_CD.Open;
   // 부서코드테이블 조회
   CDSetCU.Close;
   CDSetCU.Open;
   // 계정코드테이블 조회
   CDSetAC.Close;
   CDSetAC.Open;
   // 거래처코드테이블 조회
   CDSetVC.Close;
   CDSetVC.Open;

   // 사업장구분(본원)
   DBLCBox07.KeyValue := gUserHospi;              // 치대로 임의설정...차후변경
   DBLCBoxHOSPI.KeyValue := gUserHospi;

   //부서(원무과)
   Edit1.Text := s_DEPT_CD;
   DBLCBoxCU.KeyValue := s_DEPT_CD;
   Edit2.Text := s_DEPT_CD;
   DBLCBoxCU0.KeyValue := Edit2.Text;

   // 결의구분(수입)
   DBLCBox06.KeyValue := '1';
   DBLCBox01.KeyValue := '1';
   MEdit1.Text := '001';
   DTP1.Date := StrToDate(gSysDate_1);
   DTP5.Date := StrToDate(gSysDate_1);
   StaticText1.Caption := gSysDate_1;
   DTP6.Date := StrToDate(gSysDate_1);

   //수입금정산테이블을 Enable or Disable
   DBLCBox06Click(Sender);
end;

// 조회

procedure TGC1100S.BitBtnSelClick(Sender: TObject);
var
   iDEPT_CD, iCOST_UNT, iHOSPI, iFIS_DTE1,
      iFIS_DTE2,
      iSLP_CD,
      iSLP_ACT_CD,
      iSEQNO1,
      iSEQNO2: string;

begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      CDSet1.Tag := 0;

      if CDSet1.Active then
         CDSet1.Active := False;

      with CDSet3 do
      begin
         DisableControls;
         Close;
         Sql.Clear;

         iDEPT_CD := Edit1.Text;
         iCOST_UNT := Edit3.Text;
         iHOSPI := DBLCBox07.KeyValue;
         iFIS_DTE1 := DateToStr2(DTP1.Date);
         iFIS_DTE2 := DateToStr2(DTP5.Date);
         iSLP_CD := DBLCBox06.KeyValue;
         iSLP_ACT_CD := '9';

         if Trim(MEdit1.Text) = '' then
            iSEQNO1 := '000'
         else
            iSEQNO1 := MEdit1.Text;

         if Trim(MEdit2.Text) = '' then
            iSEQNO2 := '999'
         else
            iSEQNO2 := MEdit2.Text;

         SQL.Text := ' SELECT A.DEPT_CD          DEPT_CD,' + #13
            + '        A.REGDTE           REGDTE,' + #13
            + '        A.FIS_DTE          FIS_DTE,' + #13
            + '        A.SLP_CD           SLP_CD,' + #13
            + '        A.BIL_NO           SEQNO,' + #13
            + '        A.FUNDS_KND_CD     FUNDS_KND_CD,' + #13
            + '        (CASE WHEN A.COUNTS <= 1 THEN A.TITLE' + #13
            + '              ELSE A.TITLE+'' 외 ''+CONVERT(VARCHAR(5), A.COUNTS - 1)+'' 건'' END) TITLE,' + #13
            + '        A.D_SUM            D_SUM,' + #13
            + '        A.C_SUM            C_SUM,' + #13
            + '        A.VENDOR           VENDOR,' + #13
            + '        A.CHECK_NO         CHECK_NO,' + #13
            + '        A.BIL_CD           BIL_CD' + #13
            + '   FROM ( SELECT REGDTE, FIS_DTE, SLP_CD, BIL_NO,' + #13
            + '                 MAX(ISNULL(DEPT_CD,'' ''))           DEPT_CD,' + #13
            + '                 MAX(ISNULL(FUNDS_KND_CD,'' ''))      FUNDS_KND_CD,' + #13
            + '                 MAX(ISNULL(VENDOR, '' ''))           VENDOR,' + #13
            + '                 MAX(ISNULL(TITLE,COMMENTS))        TITLE,' + #13
            + '                 COUNT(TITLE)                       COUNTS,' + #13
            + '                 SUM(ISNULL(D_MONY,0))              D_SUM,' + #13
            + '                 SUM(ISNULL(C_MONY,0))              C_SUM,' + #13
            + '                 MAX(ISNULL(CHECK_NO,'' ''))          CHECK_NO,' + #13
            + '                 MAX(ISNULL(BIL_CD,'' ''))            BIL_CD' + #13
            + '            FROM GCSLIPFT' + #13
            + '           WHERE FIS_DTE BETWEEN ' + QuotedStr(iFIS_DTE1) + ' AND ' + QuotedStr(iFIS_DTE2) + #13
            + '             AND SLP_CD  LIKE ' + QuotedStr(iSLP_CD + '%') + #13
            + '             AND BIL_NO  BETWEEN ' + QuotedStr(iSEQNO1) + ' AND ' + QuotedStr(iSEQNO2) + #13
            + '             AND SLP_ACT_CD <= ' + QuotedStr(iSLP_ACT_CD) + #13
            + '             AND ((COST_UNT IS NULL) OR (COST_UNT LIKE ' + QuotedStr(iCOST_UNT + '%') + ')) ' + #13
            + '             AND ((DEPT_CD IS NULL)  OR (DEPT_CD  LIKE ' + QuotedStr(iDEPT_CD + '%') + ')) ' + #13
            + '             AND HOSPI LIKE ' + QuotedStr(iHOSPI + '%') + #13
            + '           GROUP BY REGDTE, FIS_DTE, SLP_CD, BIL_NO ) A' + #13
            + '  ORDER BY A.FIS_DTE,A.SLP_CD,A.BIL_NO' + #13;

         {
               Sql.Text := 'select  distinct a.FIS_DTE+a.SLP_CD+a.BIL_NO,  ' + #13
                 + '     ISNULL(a.DEPT_CD, '' '')	    DEPT_CD,    ' + #13
                 + '     a.REGDTE                      REGDTE,     ' + #13
                 + '     a.FIS_DTE	                    FIS_DTE,    ' + #13
                 + '     a.SLP_CD	                    SLP_CD,	    ' + #13
                 + '     a.BIL_NO	                    SEQNO,	    ' + #13
                 + '     ISNULL(b.FUNDS_KND_CD,'' '')	FUNDS_KND_CD, ' + #13
                 + '     ISNULL(CASE a.COUNTS WHEN 0 THEN b.TITLE WHEN 1 THEN b.TITLE ELSE b.TITLE+'' 외 ''+CONVERT(VARCHAR(5), a.COUNTS - 1)+'' 건'' END, b.COMMENTS) TITLE, ' + #13
                 + '     a.D_SUM		                    D_SUM,	    ' + #13
                 + '     a.C_SUM		                    C_SUM,      ' + #13
                 + '     ISNULL(b.VENDOR, '' '')       VENDOR,     ' + #13
                 + '     b.CHECK_NO                    CHECK_NO,   ' + #13
                 + '     b.BIL_CD                      BIL_CD      ' + #13
                 + 'from ( select MAX(DEPT_CD) DEPT_CD,            ' + #13
                 + '              REGDTE,                          ' + #13
                 + '		           FIS_DTE,	                        ' + #13
                 + ' 		         SLP_CD,	                        ' + #13
                 + ' 		         BIL_NO,                          ' + #13
                 + '              COUNT(distinct TITLE) COUNTS,    ' + #13
                 + ' 		         SUM(ISNULL(D_MONY,0))	D_SUM,  	' + #13
                 + '		           SUM(ISNULL(C_MONY,0))	C_SUM     ' + #13
                 + '	        from GCSLIPFT                         ' + #13
                 + '        where FIS_DTE BETWEEN ' + QuotedStr(iFIS_DTE1) + ' AND ' + QuotedStr(iFIS_DTE2) + #13
                 + '          and SLP_CD  LIKE ' + QuotedStr(iSLP_CD + '%') + #13
                 + '          and BIL_NO  BETWEEN ' + QuotedStr(iSEQNO1) + ' AND ' + QuotedStr(iSEQNO2) + #13
                 + '          and SLP_ACT_CD <= ' + QuotedStr(iSLP_ACT_CD) + #13
                 + '          and ( (COST_UNT IS NULL) OR (COST_UNT LIKE ' + QuotedStr(iCOST_UNT + '%') + ')) ' + #13
                 + '          and ( (DEPT_CD IS NULL)  OR (DEPT_CD  LIKE ' + QuotedStr(iDEPT_CD + '%') + ')) ' + #13
                 + '          and HOSPI LIKE ' + QuotedStr(iHOSPI + '%') + #13
                 + '        group by REGDTE, FIS_DTE, SLP_CD, BIL_NO ) a, GCSLIPFT b                ' + #13
                 + 'where a.REGDTE  = b.REGDTE                                                      ' + #13
                 + '  and a.SLP_CD	 = b.SLP_CD                                                      ' + #13
                 + '  and a.FIS_DTE = b.FIS_DTE                                                     ' + #13
                 + '  and a.BIL_NO	 = b.BIL_NO                                                      ' + #13

         // 이 조건이 도대체 무슨짓인지 모르겠다..ㅡㅡ;
         // 이 조건때문에 조회가 안되는 건이 발생해서 일단 주석처리함..
         // 2005.05.19

                 + '  and b.ROWNO	 = (SELECT MIN(c.ROWNO)                                          ' + #13
                 + '                     FROM GCSLIPFT  c, GCSLIPFT d                               ' + #13
                 + '                    WHERE c.REGDTE  = d.REGDTE                                  ' + #13
                 + '                      AND c.FIS_DTE = d.FIS_DTE                                 ' + #13
                 + '                      AND c.SLP_CD  = d.SLP_CD                                  ' + #13
                 + '                      AND c.BIL_NO  = d.BIL_NO )                                ' + #13

               + 'order by a.FIS_DTE,a.SLP_CD,a.BIL_NO                                            ' + #13;
         }
         LogWrite(TraceValue, 'TGC1900S5', 'SetSQLQuery' + CRLF + SQLDebug(CDSet3));
         SQLWriter(CDSet3);
        //CDSet3.SQL.SaveToFile('C:\20171117.TXT');
         Open;
         Last;
         EnableControls;
         CDSet1.Tag := 1;
      end;

     IF (CDSet3.FieldByName('LuSLP_CD').Value <> '') THEN
     BEGIN
         with GCCmnDMS.CDSet08 do begin
              Close;
              Sql.Clear;
              Sql.Text :=
                 'SELECT CODEGUBN, CCD	, CODNAME, ETC                   ' +
                 '  FROM CCCODEST                                        ' +
                 'WHERE CODEGUBN = ''107''                               ' +
                 'ORDER BY CODNAME                                       ';
              Open;
              First;
              EnableControls;
         end;
     END;

   finally
      HideWait;
   end;
end;

procedure TGC1100S.DS3DataChange(Sender: TObject; Field: TField);
var
   sREGDTE: string;
begin
   try
      Screen.Cursor := crHourGlass;

      if CDSet3.RecordCount = 0 then
         Exit;

      // 결의구분 세팅...
      if CDSet3.RecordCount > 0 then
         DBLCBoxSLP_CD.KeyValue := CDSet3.FieldByName('SLP_CD').Value;

      //전표테이블의 조회조건 세팅
      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;

         // Summary정보/ Detail정보
         if chkSum.Checked then
         begin
            Sql.Text := '	select 	b.FIS_DTE		            	FIS_DTE,	                        '
               + '         b.SLP_CD		            	SLP_CD,	                          '
               + '         b.BIL_NO		            	SEQNO,	                          '
               + '         b.ROWNO			            	ROWNO,                            '
               + '         b.HOSPI			            	HOSPI,                            '
               + '         b.VALID			            	VALID,                            '
               + '         b.DET_REQ_NO	          	DET_REQ_NO,	                      '
               + '         b.BUD_AGRE_NO	          	BUD_AGRE_NO,	                    '
               + '         ISNULL(a.ACCT_CD, '' '') 	ACCT_CD,	                        '
               + '         ISNULL(b.DEPT_CD,'' '')		DEPT_CD,                          '
               + '         ISNULL(b.COST_UNT,'' '')	COST_UNT,	                        '
               + '         b.OCC_DTE		            	OCC_DTE,	                        '
               + '         b.REGDTE		            	REGDTE,	                          '
               + '         b.REG_USR		            	REG_USR,	                        '
               + '         b.UPDT_DTE		          	UPDT_DTE,	                        '
               + '         b.UPDTPS		            	UPDTPS,	                          '
               + '         ISNULL(b.FUNDS_KND_CD,'' '')	FUNDS_KND_CD,	                '
               + '         a.D_MONY	              	D_MONY,	                          '
               + '         a.C_MONY	              	C_MONY,	                          '
               + '         ISNULL(b.FUNDS_CD,'' '')	FUNDS_CD,                         '
               + '         b.RPLC_SLPNO	          	RPLC_SLPNO,	                      '
               + '         b.SLP_ACT_CD	          	SLP_ACT_CD,                       '
               + '         CASE a.COUNTS WHEN 0 THEN b.TITLE WHEN 1 THEN b.TITLE ELSE b.TITLE+'' 외 ''+CONVERT(VARCHAR(5), a.COUNTS - 1)+'' 건'' END TITLE, '
               + '         ISNULL(b.VENDOR,'' '')		VENDOR,                           '
               + '         ISNULL(b.BNK_CD,'' '')		BNK_CD,                           '
               + '         b.ACCNO			            	ACCNO,                            '
               + '         b.MGTNO			            	MGTNO,                            '
               + '         b.BIL_CD		            	BIL_CD,                           '
               + '         b.BIL_NO		            	BIL_NO,                           '
               + '         b.CUR_CD		            	CUR_CD,                           '
               + '         ISNULL(b.EXC_RAT,0)	    	EXC_RAT	,                         '
               + '         b.SDTE			            	SDTE,                             '
               + '         b.EDTE			            	EDTE,                             '
               + '         b.COMMENTS		          	COMMENTS,                         '
               + '         ISNULL(b.SVG_TRS_CD,'''') SVG_TRS_CD,                       '
               + '         b.MGTITEM1		          	MGTITEM1,                         '
               + '         b.MGTITEM2		          	MGTITEM2,                         '
               + '         b.MGTITEM3		          	MGTITEM3,                         '
               + '         b.CHECK_NO		          	CHECK_NO                          '
               + '   from ( select SUM(ISNULL(C_MONY,0)) C_MONY,                       '
               + '                 SUM(ISNULL(D_MONY,0)) D_MONY,                       '
               + '                 count(distinct TITLE) COUNTS,                       '
               + '                 FIS_DTE,                                            '
               + '                 SLP_CD,                                             '
               + '                 BIL_NO,                                             '
               + '                 ACCT_CD                                             '
               + '            from GCSLIPFT                                            '
               + '           where FIS_DTE = :iFIS_DTE                                 '
               + '             and	SLP_CD  = :iSLP_CD                                  '
               + '             and	BIL_NO  = :iSEQNO                                   '
               + '             and	DEPT_CD LIKE RTRIM(:iDEPT_CD) + ''%''               '
               + '   	      group by FIS_DTE, SLP_CD, BIL_NO, ACCT_CD ) a, GCSLIPFT b '
               + '   where a.FIS_DTE = b.FIS_DTE                                       '
               + '     and a.SLP_CD  = b.SLP_CD                                        '
               + '     and a.BIL_NO  = b.BIL_NO                                        '
               + '     and b.ROWNO   = 1                                               '
               + '   order by b.ACCT_CD                                                '
         end
         else
         begin
            Sql.Text := '	select 	FIS_DTE	                                 '
               + '       , SLP_CD	                                 '
               + '       , BIL_NO	SEQNO	                           '
               + '       , ROWNO		                                 '
               + '       , HOSPI                                    '
               + '       , VALID                                    '
               + '       , DET_REQ_NO	                             '
               + '       , BUD_AGRE_NO	                             '
               + '       , ISNULL(ACCT_CD, '' '') ACCT_CD	         '
               + '       , ISNULL(DEPT_CD,'' '') DEPT_CD            '
               + '       , ISNULL(COST_UNT,'' '') COST_UNT          '
               + '       , OCC_DTE	                                 '
               + '       , REGDTE	                                 '
               + '       , REG_USR	                                 '
               + '       , UPDT_DTE                                 '
               + '       , UPDTPS	                                 '
               + '       , ISNULL(FUNDS_KND_CD,'' '') FUNDS_KND_CD  '
               + '       , D_MONY	                                 '
               + '       , C_MONY	                                 '
               + '       , ISNULL(FUNDS_CD, '' '') FUNDS_CD         '
               + '       , RPLC_SLPNO	                             '
               + '       , SLP_ACT_CD	                             '
               + '       , TITLE	                                   '
               + '       , ISNULL(VENDOR, '' '') VENDOR             '
               + '       , ISNULL(BNK_CD, '' '') BNK_CD	           '
               + '       , ACCNO	                                   '
               + '       , MGTNO	                                   '
               + '       , BIL_CD	                                 '
               + '       , BIL_NO	                                 '
               + '       , CUR_CD	                                 '
               + '       , ISNULL(EXC_RAT,0)	EXC_RAT	               '
               + '       , SDTE	                                   '
               + '       , EDTE	                                   '
               + '       , COMMENTS                                 '
               + '       , SVG_TRS_CD                               '
               + '       , MGTITEM1                                 '
               + '       , MGTITEM2                                 '
               + '       , MGTITEM3                                 '
               + '       , CHECK_NO                                 '
               + '    from GCSLIPFT                                 '
               + '   where REGDTE  = :iREGDTE                       '
               + '     and SLP_CD  = :iSLP_CD                       '
               + '     and BIL_NO  = :iSEQNO                        '
               + '     and FIS_DTE = :iFIS_DTE                      '
               + '     and DEPT_CD LIKE RTRIM(:iDEPT_CD) + ''%''    '
               + '   order by FIS_DTE,SLP_CD,BIL_NO,ROWNO           ';
         end;

         // MessageDlgTimer(SQL.Text);
         if not chkSum.Checked then
            Parameters.ParamByName('iREGDTE').Value := CDSet3.FieldByName('REGDTE').Value;
         Parameters.ParamByName('iSLP_CD').Value := CDSet3.FieldByName('SLP_CD').Value;
         Parameters.ParamByName('iSEQNO').Value := CDSet3.FieldByName('SEQNO').Value;
         Parameters.ParamByName('iFIS_DTE').Value := CDSet3.FieldByName('FIS_DTE').Value;
         Parameters.ParamByName('iDEPT_CD').Value := '';

         SQLWriter(CDSet1);
         Open;
         First;
      end;

      if CDSet1.FieldByName('SEQNO').AsString <> '' then
         PnlSEQNO.Caption := CDSet1.FieldByName('SEQNO').AsString
      else
         PnlSEQNO.Caption := '000';

      //하단 각 박스에 대한 세팅을 실시한다.
      DBLCBox01.KeyValue := CDSet1.FieldByName('FUNDS_KND_CD').Value;
      if CDSet1.FieldByName('REGDTE').AsString <> '' then
      begin
         sREGDTE := CDSet1.FieldByName('REGDTE').AsString;
         Insert('-', sREGDTE, 5);
         Insert('-', sREGDTE, 8);
         StaticText1.Caption := sREGDTE;
      end
      else
         StaticText1.Caption := DateToStr(Date);
      if (CDSet3.FieldByName('FIS_DTE').AsString <> '') then
         DTP6.Date := StrToDate2(CDSet3.FieldByName('FIS_DTE').AsString);
      DBLCBoxHOSPI.KeyValue := CDSet1.FieldByName('HOSPI').Value;

      CheckSLP_CD;
      CDSet1.EnableControls;
      CDSet1.AfterScroll := CDSet1AfterScroll;

      GetSlipSum(Sender);

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC1100S.btn_CloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1100S.bbt_PrintClick(Sender: TObject);
var
   wFisDte: string;
   wADOQuery : TADOQuery;
begin
   if (not CDSet3.Active) or (CDSet3.RecordCount = 0) then
   begin
      myDialogs.MessageDlgTimer('출력할 자료가 없습니다. ' + #13 + '조회후 출력가능합니다.');
      exit;
   end;

   try
      SCreen.Cursor := crHourGlass;
      // 레포트화면생성 (낱장출력)
      Application.CreateForm(TGC1100S1, GC1100S1);
      {
           ///////////////////////////////////////////////////////////////////////////
           GC1100S1.fLIST  := TStringList.Create;
           GC1100S1.fALIST := TStringList.Create;

           for i := 0 to fLIST.Count - 1 do begin
             GC1100S1.fList.Add(fLIST.Strings[i]);
           end;

           for i := 0 to fALIST.Count - 1 do begin
             GC1100S1.fAList.Add(fALIST.Strings[i]);
           end;
           ///////////////////////////////////////////////////////////////////////////
      }

      with GC1100S1 do
      begin
         QRL_Hospi.Caption := CDSet1.FieldByName('LuHOSPI').AsString;
         if CDSet3.FieldByName('SLP_CD').AsString = '2' then
         begin
            if CDSet1.Locate('ACCT_CD', '11291', [loCaseInsensitive]) then
               PHeader.Caption := '전도금지출결의서'
            else
               PHeader.Caption := '지출결의서';
         end
         (* 2009.11.10 자동수입결의서 출력 위해...*)
         //else if CDSet3.FieldByName('SLP_CD').AsString = '4' then //20020812 KSH 추가
         //   PHeader.Caption := '수입결의서'
         else if CDSet3.FieldByName('SLP_CD').AsString = '5' then //20020812 KSH 추가
            PHeader.Caption := '지출결의서'
         else if CDSet3.FieldByName('SLP_CD').AsString = '6' then
            PHeader.Caption := '대체결의서'
         (*2009.08.26 고유목적사업준비금*)
         else if CDSet3.FieldByName('SLP_CD').AsString = '8' then
            PHeader.Caption := '대체결의서'
         else
         begin
            if CDSet1.Locate('ACCT_CD', '11291', [loCaseInsensitive]) then
               PHeader.Caption := '전도금정산서'
            else
               PHeader.Caption := CDSet3.FieldByName('LuSLP_CD').AsString + '결의서';
         end;

         // 자동지출전표인 경우에는 작성부서를 '원무과'로 세팅.
         if (CDSet3.FieldByName('SLP_CD').AsString = '5') or
            (CDSet3.FieldByname('SLP_CD').AsString = '6') then
            QRL_Dept.Caption := '원무과'
         else
            QRL_Dept.Caption := DBLCBoxCU0.Text;
         QRl_SheetNo.Caption := CDSet1.FieldByName('FIS_DTE').AsString + '-' +
                                CDSet1.FieldByName('SLP_CD').AsString  + '-' +
                                CDSet1.FieldByName('SEQNO').AsString;

//       QRL_Name.Caption  := CDSet3.FieldByName('PRESI').AsString;

//       2021.01.14 혜지샘 요청....전표에서 선택한 행의 거래처(상대처)와 무관한 대표자 명이 찍힌다.
//       거래처는 하단 DBEdit1.Text 를 찍어주고, 대표자는 CDSet3의 PRESI를 찍어주는 형태여서 이런 현상이 발생함.
//       CDSet1의 선택행의 사업자번호를 받아서 대표자명을 다시 셀렉 하자.
         wADOQuery := TADOQuery.Create(Application);
         wADOQuery.Connection := GCCmnDMS.ADOConnection1;
         If CDSet1.FieldByName('VENDOR').AsString <> '' Then
         Begin
             With wADOQuery Do
             Begin
                 Close;
                 SQL.Clear;
                 SQL.Text := 'SELECT VENDOR_CD, VENDOR_NM, BIZSNO, ACCNO, BNK_CD, PRESI    '
                           + '  FROM GEVNDIFT                                              '
                           + ' WHERE ISNULL(VALID, ''Y'') <> ''N''                         '
                           + '   AND BIZSNO = :iBIZSNO                                     ';
                 Parameters.ParamByName('iBIZSNO').Value := CDSet1.FieldByName('VENDOR').AsString;
                 Open;

                 QRL_Name.Caption := FieldByName('PRESI').AsString;
             End;
             wADOQuery.Destroy;             
         End
         Else
         Begin
             QRL_Name.Caption := ''; 
         End;

         QRL_DrSum.Caption := PnlD_MONY.Caption;
         QRL_CrSum.Caption := PnlC_MONY.Caption;

         QRl_VendorNm.Caption := DBLCBoxVC.Text + '(' + DBEdit1.Text + ')';
         //작성년월일,적요
         if CDSet3.FieldByName('SLP_CD').AsString = '1' then
            wFisDte := CDSet1.FieldByName('FIS_DTE').AsString
         else
            wFisDte := CDSet1.FieldByName('REGDTE').AsString;
         QRL_DTE.Caption   := Copy(wFisDte, 1, 4) + '-' + Copy(wFisDte, 5, 2) + '-' + Copy(wFisDte, 7, 2);
         QRL_TITLE.Caption := CDSet3.FieldByName('TITLE').AsString;
         //금액
         QRL_Mony.Caption := '金' + To_KorNumber(fD_SUM) + '원정' + '(' + pnlD_MONY.Caption + ')';

         QuickRep1.ReportTitle := PHeader.Caption;

         QuickRep1.Preview;
      end;

   finally
      GC1100S1 := nil;
      GC1100S1.Free;
     // fList.Free;
     // fAList.Free;
   end;
end;

procedure TGC1100S.BackKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
      if TDBLookupComboBox(Sender) = DBLCBoxCU then
         Edit1.Text := '';
   end;
end;

procedure TGC1100S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   //합계금액을 구하는 로직을 다른 이벤트로 보내야 한다.
   if (Key = #13) then
   begin
      if (DBGrid1.SelectedIndex) < (DBGrid1.Columns.Count - 1) then
          DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1;
   end;
end;

procedure TGC1100S.DBLCBox06Click(Sender: TObject);
begin
//   if (DBLCBox06.KeyValue < '6') then   // 2007-06-07(*)
   if (DBLCBox06.KeyValue <> '4') and (DBLCBox06.KeyValue < '6') then   // 2007-06-07(*)
      BBt_AllDelete.Enabled := False
   else
      BBt_AllDelete.Enabled := True;

   if DBLCBox06.KeyValue = '2' then
   begin
      Label30.Caption := '지출예정일자';
      DBGrid3.Columns[0].Title.Caption := '지출예정일자';
   end
   else
   begin
      Label30.Caption := '회 계  일 자';
      DBGrid3.Columns[0].Title.Caption := '회계일자';
   end;
end;

procedure TGC1100S.BTn_PrintAllClick(Sender: TObject);
begin
   if (not CDSet3.Active) or (CDSet3.RecordCount = 0) then
   begin
      myDialogs.MessageDlgTimer('출력할 자료가 없습니다. ' + #13 + '조회후 출력가능합니다.');
      exit;
   end;

   try
      ShowWait(005);
      Application.ProcessMessages;

      CDSet3.First;
      CDSet1.DisableControls;
      // 레포트화면생성 (전체출력)
      GC1100S2 := TGC1100S2.Create(Application);

      GC1100S2.QuickRep1.Preview;
   finally
      GC1100S2 := nil;
      GC1100S2.Free;
      Application.ProcessMessages;
      CDSet1.EnableControls;
   end;
end;

procedure TGC1100S.RBtn1Click(Sender: TObject);
begin
   DBLCBoxVC.ListSource := nil;
   DBLCBoxVC.KeyField   := '';
   DBLCBoxVC.ListField  := '';
   CDSet1.FieldByName('VENDOR').EditMask := '';
   DBEdit1.MaxLength := 0;

   if TRadioButton(Sender) = RBtn1 then
   begin
      DBLCBoxVC.ListSource := DSVC;
      DBLCBoxVC.KeyField   := 'BIZSNO';
      DBLCBoxVC.ListField  := 'VENDOR_NM';
      CDSet1.FieldByName('VENDOR').EditMask := '999-99-99999;0;';
   end;
   if TRadioButton(Sender) = RBtn2 then
   begin
      DBLCBoxVC.ListSource := GCCmnDMS.DSCU;
      DBLCBoxVC.KeyField   := 'DEPT_CD';
      DBLCBoxVC.ListField  := 'DEPT_NM';
      DBEdit1.MaxLength    := 5;
   end;
end;

procedure TGC1100S.DBGrid1Enter(Sender: TObject);
begin
   DBGrid1.SelectedIndex := 2;
end;

// 비용계정내용 조회

procedure TGC1100S.CheckRPLCOT;
begin
   // 경과수익비용계정에 대한 계약번호, 납입기간을 조회한다.
   if CDSet1.FieldByName('DET_REQ_NO').AsString <> '' then
   begin
      with CDSet_Rplcot do
      begin
         Close;
         Sql.Clear;
         SQL.Text := 'select CONTACT_NO, '
            + '       Str_replace(CONVERT(VARCHAR(10), CONVERT(DATE, SUBM_SDTE), 102), ''.'', ''-'')+''~''+   '
            + '       Str_replace(CONVERT(VARCHAR(10), CONVERT(DATE, SUBM_EDTE), 102), ''.'', ''-'') SUBM_DTE '
            + '  from GCRPLCOT    '
            + ' where DET_REQ_NO = rtrim(''' + CDSet1.FieldByName('DET_REQ_NO').AsString + ''') ';
         Open;
      end;
      lbl_ContactNo.Visible := True;
      DBE_Contactno.Visible := True;
      DBE_SubmDte.Visible   := True;
   end
   else
   begin
      lbl_ContactNo.Visible := False;
      DBE_SubmDte.Visible   := False;
      DBE_Contactno.Visible := False;
   end;
end;

procedure TGC1100S.CheckSLP_CD;
begin
   if DBLCBoxSLP_CD.KeyValue = '1' then
   begin
      Label22.Caption := '수입  일자';
   end;

   if DBLCBoxSLP_CD.KeyValue = '2' then
   begin
      Label22.Caption := '지출예정일';
   end;

   if DBLCBoxSLP_CD.KeyValue = '3' then
   begin
      Label22.Caption := '회계  일자';
   end;
end;

procedure TGC1100S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Edit1 then
         DBLCBoxCU.KeyValue := Edit1.Text;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC1100S.GetSlipSum(Sender: TObject);
begin
   CDSet1.DisableControls;
   fD_SUM := 0;
   fC_SUM := 0;
   CDSet1.First;
   while not CDSet1.EOF do
   begin
      fD_SUM := fD_SUM + CDSet1.FieldByName('D_MONY').AsFloat;
      fC_SUM := fC_SUM + CDSet1.FieldByName('C_MONY').AsFloat;
      CDSet1.Next;
   end;
   // 이부분을 안주면 행번호가 이상하게 채번됨....(0421)
   CDSet1.Last;

   CDSet1.EnableControls;
   PnlD_MONY.Caption := FloatToStrF(fD_SUM, ffCurrency, 15, 0);
   PnlC_MONY.Caption := FloatToStrF(fC_SUM, ffCurrency, 15, 0);
end;

procedure TGC1100S.DBLCBoxCUClick(Sender: TObject);
begin
   Edit1.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC1100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC1100S := nil;
end;

procedure TGC1100S.DS1DataChange(Sender: TObject; Field: TField);
begin
   if CDSet1.Tag = 0 then
      Exit;
     // 비용계정조회
   CheckRPLCOT;

   // 전도금계정
   if CDSet1.FieldByName('ACCT_CD').AsString = '11291' then
   begin
      lbl_FundsCd.Visible  := True;
      DBE_FundsCd.Visible  := True;
      DBLC_FundsCd.Visible := True;
   end
   else
   begin
      lbl_FundsCd.Visible  := False;
      DBE_FundsCd.Visible  := False;
      DBLC_FundsCd.Visible := False;
   end;
end;

procedure TGC1100S.CDSet3CalcFields(DataSet: TDataSet);
begin
   // 상대처표시 1: 거래처, 2: 부서, 3:기타, 4: 개인
   if DataSet.FieldByName('BIL_CD').AsString = '1' then
      DataSet.FieldByName('CaVENDOR_NM').AsString := DataSet.FieldByName('LuVENDOR_NM').AsString
   else
      if DataSet.FieldByName('BIL_CD').AsString = '2' then
      DataSet.FieldByName('CaVENDOR_NM').AsString := DataSet.FieldByName('LuDEPT_NM').AsString
   else
      DataSet.FieldByName('CaVENDOR_NM').AsString := DataSet.FieldByName('VENDOR').AsString;

   // 전체출력 레포트
   CDSet3.FieldByName('c_MONEY').AsString := '金' +
                                             To_KorNumber(CDSet3.FieldByName('D_SUM').AsFloat) + '원정' + '(' +
                                             FloatToStrF(CDSet3.FieldByName('D_SUM').AsFloat, ffCurrency, 15, 0) + ')';

   if CDSet3.FieldByName('SLP_CD').AsString = '5' then
   begin
      CDSet3.FieldByName('c_TITLE').AsString := '지출결의서';
   end
   else if CDSet3.FieldByName('SLP_CD').AsString = '6' then
      CDSet3.FieldByName('c_TITLE').AsString := '대체결의서'
   (*2009.08.26 고유목적사업준비금*)
   else if CDSet3.FieldByName('SLP_CD').AsString = '8' then
      CDSet3.FieldByName('c_TITLE').AsString := '대체결의서'
   else
   begin
      CDSet3.FieldByName('c_TITLE').AsString := CDSet3.FieldByName('LuSLP_CD').AsString + '결의서';
   end;

   // 자동지출전표인 경우에는 작성부서를 '원무과'로 세팅.
   if (CDSet3.FieldByName('SLP_CD').AsString = '5') or
      (CDSet3.FieldByName('SLP_CD').AsString = '6') then
      CDSet3.FieldByName('c_DEPT').AsString := '원무과'
   else
      CDSet3.FieldByName('c_DEPT').AsString := CDSet3.FieldByName('LuDEPT_CD').AsString;
   CDSet3.FieldByName('c_SheetNo').AsString := CDSet3.FieldByName('FIS_DTE').AsString + '-' +
                                               CDSet3.FieldByName('SLP_CD').AsString  + '-' +
                                               CDSet3.FieldByName('SEQNO').AsString;
end;

// 전표삭제

procedure TGC1100S.BBt_AllDeleteClick(Sender: TObject);
var
   rv: LongInt;
begin
   try
      if (not CDSet3.Active) and (CDSet3.RecordCount = 0) then
         exit;
      if MessageDlg('선택된 전표를 삭제하시겠습니까?', mtInformation, [mbOk, mbCancel], 0) = mrCancel then
         Exit;

      // 전표처리삭제처리중입니다.
      ShowWait(103);
      Application.ProcessMessages;

      // gca_p_30.pas
      rv := gca_p_delGCSLNPYT(CDSet3.FieldByName('FIS_DTE').AsString,
                              CDSet3.FieldByName('SLP_CD').AsString ,
                              CDSet3.FieldByName('SEQNO').AsString  );
      if rv > 0 then
      begin
         MessageDlg('전표삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
         BitBtnSelClick(Sender);
      end;

   finally
      HideWait;
   end;
end;

procedure TGC1100S.Edit1Change(Sender: TObject);
begin
   DBLCBoxCU.KeyValue := Edit1.Text;
end;

procedure TGC1100S.Edit2Change(Sender: TObject);
begin
   DBLCBoxCU0.KeyValue := Edit2.Text;
end;

procedure TGC1100S.DBEdit2Change(Sender: TObject);
begin
   DBLCBoxCU1.KeyValue := DBEdit2.Text;
end;

procedure TGC1100S.CDSet1CalcFields(DataSet: TDataSet);
begin
   if CDSet1.RecNo > 0 then
      CDSet1.FieldByName('CaRowNo').Value := CDSet1.RecNo
   else
      CDSet1.FieldByName('CaRowNo').Value := CDSet1.RecordCount;
end;

procedure TGC1100S.CDSet1AfterScroll(DataSet: TDataSet);
begin
   RBtn1.Checked := False;
   RBtn2.Checked := False;
   RBtn3.Checked := False;
   RBtn4.Checked := False;

   // 부서, 거래처, 개인, 기타를 표시한다.
   if CDSet1.FieldByName('BIL_CD').AsString = '1' then
   begin
      RBtn1.Checked := True;
      RBtn1Click(RBtn1);
   end
   else
      if CDSet1.FieldByName('BIL_CD').AsString = '2' then
   begin
      RBtn2.Checked := True;
      RBtn1Click(RBtn2);
   end
   else
      if CDSet1.FieldByName('BIL_CD').AsString = '5' then
   begin
      RBtn4.Checked := True;
      RBtn1Click(RBtn4);
   end
   else
      if CDSet1.FieldByName('BIL_CD').AsString = '3' then
   begin
      RBtn3.Checked := True;
      RBtn1Click(RBtn3);
   end;
end;

procedure TGC1100S.CDSet3AfterClose(DataSet: TDataSet);
begin
   PnlD_MONY.Caption   := '';
   PnlC_MONY.Caption   := '';
   StaticText1.Caption := '';
   PnlSEQNO.Caption    := '';
end;

procedure TGC1100S.Edit3Change(Sender: TObject);
begin
   DBLookupComboBox1.KeyValue := Edit3.Text;
end;

procedure TGC1100S.DBLookupComboBox1Click(Sender: TObject);
begin
   Edit3.Text := DBLookupComboBox1.KeyValue;
end;

procedure TGC1100S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(DTP1, DTP5);
end;

procedure TGC1100S.DBGrid3TitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

procedure TGC1100S.bbt_ExcelClick(Sender: TObject);
var
   xl,   xlbook, xlsheet : Variant;
   ii, jj : Integer;
   sGrid : TStringGrid;
   Title : String;
   i_col, i_row: integer;
   outfile: TextFile;
   s_writeln, s_FileName, sfisDate: string;

const
     xlEdgeLeft   = 7;
     xlContinuous = 1;
     xlThin       = 2;
begin
   if not CDSet1.Active then
   begin
      MessageDlg('조회 후 저장할 수 있습니다.', mtWarning, [mbOK], 0);
      Exit;
   end;
   try

      stgd_Data.ColCount := DBGrid3.Columns.Count + 1;
      stgd_Data.RowCount := DBGrid3.FieldCount;  //.RowCount;

     stgd_Data.Cells[0 ,0] := '회계일자';
     stgd_Data.Cells[1 ,0] := '결의구분';
     stgd_Data.Cells[2 ,0] := '번호';
     stgd_Data.Cells[3 ,0] := '자금종류';
     stgd_Data.Cells[4 ,0] := '거래처';
     stgd_Data.Cells[5 ,0] := '거래처명';
     stgd_Data.Cells[6 ,0] := '작성부서';
     stgd_Data.Cells[7 ,0] := '품명';
     stgd_Data.Cells[8 ,0] := '금액';

      i_Row :=1;
      with CDSet3 do
      begin
         First;
         while not Eof do
         begin
            stgd_Data.Cells[0, i_Row] := Trim(FieldByName('FIS_DTE').AsString);
            stgd_Data.Cells[1, i_Row] := Trim(FieldByName('LuSLP_CD').AsString);
            stgd_Data.Cells[2, i_Row] := Trim(FieldByName('SEQNO').AsString);
            stgd_Data.Cells[3, i_Row] := DBLCBox01.Text;//(FieldByName('FUNDS_KND_CD').AsString);
            stgd_Data.Cells[4, i_Row] := Trim(FieldByName('VENDOR').AsString);
            stgd_Data.Cells[5, i_Row] := Trim(FieldByName('CaVENDOR_NM').AsString);
            stgd_Data.Cells[6, i_Row] := Trim(FieldByName('LuDEPT_NM').AsString);
            stgd_Data.Cells[7, i_Row] := Trim(FieldByName('TITLE').AsString);
            stgd_Data.Cells[8, i_Row] := Trim(FieldByName('D_SUM').AsString);

            INC(i_Row);
            stgd_Data.RowCount := i_Row;
            Next;
         end;

      end;

     sGrid := stgd_Data;

     if Trim(sGrid.Cells[0, 1]) = '' then begin
        showmessage('변환할 자료가 없습니다!');
        Exit;
     end;

     CoInitialize(nil);

     try
        xl:= CreateOleObject('Excel.Application');
        xlbook  := xl.WorkBooks.Add;
        xlsheet := xlbook.Sheets['sheet1'];


        xlsheet.Name := '결산전표 조회'   ;

        xl.Visible := True;
        xlsheet.Cells[1, 1]:= '';

        for jj := 1 to sGrid.ColCount-1 do begin
            xlsheet.Cells[2, jj] := sGrid.Cells[jj - 1, 0];
            xlsheet.Columns.Cells[2, jj].Interior.ColorIndex := 34;

        end;

        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 1 to sGrid.ColCount - 1 do
            //begin
            //xlsheet.Cells[ii + 2, jj] := ''''+ sGrid.Cells[jj - 1, ii];
                if (jj <> 9)  then
                xlsheet.Cells[ii + 2, jj] := ''''+ sGrid.Cells[jj - 1, ii]
                else
                 xlsheet.Cells[ii + 2, jj] := FormatFloat('#,##0',  StrToFloat(sGrid.Cells[jj - 1, ii])) ;
            //showmessage(IntToStr(jj)+', '+IntToStr(jj));
            //end;
        end;

        xlsheet.Columns.EntireColumn.AutoFit;    //자동줄맞춤
        xlsheet.Columns.EntireColumn.HorizontalAlignment := -4108; // 가운데 정렬
        xlsheet.Cells.Font.Name :='굴림체';      //글자체설정
        xlsheet.Cells.Font.FontStyle :='보통';
        xlsheet.Cells.Font.Size := 9;
     except on E:EOleException do begin
               ShowMessage(E.Message);
               xlbook.Close;
               xl.Quit;
            end;
     end;   finally

   end;

end;

end.
