unit GC8800T;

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
   Buttons,
   DBCtrls,
   Mask,
   ComCtrls,
   ExtCtrls,
   Grids,
   DBGrids,
   Spin,
   Db,
   Variants,
   ADODB;

type
   TGC8800S = class(TForm)
      Panel1: TPanel;
      Label1: TLabel;
      BitBtnSel: TBitBtn;
      Panel3: TPanel;
      BitBtnSav: TBitBtn;
      BitBtnEnd: TBitBtn;
      BitBtnNew: TBitBtn;
      BitBtnDel: TBitBtn;
      bbt_RPC: TBitBtn;
      Panel2: TPanel;
      DBGrid1: TDBGrid;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      Label5: TLabel;
      DBGrid2: TDBGrid;
      Label6: TLabel;
      Spe_SMon: TSpinEdit;
      Spe_EMon: TSpinEdit;
      Spe_Year: TSpinEdit;
      DS1: TDataSource;
      CDSet1: TADOQuery;
      CDSet1BOR_GBN: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1LEASE_MGTNO: TStringField;
      CDSet1YEAR: TStringField;
      CDSet1RPY_PRINCP: TBCDField;
      CDSet1EXC_RATE: TBCDField;
      CDSet1SDTE: TStringField;
      CDSet1EDTE: TStringField;
      CDSet1IJA_RAT: TBCDField;
      CDSet1REM_PRINCP: TBCDField;
      CDSet1JAN_MON: TBCDField;
      CDSet1FEB_MON: TBCDField;
      CDSet1MAR_MON: TBCDField;
      CDSet1APR_MON: TBCDField;
      CDSet1MAY_MON: TBCDField;
      CDSet1JUN_MON: TBCDField;
      CDSet1JUL_MON: TBCDField;
      CDSet1AUG_MON: TBCDField;
      CDSet1SEP_MON: TBCDField;
      CDSet1OCT_MON: TBCDField;
      CDSet1NOV_MON: TBCDField;
      CDSet1DEC_MON: TBCDField;
      CDSet1REG_USR: TStringField;
      CDSet1REGDTE: TStringField;
      procedure BitBtnEndClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormCreate(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
      procedure DBGrid2KeyPress(Sender: TObject; var Key: Char);
      procedure BitBtnSavClick(Sender: TObject);
      procedure BitBtnDelClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure BitBtnNewClick(Sender: TObject);
      procedure bbt_RPCClick(Sender: TObject);
      procedure DBGrid1ColExit(Sender: TObject);
   private
      procedure CalcMonthMony;                    // 월별금액계산
   public
      { Public declarations }
   end;

var
   GC8800S: TGC8800S;

implementation

uses GCCommon,
   mUtils,
   GCCMNDMT,
   gca_p_50;

// 월별금액
const
   fCnt = 12;
   fMONTH: array[1..fCnt] of string = ('JAN_MON', 'FEB_MON', 'MAR_MON',
      'APR_MON', 'MAY_MON', 'JUN_MON',
      'JUL_MON', 'AUG_MON', 'SEP_MON',
      'OCT_MON', 'NOV_MON', 'DEC_MON');

   {$R *.DFM}

   // 종료

procedure TGC8800S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// 화면닫기

procedure TGC8800S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
end;

// 화면생성시                                           `

procedure TGC8800S.FormCreate(Sender: TObject);
var
   yyyy, mm, dd: Word;
begin
   DecodeDate(StrToDate(gSysDate_1), yyyy, mm, dd);

   Spe_Year.Value := yyyy;
   Spe_SMon.Value := 1;
   Spe_EMon.Value := 12;
end;

// 조회

procedure TGC8800S.BitBtnSelClick(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' select b.BOR_GBN                 BOR_GBN,      '
            + '        b.HOSPI                   HOSPI,        '
            + '        b.LEASE_MGTNO             LEASE_MGTNO,  '
            + '        a.YEAR                    YEAR,         '
            + '        ISNULL(a.RPY_PRINCP, 0)   RPY_PRINCP,   '
            + '        ISNULL(a.EXC_RATE,   0)   EXC_RATE,     '
            + '        a.SDTE                    SDTE,         '
            + '        a.EDTE                    EDTE,         '
            + '        ISNULL(a.IJA_RAT, 0)      IJA_RAT,      '
            + '        ISNULL(a.REM_PRINCP, 0)   REM_PRINCP,   '
            + '        ISNULL(a.JAN_MON, 0)      JAN_MON,      '
            + '        ISNULL(a.FEB_MON, 0)      FEB_MON,      '
            + '        ISNULL(a.MAR_MON, 0)      MAR_MON,      '
            + '        ISNULL(a.APR_MON, 0)      APR_MON,      '
            + '        ISNULL(a.MAY_MON, 0)      MAY_MON,      '
            + '        ISNULL(a.JUN_MON, 0)      JUN_MON,      '
            + '        ISNULL(a.JUL_MON, 0)      JUL_MON,      '
            + '        ISNULL(a.AUG_MON, 0)      AUG_MON,      '
            + '        ISNULL(a.SEP_MON, 0)      SEP_MON,      '
            + '        ISNULL(a.OCT_MON, 0)      OCT_MON,      '
            + '        ISNULL(a.NOV_MON, 0)      NOV_MON,      '
            + '        ISNULL(a.DEC_MON, 0)      DEC_MON,      '
            + '        a.REG_USR                 REG_USR,      '
            + '        a.REGDTE                  REGDTE        '
            + '   from GCBORRPC a, GCLEAMBT b                  '
            + '  where a.YEAR         = ''' + IntToStr(SPE_Year.Value) + ''' '
            + '    and b.LEASE_CLS_CD = ''5''                  '
            + '    and a.LEASE_MGTNO  =* b.LEASE_MGTNO         '
            + '  order by b.BOR_GBN                            ';
         Open;
      end;

   finally
      CDSet1.EnableControls;
      CDSet1.First;
      DBGrid1.SelectedIndex := 1;
      DBGrid1.SetFocus;
      HideWait;
   end;
end;

// KeyPress Event

procedure TGC8800S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if (DBGrid1.SelectedIndex < DBGrid1.Columns.Count - 1) then
      begin
         DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1;
      end
      else
      begin
         if CDSet1.FindLast then
            CDSet1.Append
         else
            CDSet1.Next;
         DBGrid1.SelectedIndex := 1;
         DBGrid1.SetFocus;
      end;
   end;
end;

procedure TGC8800S.DBGrid2KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if (DBGrid2.SelectedIndex) < (DBGrid2.Columns.Count - 1) then
         DBGrid2.SelectedIndex := DBGrid2.SelectedIndex + 1
      else
      begin
         DBGrid1.SelectedIndex := 0;
         DBGrid1.SetFocus;
         if CDSet1.FindLast then
            CDSet1.Append
         else
            CDSet1.Next;
      end;
   end;
end;

// 저장

procedure TGC8800S.BitBtnSavClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc: Integer;
begin
   if CDSet1.State in [dsEdit, dsInsert] then
      CDSet1.Post;

   try
      with CDSet1 do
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
               wQuery.SQL.Text := ' insert into GCBORRPC  '
                  + ' (    LEASE_MGTNO      '
                  + '    , YEAR             '
                  + '    , RPY_PRINCP       '
                  + '    , EXC_RAT          '
                  + '    , SDTE             '
                  + '    , EDTE             '
                  + '    , IJA_RAT          '
                  + '    , REM_PRINCP       '
                  + '    , JAN_MON          '
                  + '    , FEB_MON          '
                  + '    , MAR_MON          '
                  + '    , APR_MON          '
                  + '    , MAY_MON          '
                  + '    , JUN_MON          '
                  + '    , JUL_MON          '
                  + '    , AUG_MON          '
                  + '    , SEP_MON          '
                  + '    , OCT_MON          '
                  + '    , NOV_MON          '
                  + '    , DEC_MON          '
                  + '    , REGDTE           '
                  + '    , REG_USR    )     '
                  + ' VALUES                '
                  + '  (   rtrim(''' + FieldByName('LEASE_MGTNO').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('YEAR').AsString + ''') '
                  + '    , ' + FieldByName('RPY_PRINCP').AsString
                  + '    , ' + FieldByName('EXC_RAT').AsString
                  + '    , rtrim(''' + FieldByName('SDTE').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('EDTE').AsString + ''') '
                  + '    , ' + FieldByName('IJA_RAT').AsString
                  + '    , ' + FieldByName('REM_PRINCP').AsString
                  + '    , ' + FieldByName('JAN_MON').AsString
                  + '    , ' + FieldByName('FEB_MON').AsString
                  + '    , ' + FieldByName('MAR_MON').AsString
                  + '    , ' + FieldByName('APR_MON').AsString
                  + '    , ' + FieldByName('MAY_MON').AsString
                  + '    , ' + FieldByName('JUN_MON').AsString
                  + '    , ' + FieldByName('JUL_MON').AsString
                  + '    , ' + FieldByName('AUG_MON').AsString
                  + '    , ' + FieldByName('SEP_MON').AsString
                  + '    , ' + FieldByName('OCT_MON').AsString
                  + '    , ' + FieldByName('NOV_MON').AsString
                  + '    , ' + FieldByName('DEC_MON').AsString
                  + '    , rtrim(''' + FieldByName('REGDTE').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('REG_USR').AsString + ''') )';
               wQuery.ExecSQL;
            end
            else
               if FieldByName('FLAG').AsString = 'U' then
            begin
               wQuery.SQL.Text := ' update GCBORRPC  '
                  + '    set RPY_PRINCP  = ' + FieldByName('RPY_PRINCP').AsString
                  + '      , EXC_RAT	    = ' + FieldByName('EXC_RAT').AsString
                  + '      , SDTE   	    = rtrim(''' + FieldByName('SDTE').AsString + ''') '
                  + '      , EDTE  	    = rtrim(''' + FieldByName('EDTE').AsString + ''') '
                  + '      , IJA_RAT	    = ' + FieldByName('IJA_RAT').AsString
                  + '      , REM_PRINCP	= ' + FieldByName('REM_PRINCP').AsString
                  + '      , JAN_MON	    = ' + FieldByName('JAN_MON').AsString
                  + '      , FEB_MON	    = ' + FieldByName('FEB_MON').AsString
                  + '      , MAR_MON	    = ' + FieldByName('MAR_MON').AsString
                  + '      , APR_MON	    = ' + FieldByName('APR_MON').AsString
                  + '      , MAY_MON	    = ' + FieldByName('MAY_MON').AsString
                  + '      , JUN_MON	    = ' + FieldByName('JUN_MON').AsString
                  + '      , JUL_MON	    = ' + FieldByName('JUL_MON').AsString
                  + '      , AUG_MON	    = ' + FieldByName('AUG_MON').AsString
                  + '      , SEP_MON	    = ' + FieldByName('SEP_MON').AsString
                  + '      , OCT_MON	    = ' + FieldByName('OCT_MON').AsString
                  + '      , NOV_MON	    = ' + FieldByName('NOV_MON').AsString
                  + '      , DEC_MON	    = ' + FieldByName('DEC_MON').AsString
                  + '      , REGDTE	    = rtrim(''' + gSysDate + ''') '
                  + '      , REG_USR	    = rtrim(''' + FieldByName('REG_USR').AsString + ''') '
                  + '  where LEASE_MGTNO	= rtrim(''' + FieldByName('LEASE_MGTNO').AsString + ''') '
                  + '    and YEAR	      = ' + FieldByName('YEAR').AsString;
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
   CDSet1.EnableControls;

   wRc := commit_work(wQuery);
   wQuery.Destroy;
   BitBtnSelClick(Sender);
   MessageDlg('저장이 완료되었습니다.', mtInformation, [mbOK], 0);
end;

// 삭제

procedure TGC8800S.BitBtnDelClick(Sender: TObject);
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
         wQuery.SQL.Text := ' delete GCBORRPC  '
            + '  where LEASE_MGTNO = ''' + CDSet1.FieldByName('LEASE_MGTNO').AsString + ''''
            + '    and YEAR        = ''' + CDSet1.FieldByName('YEAR').AsString + '''';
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

   CDSet1.Delete;
   BitBtnSelClick(Sender);
   MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
end;

// 화면종료시 자료저장

procedure TGC8800S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if (CDSet1.State in [dsInsert, dsEdit]) then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes: BitBtnSavClick(Sender);
         mrCancel:
            begin
               CanClose := False;
               Self.BringToFront;
               Self.SetFocus;
            end;
      end;                                        // Case Of
   end;                                           // if
end;

// 추가

procedure TGC8800S.BitBtnNewClick(Sender: TObject);
begin
   if not CDSet1.Active then
      Exit;
   CDSet1.Append;
   DBGrid1.SelectedIndex := 1;
   DBGrid1.SetFocus;
end;

// 월별금액계산

procedure TGC8800S.CalcMonthMony;
var
   i: Integer;
   w_DTE: string;
   yyyy, mm, dd: Word;
   yyyy1, mm1, dd1: Word;
   yyyy2, mm2, dd2: Word;
   wDiff, wTerm: Extended;
   wDTE, wSDTE, wEDTE: TDateTime;
   wS_LSTDTE: TDateTime;
begin
   // 시작일자
   wSDTE := StrToDate2(CDSet1.FieldByName('SDTE').AsString);
   DecodeDate(wSDTE, yyyy1, mm1, dd1);
   wS_LSTDTE := StrToDate2(GetLastDate(wSDTE));

   // 만료일자의 일수
   wEDTE := StrToDate2(CDSet1.FieldByName('EDTE').AsString);
   DecodeDate(wEDTE, yyyy2, mm2, dd2);

   // 전체일수 = 납입만료일자 - 납입시작일자
   wDiff := StrToFloat(Format('%f', [wEDTE - wSDTE + 1]));

   // 시작일자와 일자의 년월이 동일할때는 그달의 금액만 Update한다.
   if (yyyy1 = yyyy2) and (mm1 = mm2) then
   begin
      CDSet1.Edit;
      // 당해상환원금 ×이자율 ×(일수/365) ×환율
      CDSet1.FieldByName(fMONTH[mm1]).AsFloat := TRUNC(CDSet1.FieldByName('RPY_PRINCP').AsFloat *
         CDSet1.FieldByName('IJA_RAT').AsFloat *
         (wDiff / 365) *
         CDSet1.FieldByName('EXC_RATE').AsFloat);
   end
   else
   begin
      for i := mm1 to mm2 do
      begin
         // 첫달 = 그달의 마지막일자 - 시작일자 + 1
         if i = mm1 then
            wTerm := StrToFloat(Format('%f', [wS_LSTDTE - wSDTE + 1]))
               // 마지막달 = 마지막일자
         else
            if i = mm2 then
            wTerm := dd2
               // 중간달 = 그월의 일수
         else
         begin
            wDTE := StrToDate(IntToStr(yyyy1) + '-' + Format('%2.2d', [i]) + '-' + '01');
            w_DTE := GetLastDate(wDTE);
            wDTE := StrToDate2(w_DTE);
            DecodeDate(wDTE, yyyy, mm, dd);
            wTerm := dd;
         end;

         CDSet1.Edit;
         // 당해상환원금 ×이자율 ×(일수/365) ×환율
         CDSet1.FieldByName(fMONTH[mm1]).AsFloat := TRUNC(CDSet1.FieldByName('RPY_PRINCP').AsFloat *
            CDSet1.FieldByName('IJA_RAT').AsFloat *
            (wTerm / 365) *
            CDSet1.FieldByName('EXC_RATE').AsFloat);
      end;
   end;

   // 미지급정산금액 = (당해상환원금 - 월별금액의 합계)
   CDSet1.Edit;
   CDSet1.FieldByName('REM_PRINCP').AsFloat := TRUNC(CDSet1.FieldByName('RPY_PRINCP').AsFloat)
      - (CDSet1.FieldByName('JAN_MON').AsFloat +
      CDSet1.FieldByName('FEB_MON').AsFloat +
      CDSet1.FieldByName('MAR_MON').AsFloat +
      CDSet1.FieldByName('APR_MON').AsFloat +
      CDSet1.FieldByName('MAY_MON').AsFloat +
      CDSet1.FieldByName('JUN_MON').AsFloat +
      CDSet1.FieldByName('JUL_MON').AsFloat +
      CDSet1.FieldByName('AUG_MON').AsFloat +
      CDSet1.FieldByName('SEP_MON').AsFloat +
      CDSet1.FieldByName('OCT_MON').AsFloat +
      CDSet1.FieldByName('NOV_MON').AsFloat +
      CDSet1.FieldByName('DEC_MON').AsFloat);
end;

// 대체처리

procedure TGC8800S.bbt_RPCClick(Sender: TObject);
var
   FIS_DTE: Variant;
   ACCT_CD: Variant;
   SEQNO: Variant;
   VENDOR_CD: Variant;
   CONT_SDTE: Variant;
   CONT_EDTE: Variant;
   COST_UNT: Variant;
   MONY: Variant;
   TEXT: Variant;
   ID: Variant;
   FIS_MONTH: Variant;
   Rows: Integer;
   rv, i: LongInt;
   wFisDte: string;
   wFisMon: string;
   yyyy, mm, dd: Word;
begin
   try
      if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
         exit;

      //    DecodeDate(DTP_RplcDate.Date, yyyy, mm, dd);
      wFisDte := IntToStr(yyyy) + '년 ' + Format('%2.2d', [mm]) + '월의 ';
      if MessageDlg(wFisDte + '대체처리 작업을 하시겠습니까?', mtInformation,
         [mbOk, mbCancel], 0) = mrCancel then
         Exit;

      ShowWait(101);
      Application.ProcessMessages;

      // 총 처리건수
      Rows := CDSet1.RecordCount;
      //메모리를 할당한다.
      FIS_DTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      ACCT_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      SEQNO := VarArrayCreate([0, Rows - 1], VarOleStr);
      VENDOR_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      CONT_SDTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      CONT_EDTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      COST_UNT := VarArrayCreate([0, Rows - 1], VarOleStr);
      MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      TEXT := VarArrayCreate([0, Rows - 1], VarOleStr);
      ID := VarArrayCreate([0, Rows - 1], VarOleStr);
      FIS_MONTH := VarArrayCreate([0, Rows - 1], VarOleStr);

      // 마직막 일자를 회계일자로 입력한다.
  //    wFisDte := GetLastDate(DTP_RplcDate.Date);
      wFisMon := Copy(wFisDte, 5, 2);

      i := 0;
      CDSet1.DisableControls;
      CDSet1.First;
      while not CDSet1.Eof do
      begin
         if CDSet1.FieldByName(fMONTH[StrToInt(wFisMon)]).Value <> 0 then
         begin
            FIS_DTE[i] := wFisDte;
            ACCT_CD[i] := CDSet1.FieldByName('ACCT_CD').AsString;
            SEQNO[i] := CDSet1.FieldByName('SEQNO').AsString;
            VENDOR_CD[i] := CDSet1.FieldByName('VENDOR_CD').AsString;
            CONT_SDTE[i] := CDSet1.FieldByName('CONT_SDTE').AsString;
            CONT_EDTE[i] := CDSet1.FieldByName('CONT_EDTE').AsString;
            COST_UNT[i] := CDSet1.FieldByName('DEPT_CD').AsString;
            MONY[i] := CDSet1.FieldByName(fMONTH[StrToInt(wFisMon)]).AsString;
            TEXT[i] := CDSet1.FieldByName('TEXT').AsString;
            ID[i] := s_USERID;
            FIS_MONTH[i] := wFisMon;              // 대체처리할 월
            i := i + 1;
         end;
         CDSet1.Next;
      end;
      CDSet1.EnableControls;

      // gca_p_56_c.pas (gca_p_56.pc)
      rv := gca_p_borrGCSLIPFT(FIS_DTE,
         ACCT_CD,
         SEQNO,
         VENDOR_CD,
         CONT_SDTE,
         CONT_EDTE,
         COST_UNT,
         MONY,
         TEXT,
         ID,
         FIS_MONTH,
         i);

      // 대체처리중 에러발생시
      if rv > 0 then
      begin
         MessageDlg('대체처리가 완료되었습니다.', mtInformation, [mbOK], 0);
         BitBtnSelClick(Sender);
      end;

   finally
      VarClear(FIS_DTE);
      VarClear(ACCT_CD);
      VarClear(SEQNO);
      VarClear(VENDOR_CD);
      VarClear(CONT_SDTE);
      VarClear(CONT_EDTE);
      VarClear(COST_UNT);
      VarClear(MONY);
      VarClear(TEXT);
      VarClear(ID);
      VarClear(FIS_MONTH);
      HideWait;
   end;
end;

// 윗그리드의 금액을 모두 입력한 경우

procedure TGC8800S.DBGrid1ColExit(Sender: TObject);
begin
   if (not CDSet1.Active) then
      Exit;
   // 월별금액계산
   if (CDSet1.State in [dsEdit, dsInsert]) then
   begin
      if DBGrid1.SelectedIndex = DBGrid1.Columns.Count - 2 then
         CalcMonthMony;
   end;
end;

end.

