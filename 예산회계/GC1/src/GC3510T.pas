unit GC3510T;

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
   DBCtrls,
   ComCtrls,
   StdCtrls,
   Mask,
   Buttons,
   ExtCtrls,
   ADODB;

type
   TGC3510S = class(TForm)
      Panel2: TPanel;
      Label5: TLabel;
      BitBtnSel: TBitBtn;
      DBC_MgtNo: TComboBox;
      Pnl_DataArea: TPanel;
      Label1: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Label6: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      Label10: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      Label15: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      Label21: TLabel;
      Panel3: TPanel;
      BitBtnIns: TBitBtn;
      BitBtnDel: TBitBtn;
      BitBtnSav: TBitBtn;
      BitBtnEnd: TBitBtn;
      Label4: TLabel;
      Label16: TLabel;
      Label7: TLabel;
      Label17: TLabel;
      Label24: TLabel;
      Label22: TLabel;
      Label23: TLabel;
      DBLC_LeaCls: TDBLookupComboBox;
      DBC_LeaNm: TComboBox;
      Dbe_LedNo: TDBEdit;
      cbo_BorGbn: TComboBox;
      DBLC_BNKCD: TDBLookupComboBox;
      DBCAccNo: TDBComboBox;
      DBCMgtNo: TDBComboBox;
      DBLC_Hospi: TDBLookupComboBox;
      DTP_SDte: TDateTimePicker;
      DTP_EDte: TDateTimePicker;
      DBE_IjaRate: TDBEdit;
      DBE_RpyTerm: TDBEdit;
      CBO_RpyCd: TComboBox;
      DBE_RetCnt: TDBEdit;
      DBE_Princp: TDBEdit;
      DBEdit1: TDBEdit;
      DBE_ExcRat: TDBEdit;
      DBE_FPrintCp: TDBEdit;
      DBEdit2: TDBEdit;
      DBLC_CurCd: TDBLookupComboBox;
      DBE_ResTerm: TDBEdit;
      CDSetLea: TADOQuery;
      dsLea: TDataSource;
      CDSetACCNO: TADOQuery;
      CDSet1: TADOQuery;
      CDSet1LEASE_MGTNO: TStringField;
      CDSet1REG_USR: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1LEASE_CLS_CD: TStringField;
      CDSet1BNK_CD: TStringField;
      CDSet1ACCNO: TStringField;
      CDSet1MGTNO: TStringField;
      CDSet1LEDGER_NO: TStringField;
      CDSet1LEASE_NM: TStringField;
      CDSet1ASSET_KND_CD: TStringField;
      CDSet1FXASSET_MGTNO: TStringField;
      CDSet1SDTE: TStringField;
      CDSet1EDTE: TStringField;
      CDSet1RES_TERM: TIntegerField;
      CDSet1RPY_TERM: TIntegerField;
      CDSet1RPY_PRD_CD: TStringField;
      CDSet1T_RET_CNT: TIntegerField;
      CDSet1CUR_CD: TStringField;
      CDSet1EXC_RAT: TBCDField;
      CDSet1PRINCP: TBCDField;
      CDSet1F_PRINCP: TBCDField;
      CDSet1IJA_RAT: TBCDField;
      CDSet1BOR_GBN: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1IJA: TBCDField;
      CDSet1F_IJA: TBCDField;
      CDSet1FLAG: TStringField;
      DS1: TDataSource;
      CDSet1FRPY_DTE: TStringField;
      Label26: TLabel;
      DTP_FRpy_Dte: TDateTimePicker;
      Label25: TLabel;
      DTP_FRpy_EDte: TDateTimePicker;
      procedure BitBtnNewClick(Sender: TObject);
      procedure BitBtnSavClick(Sender: TObject);
      procedure BitBtnEndClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure BitBtnDelClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure BitBtnSelClick(Sender: TObject);
      procedure DBC_MgtNoKeyPress(Sender: TObject; var Key: Char);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BackKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure BitBtnInsClick(Sender: TObject);
      procedure DBC_MgtNoChange(Sender: TObject);
      procedure DBE_IjaRateExit(Sender: TObject);
      procedure DBLC_BNKCDClick(Sender: TObject);
      procedure DBCAccNoChange(Sender: TObject);
      procedure DBCAccNoClick(Sender: TObject);
      procedure CBO_RpyCdChange(Sender: TObject);
      procedure cbo_BorGbnChange(Sender: TObject);
      procedure DTP_SDteChange(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure DBE_RpyTermExit(Sender: TObject);
      procedure DBLC_LeaClsClick(Sender: TObject);
      procedure DBLC_CurCdClick(Sender: TObject);
      procedure DTP_FRpy_DteChange(Sender: TObject);
   private
      procedure LoadMgtNo;
      procedure CheckBNK_CD(Sender: TObject);
      procedure CalcDate;
   public
      { Public declarations }
   end;

var
   GC3510S: TGC3510S;

implementation

uses GCCMNDMT,
   mUtils,
   GCCommon;

{$R *.DFM}

procedure TGC3510S.FormCreate(Sender: TObject);
begin
   GCCmnDMS.CDSet08.Close;
   GCCmnDMS.CDSet08.Open;

   GCCmnDMS.CDSet02.Close;
   GCCmnDMS.CDSet02.Open;

   // 리스구분코드를 가져온다
   CDSetLea.Close;
   CDSetLea.Open;
end;

procedure TGC3510S.FormShow(Sender: TObject);
begin
   //CDSet1.Active := True;
   DTP_SDte.Date := StrToDate(gSysDate_1);
   DTP_EDte.Date := StrToDate(gSysDate_1);
   DTP_FRpy_Dte.Date := StrToDate(gSysDate_1);
   DTP_FRpy_EDte.Date := StrToDate(gSysDate_1);
   //최초에는 관리번호가 입력되어 있지 않으므로, 날짜를 세팅하지 못하게 한다.

   LoadMgtNo;

   DBC_MgtNo.Text := '';
   DBC_LeaNm.Text := '';
   CBO_RpyCd.Text := '';
   CBO_BorGbn.ItemIndex := 0;

   DetailEnabledChange(Self, Pnl_DataArea, False);
   BitBtnDel.Enabled := False;

   DBC_MgtNo.SetFocus;
end;

// 차입금관리번호와 차입금건명을 로드한다.

procedure TGC3510S.LoadMgtNo;
begin
   // 입력, 수정을 하기 위하여 쿼리를 오픈한다.
   try
      Screen.Cursor := crHourGlass;

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' select a.LEASE_MGTNO			     LEASE_MGTNO,                               '
            + '    	   a.REG_USR			         REG_USR,                                   '
            + ' 		   a.REGDTE			           REGDTE,                                    '
            + ' 		   a.LEASE_CLS_CD			     LEASE_CLS_CD,                              '
            + ' 		   a.BNK_CD			           BNK_CD,                                    '
            + '		     a.ACCNO				         ACCNO,                                     '
            + '		     a.MGTNO				         MGTNO,                                     '
            + ' 		   a.LEDGER_NO			       LEDGER_NO,                                 '
            + ' 		   a.LEASE_NM			         LEASE_NM,                                  '
            + ' 		   a.ASSET_KND_CD			     ASSET_KND_CD,                              '
            + ' 		   a.FXASSET_MGTNO		     FXASSET_MGTNO,	                            '
            + ' 		   a.SDTE				           SDTE,	                                    '
            + ' 		   a.EDTE				           EDTE,	                                    '
            + ' 		   ISNULL(a.RES_TERM,  0)	 RES_TERM,	                                '
            + ' 		   ISNULL(a.RPY_TERM,  0)	 RPY_TERM,	                                '
            + ' 		   a.RPY_PRD_CD			       RPY_PRD_CD,	                              '
            + ' 		   ISNULL(a.T_RET_CNT, 0)	 T_RET_CNT,                                 '
            + ' 		   a.CUR_CD			           CUR_CD,	                                  '
            + ' 		   ISNULL(a.EXC_RAT,  0)	 EXC_RAT,                                   '
            + ' 		   ISNULL(a.PRINCP,   0)	 PRINCP,                                    '
            + ' 		   ISNULL(a.F_PRINCP, 0)	 F_PRINCP,                                  '
            + ' 		   ISNULL(a.IJA_RAT,  0)	 IJA_RAT,                                   '
            + '		     a.BOR_GBN			         BOR_GBN,                                   '
            + '		     a.HOSPI				         HOSPI,                                     '
            + '	 	     ISNULL(a.IJA, 0)	       IJA,                                       '
            + '        ISNULL(a.F_IJA,0)		   F_IJA,                                     '
            + '        a.FRPY_DTE              FRPY_DTE,                                  '
            + '		    (case ISNULL(b.COUNTS,0)  WHEN 0 THEN '' '' else ''U'' END)  FLAG   '
            + '   from                                                                    '
            + '  	    (                                                                   '
            + '  	      select MAX(ISNULL(LEASE_MGTNO,'''')) LEASE_MGTNO,                 '
            + '		             ISNULL(COUNT(1),0)	         COUNTS                         '
            + '		        from GCLERPLT                                                   '
            + ' 		     where LEASE_MGTNO = ''''                                         '
            + '		         and (PRINCP > 0 or F_PRINCP > 0)                               '
            + '	       ) b, GCLEAMBT a                                                    '
            + '   where a.LEASE_MGTNO LIKE ''%''                                          ';
         Open;

         Filtered := False;
         Filter := 'LEASE_CLS_CD >= ''5''';
         Filtered := True;

         DBC_MgtNo.Items.Clear;
         DBC_LeaNm.Items.Clear;

         while not eof do
         begin
            DBC_MgtNo.Items.Add(FieldByName('LEASE_MGTNO').AsString);
            DBC_LeaNm.Items.Add(FieldByName('LEASE_NM').AsString);
            Next;
         end;

         Close;
      end;

   finally
      CDSet1.EnableControls;
      Screen.Cursor := crDefault;
   end;
end;

// 추가

procedure TGC3510S.BitBtnNewClick(Sender: TObject);
begin
   if not CDSet1.Active then
      CDSet1.Active := True;
   CDSet1.Append;
   // 날짜를 입력가능하게 한다.
   DTP_SDte.Enabled := True;
   DTP_Edte.Enabled := True;
   DTP_FRpy_Dte.Enabled := True;
end;

// 저장

procedure TGC3510S.BitBtnSavClick(Sender: TObject);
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
               wQuery.SQL.Text := ' insert into GCLEAMBT '
                  + '  (  LEASE_MGTNO      '
                  + '  ,  REG_USR          '
                  + '  ,  REGDTE           '
                  + '  ,  LEASE_CLS_CD     '
                  + '  ,  BNK_CD           '
                  + '  ,  ACCNO            '
                  + '  ,  MGTNO            '
                  + '  ,  LEDGER_NO        '
                  + '  ,  LEASE_NM         '
                  + '  ,  ASSET_KND_CD     '
                  + '  ,  FXASSET_MGTNO    '
                  + '  ,  SDTE             '
                  + '  ,  EDTE             '
                  + '  ,  RES_TERM         '
                  + '  ,  RPY_TERM         '
                  + '  ,  RPY_PRD_CD       '
                  + '  ,  T_RET_CNT        '
                  + '  ,  CUR_CD           '
                  + '  ,  EXC_RAT          '
                  + '  ,  PRINCP           '
                  + '  ,  F_PRINCP         '
                  + '  ,  IJA_RAT          '
                  + '  ,  BOR_GBN          '
                  + '  ,  HOSPI            '
                  + '  ,  IJA              '
                  + '  ,  FRPY_DTE         '
                  + '  ,  F_IJA    )       '
                  + ' VALUES               '
                  + '  (  rtrim(''' + FieldByName('LEASE_MGTNO').AsString + ''') '
                  + '   , rtrim(''' + FieldByName('REG_USR').AsString + ''') '
                  + '   ,       ''' + gSysDate + ''' '
                  + '   , rtrim(''' + FieldByName('LEASE_CLS_CD').AsString + ''') '
                  + '   , rtrim(''' + FieldByName('BNK_CD').AsString + ''') '
                  + '   , rtrim(''' + FieldByName('ACCNO').AsString + ''') '
                  + '   , rtrim(''' + FieldByName('MGTNO').AsString + ''') '
                  + '   , rtrim(''' + FieldByName('LEDGER_NO').AsString + ''') '
                  + '   , rtrim(''' + FieldByName('LEASE_NM').AsString + ''') '
                  + '   , rtrim(''' + FieldByName('ASSET_KND_CD').AsString + ''') '
                  + '   , rtrim(''' + FieldByName('FXASSET_MGTNO').AsString + ''') '
                  + '   , rtrim(''' + FieldByName('SDTE').AsString + ''') '
                  + '   , rtrim(''' + FieldByName('EDTE').AsString + ''') '
                  + '   , ' + FloatToStr(StrToFloatDef(FieldByName('RES_TERM').AsString, 0))
                  + '   , ' + FloatToStr(StrToFloatDef(FieldByName('RPY_TERM').AsString, 0))
                  + '   , rtrim(''' + FieldByName('RPY_PRD_CD').AsString + ''') '
                  + '   , ' + FloatToStr(StrToFloatDef(FieldByName('T_RET_CNT').AsString, 0))
                  + '   , rtrim(''' + FieldByName('CUR_CD').AsString + ''') '
                  + '   , ' + FloatToStr(StrToFloatDef(FieldByName('EXC_RAT').AsString, 0))
                  + '   , ' + FloatToStr(StrToFloatDef(FieldByName('PRINCP').AsString, 0))
                  + '   , ' + FloatToStr(StrToFloatDef(FieldByName('F_PRINCP').AsString, 0))
                  + '   , ' + FloatToStr(StrToFloatDef(FieldByName('IJA_RAT').AsString, 0))
                  + '   , rtrim(''' + FieldByName('BOR_GBN').AsString + ''') '
                  + '   , rtrim(''' + FieldByName('HOSPI').AsString + ''') '
                  + '   , ' + FloatToStr(StrToFloatDef(FieldByName('IJA').AsString, 0))
                  + '   , rtrim(''' + FieldByName('FRPY_DTE').AsString + ''') '
                  + '   , ' + FloatToStr(StrToFloatDef(FieldByName('F_IJA').AsString, 0)) + ' ) ';
               wQuery.ExecSQL;
            end
            else
               if FieldByName('FLAG').AsString = 'U' then
            begin
               wQuery.SQL.Text := ' update GCLEAMBT  '
                  + '    set REG_USR	      = rtrim(''' + FieldByName('REG_USR').AsString + ''') '
                  + '      , REGDTE		    =       ''' + gSysDate + ''' '
                  + '      , LEASE_CLS_CD  = rtrim(''' + FieldByName('LEASE_CLS_CD').AsString + ''') '
                  + '      , BNK_CD	      = rtrim(''' + FieldByName('BNK_CD').AsString + ''') '
                  + '      , ACCNO	        = rtrim(''' + FieldByName('ACCNO').AsString + ''') '
                  + '      , MGTNO	        = rtrim(''' + FieldByName('MGTNO').AsString + ''') '
                  + '      , LEDGER_NO	    = rtrim(''' + FieldByName('LEDGER_NO').AsString + ''') '
                  + '      , LEASE_NM	    = rtrim(''' + FieldByName('LEASE_NM').AsString + ''') '
                  + '      , ASSET_KND_CD  = rtrim(''' + FieldByName('ASSET_KND_CD').AsString + ''') '
                  + '      , FXASSET_MGTNO	= rtrim(''' + FieldByName('FXASSET_MGTNO').AsString + ''') '
                  + '      , SDTE	        = rtrim(''' + FieldByName('SDTE').AsString + ''') '
                  + '      , EDTE	        = rtrim(''' + FieldByName('EDTE').AsString + ''') '
                  + '      , RES_TERM	    = ' + FloatToStr(StrToFloatDef(FieldByName('RES_TERM').AsString, 0))
                  + '      , RPY_TERM	    = ' + FloatToStr(StrToFloatDef(FieldByName('RPY_TERM').AsString, 0))
                  + '      , RPY_PRD_CD	  = rtrim(''' + FieldByName('RPY_PRD_CD').AsString + ''') '
                  + '      , T_RET_CNT	    = ' + FloatToStr(StrToFloatDef(FieldByName('T_RET_CNT').AsString, 0))
                  + '      , CUR_CD	      = rtrim(''' + FieldByName('CUR_CD').AsString + ''') '
                  + '      , EXC_RAT	      = ' + FloatToStr(StrToFloatDef(FieldByName('EXC_RAT').AsString, 0))
                  + '      , PRINCP	      = ' + FloatToStr(StrToFloatDef(FieldByName('PRINCP').AsString, 0))
                  + '      , F_PRINCP	    = ' + FloatToStr(StrToFloatDef(FieldByName('F_PRINCP').AsString, 0))
                  + '      , IJA_RAT	      = ' + FloatToStr(StrToFloatDef(FieldByName('IJA_RAT').AsString, 0))
                  + '      , BOR_GBN	      = rtrim(''' + FieldByName('BOR_GBN').AsString + ''') '
                  + '      , HOSPI	        = rtrim(''' + FieldByName('HOSPI').AsString + ''') '
                  + '      , FRPY_DTE      = rtrim(''' + FieldByName('FRPY_DTE').AsString + ''') '
                  + '      , IJA	          = ' + FloatToStr(StrToFloatDef(FieldByName('IJA').AsString, 0))
                  + '      , F_IJA	        = ' + FloatToStr(StrToFloatDef(FieldByName('F_IJA').AsString, 0))
                  + '  where LEASE_MGTNO	  = rtrim(''' + FieldByName('LEASE_MGTNO').AsString + ''') ';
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

   // FormClose시 화면을 닫는다.
   if Sender = nil then
      Exit;

   LoadMgtNo;

   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' select a.LEASE_MGTNO			     LEASE_MGTNO,                               '
         + '    	   a.REG_USR			         REG_USR,                                   '
         + ' 		   a.REGDTE			           REGDTE,                                    '
         + ' 		   a.LEASE_CLS_CD			     LEASE_CLS_CD,                              '
         + ' 		   a.BNK_CD			           BNK_CD,                                    '
         + '		     a.ACCNO				         ACCNO,                                     '
         + '		     a.MGTNO				         MGTNO,                                     '
         + ' 		   a.LEDGER_NO			       LEDGER_NO,                                 '
         + ' 		   a.LEASE_NM			         LEASE_NM,                                  '
         + ' 		   a.ASSET_KND_CD			     ASSET_KND_CD,                              '
         + ' 		   a.FXASSET_MGTNO		     FXASSET_MGTNO,	                            '
         + ' 		   a.SDTE				           SDTE,	                                    '
         + ' 		   a.EDTE				           EDTE,	                                    '
         + ' 		   ISNULL(a.RES_TERM,  0)	 RES_TERM,	                                '
         + ' 		   ISNULL(a.RPY_TERM,  0)	 RPY_TERM,	                                '
         + ' 		   a.RPY_PRD_CD			       RPY_PRD_CD,	                              '
         + ' 		   ISNULL(a.T_RET_CNT, 0)	 T_RET_CNT,                                 '
         + ' 		   a.CUR_CD			           CUR_CD,	                                  '
         + ' 		   ISNULL(a.EXC_RAT,  0)	 EXC_RAT,                                   '
         + ' 		   ISNULL(a.PRINCP,   0)	 PRINCP,                                    '
         + ' 		   ISNULL(a.F_PRINCP, 0)	 F_PRINCP,                                  '
         + ' 		   ISNULL(a.IJA_RAT,  0)	 IJA_RAT,                                   '
         + '		     a.BOR_GBN			         BOR_GBN,                                   '
         + '		     a.HOSPI				         HOSPI,                                     '
         + '	 	     ISNULL(a.IJA, 0)	       IJA,                                       '
         + '        ISNULL(a.F_IJA,0)		   F_IJA,                                     '
         + '        a.FRPY_DTE              FRPY_DTE,                                  '
         + '		    (case ISNULL(b.COUNTS,0)  WHEN 0 THEN ''N'' else ''Y'' END)  FLAG   '
         + '   from                                                                    '
         + '  	    (                                                                   '
         + '  	      select MAX(ISNULL(LEASE_MGTNO,'''')) LEASE_MGTNO,                 '
         + '		             ISNULL(COUNT(1),0)	         COUNTS                         '
         + '		        from GCLERPLT                                                   '
         + ' 		     where LEASE_MGTNO = ''' + DBC_MgtNo.Text + '''                       '
         + '		         and (PRINCP > 0 or F_PRINCP > 0)                               '
         + '	       ) b, GCLEAMBT a                                                    '
         + '   where a.LEASE_MGTNO LIKE rtrim(''' + DBC_MgtNo.Text + ''') + ''%''          ';
      Open;
   end;
   MessageDlg('저장이 완료되었습니다.', mtInformation, [mbOK], 0);
end;

// 종료

procedure TGC3510S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// 삭제

procedure TGC3510S.BitBtnDelClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   // 상환내역이 존재하면 삭제가 불가능하다.
   if CDSet1.FieldByName('FLAG').AsString = 'Y' then
   begin
      MessageDlg('관리번호 [ ' + DBC_MgtNo.Text + ' ] 에 해당하는 ' + Chr(13) +
         '차입금상환내역이 존재하므로 삭제가 불가능합니다.', mtInformation, [mbOK], 0);
      Exit;
   end;

   if MessageDlg('[ ' + DBC_MgtNo.Text + ' ] 의 자료를 삭제하시겠습니까 ?', mtInformation, [mbOK, mbCancel], 0) = mrCancel then
      Exit;

   // 기존자료 삭제시
   if CDSet1.FieldByName('FLAG').AsString <> 'I' then
   begin
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      try
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCLEAMBT  '
            + '  where LEASE_MGTNO = ''' + CDSet1.FieldByName('LEASE_MGTNO').AsString + '''';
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

   LoadMgtNo;

   // Combo's Text
   DBC_LeaNm.Text := '';
   CBO_RpyCd.ItemIndex := 0;
   MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
end;

// Query Close

procedure TGC3510S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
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

// 조회

procedure TGC3510S.BitBtnSelClick(Sender: TObject);
begin
   if DBC_MgtNo.Text = '' then
   begin
      if CDSet1.Active then
         CDSet1.Active := False;
      DBC_LeaNm.Text := '';
      CBO_RpyCd.ItemIndex := -1;
      DetailEnabledChange(Self, Pnl_DataArea, False);
      MessageDlg('차입금관리번호를 입력하십시오.', mtInformation, [mbOK], 0);
      DBC_MgtNo.SetFocus;
      Exit;
   end;

   //조회를 실시한다.
   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' select a.LEASE_MGTNO			     LEASE_MGTNO,                               '
         + '    	   a.REG_USR			         REG_USR,                                   '
         + ' 		   a.REGDTE			           REGDTE,                                    '
         + ' 		   a.LEASE_CLS_CD			     LEASE_CLS_CD,                              '
         + ' 		   a.BNK_CD			           BNK_CD,                                    '
         + '		     a.ACCNO				         ACCNO,                                     '
         + '		     a.MGTNO				         MGTNO,                                     '
         + ' 		   a.LEDGER_NO			       LEDGER_NO,                                 '
         + ' 		   a.LEASE_NM			         LEASE_NM,                                  '
         + ' 		   a.ASSET_KND_CD			     ASSET_KND_CD,                              '
         + ' 		   a.FXASSET_MGTNO		     FXASSET_MGTNO,	                            '
         + ' 		   a.SDTE				           SDTE,	                                    '
         + ' 		   a.EDTE				           EDTE,	                                    '
         + ' 		   ISNULL(a.RES_TERM,  0)	 RES_TERM,	                                '
         + ' 		   ISNULL(a.RPY_TERM,  0)	 RPY_TERM,	                                '
         + ' 		   a.RPY_PRD_CD			       RPY_PRD_CD,	                              '
         + ' 		   ISNULL(a.T_RET_CNT, 0)	 T_RET_CNT,                                 '
         + ' 		   a.CUR_CD			           CUR_CD,	                                  '
         + ' 		   ISNULL(a.EXC_RAT,  0)	 EXC_RAT,                                   '
         + ' 		   ISNULL(a.PRINCP,   0)	 PRINCP,                                    '
         + ' 		   ISNULL(a.F_PRINCP, 0)	 F_PRINCP,                                  '
         + ' 		   ISNULL(a.IJA_RAT,  0)	 IJA_RAT,                                   '
         + '		     a.BOR_GBN			         BOR_GBN,                                   '
         + '		     a.HOSPI				         HOSPI,                                     '
         + '	 	     ISNULL(a.IJA, 0)	       IJA,                                       '
         + '        ISNULL(a.F_IJA,0)		   F_IJA,                                     '
         + '        a.FRPY_DTE              FRPY_DTE,                                  '
         + '		    (case ISNULL(b.COUNTS,0)  WHEN 0 THEN '' '' else ''U'' END)  FLAG   '
         + '   from                                                                    '
         + '  	    (                                                                   '
         + '  	      select MAX(ISNULL(LEASE_MGTNO,'''')) LEASE_MGTNO,                 '
         + '		             ISNULL(COUNT(1),0)	         COUNTS                         '
         + '		        from GCLERPLT                                                   '
         + ' 		     where LEASE_MGTNO = ''' + DBC_MgtNo.Text + '''                       '
         + '		         and (PRINCP > 0 or F_PRINCP > 0)                               '
         + '	       ) b, GCLEAMBT a                                                    '
         + '   where a.LEASE_MGTNO LIKE rtrim(''' + DBC_MgtNo.Text + ''') + ''%''          ';
      Open;
      Filtered := False;

      //항목이 존재하지 않을 경우, 입력여부를 판단한다.
      if CDSet1.RecordCount < 1 then
      begin
         case MessageDlg('신규로 등록하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
            mrYes:
               begin
                  DTP_SDte.Date := StrToDate(gSysDate_1);
                  DTP_EDte.Date := StrToDate(gSysDate_1);
                  DTP_FRpy_Dte.Date := StrToDate(gSysDate_1);
                  DTP_SDte.Enabled := True;
                  DTP_EDte.Enabled := True;
                  DTP_FRpy_Dte.Enabled := True;
                  CBO_RPYCD.ItemIndex := 0;
                  CBO_BorGbn.ItemIndex := 0;
               end;
            mrNO:
               Exit;
         end;
         DetailEnabledChange(Self, Pnl_DataArea, True);
         BitBtnDel.Enabled := True;
         DBLC_LeaCls.SetFocus;
      end
      else
      begin
         //조회결과를 반영하여, 날짜값을 DB의 값으로 세팅한다.
         DTP_SDte.Date := StrToDate2(CDSet1.FieldByName('SDTE').Value);
         DTP_Edte.Date := StrToDate2(CDSet1.FieldByName('EDTE').Value);
         DTP_FRpy_Dte.Date := StrToDate2(CDSet1.FieldByName('FRPY_DTE').Value);

         // ComboBox's Content
         DBC_LeaNm.Text := CDSet1.FieldByName('LEASE_NM').AsString;
         if CDSet1.FieldByName('RPY_PRD_CD').AsString = '' then
            CBO_RPYCD.ItemIndex := -1
         else
            CBO_RPYCD.ItemIndex := StrToInt(CDSet1.FieldByName('RPY_PRD_CD').AsString) - 1;

         if CDSet1.FieldByName('BOR_GBN').AsString = '없슴' then
            CBO_BorGbn.ItemIndex := 0
         else
            CBO_BorGbn.ItemIndex := CBO_BorGbn.Items.IndexOf(CDSet1.FIeldByName('BOR_GBN').AsString);

         if CDSet1.FieldByName('LEASE_CLS_CD').AsString < '5' then
         begin
            MessageDlg('이미 존재하는 리스관리번호입니다.', mtInformation, [mbOK], 0);
            DetailEnabledChange(Self, Pnl_DataArea, False);
            BitBtnDel.Enabled := False;
            Exit;
         end;

         // 상환내역의 존재여부에 따라서 활성/비활성화 시킨다.
         if CDSet1.FieldByName('FLAG').AsString = 'U' then
         begin
            DetailEnabledChange(Self, Pnl_DataArea, False);
            BitBtnDel.Enabled := False;
         end
         else
         begin
            DetailEnabledChange(Self, Pnl_DataArea, True);
            BitBtnDel.Enabled := True;
         end;

         // 최종상환일 보여주기
         DBE_RpyTermExit(Sender);
      end;
   end;
end;

// 관리번호 변경시

procedure TGC3510S.DBC_MgtNoKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      BitBtnSelClick(Sender);
end;

// 관리번호 변경시

procedure TGC3510S.DBC_MgtNoChange(Sender: TObject);
begin
   DBC_LeaNm.Text := '';
   CBO_RpyCd.ItemIndex := -1;
   CBO_BorGbn.ItemIndex := 0;
   DetailEnabledChange(Self, Pnl_DataArea, False);
   if Length(DBC_MgtNo.Text) >= 8 then
      BitBtnSelClick(Sender);
end;

// 저장하기 전 체크

procedure TGC3510S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if DBC_MgtNo.Text = '' then
   begin
      MessageDlg('관리번호를 입력하십시오.', mtInformation, [mbOK], 0);
      DBC_MgtNo.SetFocus;
      Abort;
   end;

   {
     if CBO_BorGbn.Text = '없음' then begin
       MessageDlg('차관종류코드를 입력하십시오.', mtInformation, [mbOK], 0);
       CBO_BorGbn.SetFocus;
       Abort;
     end;
   }
     // 소숫점 둘째자릭까지 가능.
   if (CDSet1.FieldByName('IJA_RAT').AsFloat) > 100 then
   begin
      MessageDlg('이자율은 100보다 클 수 없습니다.', mtInformation, [mbOK], 0);
      DBE_IjaRate.SetFocus;
      Abort;
   end;

   CDSet1.FieldByName('LEASE_MGTNO').Value := DBC_MgtNo.Text;
   CDSet1.FieldByName('LEASE_NM').Value := DBC_LeaNm.Text;
   CDSet1.FieldByName('SDTE').Value := DateToStr2(DTP_SDte.Date);
   CDSet1.FieldByName('EDTE').Value := DateToStr2(DTP_Edte.Date);
   CDSet1.FieldByName('FRPY_DTE').Value := DateToStr2(DTP_FRpy_Dte.Date);
   CDSet1.FieldByName('REG_USR').Value := s_USERID;
   CDSet1.FieldByName('HOSPI').Value := DBLC_Hospi.KeyValue;
   CDSet1.FieldByName('BOR_GBN').AsString := CBO_BorGbn.Text;
   if CBO_RpyCd.ItemIndex <> -1 then
      CDSet1.FieldByName('RPY_PRD_CD').AsString := IntToStr(CBO_RpyCd.ItemIndex + 1);
end;

procedure TGC3510S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      try
         // 차입금구분코드
         if TComboBox(Sender) = CBO_BorGbn then
         begin
            if not CDSet1.Active then
               Exit;
            CDSet1.Edit;
            CDSet1.FieldByName('BOR_GBN').AsString := cbo_BorGbn.Items[cbo_BorGbn.ItemIndex];
         end
            // 시작일자
         else
            if TDateTimePicker(Sender) = DTP_SDte then
         begin
            if not CDSet1.Active then
               Exit;
            CDSet1.Edit;
            CDSet1.FieldByName('SDTE').AsString := DateToStr2(DTP_SDte.Date);
            // 계약만료일을 구한다.
            DTP_EDte.Date := GetQuarterDate(DTP_SDte.Date, CBO_RpyCd.ItemIndex + 1);
         end
            // 종료일자
         else
            if TDateTimePicker(Sender) = DTP_EDte then
         begin
            if not CDSet1.Active then
               Exit;
            CDSet1.Edit;
            CDSet1.FieldByName('EDTE').AsString := DateToStr2(DTP_EDte.Date);
         end
            // 최초상환일자추가 (2004-07-08)
         else
            if TDateTimePicker(Sender) = DTP_FRpy_Dte then
         begin
            if not CDSet1.Active then
               Exit;
            CDSet1.Edit;
            CDSet1.FieldByName('FRPY_DTE').Value := DateToStr2(DTP_FRpy_Dte.Date);
         end
            // 사업장
         else
            if TDBLookUpComboBox(Sender) = DBLC_Hospi then
         begin
            if not CDSet1.Active then
               Exit;
            CDSet1.Edit;
            CDSet1.FieldByName('HOSPI').AsString := DBLC_Hospi.KeyValue;
         end
            // 상환주기코드
         else
            if TComboBox(Sender) = CBO_RpyCd then
         begin
            if not CDSet1.Active then
               Exit;
            CDSet1.Edit;
            DTP_EDte.Date := GetQuarterDate(DTP_SDte.Date, CBO_RpyCd.ItemIndex + 1);
            CDSet1.FieldByName('RPY_PRD_CD').AsString := IntToStr(CBO_RpyCd.ItemIndex + 1);
         end
         else
            if TDBEdit(Sender) = DBE_RetCnt then
         begin
            CDSet1.Edit;
            CDSet1.FieldByname('T_RET_CNT').AsInteger := STrToIntDef(DBE_RetCnt.TExt, 0);
            CalcDate;
         end;

      finally
         PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
      end;
   end;
end;

procedure TGC3510S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   if CDSet1.Active then
      CDSet1.Active := False;
   Action := caFree;
   GC3510S := nil;
end;

procedure TGC3510S.BackKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
      TDBLookUpComboBox(Sender).KeyValue := '';
end;

// 추가

procedure TGC3510S.BitBtnInsClick(Sender: TObject);
begin
   if (not CDSet1.Active) then
   begin
      with CDSet1 do
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' select a.LEASE_MGTNO			     LEASE_MGTNO,                               '
            + '    	   a.REG_USR			         REG_USR,                                   '
            + ' 		   a.REGDTE			           REGDTE,                                    '
            + ' 		   a.LEASE_CLS_CD			     LEASE_CLS_CD,                              '
            + ' 		   a.BNK_CD			           BNK_CD,                                    '
            + '		     a.ACCNO				         ACCNO,                                     '
            + '		     a.MGTNO				         MGTNO,                                     '
            + ' 		   a.LEDGER_NO			       LEDGER_NO,                                 '
            + ' 		   a.LEASE_NM			         LEASE_NM,                                  '
            + ' 		   a.ASSET_KND_CD			     ASSET_KND_CD,                              '
            + ' 		   a.FXASSET_MGTNO		     FXASSET_MGTNO,	                            '
            + ' 		   a.SDTE				           SDTE,	                                    '
            + ' 		   a.EDTE				           EDTE,	                                    '
            + ' 		   ISNULL(a.RES_TERM,  0)	 RES_TERM,	                                '
            + ' 		   ISNULL(a.RPY_TERM,  0)	 RPY_TERM,	                                '
            + ' 		   a.RPY_PRD_CD			       RPY_PRD_CD,	                              '
            + ' 		   ISNULL(a.T_RET_CNT, 0)	 T_RET_CNT,                                 '
            + ' 		   a.CUR_CD			           CUR_CD,	                                  '
            + ' 		   ISNULL(a.EXC_RAT,  0)	 EXC_RAT,                                   '
            + ' 		   ISNULL(a.PRINCP,   0)	 PRINCP,                                    '
            + ' 		   ISNULL(a.F_PRINCP, 0)	 F_PRINCP,                                  '
            + ' 		   ISNULL(a.IJA_RAT,  0)	 IJA_RAT,                                   '
            + '		     a.BOR_GBN			         BOR_GBN,                                   '
            + '		     a.HOSPI				         HOSPI,                                     '
            + '	 	     ISNULL(a.IJA, 0)	       IJA,                                       '
            + '        ISNULL(a.F_IJA,0)		   F_IJA,                                     '
            + '        a.FRPY_DTE          		 FRPY_DTE,                                  '
            + '		    (case ISNULL(b.COUNTS,0)  WHEN 0 THEN ''N'' else ''Y'' END)  FLAG   '
            + '   from                                                                    '
            + '  	    (                                                                   '
            + '  	      select MAX(ISNULL(LEASE_MGTNO,'''')) LEASE_MGTNO,                 '
            + '		             ISNULL(COUNT(1),0)	         COUNTS                         '
            + '		        from GCLERPLT                                                   '
            + ' 		     where LEASE_MGTNO = ''' + DBC_MgtNo.Text + '''                       '
            + '		         and (PRINCP > 0 or F_PRINCP > 0)                               '
            + '	       ) b, GCLEAMBT a                                                    '
            + '   where a.LEASE_MGTNO LIKE rtrim(''' + DBC_MgtNo.Text + ''') + ''%''          ';
         Open;
      end;
   end;

   CDSet1.Append;
   DBC_MgtNo.Text := '';
   DBC_LeaNm.Text := '';
   CBO_RpyCd.ItemIndex := 0;

   DetailEnabledChange(Self, Pnl_DataArea, True);
   BitBtnDel.Enabled := True;
   DBC_MgtNo.SetFocus;
end;

// 이자율 Check

procedure TGC3510S.DBE_IjaRateExit(Sender: TObject);
begin
   if DBE_IjaRate.Text <> '' then
   begin
      // 소숫점 둘째자리까지 가능.
      if StrToFloat(DBE_IjaRate.Text) > 100 then
      begin
         MessageDlg('이자율은 100보다 클 수 없습니다.', mtInformation, [mbOK], 0);
         DBE_IjaRate.SetFocus;
         DBE_IjaRate.SelectAll;
         Exit;
      end;
      DBE_IjaRate.Text := Format('%.2f', [StrToFloat(DBE_IjaRate.Text)]);
   end;
end;

// 금융기관 선택시

procedure TGC3510S.DBLC_BNKCDClick(Sender: TObject);
begin
   DBCAccNo.Text := '';
   DBCMgtNo.Text := '';
   DBCAccNo.Items.Clear;
   DBCMgtNo.Items.Clear;
   CDSet1.FieldByName('BNK_CD').AsString := DBLC_BNKCD.KeyValue;
   CheckBNK_CD(DBLC_BNKCD);
   DBCMgtNo.SetFocus;
end;

// 계좌 선택시

procedure TGC3510S.DBCAccNoChange(Sender: TObject);
begin
   if Length(DBCAccNo.Text) >= 13 then
      DBCAccNoClick(Sender);
end;

// 은행별 계좌번호를 가져오는 로직

procedure TGC3510S.CheckBNK_CD(Sender: TObject);
begin
   with CDSetACCNO do
   begin
      Close;
      Parameters.ParamByName('iFUNDS_KND_CD').Value := '1';
      Parameters.ParamByName('iBNK_CD').Value := DBLC_BNKCD.KeyValue;
      Parameters.ParamByName('iACCT_CD').Value := '';
      // 계좌를 선택시에는 계좌번호를 조건 준다.
      if TDBCombobox(Sender) = DBCAccNo then
         Parameters.ParamByName('iACCNO').Value := CDSet1.FieldByName('ACCNO').Value
      else
         Parameters.ParamByName('iACCNO').Value := '';
      Open;
      First;
   end;

   if TDBLookupCombobox(Sender) = DBLC_BNKCD then
   begin
      //계좌번호를 콤보박스의 리스트에 삽입한다.
      DBCAccNo.Items.Clear;
      while not CDSetACCNO.EOF do
      begin
         DBCAccNo.Items.Add(CDSetACCNO.FieldByName('ACCNO').AsString);
         CDSetACCNO.Next;
      end;
      if CDSetACCNO.RecordCount = 1 then
         CDSet1.FieldByName('ACCNO').Value := DBCAccNo.Items[0];
   end
   else
      if TDBCombobox(Sender) = DBCAccNo then
   begin
      //MgtNo를 콤보박스의 리스트에 삽입한다.
      DBCMgtNo.Items.Clear;
      if CDSetACCNO.RecordCount = 1 then
      begin
         DBCMgtNo.Items.Add(CDSetACCNO.FieldByName('SEQNO').AsString);
         DBCMgtNo.ItemIndex := 0;
         CDSet1.FieldByName('MGTNO').AsString := DBCMgtNo.Items[0];
      end
      else
      begin
         while not CDSetACCNO.EOF do
         begin
            DBCMgtNo.Items.Add(CDSetACCNO.FieldByName('SEQNO').AsString);
            CDSetACCNO.Next;
         end;
         CDSet1.FieldByName('MGTNO').AsString := DBCMgtNo.Items[0];
      end;
   end;
end;

procedure TGC3510S.DBCAccNoClick(Sender: TObject);
begin
   DBCMgtNo.Text := '';
   DBCMgtNo.Items.Clear;
   CDSet1.FieldByName('ACCNO').AsString := DBCAccNo.Text;
   CheckBNK_CD(DBCAccNo);
   DBCMgtNo.SetFocus;
end;

// 상환주기코드

procedure TGC3510S.CBO_RpyCdChange(Sender: TObject);
begin
   if not CDSet1.Active then
      Exit;
   CalcDate;
   CDSet1.FieldByName('RPY_PRD_CD').AsString := IntToStr(CBO_RpyCd.ItemIndex + 1);
   CDSet1.Edit;
   DBE_RetCnt.SetFocus;
end;

// 차입금구분코드

procedure TGC3510S.cbo_BorGbnChange(Sender: TObject);
begin
   if not CDSet1.Active then
      Exit;
   CDSet1.Edit;
   CDSet1.FieldByName('BOR_GBN').AsString := IntToStr(CBO_BorGbn.ItemIndex + 1);
end;

procedure TGC3510S.DTP_SDteChange(Sender: TObject);
begin
   CDSet1.Edit;
end;

procedure TGC3510S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('FLAG').AsString := 'I';
end;

procedure TGC3510S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC3510S.DBE_RpyTermExit(Sender: TObject);
begin
   // 최종상환일자를 자동계산하여 보여준다.
   DTP_FRpy_EDte.Date := GetLastRpyDate(CDSet1.FieldByName('RPY_TERM').AsInteger,
      DateToStr2(DTP_FRpy_Dte.Date));
end;

procedure TGC3510S.DBLC_LeaClsClick(Sender: TObject);
begin
   // 국내차입금이면 무조건 원화로 세팅한다.
   if CDSet1.FieldByName('LEASE_CLS_CD').AsString = '6' then
      CDSet1.FieldByName('CUR_CD').AsString := '0';
end;

procedure TGC3510S.DBLC_CurCdClick(Sender: TObject);
begin
   // 국내차입금이면 무조건 원화로 세팅한다.
   if CDSet1.FieldByName('LEASE_CLS_CD').AsString = '6' then
      CDSet1.FieldByName('CUR_CD').AsString := '0';
end;

procedure TGC3510S.DTP_FRpy_DteChange(Sender: TObject);
begin
   CalcDate;
end;

procedure TGC3510S.CalcDate;
var
   wCnt: Integer;
begin
   if CDSet1.FieldByName('T_RET_CNT').AsInteger = 0 then
      Exit;

   case CBO_RpyCd.ItemIndex of
      0: wCnt := CDSet1.FieldByName('T_RET_CNT').AsInteger * 12;
      1: wCnt := CDSet1.FieldByName('T_RET_CNT').AsInteger * 6;
      2: wCnt := CDSet1.FieldByName('T_RET_CNT').AsInteger * 3;
      3: wCnt := CDSet1.FieldByName('T_RET_CNT').AsInteger * 1;
   end;
   CDSet1.Edit;
   CDSet1.FieldByName('RPY_TERM').AsInteger := wCnt;
   // 최종상환일자를 자동계산하여 보여준다.
   DTP_FRpy_EDte.Date := GetLastRpyDate(wCnt, DateToStr2(DTP_FRpy_Dte.Date));
end;

end.
