unit GC1290T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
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
   Mask,
   DBCtrls,
   ComCtrls,
   DB,
   ADODB;

type
   TGC1290S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Panel3: TPanel;
      BitBtnSel: TBitBtn;
      DBGrid1: TDBGrid;
      BitBtnNew: TBitBtn;
      BitBtnDel: TBitBtn;
      BitBtnSav: TBitBtn;
      BitBtnEnd: TBitBtn;
      Label1: TLabel;
      Label3: TLabel;
      Label2: TLabel;
      Label4: TLabel;
      Label9: TLabel;
      dtp_from: TDateTimePicker;
      dtp_to: TDateTimePicker;
      ed_DEPT: TEdit;
      dblcombx_dept_cd: TDBLookupComboBox;
      ed_ACCTCD: TEdit;
      dblcombx_acct_cd: TDBLookupComboBox;
      med_Vendorcd: TMaskEdit;
      CDSet1: TADOQuery;
      CDSet1LuACCT_CD: TStringField;
      CDSet1LuVENDOR_CD: TStringField;
      CDSet1LuHOSPI: TStringField;
      CDSet1PUTIN_CLS: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1YR: TStringField;
      CDSet1SEQ: TStringField;
      CDSet1PUTIN_NO: TStringField;
      CDSet1COMP_YN: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1SLP_CD: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1ROWNO: TIntegerField;
      CDSet1COST_UNT: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1VENDOR_CD: TStringField;
      CDSet1ID: TStringField;
      CDSet1MONY: TBCDField;
      CDSet1DELAY_DAYS: TIntegerField;
      CDSet1DELAY_MONY: TBCDField;
      CDSet1TEXT: TStringField;
      CDSet1ORDER_DTE: TStringField;
      CDSet1RPLC_YN: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1FLAG: TStringField;
      DS1: TDataSource;
      CDSetAC: TADOQuery;
      CDSetCU: TADOQuery;
      CDSet1LuCOST_UNT: TStringField;
      DSAC: TDataSource;
      bbtn_BudDataLoad: TBitBtn;
      CDSet1BUD_KEY: TStringField;
      CDSet1EZTRAN: TStringField;
      bbtnDateSelector: TBitBtn;
      procedure BitBtnSelClick(Sender: TObject);
      procedure BitBtnNewClick(Sender: TObject);
      procedure BitBtnDelClick(Sender: TObject);
      procedure BitBtnSavClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure ed_DEPTChange(Sender: TObject);
      procedure dblcombx_dept_cdClick(Sender: TObject);
      procedure dblcombx_acct_cdClick(Sender: TObject);
      procedure ed_ACCTCDChange(Sender: TObject);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure BitBtnEndClick(Sender: TObject);
      procedure CDSet1AfterOpen(DataSet: TDataSet);
      procedure DBGrid1ColExit(Sender: TObject);
      procedure bbtn_BudDataLoadClick(Sender: TObject);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure CDSet1ACCT_CDChange(Sender: TField);
      procedure DBGrid1EditButtonClick(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
   private
      fSEQNO: string;
      procedure CDSetCURefresh(ACCT_CD: string);
   public
      { Public declarations }
   end;

var
   GC1290S: TGC1290S;

implementation

uses GCCMNDMT,
   GCCommon,
   mUtils,
   //   GC5220T,
   GC1291T;

{$R *.dfm}

procedure TGC1290S.BitBtnSelClick(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := 'select SUBSTRING(a.PUTIN_NO, 1, 1)  PUTIN_CLS,                                             '
            + '       SUBSTRING(a.PUTIN_NO, 2, 5)  DEPT_CD,                                               '
            + '       SUBSTRING(a.PUTIN_NO, 7, 4)  YR,                                                    '
            + '       SUBSTRING(a.PUTIN_NO,11, 5)  SEQ,                                                   '
            + '       a.PUTIN_NO	                 PUTIN_NO,                                              '
            + '	      a.COMP_YN	                   COMP_YN,                                               '
            + '	    	a.FIS_DTE	                   FIS_DTE,                                               '
            + '		    a.REGDTE	                   REGDTE,                                                '
            + ' 		  a.SLP_CD	                   SLP_CD,                                                '
            + '		    a.SEQNO		                   SEQNO,	                                                '
            + ' 		  a.ROWNO		                   ROWNO,                                                 '
            + ' 		  a.COST_UNT	                 COST_UNT,                                              '
            + ' 		  a.ACCT_CD	                   ACCT_CD,                                               '
            + ' 		  a.VENDOR_CD	                 VENDOR_CD,                                             '
            + ' 		  a.ID		                     ID,                                                    '
            + ' 		  ISNULL(a.MONY,0)		         MONY,	                                                '
            + '       ISNULL(a.DELAY_DAYS,0)       DELAY_DAYS,                                            '
            + ' 		  ISNULL(a.DELAY_MONY,0)	     DELAY_MONY,                                            '
            + ' 		  a.TEXT		                   TEXT,                                                  '
            + '       a.ORDER_DTE	                 ORDER_DTE,                                             '
            + ' 		  a.RPLC_YN	                   RPLC_YN,                                               '
            + ' 		  a.HOSPI                      HOSPI,                                                 '
            + ' 		  b.VENDOR_NM	                 VENDOR_NM,                                             '
            + '       a.GCBGAGRT_NO                BUD_KEY,                      '
            + ' 		  ''N''		                     EZTRAN,                                                   '
            + ' 		  '' ''		                     FLAG                                                   '
            + '   from GCSLNPYT a,                                                          '
            + ' 	   ( select a.VENDOR_CD,                                                                '
            + ' 	            a.VENDOR_NM,                                                                '
            + ' 	            a.BIZSNO,                                                                   '
            + ' 	            Str_replace(b.CODNAME,''은행'','''')+'' ''+a.ACCNO ACCNO,                   '
            + ' 	            a.PRESI,                                                                    '
            + ' 	            a.PHONE1                                                                    '
            + '          from GEVNDIFT a, (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''107'') b  '
            + '         where ISNULL(a.VALID, ''Y'') <> ''N''                                             '
            + '           and a.BNK_CD *= b.CCD                                                           '
            + '       ) b                                                                                 '
            + '  where SUBSTRING(a.PUTIN_NO,2,5) LIKE rtrim(''' + ed_DEPT.Text + ''') + ''%''                 '
            + '    and a.OG_DTE IS NULL                                                                   '
            + '    and a.FIS_DTE between ''' + DateToStr2(dtp_from.Date) + ''' AND ''' + DateToStr2(dtp_to.Date) + ''''
            + '    and a.ACCT_CD LIKE rtrim(''' + ed_ACCTCD.Text + ''') + ''%''                               '
            // 직접비용계정인것만 조회한다...(2005-01-11)
         + '    and a.ACCT_CD IN ( SELECT ACCT_CD FROM GCCACCTT WHERE BUD_CD = ''2'')                  '
            + '    and a.MONY <> 0                                                                        '
            + '    and a.RPLC_YN = ''N''                                                                  '
            + '    and a.COMP_YN = ''M''                                                                  '
            + '    and a.VENDOR_CD *= b.BIZSNO                                                            '
            + '  order by a.FIS_DTE, a.PUTIN_NO, a.ACCT_CD                                                ';

         SQLWriter(CDSet1);

         Open;
         First;
         EnableControls;
      end;

      // 거래처로 조회
      CDSet1.Filtered := False;
      CDSet1.Filter := '';
      if Trim(med_Vendorcd.Text) <> '' then
         CDSet1.Filter := ' BIZSNO = ''' + med_Vendorcd.Text + '''';
      CDSet1.Filtered := True;

   finally
      bbtn_BudDataLoad.Enabled := CDSet1.Active;
      HideWait;
   end;
end;

procedure TGC1290S.BitBtnNewClick(Sender: TObject);
begin
   if not CDSet1.Active then
      exit;

   CDSet1.Append;

   DBGrid1.SelectedIndex := 0;
   DBGrid1.SetFocus;
end;

procedure TGC1290S.BitBtnDelClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
   begin
      MessageDlgTimer('삭제할 자료가 없습니다.');
      exit;
   end;

   if MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   // 기존자료삭제시
   if CDSet1.FieldByName('FLAG').AsString <> 'I' then
   begin
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      try
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCSLNPYT  '
            + '  where PUTIN_NO	= ''' + CDSet1.FieldByName('PUTIN_NO').AsString + ''''
            + '    and ROWNO    = ' + IntToStr(CDSet1.FieldByName('ROWNO').AsInteger)
            + '    and COMP_YN  = ''' + CDSet1.FieldByName('COMP_YN').AsString + '''';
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

      BitBtnSelClick(Sender);
   end
   else
   begin
      CDSet1.Delete;
   end;

   MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
end;

procedure TGC1290S.BitBtnSavClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc, Row: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
   begin
      MessageDlgTimer('저장할 자료가 없습니다.');
      exit;
   end;

   if CDSet1.State in [dsEdit, dsInsert] then
      CDSet1.Post;

   for Row := 0 to CDSet1.RecordCount - 1 do
   begin
      if SameText(CDSet1.FieldByName('VENDOR_CD').AsString, '0000000000') then
      begin
         MessageDlgTimer('사업자 등록번호를 정확히 입력하여 주십시오.');
         Self.DBGrid1.SetFocus;
         Exit;
      end;
   end;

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
               wQuery.SQL.Text := ' insert into GCSLNPYT  	'
                  + ' (    PUTIN_NO          '
                  + '    , COMP_YN           '
                  + '    , FIS_DTE           '
                  + '    , REGDTE            '
                  + '    , ROWNO             '
                  + '    , COST_UNT          '
                  + '    , ACCT_CD           '
                  + '    , VENDOR_CD         '
                  + '    , ID                '
                  + '    , MONY              '
                  + '    , DELAY_MONY        '
                  + '    , DELAY_DAYS        '
                  + '    , TEXT              '
                  + '    , RPLC_YN           '
                  + '    , ORDER_DTE         '
                  + '    , HOSPI             '
                  + '    , GCBGAGRT_NO       '
                  + '    , EZTRAN  )     '
                  + ' select                 '
                  + '      rtrim(''' + FieldByName('PUTIN_NO').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('COMP_YN').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('FIS_DTE').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('REGDTE').AsString + ''') '
                  + '    , ISNULL(MAX(ROWNO),0)+1 '
                  + '    , rtrim(''' + FieldByName('COST_UNT').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('ACCT_CD').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('VENDOR_CD').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('ID').AsString + ''') '
                  + '    , ' + FieldByName('MONY').AsString
                  + '    , ' + FieldByName('DELAY_MONY').AsString
                  + '    , ' + FieldByName('DELAY_DAYS').AsString
                  + '    , rtrim(''' + FieldByName('TEXT').AsString + ''') '
                  + '    , ''N'' '
                  + '    , rtrim(''' + FieldByName('ORDER_DTE').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('HOSPI').AsString + ''') '
                  + '    , ''' + TRIM(FieldByName('BUD_KEY').AsString) + ''''
                  + '    , ''' + TRIM(FieldByName('EZTRAN').AsString) + ''' '
                  + ' from GCSLNPYT                                            '
                  + 'where PUTIN_NO = rtrim(''' + FieldByName('PUTIN_NO').AsString + ''') ';

               SQLWriter(wQuery);

               wQuery.ExecSQL;

            end
            else
               if FieldByName('FLAG').AsString = 'U' then
            begin
               wQuery.SQL.Text := ' update GCSLNPYT  '
                  + '    set FIS_DTE	   = rtrim(''' + FieldByName('FIS_DTE').AsString + ''') '
                  + '      , REGDTE	   = rtrim(''' + FieldByName('REGDTE').AsString + ''') '
                  + '      , SEQNO	     = rtrim(''' + FieldByName('SEQNO').AsString + ''') '
                  + '      , COST_UNT	 = rtrim(''' + FieldByName('COST_UNT').AsString + ''') '
                  + '      , ACCT_CD	   = rtrim(''' + FieldByName('ACCT_CD').AsString + ''') '
                  + '      , VENDOR_CD	 = rtrim(''' + FieldByName('VENDOR_CD').AsString + ''') '
                  + '      , MONY		   = ' + FieldByName('MONY').AsString
                  + '      , DELAY_DAYS = ' + FieldByName('DELAY_DAYS').AsString
                  + '      , DELAY_MONY = ' + FieldByName('DELAY_MONY').AsString
                  + '      , TEXT	     = rtrim(''' + FieldByName('TEXT').AsString + ''') '
                  + '      , ORDER_DTE	 = rtrim(''' + FieldByName('ORDER_DTE').AsString + ''') '
                  + '      , HOSPI	     = rtrim(''' + FieldByName('HOSPI').AsString + ''') '
                  + '      , GCBGAGRT_NO = rtrim(''' + FieldByName('BUD_KEY').AsString + ''') '
                  + '      , EZTRAN = rtrim(''' + FieldByName('EZTRAN').AsString + ''') '
                  + '  where PUTIN_NO	 = rtrim(''' + FieldByName('PUTIN_NO').AsString + ''') '
                  + '    and ROWNO	     = ' + FieldByName('ROWNO').AsString
                  + '    and COMP_YN	   = ''' + FieldByName('COMP_YN').AsString + ''''
                  + '    and RPLC_YN	   = ''N''';

               SQLWriter(wQuery);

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

   // 다시 조회
   BitBtnSelClick(nil);
   MessageDlg('저장이 완료되었습니다.', mtInformation, [mbOK], 0);
end;

procedure TGC1290S.FormCreate(Sender: TObject);
begin
   // 계정코드
   CDSetAC.Close;
   CDSetAC.Open;
   // 계정코드
   GCCmnDMS.CDSetAC.Close;
   GCCmnDMS.CDSetAC.Open;
   //  거래처코드
   GCCmnDMS.CDSetVC.Close;
   GCCmnDMS.CDSetVC.Open;
   // 자금종류코드
   GCCmnDMS.CDSet01.Close;
   GCCmnDMS.CDSet01.Open;
   // 계정에 해당하는 부서가져오기
   CDSetCU.Close;
   CDSetCU.SQL.Text := 'select DEPT_CD, DEPT_NM FROM CCDEPART '
      + ' ORDER BY DEPT_NM                     ';
   CDSetCU.Open;
end;

procedure TGC1290S.FormShow(Sender: TObject);
begin
   dtp_from.Date := StrToDate(gSysDate_1);
   dtp_to.Date := StrToDate(gSysDate_1);
end;

procedure TGC1290S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if CDSet1.State in [dsInsert, dsEdit] then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes: BitBtnSavClick(nil);
         mrCancel:
            begin
               CanClose := False;
               Self.BringToFront;
               Self.SetFocus;
            end;
      end;                                        // Case Of
   end;                                           // if
end;

procedure TGC1290S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = ed_DEPT then
         dblcombx_dept_cd.KeyValue := ed_DEPT.Text;
      if TEdit(Sender) = ed_ACCTCD then
         dblcombx_acct_cd.KeyValue := ed_ACCTCD.Text;

      // DGBrid Enter Key Press Event
      if TDBGrid(Sender) = DBGrid1 then
      begin
         if not CDSet1.Active then
            Exit;

         if (DBGrid1.SelectedIndex) < (DBGrid1.Columns.Count - 1) then
         begin
            DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1
         end
         else
         begin
            if CDSet1.Eof then
               CDSet1.Append
            else
               CDSet1.Next;
            DBGrid1.SelectedIndex := 0;
            DBGrid1.SetFocus;
         end;
         exit;
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC1290S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC1290S := nil;
end;

procedure TGC1290S.ed_DEPTChange(Sender: TObject);
begin
   dblCombx_dept_cd.KeyValue := ed_Dept.Text;
end;

procedure TGC1290S.dblcombx_dept_cdClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_dept_cd.KeyValue;
end;

procedure TGC1290S.dblcombx_acct_cdClick(Sender: TObject);
begin
   dblCombx_acct_cd.KeyValue := ed_AcctCd.Text;
end;

procedure TGC1290S.ed_ACCTCDChange(Sender: TObject);
begin
   dblCombx_acct_cd.KeyValue := ed_AcctCd.Text;
end;

procedure TGC1290S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC1290S.CDSet1BeforePost(DataSet: TDataSet);
var
   i: Integer;
   sFieldName: string;
   sFisDte: TDateTime;
begin
   // 입력값을 체크한다.
   for i := 0 to 10 do
   begin
      if (i <> 2) and (i <> 5) and (i <> 7) and (i <> 8) and (i <> 9) then
      begin
         sFieldName := DBGrid1.Columns[i].FieldName;

         // 거래처와 계정은 코드/코드명을 모두 체크, 금액, 기타항목체크
         if ((i = 1) and ((CDSet1.FieldByName('ACCT_CD').Value = '') or
            (CDSet1.FieldByName('LuACCT_CD').Value = ''))) or
            ((i = 3) and ((CDSet1.FieldByName('COST_UNT').Value = '') or
            (CDSet1.FieldByName('LuCOST_UNT').Value = ''))) or
            ((i = 4) and ((CDSet1.FieldByName('VENDOR_CD').Value = '') or
            (CDSet1.FieldByName('LuVENDOR_CD').Value = ''))) or
            ((i = 7) and (CDSet1.FieldByName(sFieldName).Value = 0)) or
            (CDSet1.FieldByName(sFieldName).Value = NULL) then
         begin
            MessageDlg(DBGrid1.Columns[i].Title.Caption + '을 입력하십시오 .', mtInformation, [mbOK], 0);
            DBGrid1.SelectedIndex := i;
            DBGrid1.SetFocus;
            Abort;
            Break;
         end;
      end;
   end;

   // 입고일자의 날짜형식을 체크
   try
      if CDSet1.FieldByName('FIS_DTE').AsString <> '' then
         sFisDte := StrToDate(Copy(CDSet1.FieldByName('FIS_DTE').AsString, 1, 4) + '-' +
            Copy(CDSet1.FieldByName('FIS_DTE').AsString, 5, 2) + '-' +
            Copy(CDSet1.FieldByName('FIS_DTE').AsString, 7, 2));
   except
      MessageDlg('입고일자의 날짜형식을 확인하십시오.', mtInformation, [mbOK], 0);
      DBGrid1.SelectedIndex := 0;
      DBGrid1.SetFocus;
      Abort;
   end;

   // 사업자코드 처리
   if (CDSet1.FieldByName('VENDOR_CD').AsString = '') and
      (CDSet1.FieldByName('DEPT_CD').AsString <> '') then
      CDSet1.FieldByName('VENDOR_CD').AsString := UpperCase(CDSet1.FieldByName('DEPT_CD').AsString);

   // 검수입고번호처리
   CDSet1.FieldByName('PUTIN_NO').AsString := Format('%-1s', [CDSet1.FieldByName('PUTIN_CLS').AsString]) +
   Format('%-5s', [UpperCase(CDSet1.FieldByName('DEPT_CD').AsString)]) +
   Format('%-4s', [CDSet1.FieldByName('YR').AsString]) +
   Copy(CDSet1.FieldByName('FIS_DTE').AsString, 5, 2) +
      Format('%3.3d', [StrToInt(CDSet1.FieldByName('SEQ').AsString)]);

   CDSet1.FieldByName('COMP_YN').AsString := 'M';
   CDSet1.FieldByName('REGDTE').AsString := CDSet1.FieldByName('FIS_DTE').AsString;
   CDSet1.FieldByName('ID').AsString := s_USERID;

end;

procedure TGC1290S.CDSet1NewRecord(DataSet: TDataSet);
begin
   // 검수입고번호 = A + 부서 + 년도 + 검수입고월(2) + 일련번호(3)
   fSEQNO := IntToStr(StrToInt(fSEQNO) + 1);
   CDSet1.FieldByName('FLAG').Value := 'I';
   CDSet1.FieldByName('PUTIN_CLS').Value := 'A';
   CDSet1.FieldByName('DEPT_CD').Value := gsAC;
   CDSet1.FieldByName('YR').Value := Copy(gSysDate, 1, 4);
   CDSet1.FieldByName('SEQ').AsString := fSEQNO;
   CDSet1.FieldByName('MONY').Value := 0;
   CDSet1.FieldByName('DELAY_DAYS').Value := 0;
   CDSet1.FieldByName('DELAY_MONY').Value := 0;
   CDSet1.FieldByName('HOSPI').Value := gUserHospi;

   CDSet1.FieldByName('EZTRAN').Value := 'N';

   if ed_DEPT.Text <> '' then
      CDSet1.FieldByName('DEPT_CD').Value := ed_DEPT.Text;
   if ed_ACCTCD.Text <> '' then
      CDSet1.FieldByName('ACCT_CD').Value := ed_ACCTCD.Text;
end;

procedure TGC1290S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1290S.CDSet1AfterOpen(DataSet: TDataSet);
var
   wQuery: TADOQuery;
begin
   wQuery := TADOQuery.Create(Application);
   wQuery.Connection := GCCmnDMS.ADOConnection1;

   // 최대 rowno 구하기
   with wQuery do
   begin
      CLose;
      Sql.Clear;
      SQL.Text := 'SELECT ISNULL(MAX(ROWNO), 0) FROM GCSLNPYT a '
         + '  where SUBSTRING(a.PUTIN_NO,2,5) LIKE rtrim(''' + ed_DEPT.Text + ''') + ''%'' '
         + '    and a.OG_DTE IS NULL                                                   '
         + '    and SUBSTRING(a.FIS_DTE,1,6) = ''' + Copy(DateToStr2(dtp_from.Date), 1, 6) + ''''
         // 직접비용계정인것만 조회한다...(2005-01-11)
      + '    and a.ACCT_CD IN ( SELECT ACCT_CD FROM GCCACCTT WHERE BUD_CD = ''2'')  '
         + '    and a.MONY <> 0                                                        '
         + '    and a.RPLC_YN = ''N''                                                  '
         + '    and a.COMP_YN = ''M''                                                  ';
      Open;
      fSEQNO := IntToStr(Fields[0].AsInteger);
      Close;
   end;

   // 부서조회
   with CDSetCU do
   begin
      Close;
      Sql.Clear;
      SQL.Text := 'select DEPT_CD, DEPT_NM FROM CCDEPART '
         + ' ORDER BY DEPT_NM                     ';
      Open;
   end;
end;

procedure TGC1290S.DBGrid1ColExit(Sender: TObject);
begin
   {  if CDSet1.FieldByName('FLAG').AsString = ' ' then Exit;
   //  if not (CDSet1.State in [dsEdit, dsInsert]) then Exit;

     if DBGrid1.SelectedIndex = 1 then begin
       with CDSetCU do begin
         // 구매정보에서 계정에 해당하는 관리부서를 조회한다. (2005-01-11)
         Close;
         SQL.Clear;
         SQL.Text := 'SELECT DISTINCT a.MGT_DEPT_CD DEPT_CD, b.DEPT_NM DEPT_NM' + #13
           + '   FROM GEMGTACT a, CCDEPART b' + #13
           + '  WHERE a.MGT_DEPT_CD = b.DEPT_CD' + #13
           + '    AND a.ACCT_CD LIKE '''+Trim(CDSet1.FieldByName('ACCT_CD').AsString)+'%''' + #13
           + ' UNION' + #13
           + ' SELECT DISTINCT a.COST_UNT DEPT_CD, b.DEPT_NM DEPT_NM' + #13
           + '   FROM GCBGAGRT a, CCDEPART b' + #13
           + '  WHERE a.COST_UNT = b.DEPT_CD' + #13
           + '    AND a.ACCT_CD LIKE '''+Trim(CDSet1.FieldByName('ACCT_CD').AsString)+'%''' + #13
           + '    AND a.BUD_DTE <= CONVERT(VARCHAR(8), GETDATE(), 112)' + #13
           + '    AND a.FIS_YR = CONVERT(VARCHAR(4), GETDATE(), 112)' + #13
           + '  ORDER BY b.DEPT_NM' + #13;

         SQLWriter(CDSetCU);

         Open;
         if RecordCount = 0 then begin
           Close;
           Sql.Clear;
           SQL.Text := 'select DEPT_CD, DEPT_NM FROM CCDEPART '
             + ' ORDER BY DEPT_NM                     ';
           Open;
         end;
       end; // with
     end;
   }
end;

procedure TGC1290S.bbtn_BudDataLoadClick(Sender: TObject);
begin
   if not CDSet1.Active then
   begin
      MessageDlgTimer('조회작업을 먼저 실행하십시오.');
   end;

   GC1291S := TGC1291S.Create(Self);

   GC1291S.dtp_from.DateTime := Self.dtp_from.DateTime;
   GC1291S.dtp_to.DateTime := Self.dtp_to.DateTime;

   GC1291S.ed_DEPT.Text := Self.ed_DEPT.Text;
   GC1291S.ed_Acct.Text := Self.ed_ACCTCD.Text;

   GC1291S.ShowModal;

   CDSet1.First;
   DBGrid1.SetFocus;

end;

procedure TGC1290S.CDSetCURefresh(ACCT_CD: string);
begin
   try

      Screen.Cursor := crHourGlass;

      with CDSetCU do
      begin
         // 재고자산관리 > 공통관리 > 관리부서별 계정과목 관리에서
         // 설정된 관리부서별 계정과목을 기준으로 계정과목이 변경될때..
         // 참조목록으로 사용할 부서 목록을 쿼리한다.

         // 구매정보에서 계정에 해당하는 관리부서를 조회한다. (2005-01-11)
         Close;
         SQL.Clear;
         SQL.Text := 'SELECT DISTINCT a.MGT_DEPT_CD DEPT_CD, b.DEPT_NM DEPT_NM' + #13
            + '   FROM GEMGTACT a, CCDEPART b' + #13
            + '  WHERE a.MGT_DEPT_CD = b.DEPT_CD' + #13
            + '    AND a.ACCT_CD LIKE ''' + Trim(ACCT_CD) + '%''' + #13
            {
               + ' UNION' + #13
               + ' SELECT DISTINCT a.COST_UNT DEPT_CD, b.DEPT_NM DEPT_NM' + #13
               + '   FROM GCBGAGRT a, CCDEPART b' + #13
               + '  WHERE a.COST_UNT = b.DEPT_CD' + #13
               + '    AND a.ACCT_CD LIKE ''' + Trim(ACCT_CD) + '%''' + #13
               + '    AND a.BUD_DTE <= CONVERT(VARCHAR(8), GETDATE(), 112)' + #13
               + '    AND a.FIS_YR = CONVERT(VARCHAR(4), GETDATE(), 112)' + #13
   }
         + '  ORDER BY b.DEPT_NM' + #13;

         SQLWriter(CDSetCU);

         Open;
         if RecordCount = 0 then
         begin
            MessageDlgTimer('구매/재고관리 시스템에서 관리부서별 계정과목 설정데이터가 존재하지 않습니다.');
            Close;
            Sql.Clear;
            SQL.Text := 'select DEPT_CD, DEPT_NM FROM CCDEPART '
               + ' ORDER BY DEPT_NM  ';
            Open;
         end;

      end;                                        // with

   finally
      Screen.Cursor := crDefault;
   end;

end;

procedure TGC1290S.CDSet1AfterScroll(DataSet: TDataSet);
begin
   CDSetCURefresh(DataSet.FieldByName('ACCT_CD').AsString);
end;

procedure TGC1290S.CDSet1ACCT_CDChange(Sender: TField);
begin
   CDSetCURefresh(Sender.AsString);
end;

procedure TGC1290S.DBGrid1EditButtonClick(Sender: TObject);
begin
   with TDBGrid(Sender).Fields[TDBGrid(Sender).SelectedIndex] do
   begin

      if pos('EZTRAN', FieldName) > 0 then
      begin
         if not (TDBGrid(Sender).DataSource.DataSet.State in [dsEdit, dsInsert]) then
            TDBGrid(Sender).DataSource.DataSet.Edit;

         if not SameText(Trim(Text), 'Y') then
         begin
            Text := 'Y';
         end
         else
         begin
            Text := 'N';
         end;

         TDBGrid(Sender).DataSource.DataSet.Post;
      end;

   end;
end;

procedure TGC1290S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_from, dtp_to);
end;

end.
