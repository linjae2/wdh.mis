unit GC1220T;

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
   ExtCtrls,
   StdCtrls,
   Buttons,
   Grids,
   DBGrids,
   ComCtrls,
   Db,
   DBClient,
   DBCtrls,
   Mask,
   Variants,
   ADODB,
   Menus,
   MaskUtils;

type
   TGC1220S = class(TForm)
      Panel1: TPanel;
      DS1: TDataSource;
      Panel2: TPanel;
      CDSet1: TADOQuery;
      CDSet1LuHOSPI: TStringField;
      CDSet1CaPAY_MONY: TCurrencyField;
      CDSet1LuVENDOR_CD1: TStringField;
      CDSet1LuDEPT_CD: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1PUTIN_NO: TStringField;
      CDSet1COMP_YN: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1SLP_CD: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1ROWNO: TIntegerField;
      CDSet1COST_UNT: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1ID: TStringField;
      CDSet1MONY: TBCDField;
      CDSet1OG_SCHDTE: TStringField;
      CDSet1OG_DTE: TStringField;
      CDSet1OLD_OG_DTE: TStringField;
      CDSet1CHECK_NO: TStringField;
      CDSet1DELAY_DAYS: TIntegerField;
      CDSet1DELAY_MONY: TBCDField;
      CDSet1TEXT: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1ACCNO_YN: TStringField;
      CDSet1ORDER_NO: TIntegerField;
      CDSet1FUNDS_CD: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1VENDOR_CD: TStringField;
      CDSet1LuFKC: TStringField;
      CDSet1LuVENDOR_CD: TStringField;
      CDSet1FLAG: TStringField;
      BitBtnSel: TBitBtn;
      PopMn1: TPopupMenu;
      mi_Ok: TMenuItem;
      mi_Cancel: TMenuItem;
      save: TMenuItem;
      PopMn2: TPopupMenu;
      all: TMenuItem;
      part: TMenuItem;
      CDSet3: TADOQuery;
      CDSet3VENDOR_CD: TStringField;
      CDSet3VENDOR_NM: TStringField;
      CDSet3FIS_DTE: TStringField;
      CDSet3C_MONY: TBCDField;
      CDSet3MBRNO: TStringField;
      CDSet10: TADOQuery;
      CDSet10VENDOR_CD: TStringField;
      CDSet10VENDOR_NM: TStringField;
      CDSet10FIS_DTE: TStringField;
      CDSet10C_MONY: TBCDField;
      CDSet10MBRNO: TStringField;
      CDSetTEmp: TADOQuery;
      CDSet1CaMBR_YN: TStringField;
      PageControl1: TPageControl;
      TabSheet1: TTabSheet;
      TabSheet2: TTabSheet;
      DBGrid1: TDBGrid;
      DBGrid2: TDBGrid;
      DS11: TDataSource;
      Panel4: TPanel;
      bnkcard: TBitBtn;
      BitBtn1: TBitBtn;
      Panel5: TPanel;
      sbt_CheckNo: TSpeedButton;
      Label5: TLabel;
      sbt_OgDte: TSpeedButton;
      sbt_OgDteClear: TSpeedButton;
      DTP4: TDateTimePicker;
      Panel3: TPanel;
      BitBtnSav: TBitBtn;
      BitBtnEnd: TBitBtn;
      BitBtnUnd: TBitBtn;
      BitBtnCheck: TBitBtn;
      BitBtnBank: TBitBtn;
      BitBtnPriAC: TBitBtn;
      BitBtnVendor: TBitBtn;
      Panel6: TPanel;
      BitBtn3: TBitBtn;
      Label6: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      Label11: TLabel;
      StaticText1: TStaticText;
      StaticText2: TStaticText;
      StaticText3: TStaticText;
      StaticText4: TStaticText;
      StaticText5: TStaticText;
      Label1: TLabel;
      Label3: TLabel;
      Label15: TLabel;
      Label2: TLabel;
      DTP1: TDateTimePicker;
      DTP2: TDateTimePicker;
      Med_Vendor: TMaskEdit;
      Med_check: TMaskEdit;
      CDSet11: TADOQuery;
      CDSet10PUTIN_NO: TStringField;
      CDSet10SHEET_NO: TStringField;
      StringField1: TStringField;
      StringField2: TStringField;
      CDSet10PRESI: TStringField;
      CDSet10ACCNO: TStringField;
      StringField3: TStringField;
      CDSet10ORDER_DTE: TStringField;
      CDSet10MONY: TBCDField;
      CDSet10DELAY_MONY: TBCDField;
      BCDField1: TBCDField;
      CDSet10TEXT: TStringField;
      CDSet10PHONE1: TStringField;
      CDSet10CHECK_NO: TStringField;
      CDSet10ACCNO_YN: TStringField;
      CDSet10MBRYN: TStringField;
      CDSet11SV_DTE: TStringField;
      CDSet11SV_CK: TStringField;
      Label4: TLabel;
      StaticText6: TStaticText;
      Label10: TLabel;
      StaticText7: TStaticText;
      CDSet1COMMISSION: TBCDField;
      CDSet11SMALLYN: TStringField;
      CDSet11COMMISSION: TBCDField;
      bbtnDateSelector: TBitBtn;
      procedure BitBtnCheckClick(Sender: TObject);
      procedure BitBtnEndClick(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure BitBtnSavClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure BitBtnBankClick(Sender: TObject);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure BitBtnPriACClick(Sender: TObject);
      procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure CDSet1BeforeInsert(DataSet: TDataSet);
      procedure sbt_CheckNoClick(Sender: TObject);
      procedure sbt_OgDteClick(Sender: TObject);
      procedure BitBtnVendorClick(Sender: TObject);
      procedure BitBtnUndClick(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure DBGrid1ColExit(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure mi_OkClick(Sender: TObject);
      procedure saveClick(Sender: TObject);
      procedure allClick(Sender: TObject);
      procedure partClick(Sender: TObject);
      procedure bnkcardClick(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure DBGridTitleClick(Column: TColumn);
      procedure DBGrid2DblClick(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
   private
      rv: Integer;
      procedure SumMONY;
      procedure SetPayMONY;
   public
      { Public declarations }
      procedure CheckDataOpen;
      function SaleCardDataOpen(DataSet: TADOQuery): Boolean;
   end;

var
   GC1220S: TGC1220S;

implementation

uses GCCommon,
   GCCMNDMT,
   mUtils,
   GC1221T,
   GC1220T1,
   GC1220T2,
   GC1220T3,
   gca_p_30,
   GC1220T5,
   GC1220T6,
   GC1220T7,
   GEWait,
   GC1100T
, DebugPrint, uLoggerConst, uLogger;

var
   fPAY1, fPAY, fMONY, fDELAY_MONY, fCOMMISSION_MONY: Double;

   {$R *.DFM}

   // 입력방지

procedure TGC1220S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   // 추가방지..
   Abort;
end;

// 수표발행부화면

procedure TGC1220S.BitBtnCheckClick(Sender: TObject);
begin
   CreateChildForm(TForm(GC1221S), TGC1221S);
end;

// 종료

procedure TGC1220S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// 조회

procedure TGC1220S.CheckDataOpen;
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         Filtered := False;
         Sql.Text := 'select a.PUTIN_NO	      PUTIN_NO,       ' + #13
            + ' 	    a.COMP_YN	               COMP_YN,        ' + #13
            + '		 a.FIS_DTE	               FIS_DTE,        ' + #13
            + ' 	    a.SLP_CD	               SLP_CD,         ' + #13
            + '		 a.SEQNO		               SEQNO,	       ' + #13
            + '       a.ROWNO		               ROWNO,          ' + #13
            + '       a.COST_UNT	               COST_UNT,       ' + #13
            + '       a.ACCT_CD	               ACCT_CD,        ' + #13
            + '       a.VENDOR_CD	            VENDOR_CD,      ' + #13
            + '       a.ID		                  ID,             ' + #13
            + '       a.MONY		               MONY,	          ' + #13
            + '       a.COMMISSION		         COMMISSION,	    ' + #13
            + '       a.OG_SCHDTE	            OG_SCHDTE,      ' + #13
            + '       a.OG_DTE	               OG_DTE,         ' + #13
            + '       a.OG_DTE      	         OLD_OG_DTE,     ' + #13
            + '       a.CHECK_NO	               CHECK_NO,       ' + #13
            + '       a.DELAY_DAYS	            DELAY_DAYS,     ' + #13
            + '       a.DELAY_MONY	            DELAY_MONY,     ' + #13
            + '       a.TEXT		               TEXT,           ' + #13
            + '       b.VENDOR_NM	            VENDOR_NM,      ' + #13
            + '       CASE b.ACCNO WHEN NULL THEN ''2'' ELSE ''1'' END ACCNO_YN,' + #13
            + '       a.ORDER_NO	               ORDER_NO,       ' + #13
            + '       ISNULL(a.FUNDS_CD,''1'')  FUNDS_CD,       ' + #13
            + '       a.HOSPI                   HOSPI,          ' + #13
            + '       '' ''                     FLAG            ' + #13
            + '  from GCSLNPYT a,                               ' + #13
            + '       ( select c.VENDOR_CD,                     ' + #13
            + '                c.VENDOR_NM,                     ' + #13
            + '                c.BIZSNO,                        ' + #13
            + '                Str_replace(d.CODNAME,''은행'','''') + '' '' + c.ACCNO ACCNO, ' + #13
            + '                c.PRESI,                         ' + #13
            + '                c.PHONE1                         ' + #13
            + '           from GEVNDIFT c, (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''107'') d ' + #13
            + '          where ISNULL(c.VALID, ''Y'') <> ''N''  ' + #13
            + '            and c.BNK_CD *= d.CCD                ' + #13
            + '       ) b                                       ' + #13
            + ' where a.OG_SCHDTE BETWEEN ''' + DateToStr2(DTP1.Date) + ''' AND ''' + DateToStr2(DTP2.Date) + ''' ' + #13
            + '	  and a.RPLC_YN    = ''Y''                                  ' + #13
            + '   and a.COMP_YN    = ''M''                                  ' + #13
            + '   and a.VENDOR_CD LIKE RTRIM(''' + Med_Vendor.Text + ''')+''%'' ' + #13
            + '	  and a.VENDOR_CD *= b.BIZSNO                               ' + #13
//// 2007-09-03 (*) --> 전표 생성을 업체명 순서대로......
//            + '	order by a.EXCG_DTE, a.SEQNO, CASE b.ACCNO WHEN NULL THEN ''2'' ELSE ''1'' END, b.VENDOR_NM, a.ORDER_NO ';
////2007-09-18 (*)
//            + '	order by b.VENDOR_NM, a.EXCG_DTE, a.SEQNO, CASE b.ACCNO WHEN NULL THEN ''2'' ELSE ''1'' END, a.ORDER_NO ';
            + '	order by b.VENDOR_NM, a.ORDER_NO ';
////////////////////////////////////////////
         LogWrite(TraceValue, 'TGC1220S', 'CheckDataOpen' + CRLF + SQLDebug(CDSet1));
         SQLWriter(CDSet1);

         Open;
         First;
         EnableControls;
      end;

      SumMony;

   finally
      HideWait;
   end;
end;

function TGC1220S.SaleCardDataOpen(DataSet: TADOQuery): Boolean;
var
   wCheck: string;
begin

   Result := False;
   try
      if Med_check.Text <> '' then
         wCheck := Med_check.Text
      else
         wCheck := '';

      //쿼리의 조회조건을 세팅한다.
      with CDSetTemp do
      begin
         Close;
         SQl.Clear;
         SQL.Text := ' SELECT COUNT(PUTIN_NO) ' + #13
            + '  FROM GCSLNPYT ' + #13
            + ' WHERE OG_DTE IS NOT NULL ' + #13
            + '   AND OG_DTE BETWEEN ''' + DATETOSTR2(DTP1.DATE) + ''' AND ''' + DATETOSTR2(DTP2.DATE) + '''' + #13
            + '   AND RPLC_YN = ''Y'' ';

         Open;

         if Fields[0].AsInteger = 0 then
         begin
            MessageDlgTimer('해당하는 자료가 존재하지 않습니다.');
            Exit;
         end;
      end;

      with DataSet do
      begin
         try
            ShowWait(001);
            Application.ProcessMessages;

            CLose;
            Sql.Clear;
            SQL.Text := ' SELECT SV_DTE, ' + #13
               + '         SV_CK, ' + #13
               + '         SMALLYN, ' + #13
               + '         PUTIN_NO, ' + #13
               + '         SHEET_NO, ' + #13
               + '         VENDOR_CD, ' + #13
               + '         VENDOR_NM, ' + #13
               + '         PRESI, ' + #13
               + '         ACCNO, ' + #13
               + '         FIS_DTE, ' + #13
               + '         ORDER_DTE, ' + #13
               + '         MONY, ' + #13
               + '         COMMISSION, ' + #13
               + '         DELAY_MONY, ' + #13
               + '         C_MONY - ISNULL(COMMISSION,0) AS C_MONY, ' + #13
               + '         TEXT, ' + #13
               + '         PHONE1, ' + #13
               + '         CHECK_NO, ' + #13
               + '         CASE MBRYN WHEN ''Y'' THEN ''3'' ELSE ACCNO_YN END  ACCNO_YN, ' + #13
               + '         MBRYN ' + #13
               + '    FROM(SELECT C.SV_DTE                       SV_DTE, ' + #13
               + '                C.SV_CK                        SV_CK, ' + #13
               + '                D.SMALLYN                      SMALLYN, ' + #13
               + '                A.PUTIN_NO                     PUTIN_NO, ' + #13
               + '                C.SHEET_NO                     SHEET_NO, ' + #13
               + '                C.VENDOR                       VENDOR_CD, ' + #13
               + '                D.VENDOR_NM                    VENDOR_NM, ' + #13
               + '                D.PRESI                        PRESI, ' + #13
               + '                ''367-01-206176''                ACCNO, ' + #13
               + '                A.FIS_DTE                      FIS_DTE, ' + #13
               + '                A.ORDER_DTE                    ORDER_DTE, ' + #13
               + '                ISNULL(C.C_MONY,0) + ISNULL(C.DELAY_MONY,0)  MONY, ' + #13
               + '                C.DELAY_MONY                   DELAY_MONY, ' + #13
               + '                A.COMMISSION                   COMMISSION, ' + #13
               + '                C.C_MONY                       C_MONY, ' + #13
               + '                C.TITLE                        TEXT, ' + #13
               + '                D.PHONE1                       PHONE1, ' + #13
               + '                C.CHECK_NO                     CHECK_NO, ' + #13
               + '                CASE ISNULL(D.ACCNO, '''') WHEN '''' THEN ''2'' ELSE ''1'' END ACCNO_YN, ' + #13
               + '                ''Y''                            MBRYN ' + #13
               + '           FROM(SELECT FIS_DTE||''-''||SLP_CD||''-''||BIL_NO  SHEET_NO, ' + #13
               + '                       VENDOR, ' + #13
               + '                       CHECK_NO, ' + #13
               + '                       FIS_DTE, ' + #13
               + '                       ISNULL(DET_REQ_NO, ''0'') DET_REQ_NO, ' + #13
               + '                       TITLE, ' + #13
               + '                       SV_CK, ' + #13
               + '                       SV_DTE, ' + #13
               + '                       SUM( CASE ACCT_CD WHEN ''' + GSGIACCT_CD + '''  THEN C_MONY ELSE 0 END ) C_MONY, ' + #13
               + '                       SUM( CASE ACCT_CD WHEN ''612992'' THEN C_MONY ELSE 0 END ) DELAY_MONY ' + #13
               + '                  FROM GCSLIPFT ' + #13
               + '                 WHERE FIS_DTE BETWEEN ''' + DATETOSTR2(DTP1.DATE) + ''' AND ''' + DATETOSTR2(DTP2.DATE) + '''' + #13
               + '                   AND ACCT_CD IN (''' + GSGIACCT_CD + ''', ''612992'') ' + #13
               + '                   AND SLP_CD IN (''2'', ''5'') ' + #13
               + '                   AND LEN(VENDOR) >= 10 ' + #13
               + '                   AND ABS(C_MONY) > 0 ' + #13
               + '                 GROUP BY FIS_DTE, SLP_CD, BIL_NO, VENDOR, CHECK_NO, FIS_DTE, DET_REQ_NO, TITLE, SV_CK, SV_DTE ' + #13
               + '               ) C, ' + #13
               + '               (SELECT PUTIN_NO, ' + #13
               + '                       TEXT, ' + #13
               + '                       VENDOR_CD, ' + #13
               + '                       OG_DTE, ' + #13
               + '                       CHECK_NO, ' + #13
               + '                       COMMISSION, ' + #13
               + '                       FIS_DTE, ' + #13
               + '                       MAX(ORDER_DTE)  ORDER_DTE ' + #13
               + '                  FROM GCSLNPYT ' + #13
               + '                 WHERE OG_DTE IS NOT NULL ' + #13
               + '                   AND OG_DTE BETWEEN ''' + DATETOSTR2(DTP1.DATE) + ''' AND ''' + DATETOSTR2(DTP2.DATE) + '''' + #13
               + '                   AND RPLC_YN = ''Y'' ' + #13
               + '                 GROUP BY PUTIN_NO, TEXT, VENDOR_CD, OG_DTE, CHECK_NO, FIS_DTE ' + #13
               + '               ) A, ' + #13
               + '               (SELECT A.BIZSNO,    A.SMALLYN, A.STRDTE, A.ENDDTE, C.VENDOR_CD, ' + #13
               + '                       C.VENDOR_NM, C.BIZSNO,  C.ACCNO,  C.PRESI,  C.PHONE1 ' + #13
               + '                  FROM GEMEMBRT A, GEVNDIFT C ' + #13
               + '                 WHERE A.BIZSNO              = C.BIZSNO ' + #13
               + '                   AND ISNULL(C.VALID, ''Y'') != ''N'' ' + #13
               + '               ) D ' + #13
               + '          WHERE A.PUTIN_NO          =* C.DET_REQ_NO ' + #13
               + '            AND A.OG_DTE            =* C.FIS_DTE ' + #13
               + '            AND A.VENDOR_CD         =* C.VENDOR ' + #13
               + '            AND A.TEXT              =* C.TITLE ' + #13
               + '            AND C.VENDOR            =  D.BIZSNO ' + #13
               + '            AND C.FIS_DTE BETWEEN D.STRDTE AND D.ENDDTE ' + #13
               + '         ) A ' + #13
               + '  ORDER BY VENDOR_NM ';
            LogWrite(TraceValue, 'TGC1220S', 'SaleCardDataOpen' + CRLF + SQLDebug(DataSet));
            SQLWriter(DataSet);

            Open;

            Result := (RecordCount > 0);

            First;
            EnableControls;

            HideWait;
         except
            HideWait;
         end;

      end;

   finally
      if Self.CDSet11.Active then
      begin
         bnkcard.Enabled := (Self.CDSet11.RecordCount > 0);
         BitBtn1.Enabled := (Self.CDSet11.RecordCount > 0);
      end;
   end;
end;

procedure TGC1220S.BitBtnSelClick(Sender: TObject);
begin
   if self.PageControl1.ActivePageIndex = 0 then
   begin
      CheckDataOpen;
   end
   else
   begin
      SaleCardDataOpen(Self.CDSet11);
   end;
end;

procedure TGC1220S.BitBtnSavClick(Sender: TObject);
var
   PUTIN_NO: Variant;
   ROWNO: Variant;
   SLP_CD: Variant;
   COMP_YN: Variant;
   OLD_OG_DTE: Variant;
   OG_DTE: Variant;
   ACCT_CD: Variant;
   COST_UNT: Variant;
   VENDOR_CD: Variant;
   MONY: Variant;
   DELAY_MONY: Variant;
   TEXT: Variant;
   REG_USR: Variant;
   FUNDS_CD: Variant;
   CHECK_NO: Variant;
   HOSPI: Variant;
   Rows: Integer;
   i: LongInt;
begin
   try
      if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
         exit;

      if (CDSet1.State = dsEdit) then
         CDSet1.Post;

      // gca_p_30_c.pas (gca_p_30.pc)
      // 총 처리건수
      Rows := CDSet1.RecordCount;
      //메모리를 할당한다.
      PUTIN_NO := VarArrayCreate([0, Rows - 1], VarOleStr);
      ROWNO := VarArrayCreate([0, Rows - 1], VarOleStr);
      SLP_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      COMP_YN := VarArrayCreate([0, Rows - 1], VarOleStr);
      OLD_OG_DTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      OG_DTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      ACCT_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      COST_UNT := VarArrayCreate([0, Rows - 1], VarOleStr);
      VENDOR_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      DELAY_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      TEXT := VarArrayCreate([0, Rows - 1], VarOleStr);
      FUNDS_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      CHECK_NO := VarArrayCreate([0, Rows - 1], VarOleStr);
      REG_USR := VarArrayCreate([0, Rows - 1], VarOleStr);
      HOSPI := VarArrayCreate([0, Rows - 1], VarOleStr);

      i := 0;

      CDSet1.DisableControls;
      CDSet1.First;
      with CDSet1 do
      begin
         while not eof do
         begin
            if (FieldByName('FLAG').AsString <> ' ') then
            begin
               PUTIN_NO[i] := FieldByName('PUTIN_NO').AsString;
               ROWNO[i] := FieldByName('ROWNO').AsString;
               SLP_CD[i] := FieldByName('SLP_CD').AsString;
               COMP_YN[i] := FieldByName('COMP_YN').AsString;
               OLD_OG_DTE[i] := FieldByName('OLD_OG_DTE').AsString;
               OG_DTE[i] := FieldByName('OG_DTE').AsString;
               ACCT_CD[i] := FieldByName('ACCT_CD').AsString;
               COST_UNT[i] := FieldByName('COST_UNT').AsString;
               VENDOR_CD[i] := FieldByName('VENDOR_CD').AsString;
               MONY[i] := FieldByName('MONY').AsString;
               DELAY_MONY[i] := FieldByName('DELAY_MONY').AsString;
               FUNDS_CD[i] := FieldByName('FUNDS_CD').AsString;
               TEXT[i] := FieldByName('TEXT').AsString;
               HOSPI[i] := FieldByName('HOSPI').AsString;
               // 지출일자가 없으면 수표번호를 지워준다.
               if FieldByName('OG_DTE').Value <> '' then
                  CHECK_NO[i] := FieldByName('CHECK_NO').AsString
               else
                  CHECK_NO[i] := '';
               REG_USR[i] := s_USERID;
               Inc(i);
            end;
            Next;
         end;
         EnableControls;
         First;
      end;

      // 수정건수가 없으면 처리하지 않는다. JJY
      if i = 0 then
         Exit;

      ShowWait(104);
      Application.ProcessMessages;

      // gca_p_30.pas
      rv := gca_p_delGCPSLPFT(PUTIN_NO,
         ROWNO,
         SLP_CD,
         COMP_YN,
         OLD_OG_DTE,
         OG_DTE,
         ACCT_CD,
         COST_UNT,
         VENDOR_CD,
         MONY,
         DELAY_MONY,
         TEXT,
         REG_USR,
         FUNDS_CD,
         CHECK_NO,
         HOSPI,
         i);

      // 대체처리중 에러발생시
      if rv > 0 then
      begin
         MessageDlg('지출확인처리가 완료되었습니다.', mtInformation, [mbOK], 0);
         BitBtnSelClick(Sender);
      end
      else
         CDSet1.CancelUpdates;

   finally
      VarClear(PUTIN_NO);
      VarClear(ROWNO);
      VarClear(SLP_CD);
      VarClear(COMP_YN);
      VarClear(OLD_OG_DTE);
      VarClear(OG_DTE);
      VarClear(ACCT_CD);
      VarClear(COST_UNT);
      VarClear(VENDOR_CD);
      VarClear(MONY);
      VarClear(DELAY_MONY);
      VarClear(TEXT);
      VarClear(REG_USR);
      VarClear(FUNDS_CD);
      VarClear(CHECK_NO);
      VarClear(HOSPI);
      HideWait;
   end;
end;

// 화면뜰때

procedure TGC1220S.FormShow(Sender: TObject);
begin
   // 일자세팅
   DTP1.Date := StrToDate(gSysDate_1);
   DTP2.Date := StrToDate(gSysDate_1);
   DTP4.Date := StrToDate(gSysDate_1);

   PageControl1.ActivePageIndex := 0;
end;

// 화면종료시 쿼리저장

procedure TGC1220S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if CDSet1.State = dsEdit then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes:
            begin
               BitBtnSavClick(nil);
               // 대체처리중 에러발생시
               if rv <= 0 then
               begin
                  CanClose := False;
                  Exit;
               end;
            end;

         mrCancel:
            begin
               CanClose := False;
               Self.BringToFront;
               Self.SetFocus;
            end;
      end;                                        // Case Of
   end;                                           // if
end;

// 엔터키

procedure TGC1220S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if TMaskEdit(Sender) = Med_check then
      begin
         if (CDSet1.Active) and (CDSet1.RecordCount > 0) then
         begin
            CDSet1.Filtered := False;
            CDSet1.Filter := '';

            if MED_check.Text <> '' then
            begin
               CDSet1.Filter := 'CHECK_NO = ' + MED_check.Text;
               CDSet1.Filtered := True;
               SumMONY;
               // 해당수표번호  자료가 없는 경우에는 조건을 푼다.
               if CDSet1.RecordCount = 0 then
               begin
                  CDSet1.Filter := '';
                  MessageDlg('[' + MED_check.Text + '] 같은 수표번호의 자료가 존재하지 않습니다.', mtInformation, [mbOK], 0);
               end;
            end;
         end
         else
         begin
            CDSet1.Filtered := True;
         end;
         // 사업자등록번호로 계속 조회가능케 한다.
         MED_check.SetFocus;
         MED_check.SelectAll;
         Exit;
      end
      else
         if TMaskEdit(Sender) = Med_Vendor then
      begin
         if (CDSet1.Active) and (CDSet1.RecordCount > 0) then
         begin
            CDSet1.Filtered := False;
            CDSet1.Filter := '';

            if Med_Vendor.Text <> '' then
            begin
               CDSet1.Filter := 'VENDOR_CD = ' + Med_Vendor.Text;
               CDSet1.Filtered := True;
               SumMONY;
               // 해당수표번호  자료가 없는 경우에는 조건을 푼다.
               if CDSet1.RecordCount = 0 then
               begin
                  CDSet1.Filter := '';
                  MessageDlg('[' + Med_Vendor.Text + '] 거래처의 자료가 존재하지 않습니다.', mtInformation, [mbOK], 0);
               end;
            end;
         end
         else
         begin
            CDSet1.Filtered := True;
         end;
         // 사업자등록번호로 계속 조회가능케 한다.
         Med_Vendor.SetFocus;
         Med_Vendor.SelectAll;
         Exit;
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

// 지출일자세팅

procedure TGC1220S.sbt_OgDteClick(Sender: TObject);
var
   wMsg: string;
   wDte: string;
   wCnt: Integer;
   wFlg: Boolean;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      Exit;

   // 지출일자세팅
   if (Sender = sbt_OgDte) then
   begin
      wMsg := '전체 자료의 지출일자를 ' + '[' + DateToStr(DTP4.Date) + '] 으로' + Chr(13) +
         '일괄 세팅하시겠습니까 ?';
      wDte := DateToStr2(DTP4.Date);
      wCnt := 106;
   end
      // 지출일자삭제
   else
   begin
      wMsg := '전체 자료의 지출일자를 일괄 삭제하시겠습니까 ?';
      wDte := '';
      wCnt := 111;
   end;

   if MessageDlg(wMsg, mtInformation, [mbOk, mbCancel], 0) = mrOK then
   begin
      // 기존지출일자 체크 2000.01.10
      wFlg := True;
      // 지출일자를 일괄세팅시 기존의 지출일자가 있는지 없는지를 체크한다.
      if wDte <> '' then
      begin
         CDSet1.DisableControls;
         CDSet1.First;
         while not CDSet1.eof do
         begin
            if TRIM(CDSet1.FieldByName('OLD_OG_DTE').AsString) <> '' then
            begin
               wFlg := False;
               Break;
            end;
            CDSet1.Next;
         end;
         CDSet1.EnableControls;
         CDSet1.First;
      end;

      if not wFlg then
      begin
         // 지출예정일자가 같은 날짜이고 동일업체로 조화시에
         // 기존에 등록된 지출전표가 있을 경우 새로 추가하는 내용은 동일한 전표로 끊어야 함. (2005-02-03)
         if (DateToStr(DTP1.Date) <> DateToStr(DTP2.Date)) or (Med_Vendor.Text = '') then
         begin
            MessageDlg('기존에 지출일자가 세팅된 자료가 있습니다.' + Chr(13) +
               '지출일자를 삭제한 후 저장을 하십시오. ' + Chr(13) +
               '그후 지출일자를 재세팅하시기 바랍니다.', mtInformation, [mbOK], 0);
            Exit;
         end;
      end;

      try
         ShowWait(wCnt);
         Application.ProcessMessages;

         CDSet1.DisableControls;
         CDSet1.First;
         while not CDSet1.eof do
         begin
            CDSet1.Edit;
            CDSet1.FieldByName('OG_DTE').Value := wDte;
            // 지출일자를 삭제시 수표번호를 삭제한다.
            if wDte = '' then
               CDSet1.FieldByName('CHECK_NO').Value := '';
            CDSet1.Post;
            CDSet1.Next;
         end;
         CDSet1.EnableControls;
         CDSet1.First;

      finally
         SumMony;
         HideWait;
      end;
   end
   else
      Abort;
end;

// 수표번호세팅

procedure TGC1220S.sbt_CheckNoClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      Exit;

   {
     if edt_CheckNo.Text = '' then begin
       MessageDlg('수표번호를 입력하십시오.', mtInformation, [mbOk], 0);
       edt_CheckNo.SetFocus;
       Exit;
     end;
   }

   if MessageDlg('전체 자료를 지출완료로 일괄처리 하시겠습니까 ?', mtInformation, [mbOk, mbCancel], 0) = mrOk then
   begin
      try
         ShowWait(107);
         Application.ProcessMessages;

         CDSet1.DisableControls;
         CDSet1.First;
         while not CDSet1.eof do
         begin
            CDSet1.Edit;
            // 치과에서는 수표처리하지 않으므로 임의로 일괄처리할 경우가 많다..현재날짜로 세팅함.
            CDSet1.FieldByName('CHECK_NO').Value := CDSet1.FieldByName('OG_DTE').Value;
            CDSet1.Post;
            CDSet1.Next;
         end;
         CDSet1.EnableControls;
         CDSet1.First;

      finally
         HideWait;
      end;
   end
   else
      Abort;
end;

// 은행용 출력물

procedure TGC1220S.BitBtnBankClick(Sender: TObject);
begin
   try
      ShowWait(005);
      Application.ProcessMessages;

      GC1220S2 := TGC1220S2.Create(Application);

      //쿼리의 조회조건을 세팅한다.
      with GC1220S2.CDSet1 do
      begin
         Close;
         Parameters.ParamByName('iOG_DTE1').Value := DateToStr2(DTP1.Date);
         Parameters.ParamByName('iOG_DTE2').Value := DateToStr2(DTP2.Date);
         Parameters.ParamByName('iFIS_DTE1').Value := DateToStr2(DTP1.Date);
         Parameters.ParamByName('iFIS_DTE2').Value := DateToStr2(DTP2.Date);

         Parameters.ParamByName('iOG_DTE3').Value := DateToStr2(DTP1.Date);
         Parameters.ParamByName('iOG_DTE4').Value := DateToStr2(DTP2.Date);

         if Med_check.Text <> '' then
         begin
            Parameters.ParamByName('iCHECK_NO1').Value := Med_check.Text;
            Parameters.ParamByName('iCHECK_NO2').Value := Med_check.Text;
            Parameters.ParamByName('iCHECK_NO3').Value := Med_check.Text;
         end
         else
         begin
            Parameters.ParamByName('iCHECK_NO1').Value := '';
            Parameters.ParamByName('iCHECK_NO2').Value := '';
            Parameters.ParamByName('iCHECK_NO3').Value := '';
         end;

         SQLWriter(GC1220S2.CDSet1);

         Open;

         if RecordCount = 0 then
         begin
            MessageDlgTimer('출력할 자료가 없습니다..');
            HideWait;
            Exit;
         end;
      end;

      if DateToStr(DTP1.Date) = DateToStr(DTP2.Date) then
         GC1220S2.qrl_OgDte.Caption := '지 출 일 : ' + DateToStr(DTP1.Date)
      else
         GC1220S2.qrl_OgDte.Caption := '지 출 일 : ' + DateToStr(DTP1.Date) + ' ~ ' +
            DateToStr(DTP2.Date);

      GC1220S2.QuickRep1.Preview;

   finally
      GC1220S2 := nil;
      GC1220S2.Free;
   end;
end;

procedure TGC1220S.DBGrid1DblClick(Sender: TObject);
begin
   //차후 코딩을 위해서는 SelectedField로 바꾸어야 한다.
   if DBGrid1.SelectedField = CDSet1OG_DTE then
   begin
      //지출예정일자가 세팅되어있지 않을 경우.
      if (CDSet1.FieldByName('OLD_OG_DTE').AsString = '') and (CDSet1.FieldByName('OG_DTE').AsString = '') then
      begin
         CDSet1.Edit;
         CDSet1.FieldByName('OG_DTE').Value := DateToStr2(DTP4.Date);
         CDSet1.Post;

         //지출예정금액에 추가
         fPAY := fPAY + CDSet1.FieldByName('MONY').AsFloat
            - CDSet1.FieldByName('DELAY_MONY').AsFloat;
         //지출예정금액에 추가
         fPAY1 := fPAY1 + CDSet1.FieldByName('MONY').AsFloat
            - CDSet1.FieldByName('DELAY_MONY').AsFloat;

         SetPayMONY;
      end
         // 지출일자를 수정할 경우
      else
         if (CDSet1.FieldByName('OLD_OG_DTE').AsString <> '') then
      begin
         MessageDlg('지출일자를 삭제한 후 저장을 하십시오. ' + Chr(13) +
            '그후 지출일자를 재세팅하시기 바랍니다.', mtInformation, [mbOK], 0);
      end;
   end;

   // 수표번호
   if DBGrid1.SelectedField = CDSet1CHECK_NO then
   begin
      CDSet1.Edit;
      CDSet1.FieldByName('CHECK_NO').Value := CDSet1.FieldByName('OG_DTE').AsString; //edt_CheckNo.Text;
      CDSet1.Post;
   end;
end;

// 지출금액 = 입고금액 - 지체상금금액

procedure TGC1220S.CDSet1CalcFields(DataSet: TDataSet);
begin
   //상대처와 부서를 번갈아 보여주는 루틴이 필요함.
   CDSet1.FieldByName('CaPAY_MONY').AsFloat := CDSet1.FieldByName('MONY').AsFloat
      - CDSet1.FieldByName('DELAY_MONY').AsFloat
      - CDSet1.FieldByName('COMMISSION').AsFloat;

   with CDSetTemp do
   begin
      Close;
      Sql.Clear;
      SQL.Text := 'SELECT * FROM GEMEMBRT '
         + ' WHERE BIZSNO  = rtrim(''' + CDSet1.FieldByName('VENDOR_CD').AsString + ''') '
         + '   AND STRDTE <= ''' + CDSet1.FieldByName('OG_DTE').AsString + '''           '
         + '   AND ENDDTE >= ''' + CDSet1.FieldByName('OG_DTE').AsString + '''           '
         + '   AND STRDTE IS NOT NULL AND ENDDTE IS NOT NULL                             ';
      Open;
      if RecordCount > 0 then
         CDSet1.FieldByName('CaMBR_YN').AsString := 'Y'
      else
         CDSet1.FieldByName('CaMBR_YN').AsString := 'N';
   end;
end;

// 화면닫기

procedure TGC1220S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC1220S := nil;
end;

procedure TGC1220S.SumMONY;
begin
   // 지출예정금액
   fMONY := 0;
   fDELAY_MONY := 0;
   fCOMMISSION_MONY := 0;
   fPAY := 0;
   fPAY1 := 0;

   CDSet1.DisableControls;
   CDSet1.First;
   while not CDSet1.EOF do
   begin
      //입고금액
      fMONY := fMONY + CDSet1.FieldByName('MONY').AsFloat;
      //지체상금
      fDELAY_MONY := fDELAY_MONY + CDSet1.FieldByName('DELAY_MONY').AsFloat;

      //이지수수료
      fCOMMISSION_MONY := fCOMMISSION_MONY + CDSet1.FieldByName('COMMISSION').AsFloat;

      if CDSet1.FieldByName('OG_DTE').AsString <> '' then
         fPAY := fPAY + CDSet1.FieldByName('MONY').AsFloat
            - CDSet1.FieldByName('DELAY_MONY').AsFloat;

      CDSet1.Next;
   end;

   fPAY1 := fPAY;

   //입고금액
   StaticText1.Caption := FloatToStrF(fMONY, ffCurrency, 15, 0);

   //지체상금
   StaticText2.Caption := FloatToStrF(fDELAY_MONY, ffCurrency, 15, 0);

   //이지수수료합계
   StaticText6.Caption := FloatToStrF(fCOMMISSION_MONY, ffCurrency, 15, 0);

   //지불할 금액
   StaticText3.Caption := FloatToStrF(fMONY - fDELAY_MONY, ffCurrency, 15, 0);

   //지출예정금액,미불금액세팅.
   SetPayMONY;
   CDSet1.EnableControls;
   CDSet1.First;
end;

procedure TGC1220S.SetPayMONY;
begin
   //지출금액합계
   StaticText4.Caption := FloatToStrF(fPAY1, ffCurrency, 15, 0);
   //미지출금액
   StaticText5.Caption := FloatToStrF(fMONY - fDELAY_MONY - fPAY, ffCurrency, 15, 0);
   //이지수수료
   StaticText6.Caption := FloatToStrF(fCOMMISSION_MONY, ffCurrency, 15, 0);
end;

// 지출일자가 바뀔 때

procedure TGC1220S.DS1DataChange(Sender: TObject; Field: TField);
begin
   DBGrid1.Tag := 0;
   if (CDSet1.State in [dsEdit]) and (Field = CDSet1OG_DTE) then
   begin
      if (CDSet1.FieldByName('OG_DTE').AsString = '') then
      begin
         CDSet1.FieldByName('CHECK_NO').Value := '';
         if (CDSet1.Tag = 0) then
         begin
            CDSet1.Tag := 1;
            fPAY1 := fPAY1 - CDSet1.FieldByName('MONY').AsFloat + CDSet1.FieldByName('DELAY_MONY').AsFloat;
            //입고금액
            fMONY := fMONY + CDSet1.FieldByName('MONY').AsFloat;
            //지체상금
            fDELAY_MONY := fDELAY_MONY + CDSet1.FieldByName('DELAY_MONY').AsFloat;

            // 이지수수료
            fCOMMISSION_MONY := fCOMMISSION_MONY + CDSet1.FieldByName('COMMISSION').AsFloat;

            SetPayMONY;

            CDSet1.Tag := 0;
         end;
      end;
   end;
end;

// 원무과용

procedure TGC1220S.BitBtnPriACClick(Sender: TObject);
begin
   try
      ShowWait(005);
      Application.ProcessMessages;

      GC1220S1 := TGC1220S1.Create(Application);

      //쿼리의 조회조건을 세팅한다.
      with GC1220S1.CDSet2 do
      begin
         Close;
         Parameters.ParamByName('iOG_DTE1').Value := DateToStr2(DTP1.Date);
         Parameters.ParamByName('iOG_DTE2').Value := DateToStr2(DTP2.Date);
         Parameters.ParamByName('iFIS_DTE1').Value := DateToStr2(DTP1.Date);
         Parameters.ParamByName('iFIS_DTE2').Value := DateToStr2(DTP2.Date);

         if Med_check.Text <> '' then
         begin
            Parameters.ParamByName('iCHECK_NO1').Value := Med_check.Text;
            Parameters.ParamByName('iCHECK_NO2').Value := Med_check.Text;
         end
         else
         begin
            Parameters.ParamByName('iCHECK_NO1').Value := '';
            Parameters.ParamByName('iCHECK_NO2').Value := '';
         end;

         SQLWriter(GC1220S1.CDSet2);

         Open;

         if RecordCount = 0 then
         begin
            MessageDlgTimer('출력할 자료가 없습니다..');
            HideWait;
            Exit;
         end;
      end;

      if DateToStr(DTP1.Date) = DateToStr(DTP2.Date) then
      begin
         GC1220S1.qrl_OgDte.Caption := '지 출 일 : ' + DateToStr(DTP1.Date);
      end
      else
      begin
         GC1220S1.qrl_OgDte.Caption := '지 출 일 : ' + DateToStr(DTP1.Date) + ' ~ ' +
            DateToStr(DTP2.Date);
      end;

      GC1220S1.QuickRep1.Preview;

   finally
      GC1220S1 := nil;
      GC1220S1.Free;
   end;
end;

procedure TGC1220S.DBGrid1DrawColumnCell(Sender: TObject;
   const Rect: TRect; DataCol: Integer; Column: TColumn;
   State: TGridDrawState);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if (DataCol <> 1) or Boolean(DBGrid1.Tag) then
      Exit;

   DBGrid1.Tag := 1;
   if CDSet1.FieldByName('VENDOR_CD').AsString[1] in ['0'..'9'] then
      DBGrid1.Columns[1].FieldName := 'LuVENDOR_CD'
   else
      DBGrid1.Columns[1].FieldName := 'LuDEPT_CD';
end;

// 거래처비취용

procedure TGC1220S.BitBtnVendorClick(Sender: TObject);
begin
   try
      ShowWait(005);
      Application.ProcessMessages;

      GC1220S3 := TGC1220S3.Create(Application);

      // 매입처원장의 지불내역만 조회한다.
      with GC1220S3.CDSet2 do
      begin
         DisableControls;
         Close;

         Parameters.ParamByName('iOG_DTE1').Value := DateToStr2(DTP1.Date);
         Parameters.ParamByName('iOG_DTE2').Value := DateToStr2(DTP2.Date);
         Parameters.ParamByName('iFIS_DTE1').Value := DateToStr2(DTP1.Date);
         Parameters.ParamByName('iFIS_DTE2').Value := DateToStr2(DTP2.Date);
         Parameters.ParamByName('iFIS_DTE3').Value := DateToStr2(DTP1.Date);
         Parameters.ParamByName('iFIS_DTE4').Value := DateToStr2(DTP2.Date);
         Parameters.ParamByName('iFIS_DTE5').Value := DateToStr2(DTP1.Date);
         Parameters.ParamByName('iFIS_DTE6').Value := DateToStr2(DTP2.Date);
         Parameters.ParamByName('iFIS_DTE7').Value := DateToStr2(DTP1.Date);
         Parameters.ParamByName('iFIS_DTE8').Value := DateToStr2(DTP2.Date);

         if Med_check.Text <> '' then
         begin
            Parameters.ParamByName('iCHECK_NO').Value := Med_check.Text;
            Parameters.ParamByName('iCHECK_NO1').Value := Med_check.Text;
            Parameters.ParamByName('iCHECK_NO2').Value := Med_check.Text;
            Parameters.ParamByName('iCHECK_NO3').Value := Med_check.Text;
         end
         else
         begin
            Parameters.ParamByName('iCHECK_NO').Value := '';
            Parameters.ParamByName('iCHECK_NO1').Value := '';
            Parameters.ParamByName('iCHECK_NO2').Value := '';
            Parameters.ParamByName('iCHECK_NO3').Value := '';
         end;
         LogWrite(TraceValue, 'GC1220S3', 'BitBtnVendorClick' + CRLF + SQLDebug(GC1220S3.CDSet2));
         //SQLWriter(GC1220S3.CDSet2);

         Open;
         EnableControls;
      end;

      // 지출예정일자가 동일한 일자인 경우
      if DateToStr(DTP1.Date) = DateToStr(DTP2.Date) then
      begin
         GC1220S3.qrl_OgDte.Caption := '지 출 일 : ' + DateToStr(DTP1.Date);
      end
      else
      begin
         GC1220S3.qrl_OgDte.Caption := '지 출 일 : ' + DateToStr(DTP1.Date) + ' ~ ' +
            DateToStr(DTP2.Date);
      end;

      GC1220S3.QuickRep1.Preview;

   finally
      GC1220S3 := nil;
      GC1220S3.Free;
   end;
end;

// 취소처리

procedure TGC1220S.BitBtnUndClick(Sender: TObject);
begin
   if (not CDSet1.Active) then
      exit;
   if CDSet1.Modified then
      CDSet1.CancelUpdates;
end;

// 저장하기 전의 처리

procedure TGC1220S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if ((TRIM(CDSet1.FieldByName('OLD_OG_DTE').AsString) <> '') and
      (TRIM(CDSet1.FieldByName('OG_DTE').AsString) <> '')) then
   begin
      if TRIM(CDSet1.FieldByName('OLD_OG_DTE').AsString) <> TRIM(CDSet1.FieldByName('OG_DTE').AsString) then
      begin
         MessageDlg('지출일자를 삭제한 후 저장을 하십시오. ' + Chr(13) +
            '그후 지출일자를 재세팅하시기 바랍니다.', mtInformation, [mbOK], 0);
         CDSet1.Cancel;
         DBGrid1.SelectedIndex := 4;
         DBGrid1.SetFocus;
         Abort;
      end;
   end;

   // 지출일자가 없으면 수표번호를 지운다.
   if TRIM(CDSet1.FieldByName('OG_DTE').AsString) = '' then
      CDSet1.FieldByName('CHECK_NO').Value := '';
end;

// 지출일자체크

procedure TGC1220S.DBGrid1ColExit(Sender: TObject);
begin
   if DBGrid1.SelectedIndex <> 4 then
      Exit;
   if CDSet1.FieldByName('OLD_OG_DTE').AsString <> '' then
   begin
      if (CDSet1.FieldByName('OLD_OG_DTE').AsString <> CDSet1.FieldByName('OG_DTE').AsString) then
      begin
         MessageDlg('지출일자를 삭제한 후 저장을 하십시오. ' + Chr(13) +
            '그후 지출일자를 재세팅하시기 바랍니다.', mtInformation, [mbOK], 0);
         CDSet1.Cancel;
         DBGrid1.SelectedIndex := 4;
         Abort;
      end;
   end;
end;

procedure TGC1220S.FormCreate(Sender: TObject);
begin
   with GCCmnDMS do
   begin
      // 자금코드
      CDSet01.Close;
      CDSet01.Open;
      // 사업장
      CDSet07.Close;
      CDSet07.Open;
      // 금융기관
      CDSet08.Close;
      CDSet08.Open;
      // 사업장
      CDSet18.Close;
      CDSet18.Open;
      // 계정코드조회
      CDSetAC.Close;
      CDSetAC.Open;
      // 부서코드조회
      CDSetCU.Close;
      CDSetCU.Open;
      // 거래처코드조회
      CDSetVC.Close;
      CDSetVC.Open;
   end;
end;

procedure TGC1220S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC1220S.mi_OkClick(Sender: TObject);
var
   iYN, iOG_SCHDTE1, iOG_SCHDTE2, iCHECK, wNm: string;
   wADOQuery: TADOQuery;
   wRc: Integer;
   bm: TBookMark;
begin
   if Sender = mi_Ok then
   begin
      iYN := 'Y';
      wNm := '전송파일체크';
   end
   else
   begin
      iYN := '';
      wNm := '파일체크취소';
   end;

   iOG_SCHDTE1 := DateToStr2(DTP1.Date);
   iOG_SCHDTE2 := DateToStr2(DTP2.Date);

   if Med_check.Text <> '' then
      iCHECK := Med_check.Text
   else
      iCHECK := '';

   Screen.Cursor := crHourGlass;
   GEWaitFrm := TGEWaitFrm.Create(Application);
   GEWaitFrm.lbl_Message.Caption := '전송파일을 체크중 입니다...';
   GEWaitFrm.Show;
   Application.ProcessMessages;

   // Temp ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   with wADOQuery do
   begin
      try
         Close;
         Sql.Clear;
         SQL.Text := ' update GCSLIPFT set SV_CK = ''' + Trim(iYN) + ''' ';

         if iYN = 'Y' then
            SQL.Text := SQL.Text + ', SV_DTE = CONVERT(VARCHAR(8),GETDATE(),112) '
         else
            SQL.Text := SQL.Text + ', SV_DTE = '''' ';

         SQL.Text := SQL.Text
            + '  WHERE REGDTE = :REGDTE '
            + '    AND SLP_CD = :SLP_CD '
            + '    AND SEQNO = :SEQNO ';

         bm := CDSet11.GetBookmark;
         try
            CDSet11.DisableControls;
            CDSet11.First;
            while not CDSet11.Eof do
            begin
               Parameters.ParamByName('REGDTE').Value := Copy(CDSet11.FieldByName('SHEET_NO').AsString, 1, 8);
               Parameters.ParamByName('SLP_CD').Value := Copy(CDSet11.FieldByName('SHEET_NO').AsString, 10, 1);
               Parameters.ParamByName('SEQNO').Value := Copy(CDSet11.FieldByName('SHEET_NO').AsString, 12, 4);

               SQLWriter(wADOQuery);

               ExecSql;

               CDSet11.Next;
            end;
         finally
            CDSet11.Close;
            CDSet11.Open;
            if CDSet11.BookmarkValid(bm) then
               CDSet11.GotoBookmark(bm);
            CDSet11.FreeBookmark(bm);
            CDSet11.EnableControls;
         end;

      except
         on E: Exception do
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer(wNm + ' 처리중 오류가 발생하였습니다.' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;                                        // try
   end;

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Screen.Cursor := crDefault;
   GEWaitFrm.Close;
   MessageDlgTimer(wNm + ' 처리가 완료되었습니다.');
end;

procedure TGC1220S.saveClick(Sender: TObject);
var
   bm: TBookMark;
begin
   bm := CDSet11.GetBookmark;
   try

      CDSet11.DisableControls;
      Self.CDSet11.Filter := 'SV_CK = ''Y''';
      Self.CDSet11.Filtered := True;

      if Self.CDSet11.RecordCount > 0 then
      begin
         GC1220S5 := TGC1220S5.Create(Application);
      end
      else
      begin
         MessageDlgTimer('전송대상 데이터가 존재하지 않습니다.' + #13 +
            '전송 파일체크 작업을 먼저 하십시오.');
         Exit;
      end;

   finally
      Self.CDSet11.Filter := EmptyStr;
      Self.CDSet11.Filtered := False;

      if CDSet11.BookmarkValid(bm) then
         CDSet11.GotoBookmark(bm);
      CDSet11.FreeBookmark(bm);
      CDSet11.EnableControls;
   end;
end;

procedure TGC1220S.allClick(Sender: TObject);
var
   wCheck: string;
begin
   try
      ShowWait(005);
      Application.ProcessMessages;

      GC1220S6 := TGC1220S6.Create(Application);

      if Med_check.Text <> '' then
         wCheck := Med_check.Text
      else
         wCheck := '';

      //쿼리의 조회조건을 세팅한다.
      with GC1220S6.CDSet2 do
      begin
         Close;
         SQl.Clear;
         SQL.Text := ' select ISNULL(a.PUTIN_NO,'''')   PUTIN_NO,        '
            + '        ISNULL(a.SHEET_NO,'''')   SHEET_NO,        '
            + '        ISNULL(a.VENDOR_CD,'''')  VENDOR_CD,       '
            + '        ISNULL(a.VENDOR_NM,'''')  VENDOR_NM,       '
            + '        ISNULL(a.PRESI,'''')      PRESI,           '
            + '        ISNULL(a.ACCNO,'''')      ACCNO,           '
            + '        ISNULL(a.FIS_DTE,'''')    FIS_DTE,         '
            + '        ISNULL(a.ORDER_DTE,'''')  ORDER_DTE,       '
            + '        ISNULL(a.MONY,0)          MONY,            '
            + '        ISNULL(a.DELAY_MONY,0)    DELAY_MONY,      '
            + '        ISNULL(a.C_MONY,0)        C_MONY,          '
            + '        ISNULL(a.TEXT,'''')       TEXT,            '
            + '        ISNULL(a.PHONE1,'''')     PHONE1,          '
            + '        ISNULL(a.CHECK_NO,'''')   CHECK_NO,        '
            + '        CASE ISNULL(a.MBRYN,'''') WHEN ''Y'' THEN ''3'' ELSE ISNULL(a.ACCNO_YN,'''') END  ACCNO_YN,               '
            + '        ISNULL(a.MBRYN,'''')      MBRYN                                                                           '
            + '  from  ( select a.PUTIN_NO                      PUTIN_NO,                                                        '
            + '                 c.SHEET_NO                      SHEET_NO,                                                        '
            + '                 c.VENDOR                        VENDOR_CD,                                                       '
            + '                 b.VENDOR_NM                     VENDOR_NM,                                                       '
            + '                 b.PRESI                         PRESI,                                                           '
            + '                 ''367-01-214632''               ACCNO,                                                           '
            + '                 a.FIS_DTE                       FIS_DTE,                                                         '
            + '                 a.ORDER_DTE                     ORDER_DTE,                                                       '
            + '                 ISNULL(c.C_MONY,0) + ISNULL(c.DELAY_MONY,0)  MONY,                                               '
            + '                 c.DELAY_MONY                    DELAY_MONY,                                                      '
            + '                 c.C_MONY                        C_MONY,                                                          '
            + '                 c.TITLE                         TEXT,                                                            '
            + '                 b.PHONE1                        PHONE1,                                                          '
            + '                 c.CHECK_NO                      CHECK_NO,                                                        '
            + '                 CASE ISNULL(b.ACCNO, '''') WHEN '''' THEN ''2'' ELSE ''1'' END ACCNO_YN,                         '
            + '                 ''Y'' MBRYN                                                                                      ';
         SQL.Text := SQL.Text
            + '           from   (  select  DISTINCT FIS_DTE||''-''||SLP_CD||''-''||BIL_NO  SHEET_NO,                            '
            + '                             VENDOR,                                                                              '
            + '                             CHECK_NO,                                                                            '
            + '                             FIS_DTE,                                                                             '
            + '                             ISNULL(DET_REQ_NO, ''0'') DET_REQ_NO,                                                '
            + '                             TITLE,                                                                               '
            + '                             SUM( CASE ACCT_CD WHEN ''' + gsGIACCT_CD + '''  THEN C_MONY ELSE 0 END ) C_MONY,         '
            + '                             SUM( CASE ACCT_CD WHEN ''612992'' THEN C_MONY ELSE 0 END ) DELAY_MONY                '
            + '                     from GCSLIPFT                                                                                '
            + '                     where FIS_DTE between ''' + DateToStr2(DTP1.Date) + ''' AND ''' + DateToStr2(DTP2.Date) + '''        '
            + '                       and ACCT_CD in (''' + gsGIACCT_CD + ''', ''612992'')                                           '
            + '                       and SLP_CD in (''2'', ''5'')                                                               '
            + '                       and LEN(VENDOR) >= 10                                                                      '
            + '                       and CHECK_NO IS NOT NULL                                                                   '
            + '                       and CHECK_NO like rtrim(''' + wCheck + ''') + ''%''                                            '
            + '                       and C_MONY > 0                                                                             '
            + '                     group by FIS_DTE||''-''||SLP_CD||''-''||BIL_NO, VENDOR, CHECK_NO, FIS_DTE, DET_REQ_NO, TITLE '
            + '                  ) c,                                                                                            '
            + '                  (  select DISTINCT PUTIN_NO,                                                                    '
            + '                                     TEXT,                                                                        '
            + '                                     VENDOR_CD,                                                                   '
            + '                                     OG_DTE,                                                                      '
            + '                                     CHECK_NO,                                                                    '
            + '                                     FIS_DTE,                                                                     '
            + '                                     MAX(ORDER_DTE)  ORDER_DTE                                                    '
            + '                     from GCSLNPYT                                                                                '
            + '                     where OG_DTE IS NOT NULL                                                                     '
            + '                       and OG_DTE between ''' + DateToStr2(DTP1.Date) + ''' AND ''' + DateToStr2(DTP2.Date) + '''         '
            + '                       and CHECK_NO IS NOT NULL                                                                   '
            + '                       and CHECK_NO like rtrim(''' + wCheck + ''') + ''%''                                            '
            + '                       and RPLC_YN = ''Y''                                                                        '
            + '                       and COMP_YN = ''M''                                                                        '
            + '                     group by PUTIN_NO, TEXT, VENDOR_CD, OG_DTE, CHECK_NO, FIS_DTE                                '
            + '                  )  a,                                                                                           '
            + '                 (   select VENDOR_CD, VENDOR_NM, BIZSNO, ACCNO, PRESI, PHONE1                                    '
            + '                       from GEVNDIFT                                                                              '
            + '                      where ISNULL(VALID, ''Y'') != ''N'') b,                                                     '
            + '                 ( select a.BIZSNO from GEMEMBRT a, GCSLIPFT b where b.FIS_DTE BETWEEN a.STRDTE AND a.ENDDTE) d   '
            + '     where a.PUTIN_NO  =* c.DET_REQ_NO                                                                            '
            + '       and a.OG_DTE    =* c.FIS_DTE                                                                               '
            + '       and a.VENDOR_CD =* c.VENDOR                                                                                '
            + '       and a.TEXT      =* c.TITLE                                                                                 '
            + '       and c.VENDOR   *=  b.BIZSNO                                                                                '
            + '       and c.VENDOR   *=  d.BIZSNO ) a                                                                            '
            + '     order by a.VENDOR_NM                                                                                         ';
         Open;

         if RecordCount = 0 then
         begin
            MessageDlgTimer('해당하는 자료가 존재하지 않습니다.');
            HideWait;
            Exit;
         end;
      end;

      if DateToStr(DTP1.Date) = DateToStr(DTP2.Date) then
      begin
         GC1220S6.qrl_OgDte.Caption := '지 급 일 : ' + DateToStr(DTP1.Date);
         GC1220S6.qrl_CheckNo.Caption := '수표번호 : ' + Med_check.Text;
      end
      else
      begin
         GC1220S6.qrl_OgDte.Caption := '지 급 일 : ' + DateToStr(DTP1.Date) + ' ~ ' +
            DateToStr(DTP2.Date);
         GC1220S6.qrl_CheckNo.Caption := '';
      end;

      GC1220S6.QuickRep1.Preview;

   finally
      GC1220S6 := nil;
      GC1220S6.Free;
   end;
end;

procedure TGC1220S.partClick(Sender: TObject);
begin
   try
      ShowWait(005);
      Application.ProcessMessages;

      GC1220S7 := TGC1220S7.Create(Application);

      if DateToStr(DTP1.Date) = DateToStr(DTP2.Date) then
      begin
         GC1220S7.qrl_OgDte.Caption := '지 급 일 : ' + DateToStr(DTP1.Date);
      end
      else
      begin
         GC1220S7.qrl_OgDte.Caption := '지 급 일 : ' + DateToStr(DTP1.Date) + ' ~ ' + DateToStr(DTP2.Date);
      end;

      if SaleCardDataOpen(GC1220S7.CDSet10) then
         GC1220S7.QuickRep1.Preview;

   finally
      HideWait;
      GC1220S7 := nil;
      GC1220S7.Free;
   end;
end;

procedure TGC1220S.bnkcardClick(Sender: TObject);
begin
   popMn1.Popup(Mouse.CursorPos.X, Mouse.CursorPos.Y);
end;

procedure TGC1220S.BitBtn1Click(Sender: TObject);
begin
   //  popMn2.Popup(GC1220S.Left + BitBtn1.Left + 10, GC1220S.Top + BitBtn1.Top + 70);
   partClick(self.part);
end;

procedure TGC1220S.DBGridTitleClick(Column: TColumn);
begin
   DBGridSort(Column);
   {
     if pos('ASC', TADOQuery(Column.Grid.DataSource.DataSet).Sort) > 0 then
       TADOQuery(Column.Grid.DataSource.DataSet).Sort := Column.FieldName + ' DESC '
     else
       TADOQuery(Column.Grid.DataSource.DataSet).Sort := Column.FieldName + ' ASC '
   }
end;

procedure TGC1220S.DBGrid2DblClick(Sender: TObject);
var
   ld_FisDate: TDateTime;
begin
   try
      if not TryStrToDateTime(FormatMaskText('####-##-##;0;', Copy(CDSet11.FieldByName('SHEET_NO').AsString, 1, 8)), ld_FisDate) then
      begin
         MessageDlgTimer('회계일자가 정상적인 자료가 아닙니다.');
         Exit;
      end;

      CreateChildForm(TForm(GC1100S), TGC1100S);

      with GC1100S do
      begin
         // 회계일자
         dtp1.Date := StrToDateTime(FormatMaskText('####-##-##;0;', Copy(Self.CDSet11.FieldByName('SHEET_NO').AsString, 1, 8)));
         dtp5.Date := StrToDateTime(FormatMaskText('####-##-##;0;', Copy(Self.CDSet11.FieldByName('SHEET_NO').AsString, 1, 8)));

         // 결의구분
         DBLCBox06.KeyValue := Copy(Self.CDSet11.FieldByName('SHEET_NO').AsString, 10, 1);

         // 일련번호
         MEdit1.Text := Copy(Self.CDSet11.FieldByName('SHEET_NO').AsString, 12, 3);
         MEdit2.Text := MEdit1.Text;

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

procedure TGC1220S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(DTP1, DTP2);
end;

end.
