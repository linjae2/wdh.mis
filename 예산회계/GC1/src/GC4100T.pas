unit GC4100T;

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
   ComCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   Db,
   DBCtrls,
   Mask,
   Variants,
   ADODB;

type
   TGC4100S = class(TForm)
      Panel2: TPanel;
      Panel3: TPanel;
      DS1: TDataSource;
      DBGrid1: TDBGrid;
      BitBtnEnd: TBitBtn;
      BitBtnSav: TBitBtn;
      BitBtnNew: TBitBtn;
      BitBtnDel: TBitBtn;
      Panel4: TPanel;
      Label5: TLabel;
      Pnl_Vendor: TPanel;
      Pnl_Mony: TPanel;
      Label7: TLabel;
      pnl_Count: TPanel;
      Label6: TLabel;
      Label8: TLabel;
      Med_Vendor: TMaskEdit;
      DBLCBoxVC: TDBLookupComboBox;
      Dtp_FromDte: TDateTimePicker;
      BitBtnSel: TBitBtn;
      Label9: TLabel;
      Panel1: TPanel;
      Label1: TLabel;
      Label2: TLabel;
      Label4: TLabel;
      Label3: TLabel;
      UpDown1: TUpDown;
      DBCHospi: TDBLookupComboBox;
      Med_FisYr: TMaskEdit;
      Med_Quarter: TEdit;
      Cbo_BuyYn: TComboBox;
      Dtp_ToDte: TDateTimePicker;
      Label10: TLabel;
      Label11: TLabel;
      cbo_Sort1: TComboBox;
      cbo_Sort2: TComboBox;
      cbo_Sort3: TComboBox;
      cbo_Sort4: TComboBox;
      CDSet1: TADOQuery;
      CDSet1FLAG: TStringField;
      CDSet1OLD_HOSPI: TStringField;
      CDSet1OLD_FIS_YR: TStringField;
      CDSet1OLD_QUARTER: TStringField;
      CDSet1OLD_BUY_YN: TStringField;
      CDSet1NEW_HOSPI: TStringField;
      CDSet1NEW_FIS_YR: TStringField;
      CDSet1NEW_QUARTER: TStringField;
      CDSet1NEW_BUY_YN: TStringField;
      CDSet1SEQ: TIntegerField;
      CDSet1ISSUE_DTE: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1VALID: TStringField;
      CDSet1BOOK_NO: TIntegerField;
      CDSet1SEQNO: TIntegerField;
      CDSet1MTR_CLS_CD: TStringField;
      CDSet1TAXBIL_CD: TStringField;
      CDSet1VENDOR_CD: TStringField;
      CDSet1MONY: TBCDField;
      CDSet1SUP_MONY: TBCDField;
      CDSet1TAX: TBCDField;
      CDSet1TEXT: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1CaSPACE: TIntegerField;
      CDSet1LuVENDOR_CD: TStringField;
      CDSet1LuDEPT_CD: TStringField;
      CDSet1LuMTR_CLS_CD: TStringField;
      CDSetVendor: TADOQuery;
      CDInsert: TADOQuery;
      CDInsertMTR_CLS_CD: TStringField;
      CDInsertISSUE_DTE: TStringField;
      CDInsertVENDOR_CD: TStringField;
      CDInsertVENDOR_NM: TStringField;
      CDInsertTEXT: TStringField;
      CDInsertMONY: TBCDField;
      CDInsertCOST_UNT: TStringField;
      CDInsertREGDTE: TStringField;
      CDSet1OLD_BOOK_NO: TIntegerField;
      CDSet1PSLPFT_NO: TStringField;
      CDSet1SLIPFT_NO: TStringField;
      bbtnDateSelector: TBitBtn;
    CDSet1ACCT_CD: TStringField;
    CDSet1ACCT_NM: TStringField;
    CDSet1ACCT_NM2: TStringField;
    Label12: TLabel;
    CDSet1ELECTTAX_DIV: TStringField;
    CDSet1LuELECTTAX_DIV: TStringField;
      procedure BitBtnEndClick(Sender: TObject);
      procedure BitBtnSavClick(Sender: TObject);
      procedure BitBtnDelClick(Sender: TObject);
      procedure BitBtnNewClick(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure BackKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure DBLCBoxVCClick(Sender: TObject);
      procedure DBGrid1Enter(Sender: TObject);
      procedure Med_VendorChange(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure DBGrid1ColExit(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure Cbo_BuyYnClick(Sender: TObject);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure cbo_SortChange(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure bbtnDateSelectorClick(Sender: TObject);
      procedure Dtp_FromDteChange(Sender: TObject);
   private
      rv: Integer;
      wMsg: string;
      fDelCount: Integer;                         // 총 삭제건수
      //    function  InsertGEMDPICT : Boolean;   // 검수입고자료생성
      procedure DisplaySumMony;                   // 금액,건수계산
      procedure SelectGCTAXBLT;                   // 세금계산서정보조회
      function CheckInsertQuarter(sYear, sQuarter: string): Boolean;
      function DateBeginOfQuarter(D: TDateTime): TDateTime;
   public
      { Public declarations }
   end;

var
   GC4100S: TGC4100S;

implementation

uses GCCMNDMT,
   GCCommon,
   gca_p_30,
   mUtils
, DebugPrint, uLoggerConst, uLogger;

{$R *.DFM}

procedure TGC4100S.FormCreate(Sender: TObject);
begin
   with GCCmnDMS do
   begin
      CDSet15.Close;
      CDSet15.Open;
      CDSetCU.Close;
      CDSetCU.Open;
      CDSetVC.Close;
      CDSetVC.Open;
   end;
end;

// 화면 닫기

procedure TGC4100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDInsert.Free;
   Action := caFree;
end;

// FormClose시 변경내용 저장 여부

procedure TGC4100S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if (CDSet1.State in [dsInsert, dsEdit]) then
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

// 종료

procedure TGC4100S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// 저장

procedure TGC4100S.BitBtnSavClick(Sender: TObject);
var
   FLAG: Variant;
   NEW_HOSPI: Variant;
   NEW_FIS_YR: Variant;
   NEW_QUARTER: Variant;
   SEQ: Variant;
   ISSUE_DTE: Variant;
   REGDTE: Variant;
   REG_USR: Variant;
   VALID: Variant;
   BOOK_NO: Variant;
   SEQNO: Variant;
   MTR_CLS_CD: Variant;
   TAXBIL_CD: Variant;
   NEW_BUY_YN: Variant;
   VENDOR_CD: Variant;
   SUP_MONY: Variant;
   TAX: Variant;
   TEXT: Variant;
   COST_UNT: Variant;
   MONY: Variant;
   OLD_HOSPI: Variant;
   OLD_FIS_YR: Variant;
   OLD_QUARTER: Variant;
   OLD_BUY_YN: Variant;
   OLD_BOOK_NO: Variant;
   ACCT_CD: Variant;
   ACCT_NM: Variant;
   ELECTTAX_DIV: Variant;
   Rows: Integer;
   i: LongInt;
begin
   try
      ShowWait(003);
      Application.ProcessMessages;

      if (not CDSet1.Active) then
         exit;

      if (CDSet1.State = dsEdit) or (CDSet1.State = dsInsert) then
         CDSet1.Post;

      // 총 처리건수
      Rows := CDSet1.RecordCount + fDelCount;

      //메모리를 할당한다.
      FLAG := VarArrayCreate([0, Rows - 1], VarOleStr);
      NEW_HOSPI := VarArrayCreate([0, Rows - 1], VarOleStr);
      NEW_FIS_YR := VarArrayCreate([0, Rows - 1], VarOleStr);
      NEW_QUARTER := VarArrayCreate([0, Rows - 1], VarOleStr);
      SEQ := VarArrayCreate([0, Rows - 1], VarOleStr);
      ISSUE_DTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      REGDTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      REG_USR := VarArrayCreate([0, Rows - 1], VarOleStr);
      VALID := VarArrayCreate([0, Rows - 1], VarOleStr);
      BOOK_NO := VarArrayCreate([0, Rows - 1], VarOleStr);
      SEQNO := VarArrayCreate([0, Rows - 1], VarOleStr);
      MTR_CLS_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      TAXBIL_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      NEW_BUY_YN := VarArrayCreate([0, Rows - 1], VarOleStr);
      VENDOR_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      SUP_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      TAX := VarArrayCreate([0, Rows - 1], VarOleStr);
      TEXT := VarArrayCreate([0, Rows - 1], VarOleStr);
      COST_UNT := VarArrayCreate([0, Rows - 1], VarOleStr);
      MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      OLD_HOSPI := VarArrayCreate([0, Rows - 1], VarOleStr);
      OLD_FIS_YR := VarArrayCreate([0, Rows - 1], VarOleStr);
      OLD_QUARTER := VarArrayCreate([0, Rows - 1], VarOleStr);
      OLD_BUY_YN := VarArrayCreate([0, Rows - 1], VarOleStr);
      OLD_BOOK_NO := VarArrayCreate([0, Rows - 1], VarOleStr);
      ACCT_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      ACCT_NM := VarArrayCreate([0, Rows - 1], VarOleStr);
      ELECTTAX_DIV:= VarArrayCreate([0, Rows - 1], VarOleStr); (* 2009.12.31 add *)

      i := 0;
      with CDSet1 do
      begin
         DisableControls;
         First;
         while not eof do
         begin
            if FieldByName('FLAG').AsString <> ' ' then
            begin
               FLAG[i] := FieldByName('FLAG').AsString;
               NEW_HOSPI[i] := FieldByName('NEW_HOSPI').AsString;
               NEW_FIS_YR[i] := FieldByName('NEW_FIS_YR').AsString;
               NEW_QUARTER[i] := FIeldByName('NEW_QUARTER').AsString;
               SEQ[i] := IntToStr(FieldByName('SEQ').AsInteger);
               ISSUE_DTE[i] := FieldByName('ISSUE_DTE').AsString;
               REGDTE[i] := FieldByName('REGDTE').AsString;
               REG_USR[i] := s_USERID;
               VALID[i] := 'Y';
               BOOK_NO[i] := FieldByName('BOOK_NO').AsString;
               SEQNO[i] := IntToStr(FieldByName('SEQNO').AsInteger);
               MTR_CLS_CD[i] := FieldByName('MTR_CLS_CD').AsString;
               TAXBIL_CD[i] := FieldByName('TAXBIL_CD').AsString;
               NEW_BUY_YN[i] := FieldByName('NEW_BUY_YN').AsString;
               VENDOR_CD[i] := FieldByName('VENDOR_CD').AsString;
               SUP_MONY[i] := FieldByName('SUP_MONY').AsString;
               TAX[i] := FieldByName('TAX').AsString;
               TEXT[i] := FieldByName('TEXT').AsString;
               COST_UNT[i] := FieldByName('COST_UNT').AsString;
               MONY[i] := FieldByName('MONY').AsString;
               OLD_HOSPI[i] := FieldByName('OLD_HOSPI').AsString;
               OLD_FIS_YR[i] := FieldByName('OLD_FIS_YR').AsString;
               OLD_QUARTER[i] := FIeldByName('OLD_QUARTER').AsString;
               OLD_BUY_YN[i] := FieldByName('OLD_BUY_YN').AsString;
               OLD_BOOK_NO[i] := FieldByName('OLD_BOOK_NO').AsString;
               ACCT_CD[i] := FieldByName('ACCT_CD').AsString;
               ACCT_NM[i] := FieldByName('ACCT_NM').AsString;
               ELECTTAX_DIV[i] := FieldByName('ELECTTAX_DIV').AsString;
               Inc(i);
            end;
            Next;
         end;
      end;

      // gca_p_30_c.pas (gca_p_36.pc)  세금계산서등록1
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
         ELECTTAX_DIV,
         i);

      // 대체처리중 에러발생시
      if rv > 0 then
      begin
         MessageDlg('세금계산서의 저장이 완료되었습니다.', mtInformation, [mbOK], 0);
         fDelCount := 0;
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
      CDSet1.EnableControls;

      // 저장후 자료를 다시 조회한다.
      if (Sender <> nil) and (rv > 0) then
         SelectGCTAXBLT;

      HideWait;
   end;
end;

// 삭제  *--------(수정: 레코드를 추가하고 수정중에 삭제를 할 경우의 문제점 --> selectedrows count = 0)

procedure TGC4100S.BitBtnDelClick(Sender: TObject);
var
   i: ShortInt;
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if (CDSet1.FieldByName('MTR_CLS_CD').AsString <> null) and
      (CDSet1.FieldByName('MTR_CLS_CD').AsString <> '9') and
      (Trim(CDSet1.FieldByName('SLIPFT_NO').AsString) = '') then
   begin
      MessageDlgTimer('자료구분이 존재하므로 삭제가 불가능합니다.');
      Exit;
   end;

   if MessageDlg('선택한 자료를 삭제하시겠습니까 ?', mtInformation, [mbOk, mbCancel], 0) = mrCancel then
      Exit;
   try
      CDSet1.DisableControls;

      if DBGrid1.selectedrows.Count > 0 then
      begin
         // Selected 된것만 삭제
         with DBgrid1.SelectedRows do
         begin
            for i := 0 to Count - 1 do
            begin
               // 선택된 데이타로 포커스를 이동.
               CDSet1.Bookmark := Items[i];
               // 삭제건수
               fDelCount := fDelCount + 1;
               CDSet1.Edit;
               CDSet1.FieldByName('FLAG').AsString := 'D';
               CDSet1.Post;
            end;                                  // for
         end;                                     // with
      end
      else
      begin
         fDelCount := fDelCount + 1;
         CDSet1.Edit;
         CDSet1.FieldByName('FLAG').AsString := 'D';
         CDSet1.Post;
      end;

      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      with CDSet1 do
      begin
         First;
         while not eof do
         begin
            if FieldByName('FLAG').AsString = 'D' then
            begin
               try
                  wQuery.SQL.Clear;
                  wQuery.SQL.Text := ' delete GCTAXBLT  '
                     + '  where HOSPI	  = rtrim(''' + CDSet1.FieldByName('OLD_HOSPI').AsString + ''') '
                     + '    and FIS_YR	  = rtrim(''' + CDSet1.FieldByName('OLD_FIS_YR').AsString + ''') '
                     + '    and QUARTER  = rtrim(''' + CDSet1.FieldByName('OLD_QUARTER').AsString + ''') '
                     + '    and SEQ	    = ' + CDSet1.FieldByName('SEQ').AsString
                     + '    and BOOK_NO  = ' + CDSet1.FieldByName('OLD_BOOK_NO').AsString
                     + '    and BUY_YN	  = rtrim(''' + CDSet1.FieldByName('OLD_BUY_YN').AsString + ''') ';

                  SQLWriter(wQuery);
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
            end;

            Next;
         end;
      end;
      wRc := commit_work(wQuery);
      wQuery.Destroy;

      // 삭제된 필드를 안 보여주기 위하여 필터링을 한다.

////// 2008-07-08 (*)
      CDSet1.Close;
      CDSet1.Open;
//      CDSet1.Filtered := False;
//      CDSet1.Filter := 'FLAG <> ''D''';
//      CDSet1.Filtered := True;
//////
      CDSet1.First;

      DisplaySumMony;
      MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);

   finally
      CDSet1.BookMark := '';
      CDSet1.EnableControls;
      DBGrid1.SelectedRows.Clear;
   end;
end;

// 추가

procedure TGC4100S.BitBtnNewClick(Sender: TObject);
begin
   if not CDSet1.Active then
      Exit;
   CDSet1.Append;
   DBGrid1.SelectedIndex := 1;
   DBGrid1.SetFocus;
end;

// 조회

procedure TGC4100S.BitBtnSelClick(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      {********* 김재경씨 요청으로 굳이 가져올 필요가 없으므로 삭제함.... (2004-09-22)
          // 재고에서 오늘날짜까지의 자료를 끌어온다.
          if not InsertGEMDPICT then begin
            MessageDlg('검수입고자료를 생성 중 오류가 발생하였습니다.', mtInformation, [mbOk], 0);
            Exit;
          end;
      }
//// 2008-10-14 (+)
      if CDSet1.Filtered then
         CDSet1.Filtered := False;
////////////
      SelectGCTAXBLT;

   finally
      HideWait;
      DBGrid1.SelectedIndex := 1;
      DBGrid1.SetFocus;
   end;
end;

// 세금계산서의 자료를 조회한다.

procedure TGC4100S.SelectGCTAXBLT;
var
   wStr, wStr1, wStr2, wStr3: string;
begin
   with CDSet1 do
   begin
      DisableControls;
      Close;
      SQL.Clear;
      SQL.Text := ' select '' ''            FLAG,						                                   ' + #13
         + '        a.HOSPI          OLD_HOSPI,                                                ' + #13
         + '        a.FIS_YR         OLD_FIS_YR,                                               ' + #13
         + '        a.QUARTER        OLD_QUARTER,                                              ' + #13
         + '        a.BUY_YN         OLD_BUY_YN,                                               ' + #13
         + '        a.BOOK_NO        OLD_BOOK_NO,                                              ' + #13
         + '        a.HOSPI          NEW_HOSPI,                                                ' + #13
         + '        a.FIS_YR         NEW_FIS_YR,                                               ' + #13
         + '        a.QUARTER        NEW_QUARTER,                                              ' + #13
         + '        a.BUY_YN         NEW_BUY_YN,                                               ' + #13
         + '        a.SEQ            SEQ,                                                      ' + #13
         + '        a.ISSUE_DTE      ISSUE_DTE,                                                ' + #13
         + '        a.REGDTE         REGDTE,                                                   ' + #13
         + '        a.VALID          VALID,                                                    ' + #13
         + '        a.BOOK_NO        BOOK_NO,                                                  ' + #13
         + '        a.SEQNO          SEQNO,                                                    ' + #13
         + '        a.MTR_CLS_CD     MTR_CLS_CD,                                               ' + #13
         + '        a.TAXBIL_CD      TAXBIL_CD,                                                ' + #13
         + '        a.VENDOR_CD      VENDOR_CD,                                                ' + #13
         + '        a.MONY           MONY,                                                     ' + #13
         + '        a.SUP_MONY       SUP_MONY,                                                 ' + #13
         + '        a.TAX            TAX,                                                      ' + #13
         + '        a.TEXT           TEXT,                                                     ' + #13
         + '        a.COST_UNT       COST_UNT,                                                 ' + #13
         + '        b.VENDOR_NM      VENDOR_NM,                                                ' + #13
         + '        a.PSLPFT_NO      PSLPFT_NO,                                                ' + #13
         + '        a.SLIPFT_NO      SLIPFT_NO,                                                ' + #13
         + '        a.ACCT_CD        ACCT_CD,                                                  ' + #13
         + '        c.ACCT_NM        ACCT_NM,                                                  ' + #13
         + '        a.ELECTTAX_DIV   ELECTTAX_DIV                                              ' + #13
         + '   from GCTAXBLT a,                                                                ' + #13
         + '       (                                                                           ' + #13
         + '            select VENDOR_CD, VENDOR_NM, BIZSNO, ACCNO, PRESI, PHONE1              ' + #13
         + '              from GEVNDIFT                                                        ' + #13
         + '             where ISNULL(VALID, ''Y'') != ''N''                                   ' + #13
         + '       ) b,                                                                        ' + #13
         + '       (                                                                           ' + #13
         + '             select ACCT_CD, ACCT_NM                                               ' + #13
         + '              from GCCACCTT                                                        ' + #13
         + '             where IN_ACCT_YN = ''Y''                                              ' + #13
         + '       ) c                                                                         ' + #13
         + '  where (a.VENDOR_CD IS NULL or a.VENDOR_CD like rtrim(''' + Med_Vendor.Text + ''') + ''%'') ' + #13
         + '    and a.HOSPI      like ''' + DBCHospi.KeyValue + '%''                           ' + #13
         + '    and a.FIS_YR     = ''' + Med_FisYr.Text + '''                                  ' + #13
         + '    and a.QUARTER    = ''' + Med_Quarter.Text + '''                                ' + #13
         + '    and a.BUY_YN = ''' + IntToStr(Cbo_BuyYn.ItemIndex + 1) + '''                   ' + #13
         // 0인것은 계산서임 (04-11-17) + #13
         + '    and a.QUARTER > ''0''                                                          ' + #13
         + '    and a.VENDOR_CD *= b.BIZSNO                                                    ' + #13
         + '    and a.ACCT_CD *= c.ACCT_CD                                                      ' + #13;

      wStr := '';
      wStr1 := '';
      wStr2 := '';
      wStr3 := '';

      // 정렬순서
      case cbo_Sort1.ItemIndex of
         0: wStr := 'a.ISSUE_DTE';
         1: wStr := 'a.MONY';
         2: wStr := 'a.VENDOR_CD';
         3: wStr := 'a.COST_UNT';
      else
         wStr := '';
      end;

      case cbo_Sort2.ItemIndex of
         0: wStr1 := 'a.ISSUE_DTE';
         1: wStr1 := 'a.MONY';
         2: wStr1 := 'a.VENDOR_CD';
         3: wStr1 := 'a.COST_UNT';
      else
         wStr1 := '';
      end;
      if wStr <> '' then
      begin
         if wStr1 <> '' then
            wStr1 := wStr + ', ' + wStr1
         else
            wStr1 := wStr;
      end;

      case cbo_Sort3.ItemIndex of
         0: wStr2 := 'a.ISSUE_DTE';
         1: wStr2 := 'a.MONY';
         2: wStr2 := 'a.VENDOR_CD';
         3: wStr2 := 'a.COST_UNT';
      else
         wStr2 := '';
      end;

      if wStr1 <> '' then
      begin
         if wStr2 <> '' then
            wStr2 := wStr1 + ', ' + wStr2
         else
            wStr2 := wStr1;
      end;

      case cbo_Sort4.ItemIndex of
         0: wStr3 := 'a.ISSUE_DTE';
         1: wStr3 := 'a.MONY';
         2: wStr3 := 'a.VENDOR_CD';
         3: wStr3 := 'a.COST_UNT';
      else
         wStr3 := '';
      end;

      if wStr2 <> '' then
      begin
         if wStr3 <> '' then
            wStr3 := wStr2 + ', ' + wStr3
         else
            wStr3 := wStr2;
      end;

      // Sort
      if wStr3 <> '' then
         Sql.Text := SQL.Text + ' ORDER BY ' + wStr3
      else
         SQL.Text := SQl.TExt + ' order by a.HOSPI, a.FIS_YR, a.QUARTER, a.BOOK_NO, a.SEQ, a.ISSUE_DTE, a.VENDOR_CD ';
      LogWrite(TraceValue, 'TGC4100S', 'SelectGCTAXBLT' + CRLF + SQLDebug(CDSet1));
      SQLWriter(CDSet1);

      Open;
      First;
      EnableControls;
   end;

   // 금액의 합계를 조회한다.
   DisplaySumMony;
end;

{
// 재고에서 자료를 끌어온다.
function TGC4100S.InsertGEMDPICT : Boolean;
var
  ISSUE_DTE   : Variant;
  VENDOR_CD   : Variant;
  TEXT        : Variant;

  MONY        : Variant;
  COST_UNT    : Variant;
  REGDTE      : Variant;
  REG_USR     : Variant;
  Rows        : Integer;
  rv1, i      : LongInt;
  wMsg1       : String;
begin
  Result := False;

  // 현재일자까지의 재고자료를 조회한다.
  CDInsert.Close;
  CDInsert.Open;

  // 끌어온 자료가 없으면 실행하지 않는다.
  if CDInsert.RecordCount = 0 then begin
    Result := True;
    exit;
  end;

  try
    // 총 처리건수
    Rows := CDInsert.RecordCount;

    //메모리를 할당한다.
    ISSUE_DTE   := VarArrayCreate([0,Rows-1],VarOleStr);
    VENDOR_CD   := VarArrayCreate([0,Rows-1],VarOleStr);
    TEXT        := VarArrayCreate([0,Rows-1],VarOleStr);
    MONY        := VarArrayCreate([0,Rows-1],VarOleStr);
    COST_UNT    := VarArrayCreate([0,Rows-1],VarOleStr);
    REGDTE      := VarArrayCreate([0,Rows-1],VarOleStr);
    REG_USR     := VarArrayCreate([0,Rows-1],VarOleStr);

    i := 0;

    CDInsert.DisableControls;
    CDInsert.First;
    with CDInsert do begin
      while not eof do begin
        ISSUE_DTE[i]   := Copy(FieldByName('ISSUE_DTE').AsString,1,4) +
                          Copy(FieldByName('ISSUE_DTE').AsString,6,2) +
                          Copy(FieldByName('ISSUE_DTE').AsString,9,2) ;
        REGDTE[i]      := Copy(FieldByName('REGDTE').AsString,1,4) +
                          Copy(FieldByName('REGDTE').AsString,6,2) +
                          Copy(FieldByName('REGDTE').AsString,9,2) ;
        VENDOR_CD[i]   := FieldByName('VENDOR_CD').AsString;
        TEXT[i]        := FieldByName('TEXT').AsString;
        MONY[i]        := FieldByName('MONY').AsString;
        COST_UNT[i]    := FieldByName('COST_UNT').AsString;
        REG_USR[i]     := s_USERID;
        Inc(i);
        Next;
      end;
    end;
    CDInsert.EnableControls;

    // gca_p_30_c.pas (gca_p_35.pc)
    rv1 := gca_p_saveGCTAXBLT(ISSUE_DTE,
                              VENDOR_CD,
                              TEXT,
                              MONY,
                              COST_UNT,
                              REGDTE,
                              REG_USR,
                              i);

    if rv1 = 0 then begin
      MessageDlg('세금계산서 저장중 오류발생:' + wMsg1 + 'rv : ' + IntToStr(rv1), mtWarning, [mbOK], 0);
      Exit;
    end;

  finally
    VarClear(ISSUE_DTE);
    VarClear(VENDOR_CD);
    VarClear(TEXT);
    VarClear(MONY);
    VarClear(COST_UNT);
    VarClear(REGDTE);
    VarClear(REG_USR);
    CDInsert.Close;

    if rv1 > 0 then Result := True;
  end;
end;
}

// Enter Key Control

procedure TGC4100S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if TMaskEdit(Sender) = Med_Vendor then
      begin
         CDSet1.Filtered := False;
         DBLCBoxVC.KeyValue := Med_Vendor.Text;
         if Med_Vendor.Text <> '' then
            CDSet1.Filter := 'VENDOR_CD = ''' + Med_Vendor.Text + ''''
         else
            CDSet1.Filter := '';
         CDSet1.Filtered := True;
         /// 2008-10-14 (+)
         DisplaySumMony;
         ////
      end;
      // DGBrid Enter Key Press Event
      if TDBGrid(Sender) = DBGrid1 then
      begin
         if (DBGrid1.SelectedIndex) < (DBGrid1.Columns.Count - 5) then
         begin
            if (DBGrid1.SelectedIndex = 9) or (DBGrid1.SelectedIndex = 1) or (DBGrid1.SelectedIndex = 3) or (DBGrid1.SelectedIndex = 6) then //2002.04.06추가
               DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 2
            else
               DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1;
         end
         else
            if DBGrid1.SelectedIndex = (DBGrid1.Columns.Count - 5) then
         begin
            DBGrid1.SelectedIndex := 1;
            DBGrid1.SetFocus;
            if not CDSet1.Eof then
               CDSet1.Next
            else
               CDSet1.Append;
         end;
         Exit;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

// Back Key Control

procedure TGC4100S.BackKeyDown(Sender: TObject; var Key: Word;

   Shift: TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      DBCHospi.KeyValue := EmptyStr;
      DBLCBoxVC.KeyValue := '';
      Med_Vendor.Text := '';
   end;
end;

// 조회건수, 공급가액, 세액, 합계의 합계를 구한다.

procedure TGC4100S.DisplaySumMony;
begin
   Pnl_Mony.Caption := '0';

   // 업체수와 총금액을 구한다.
   with CDSetVendor do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' select COUNT(1)                    CNT,      '
         + '        COUNT(DISTINCT a.VENDOR_CD) VENDOR_CNT,      '
         + '        SUM(a.MONY)                 MONY             '
         + '   from GCTAXBLT a                                   '
         + '  where a.HOSPI      = ''' + DBCHospi.KeyValue + ''' '
         + '    and a.FIS_YR     = ''' + Med_FisYr.Text + ''' '
         + '    and a.BUY_YN = ''' + IntToStr(Cbo_BuyYn.ItemIndex + 1) + ''' '
         + '    and a.QUARTER    = ''' + Med_Quarter.Text + ''' '
//// 2008-10-14(+)합계금액 오류
         + '    and a.VENDOR_CD like rtrim(''' + Med_Vendor.Text + ''') + ''%'' ';
/////////////////////
      Open;

      // 총건수, 금액, 업체수를 Disply
      pnl_Count.Caption := InsertComma(IntToStr(FieldByName('CNT').AsInteger));
      pnl_Vendor.Caption := InsertComma(IntToStr(FieldByName('VENDOR_CNT').AsInteger));
      pnl_Mony.Caption := Format('%m', [FieldByName('MONY').AsFloat]);
//      Close;
   end;
end;

procedure TGC4100S.DBGrid1Enter(Sender: TObject);
begin
   //자동삽입 해결
   if DBGrid1.SelectedIndex = (DBGrid1.Columns.Count - 1) then
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
end;

procedure TGC4100S.DBLCBoxVCClick(Sender: TObject);
begin
   Med_Vendor.Text := DBLCBoxVC.KeyValue;
end;

procedure TGC4100S.Med_VendorChange(Sender: TObject);
begin
   DBLCBoxVC.KeyValue := Med_Vendor.Text;
end;

procedure TGC4100S.CDSet1BeforePost(DataSet: TDataSet);
/////// 2008-07-08 (+) 주민번호 입력시
const
  iPIDSIZE = 13;   // 주민등록번호

/////////////////

var
   i: Integer;
   sFieldName: string;
begin
   if CDSet1.FieldByName('FLAG').AsString <> 'D' then
   begin
      CDSet1.FieldByName('NEW_HOSPI').AsString := DBCHospi.KeyValue;
      CDSet1.FieldByName('NEW_FIS_YR').AsString := Med_FisYr.Text;
      CDSet1.FieldByName('NEW_QUARTER').AsString := Med_Quarter.Text;
      CDSet1.FieldByName('NEW_BUY_YN').AsString := IntToStr(Cbo_BuyYn.ItemIndex + 1);

      // 입력값을 체크한다.
      if DBCHospi.Text = '' then
      begin
         MessageDlg('사업장을 입력하십시오.', mtInformation, [mbOK], 0);
         DBCHospi.SetFocus;
         Abort;
      end;

      if Med_FisYr.Text = '' then
      begin
         MessageDlg('회계년도를 입력하십시오.', mtInformation, [mbOK], 0);
         Med_FisYr.SetFocus;
         Abort;
      end;

      if Med_Quarter.Text = '' then
      begin
         MessageDlg('분기를 입력하십시오.', mtInformation, [mbOK], 0);
         Med_Quarter.SetFocus;
         Abort;
      end;

      // 2008-08-25 modify(관련근거 원무과-2673)

      {{ DONE 1 : 세무신고 종료 후 수정,추가 가능하도록 }
      // 세금계산서 분기 데이타 수정가능 체크
      {
      if not CheckInsertQuarter(Med_FisYr.Text, Med_Quarter.Text) then
      begin
         MessageDlg('세무서 신고가 끝났으므로 수정이 불가능합니다.', mtInformation, [mbOK], 0);
         CDSet1.FieldByName('MTR_CLS_CD').AsString := '';
         CDSet1.Cancel;
         Abort;
      end;
      }
      if Cbo_BuyYn.Text = '' then
      begin
         MessageDlg('계산서구분을 입력하십시오.', mtInformation, [mbOK], 0);
         Cbo_BuyYn.SetFocus;
         Abort;
      end;

      {******** 김재경씨 요청으로 풀어줌 (2004-09-22) ************************
          if CDSet1.FieldByName('MTR_CLS_CD').AsString = '4' then begin
            MessageDlg('자료구분을 확인하십시오.', mtInformation, [mbOK], 0);
            DBGrid1.SelectedIndex := 1;
            DBGrid1.SetFocus;
            Abort;
          end;
      }
//      for i := 3 to 11 do
      for i := 3 to 13 do
      begin
         // LookUp Field는 체크하지 않는다.
         if (i <> 1) and                          // 임시체크방법
//         (i <> 2) and (i <> 5) and (i <> 8) and (i <> 10) then
         (i <> 2) and (i <> 5) and (i <> 6) and (i <> 10) and (i <> 12) then
         begin
            sFieldName := DBGrid1.Columns[i].FieldName;
//            if ((i = 7) and (CDSet1.FieldByName(sFieldName).Value = 0)) or


            if ((i = 9) and (CDSet1.FieldByName(sFieldName).Value = 0)) or
               (CDSet1.FieldByName(sFieldName).Value = NULL) then
            begin
/////// 2008-07-08 (+) 주민번호 입력시

               if (i = 4) and (Length(Trim(CDSet1.FieldByName('VENDOR_CD').AsString)) = iPIDSIZE) then
               begin
                  if not CheckPersonalID(Trim(CDSet1.FieldByName('VENDOR_CD').AsString)) then
                  begin
                     MessageDlg('유효하지 않은 주민번호입니다. 다시 확인하세요.', mtInformation, [mbOK], 0);
                     DBGrid1.SelectedIndex := i;
                     DBGrid1.SetFocus;
                     Abort;
                     Break;
                  end
               end
               else begin

////////////////////////
                  MessageDlg(DBGrid1.Columns[i].Title.Caption + '을 입력하십시오 .',
                     mtInformation, [mbOK], 0);
                  DBGrid1.SelectedIndex := i;
                  DBGrid1.SetFocus;
                  Abort;
                  Break;
               end;
            end;
         end
            // 코드 테이블에 없는 데이타를 입력할 경우 체크한다.
         else
//            if (i <> 8) then
            if (i <> 5) and (i <> 6) and (i <> 10) then
         begin
            sFieldName := DBGrid1.Columns[i].FieldName;
            if (CDSet1.FieldByName(sFieldName).Value = NULL) then
            begin
               MessageDlg(DBGrid1.Columns[i - 1].Title.Caption + '를 확인하십시오.',
                  mtInformation, [mbOK], 0);
               DBGrid1.SelectedIndex := i - 1;
               DBGrid1.SetFocus;
               Abort;
               Break;
            end;
         end;
      end;
   end;

   // Default Value Insert
   with CDSet1 do
   begin
      FieldByName('TAXBIL_CD').AsString := FieldByName('MTR_CLS_CD').AsString;

      if FieldByName('FLAG').AsString = '' then
         FieldByName('FLAG').AsString := 'U';

      // 자료구분에 따른 공급가액, 세액을 다르게 계산한다.
      if (FieldByName('MTR_CLS_CD').AsString = '1') or
         (FieldByName('MTR_CLS_CD').AsString = '2') or
         (FieldByName('MTR_CLS_CD').AsString = '4') or
         (FieldByName('MTR_CLS_CD').AsString = '7') then
      begin
         if (FieldByName('SUP_MONY').AsFloat + FieldByName('TAX').AsFloat) <> FieldByName('MONY').AsFloat then
         begin
            FieldByName('SUP_MONY').AsFloat := ROUND(FieldByName('MONY').AsFloat / 1.1);
            FieldByName('TAX').AsFloat := FieldByName('MONY').AsFloat - FieldByName('SUP_MONY').AsFloat;
            //FieldByName('TAX').AsFloat := ROUND(FieldByName('SUP_MONY').AsFloat * 0.1);
         end;
      end
      else
      begin
         FieldByName('SUP_MONY').AsFloat := FieldByName('MONY').AsFloat;
         FieldByName('TAX').AsFloat := 0;
      end;

      // 계산서구분에 따라서 권번호를 다르게 입력한다.
      // 매출
      if Cbo_BuyYn.ItemIndex = 0 then
      begin
         FieldByName('BOOK_NO').AsInteger := 9001;
      end
         // 매입
      else
      begin
         // 김재경샘 요청으로 수정함 (04-09-22)
         FieldByName('BOOK_NO').AsInteger := 9501;
         {
               // 정상,적서인 경우
               if (FieldByName('MTR_CLS_CD').AsString = '1') or
                  (FieldByName('MTR_CLS_CD').AsString = '2') then
                 FieldByName('BOOK_NO').AsInteger := 9501
               // 영세
               else if (FieldByName('MTR_CLS_CD').AsString = '3') then
                 FieldByName('BOOK_NO').AsInteger := 9601
               // 불공제 추가 (2004-09-22)
               else if (FieldByName('MTR_CLS_CD').AsString = '4') then
                 FieldByName('BOOK_NO').AsInteger := 9801
               // 확정신고
               else if (FieldByName('MTR_CLS_CD').AsString = '7') then
                 FieldByName('BOOK_NO').AsInteger := 9701;
         }
      end;
   end;
end;

procedure TGC4100S.DBGrid1ColExit(Sender: TObject);
var
   sFisDte: TDateTime;
   sTempDate: string;
   nTemp: Integer;
   nQuarter: Integer;
begin
   if (CDSet1.State = dsEdit) or (CDSet1.State = dsInsert) then
   begin
      if CDSet1.FieldByName('COST_UNT').AsString <> '' then
         CDSet1.FieldByName('COST_UNT').AsString := UpperCase(CDSet1.FieldByName('COST_UNT').AsString);

      // 검수일자의 날짜형식을 체크
      if DateFail(CDSet1.FieldByName('ISSUE_DTE').AsString) then
      begin
         MessageDlg('검수일자의 날짜형식을 확인하십시오.', mtInformation, [mbOK], 0);
         //DBGrid1.SelectedIndex := 3;
         DBGrid1.SelectedIndex := 5;
         DBGrid1.SetFocus;
         Abort;
         Exit;
      end
      else
      begin
         // 해당분기내의 검수일자인지 검사 2003.08.14 추가
         if CDSet1.FieldByName('ISSUE_DTE').AsString <> '' then
         begin
            sFisDte := StrToDate2(CDSet1.FieldByName('ISSUE_DTE').AsString);
            sTempDate := FormatDateTime('yyyyMMdd', DateBeginOfQuarter(sFisDte));
            nTemp := StrToInt(Copy(sTempDate, 5, 2));
            case nTemp of
               1..3: nQuarter := 1;
               4..6: nQuarter := 2;
               7..9: nQuarter := 3;
               10..12: nQuarter := 4;
            end;

            {=====================================================================================
              1~3   : 1사분기   1기예정신고
              4~6   : 2사분기   1기확정신고
              7~9   : 3사분기   2기예정신고
              10~12 : 4사분기   2기확정신고

              자료구분이 확정신고라 함은 1또는 2기 예정신고 기간에 누락된 자료에 대하여
              확정신고기간에 신고를 하는 건이므로 4사분기에 확정신고 구분으로 자료를 입력시에는
              검수일자 구간은 3사분기 기간에 속해야 한다.
            =====================================================================================}
            if ((Med_FisYr.Text <> Copy(sTempDate, 1, 4)) or
               ((StrToInt(Med_Quarter.Text) <> nQuarter) and
               (CDSet1.FieldByName('MTR_CLS_CD').AsString = '1')) or //정상
               ((StrToInt(Med_Quarter.Text) <> nQuarter + 1) and
               (CDSet1.FieldByName('MTR_CLS_CD').AsString = '7'))) then // 확정신고
            begin
               MessageDlg('검수일자가 해당분기가 아닙니다.' + #13 + #10 + #13 + #10 +
                  '참고 ) 확정신고건은 검수일자가 예정신고 기간인' + #13 + #10 +
                  '          2사분기에는 1사분기에 해당하는 날짜를' + #13 + #10 +
                  '          4사분기에는 3사분기에 해당하는 날짜를 입력하셔야 합니다.    ',
                  mtInformation, [mbOK], 0);

               DBGrid1.SelectedIndex := 5;
               DBGrid1.SetFocus;
               Abort;
               Exit;
            end;
         end;
      end;

      // 등록일자의 날짜형식을 체크
      if DateFail(CDSet1.FieldByName('REGDTE').AsString) then
      begin
         MessageDlg('등록일자의 날짜형식을 확인하십시오.', mtInformation, [mbOK], 0);
         DBGrid1.SelectedIndex := 11;
         DBGrid1.SetFocus;
         Abort;
         Exit;
      end;
   end;
end;

procedure TGC4100S.Cbo_BuyYnClick(Sender: TObject);
begin
   if not CDSet1.Active then
      Exit;

   BitBtnSel.Click;

   //CDSet1.Edit;
   //CDSet1.FieldByName('NEW_BUY_YN').AsString := IntToStr(Cbo_BuyYn.ItemIndex + 1);
end;

procedure TGC4100S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('FLAG').Value := 'I';

   CDSet1.FieldByName('OLD_HOSPI').AsString := DBCHospi.KeyValue;
   CDSet1.FieldByName('NEW_HOSPI').AsString := DBCHospi.KeyValue;

   CDSet1.FieldByName('COST_UNT').AsString := s_DEPT_CD;
   CDSet1.FieldByName('REGDTE').AsString := DateToStr2(Date);
end;

procedure TGC4100S.CDSet1CalcFields(DataSet: TDataSet);
begin
   // 예) 2000,000,000 ( 공란수 : 10 )
   CDSet1.FieldByName('CaSPACE').Value := Length(FloatToStr(CDSet1.FieldByName('MONY').AsFloat));
end;

(* 분기시작일자 구하기 *)

function TGC4100S.dateBeginOfQuarter(D: TDateTime): TDateTime;
var
   Year, Month, Day: Word;
begin
   DecodeDate(D, Year, Month, Day);
   Result := EncodeDate(Year, (((Month - 1) div 3) * 3) + 1, 1);
end;

function TGC4100S.CheckInsertQuarter(sYear, sQuarter: string): Boolean;
var
   sInputDate, sQEndDate: TDateTime;
   wYear: Word;
   Qmonth: array[1..4] of Word;
begin
   Result := False;

   Qmonth[1] := 4;
   Qmonth[2] := 7;
   Qmonth[3] := 10;
   Qmonth[4] := 1;

   sInputDate := StrToDate2(CDSet1.FieldByName('ISSUE_DTE').AsString);

   (* 등록한 일자가 분기범위안인지 체크 *)
   wYear := StrToInt(sYear);
   (* 분기별 세무서 신고최종일(sQEndDate) 산정 *)
   if sQuarter = '4' then
      wYear := wYear + 1;
   sQEndDate := EncodeDate(wYear, Qmonth[StrToInt(sQuarter)], 26);
   if DayOfWeek(sQEndDate) = 1 then
      sQEndDate := sQEndDate + 1;                 //일요일이면 다음날

   if (sQEndDate <= strToDate(gSysDate_1)) then
      Exit;                                       (*등록일자가 분기별세무시신고최종일 이후이면 False *)

   (* 입력한 일자가 분기시작일 이전이면 False *)
   if StrToDate2(CDSet1.FieldByName('ISSUE_DTE').AsString)
      < DateBeginOfQuarter(sInputDate) then
      Exit;

   (* 입력한 일자가 분기종료일 이후이면 False *)
   if StrToDate2(CDSet1.FieldByName('ISSUE_DTE').AsString)
      > (DateBeginOfQuarter(DateBeginOfQuarter(sInputDate) + (3 * 31)) - 1) then
      Exit;

   Result := True;

end;

// 사업장,회계년도,분기,계산서구분을 조회한다.

procedure TGC4100S.CDSet1AfterScroll(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('NEW_HOSPI').AsString <> '' then
      DBCHospi.KeyValue := CDSet1.FieldByName('NEW_HOSPI').AsString;
   if CDSet1.FieldByName('NEW_FIS_YR').AsString <> '' then
      Med_FisYr.Text := CDSet1.FieldByName('NEW_FIS_YR').AsString;
   if CDSet1.FieldByName('NEW_QUARTER').AsString <> '' then
      Med_Quarter.Text := CDSet1.FieldByName('NEW_QUARTER').AsString;
   if (CDSet1.FieldByName('NEW_BUY_YN').AsString <> '') and
      (CDSet1.FieldByName('NEW_BUY_YN').AsString <> '0') then
      cbo_BuyYn.ItemIndex := StrToIntDef(CDSet1.FieldByName('NEW_BUY_YN').AsString, 0) - 1;
end;

// 정렬순서

procedure TGC4100S.cbo_SortChange(Sender: TObject);
var
   isError: boolean;
begin
   if not CDSet1.Active then
      Exit;

   case TComboBox(Sender).Tag of
      1:
         if (cbo_Sort2.ItemIndex = TComboBox(Sender).ItemIndex) or
            (cbo_Sort3.ItemIndex = TComboBox(Sender).ItemIndex) or
            (cbo_Sort4.ItemIndex = TComboBox(Sender).ItemIndex) then
            isError := True;
      2:
         if (cbo_Sort1.ItemIndex = TComboBox(Sender).ItemIndex) or
            (cbo_Sort3.ItemIndex = TComboBox(Sender).ItemIndex) or
            (cbo_Sort4.ItemIndex = TComboBox(Sender).ItemIndex) then
            isError := True;
      3:
         if (cbo_Sort1.ItemIndex = TComboBox(Sender).ItemIndex) or
            (cbo_Sort2.ItemIndex = TComboBox(Sender).ItemIndex) or
            (cbo_Sort4.ItemIndex = TComboBox(Sender).ItemIndex) then
            isError := True;
      4:
         if (cbo_Sort1.ItemIndex = TComboBox(Sender).ItemIndex) or
            (cbo_Sort2.ItemIndex = TComboBox(Sender).ItemIndex) or
            (cbo_Sort3.ItemIndex = TComboBox(Sender).ItemIndex) then
            isError := True;
   else
      exit;
   end;

   if isError then
   begin
      ShowMessage('정렬순서가 중복 선택되었습니다.');
      TComboBox(Sender).ItemIndex := -1;
      exit;
   end;

   BitBtnSelClick(Sender);
end;

procedure TGC4100S.FormShow(Sender: TObject);
var
   iYear, iMonth, iDay: Word;
begin
   DecodeDate(StrToDate(gSysDate_1), iYear, iMonth, iDay);
   Med_FisYr.Text := IntToStr(iYear);
   Med_Quarter.Text := IntToStr((iMonth - 1) div 3 + 1);
   UpDown1.Position := StrToInt(Med_Quarter.Text);
   // 분기의 시작일자를 구한다.
   Dtp_FromDte.Date := StrToDate2(BeginOfQuarter(iYear, StrToInt(Med_Quarter.Text)));
   Dtp_ToDte.Date := StrToDate(gSysDate_1);
   Cbo_BuyYn.ItemIndex := 1;
   DBCHospi.KeyValue := gUserHospi;
   rv := 0;
   wMsg := '';
end;

procedure TGC4100S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC4100S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(Dtp_FromDte, Dtp_ToDte);

   Med_FisYr.Text := FormatDateTime('yyyy', Dtp_FromDte.Date);
   Med_Quarter.Text := inttostr(DateToQuarter(Dtp_FromDte.Date));

end;

procedure TGC4100S.Dtp_FromDteChange(Sender: TObject);
begin
   Med_FisYr.Text := FormatDateTime('yyyy', Dtp_FromDte.Date);
   Med_Quarter.Text := inttostr(DateToQuarter(Dtp_FromDte.Date));
end;

end.
