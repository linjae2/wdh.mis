unit GC1250T;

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
   variants,
   ADODB;

type
   TGC1250S = class(TForm)
      Panel1: TPanel;
      Panel3: TPanel;
      DS1: TDataSource;
      Panel2: TPanel;
      DBGrid1: TDBGrid;
      Label6: TLabel;
      Label7: TLabel;
      StaticText1: TStaticText;
      StaticText2: TStaticText;
      BitBtnSav: TBitBtn;
      BitBtnEnd: TBitBtn;
      BitBtnNew: TBitBtn;
      BitBtnDel: TBitBtn;
      bbt_RPC: TBitBtn;
      Label1: TLabel;
      Label3: TLabel;
      Label2: TLabel;
      Label4: TLabel;
      DTP1: TDateTimePicker;
      DTP2: TDateTimePicker;
      edt_DEPT: TEdit;
      DBLCBoxCU: TDBLookupComboBox;
      edt_ACCTCD: TEdit;
      DBLCBox_ACCT: TDBLookupComboBox;
      BitBtnSel: TBitBtn;
      Label5: TLabel;
      med_Vendor: TMaskEdit;
      edt_Vendor: TEdit;
      CDSetAC: TADOQuery;
      CDSet1: TADOQuery;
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
      CDSet1LuACCT_CD: TStringField;
      CDSet1LuVENDOR_CD: TStringField;
      CDSet1LuHOSPI: TStringField;
      Label8: TLabel;
      stxt_count: TStaticText;
      Label9: TLabel;
      dtp_RplcDate: TDateTimePicker;
      CDSet1GCBGAGRT_NO: TStringField;
      bbtnDateSelector: TBitBtn;
      cbx_All: TCheckBox;
    Label10: TLabel;
    edt_ACCTCD_1: TEdit;
    DBLCBox_ACCT_1: TDBLookupComboBox;
    Label11: TLabel;
      procedure BitBtnEndClick(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure BitBtnSavClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure DBLCBoxCUClick(Sender: TObject);
      procedure DBLCBox_ACCTClick(Sender: TObject);
      procedure BitBtnNewClick(Sender: TObject);
      procedure BitBtnDelClick(Sender: TObject);
      procedure bbt_RPCClick(Sender: TObject);
      procedure DBLCBoxCUKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBGrid1ColEnter(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure edt_DEPTChange(Sender: TObject);
      procedure edt_ACCTCDChange(Sender: TObject);
      procedure DBGrid1ColExit(Sender: TObject);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure FormCreate(Sender: TObject);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure DTP1Change(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
    procedure edt_ACCTCD_1Change(Sender: TObject);
    procedure DBLCBox_ACCT_1Click(Sender: TObject);
   private
      procedure SumMONY;
      procedure SearchVendor(Sender: TObject);
   public
      { Public declarations }
   end;

var
   GC1250S: TGC1250S;

implementation

uses GCCMNDMT,
   mUtils,
   GCCommon,
   GC1210T,
   gca_p_30
, DebugPrint, uLoggerConst, uLogger;

var
   fMONY, fDELAY_MONY: Double;

   {$R *.DFM}

   // 종료

procedure TGC1250S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// 조회
{ //////////// 2007-06-13 (*)
procedure TGC1250S.BitBtnSelClick(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := 'select SUBSTRING(a.PUTIN_NO, 1, 1)  PUTIN_CLS,          ' + #13
            + '       SUBSTRING(a.PUTIN_NO, 2, 5)  DEPT_CD,     ' + #13
            + '       SUBSTRING(a.PUTIN_NO, 7, 4)  YR,          ' + #13
            + '       SUBSTRING(a.PUTIN_NO,11, 5)  SEQ,         ' + #13
            + '       a.PUTIN_NO	                 PUTIN_NO,    ' + #13
            + '	      a.COMP_YN	                   COMP_YN,     ' + #13
            + '	    	a.FIS_DTE	                   FIS_DTE,     ' + #13
            + '		    a.REGDTE	                   REGDTE,      ' + #13
            + ' 		  a.SLP_CD	                   SLP_CD,      ' + #13
            + '		    a.SEQNO		                   SEQNO,	      ' + #13
            + ' 		  a.ROWNO		                   ROWNO,       ' + #13
            + ' 		  a.COST_UNT	                 COST_UNT,    ' + #13
            + ' 		  a.ACCT_CD	                   ACCT_CD,     ' + #13
            + ' 		  a.VENDOR_CD	                 VENDOR_CD,   ' + #13
            + ' 		  a.ID		                     ID,          ' + #13
            + ' 		  ISNULL(a.MONY,0)		         MONY,	      ' + #13
            + '       ISNULL(a.DELAY_DAYS,0)       DELAY_DAYS,  ' + #13
            + ' 		  ISNULL(a.DELAY_MONY,0)	     DELAY_MONY,         ' + #13
            + ' 		  a.TEXT		                   TEXT,               ' + #13
            + '       a.ORDER_DTE	                 ORDER_DTE,          ' + #13
            + ' 		  a.RPLC_YN	                   RPLC_YN,            ' + #13
            + ' 		  a.HOSPI                      HOSPI,              ' + #13
            + ' 		  b.VENDOR_NM	                 VENDOR_NM,          ' + #13
            + ' 		  ISNULL(a.GCBGAGRT_NO,'''')   GCBGAGRT_NO,        ' + #13
            + ' 		  '' ''		                     FLAG                ' + #13
            + '   from GCSLNPYT a,                                     ' + #13
            + ' 	   ( select a.VENDOR_CD,                             ' + #13
            + ' 	            a.VENDOR_NM,                             ' + #13
            + ' 	            a.BIZSNO,                                ' + #13
            + ' 	            Str_replace(b.CODNAME,''은행'','''')+'' ''+a.ACCNO ACCNO,                   ' + #13
            + ' 	            a.PRESI,                                                                    ' + #13
            + ' 	            a.PHONE1                                                                    ' + #13
            + '          from GEVNDIFT a, (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''107'') b  ' + #13
            + '         where ISNULL(a.VALID, ''Y'') <> ''N''                  ' + #13
            + '           and a.BNK_CD *= b.CCD                                ' + #13
            + '       ) b                                                      ' + #13
            + '  where SUBSTRING(a.PUTIN_NO,2,5) LIKE rtrim(:iCOST_UNT) + ''%'' ' + #13
            + '    and a.OG_DTE IS NULL                             ' + #13
            + '    and a.FIS_DTE between :iFIS_DTE1 AND :iFIS_DTE2  ' + #13
//            + '    and a.ACCT_CD LIKE rtrim(:iACCT_CD) + ''%''      ' + #13
            + '    and CONVERT(INTEGER, a.ACCT_CD) BETWEEN CONVERT(INTEGER, :iACCT_CD) AND CONVERT(INTEGER, :iACCT_CDD) ' + #13
            + '    and a.MONY <> 0                                  ' + #13
            + '    and a.RPLC_YN = ''N''                            ' + #13
            + '    and a.COMP_YN = ''M''                            ' + #13
            + '    and a.VENDOR_CD *= b.BIZSNO                      ' + #13
            + '  order by a.FIS_DTE, a.PUTIN_NO, a.ACCT_CD          ' + #13;

         Parameters.ParamByName('iFIS_DTE1').Value := DateToStr2(DTP1.Date);
         Parameters.ParamByName('iFIS_DTE2').Value := DateToStr2(DTP2.Date);

         if cbx_All.Checked then
         begin
            Parameters.ParamByName('iCOST_UNT').Value := '';
            Parameters.ParamByName('iACCT_CD').Value := '';
            Parameters.ParamByName('iACCT_CD1').Value := '';
         end
         else
         begin
            Parameters.ParamByName('iCOST_UNT').Value := edt_DEPT.Text;
            Parameters.ParamByName('iACCT_CD').Value := edt_ACCTCD.Text;
            Parameters.ParamByName('iACCT_CDD').Value := edt_ACCTCD_1.Text;
         end;

         SQLWriter(CDSet1);

         Open;
         First;
         EnableControls;
      end;

      // 총건수
      stxt_count.Caption := InsertComma(IntToStr(CDSet1.RecordCount));
      // 금액 조회
      SumMony;

      // GridColor Change (JJY)
      DBGrid1ColEnter(Sender);

   finally
      HideWait;
   end;
end;
}
////////////////////////////////

procedure TGC1250S.BitBtnSelClick(Sender: TObject);
var
  iType: Integer;
begin
   iType := 0;
   try
      ShowWait(001);
      Application.ProcessMessages;

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := 'select *                                                      ' + #13
                   + 'from (                                                        ' + #13
                   + '      select SUBSTRING(a.PUTIN_NO, 1, 1)  PUTIN_CLS,          ' + #13
                   + '             SUBSTRING(a.PUTIN_NO, 2, 5)  DEPT_CD,            ' + #13
                   + '             SUBSTRING(a.PUTIN_NO, 7, 4)  YR,                 ' + #13
                   + '             SUBSTRING(a.PUTIN_NO,11, 5)  SEQ,                ' + #13
                   + '             a.PUTIN_NO	                PUTIN_NO,           ' + #13
                   + '      	      a.COMP_YN	                COMP_YN,            ' + #13
                   + '      	    	a.FIS_DTE	                FIS_DTE,            ' + #13
                   + '      		    a.REGDTE	                REGDTE,             ' + #13
                   + '       		  a.SLP_CD	                   SLP_CD,             ' + #13
                   + '      		    a.SEQNO		                SEQNO,	            ' + #13
                   + '       		  a.ROWNO		                ROWNO,              ' + #13
                   + '       		  a.COST_UNT	                COST_UNT,           ' + #13
                   + '       		  a.ACCT_CD	                   ACCT_CD,            ' + #13
                   + '       		  a.VENDOR_CD	                VENDOR_CD,          ' + #13
                   + '       		  a.ID		                   ID,                 ' + #13
                   + '       		  ISNULL(a.MONY,0)		       MONY,	            ' + #13
                   + '             ISNULL(a.DELAY_DAYS,0)       DELAY_DAYS,         ' + #13
                   + '       		  ISNULL(a.DELAY_MONY,0)	    DELAY_MONY,         ' + #13
                   + '       		  a.TEXT		                   TEXT,               ' + #13
                   + '             a.ORDER_DTE	                ORDER_DTE,          ' + #13
                   + '       		  a.RPLC_YN	                   RPLC_YN,            ' + #13
                   + '       		  a.HOSPI                      HOSPI,              ' + #13
                   + '       		  b.VENDOR_NM	                VENDOR_NM,          ' + #13
                   + '       		  ISNULL(a.GCBGAGRT_NO,'''')   GCBGAGRT_NO,        ' + #13
                   + '       		  '' ''		                   FLAG                ' + #13
                   + '       from GCSLNPYT a,                                       ' + #13
                   + '      	   ( select a.VENDOR_CD,                              ' + #13
                   + '      	            a.VENDOR_NM,                              ' + #13
                   + '      	            a.BIZSNO,                                 ' + #13
                   + '      	            Str_replace(b.CODNAME,''은행'','''')+'' ''+a.ACCNO ACCNO,       ' + #13
                   + '      	            a.PRESI,                                                        ' + #13
                   + '      	            a.PHONE1                                                        ' + #13
                   + '               from GEVNDIFT a,                                                     ' + #13
                   + '                    (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''107'') b  ' + #13
                   + '              where ISNULL(a.VALID, ''Y'') <> ''N''                                 ' + #13
                   + '                and a.BNK_CD *= b.CCD                                               ' + #13
                   + '           ) b                                                                      ' + #13
                   + '      where SUBSTRING(a.PUTIN_NO,2,5) LIKE rtrim(:iCOST_UNT) + ''%''                ' + #13
                   + '        and a.OG_DTE IS NULL                             ' + #13
                   + '        and a.FIS_DTE between :iFIS_DTE1 AND :iFIS_DTE2  ' + #13;
//                   + '    and a.ACCT_CD LIKE rtrim(:iACCT_CD) + ''%''      ' + #13

          if not(cbx_All.Checked) then
          begin
            if ((Trim(edt_ACCTCD.Text) <> '') or (Trim(edt_ACCTCD_1.Text) <> '')) then
            begin
               SQL.Text := SQL.Text
                        + '        and a.ACCT_CD BETWEEN rtrim(:iACCT_CD)    ' + #13
                        + '                          AND rtrim(:iACCT_CDD)   ' + #13;
               iType := 1;
            end
          end;

          SQL.Text := SQL.Text
                   + '        and a.MONY <> 0                                     ' + #13
                   + '        and a.RPLC_YN = ''N''                               ' + #13
                   + '        and a.COMP_YN = ''M''                               ' + #13
                   + '        and a.VENDOR_CD *= b.BIZSNO                    ) c  ' + #13
                   + 'where c.VENDOR_CD   LIKE rtrim(:VEN_CD) + ''%''             ' + #13
                   + '  and c.VENDOR_NM   LIKE rtrim(:VEN_NM) + ''%''             ' + #13
                   + 'order by c.FIS_DTE, c.PUTIN_NO, c.ACCT_CD                   ' + #13;

         Parameters.ParamByName('iFIS_DTE1').Value := DateToStr2(DTP1.Date);
         Parameters.ParamByName('iFIS_DTE2').Value := DateToStr2(DTP2.Date);

         if (cbx_All.Checked) then
         begin
            Parameters.ParamByName('iCOST_UNT').Value := '';
            Parameters.ParamByName('VEN_CD').Value := '';
            Parameters.ParamByName('VEN_NM').Value := '';
         end
         else begin
            Parameters.ParamByName('iCOST_UNT').Value := Trim(edt_DEPT.Text);
            Parameters.ParamByName('VEN_CD').Value := Trim(med_Vendor.Text);
            Parameters.ParamByName('VEN_NM').Value := Trim(edt_Vendor.Text);
         end;

         if (iType = 1) then
         begin
            if Trim(edt_ACCTCD.Text) <> '' then
               Parameters.ParamByName('iACCT_CD').Value := Trim(edt_ACCTCD.Text)
            else
               Parameters.ParamByName('iACCT_CD').Value := Trim(edt_ACCTCD_1.Text);

            if (Trim(edt_ACCTCD_1.Text) <> '') then
               Parameters.ParamByName('iACCT_CDD').Value := Trim(edt_ACCTCD_1.Text)
            else
               Parameters.ParamByName('iACCT_CDD').Value := Trim(edt_ACCTCD.Text);
         end;

         LogWrite(TraceValue, 'TGC1250S', 'BitBtnSelClick' + CRLF + SQLDebug(CDSet1));
         SQLWriter(CDSet1);

         Open;
         First;
         EnableControls;
      end;

      // 총건수
      stxt_count.Caption := InsertComma(IntToStr(CDSet1.RecordCount));
      // 금액 조회
      SumMony;

      // GridColor Change (JJY)
      DBGrid1ColEnter(Sender);

   finally
      HideWait;
   end;
end;


// 저장

procedure TGC1250S.BitBtnSavClick(Sender: TObject);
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
                  + '    , HOSPI    )        '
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
                  + ' from GCSLNPYT                                            '
                  + 'where PUTIN_NO = rtrim(''' + FieldByName('PUTIN_NO').AsString + ''') ';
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
                  + '  where PUTIN_NO	 = rtrim(''' + FieldByName('PUTIN_NO').AsString + ''') '
                  + '    and ROWNO	     = ' + FieldByName('ROWNO').AsString
                  + '    and COMP_YN	   = ''' + FieldByName('COMP_YN').AsString + ''''
                  + '    and RPLC_YN	   = ''N''';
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

   wRc := commit_work(wQuery);
   wQuery.Destroy;

   // 다시 조회
   CDSet1.Close;
   CDSet1.Open;
   CDSet1.EnableControls;
   MessageDlg('저장이 완료되었습니다.', mtInformation, [mbOK], 0);
end;

procedure TGC1250S.FormCreate(Sender: TObject);
begin
   // 계정코드
   CDSetAC.Close;
   CDSetAC.Open;
   // 부서코드
   GCCmnDMS.CDSetCU.Close;
   GCCmnDMS.CDSetCU.Open;
   // 계정코드
   GCCmnDMS.CDSetAC.Close;
   GCCmnDMS.CDSetAC.Open;
   // 자금종류코드
   GCCmnDMS.CDSet01.Close;
   GCCmnDMS.CDSet01.Open;
end;

procedure TGC1250S.FormShow(Sender: TObject);
begin
   DTP1.Date := StrToDate(gSysDate_1);
   DTP2.Date := StrToDate(gSysDate_1);
   dtp_RplcDate.Date := StrToDate(gSysDate_1);
end;

procedure TGC1250S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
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

procedure TGC1250S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
//// 2007-06-13 (-)
{
   if Key = #13 then
   begin
      if TEdit(Sender) = edt_DEPT then
         DBLCBoxCU.KeyValue := edt_DEPT.Text;
      if TEdit(Sender) = edt_ACCTCD then
         DBLCBox_ACCT.KeyValue := edt_ACCTCD.Text;
      if TEdit(Sender) = edt_ACCTCD_1 then
         DBLCBox_ACCT_1.KeyValue := edt_ACCTCD_1.Text;


      // DGBrid Enter Key Press Event
      if TDBGrid(Sender) = DBGrid1 then
      begin
         if (DBGrid1.SelectedIndex) < (DBGrid1.Columns.Count - 1) then
            DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1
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

      // 사업자번호와 사업자명으로 조회한다.
      if TMaskEdit(Sender) = med_Vendor then
         SearchVendor(med_Vendor);
      if TEdit(Sender) = edt_Vendor then
         SearchVendor(edt_Vendor);

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
}
end;

// 거래처별로 조회

procedure TGC1250S.SearchVEndor(Sender: TObject);
var
   sName: string;
begin
   try
      Screen.Cursor := crHourGlass;
      CDSet1.Filter := '';
      CDSet1.Filtered := False;
      // 사업자코드로 찾기
      if Sender.ClassName = 'TMaskEdit' then
      begin
         if med_Vendor.Text = '' then
            exit;
         CDSet1.Filter := 'VENDOR_CD = ''' + med_Vendor.Text + '''';
         CDSet1.Filtered := True;
         // 총건수
         stxt_count.Caption := InsertComma(IntToStr(CDSet1.RecordCount));
         // 금액 조회
         SumMony;
      end
         // 거래처명으로 찾기
      else
         if Sender.ClassName = 'TEdit' then
      begin
         if edt_Vendor.Text = '' then
            exit;
         sName := edt_Vendor.Text + '%';
         CDSet1.Filter := 'VENDOR_NM LIKE ''' + sName + '''';
         CDSet1.Filtered := True;
         // 총건수
         stxt_count.Caption := InsertComma(IntToStr(CDSet1.RecordCount));
         // 금액 조회
         SumMony;
      end;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC1250S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC1250S := nil;
end;

procedure TGC1250S.SumMONY;
begin
   fMONY := 0;
   fDELAY_MONY := 0;                              //지출예정금액
   CDSet1.DisableControls;
   CDSet1.First;
   while not CDSet1.EOF do
   begin
      //입고금액
      fMONY := fMONY + CDSet1.FieldByName('MONY').AsFloat;
      //지체상금
      fDELAY_MONY := fDELAY_MONY + CDSet1.FieldByName('DELAY_MONY').AsFloat;
      CDSet1.Next;
   end;
   //입고금액
   StaticText1.Caption := FloatToStrF(fMONY, ffCurrency, 15, 0);
   //지체상금
   StaticText2.Caption := FloatToStrF(fDELAY_MONY, ffCurrency, 15, 0);
   CDSet1.EnableControls;
   CDSet1.First;
end;

procedure TGC1250S.DBLCBoxCUClick(Sender: TObject);
begin
   edt_DEPT.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC1250S.DBLCBox_ACCTClick(Sender: TObject);
begin
   edt_ACCTCD.Text := DBLCBox_ACCT.KeyValue;
end;

// 추가

procedure TGC1250S.BitBtnNewClick(Sender: TObject);
begin
   if not CDSet1.Active then
      exit;

   CDSet1.Append;

   DBGrid1.Columns[1].ReadOnly := False;
   DBGrid1.Columns[2].ReadOnly := False;
   DBGrid1.Columns[3].ReadOnly := False;
   DBGrid1.Columns[4].ReadOnly := False;

   DBGrid1.SelectedIndex := 0;
   DBGrid1.SetFocus;
end;

// 삭제

procedure TGC1250S.BitBtnDelClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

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
   end;

   CDSet1.Delete;
   BitBtnSelClick(Sender);
   MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
end;

// 대체처리

procedure TGC1250S.bbt_RPCClick(Sender: TObject);
var
   PUTIN_NO: Variant;
   FIS_DTE: Variant;
   ROWNO: Variant;
   COST_UNT: Variant;
   FUNDS_CD: Variant;
   ACCT_CD: Variant;
   VENDOR_CD: Variant;
   ID: Variant;
   MONY: Variant;
   TEXT: Variant;
   HOSPI: Variant;
   GCBGAGRT_NO: Variant;
   Rows: Integer;
   rv, i: LongInt;
   wFisDte: string;
begin
   try
      if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
         exit;

      // (김재경선생님요청으로) 대체월을 조회시작월의 마지막 일자로 수정한다.  (04-10-18)
      wFisDte := FormatDateTime('YYYYMMDD', dtp_RplcDate.Date);

      if MessageDlg('[' + Copy(wFisDte, 1, 4) + '년 ' + Copy(wFisDte, 5, 2) + '월]로 대체처리 작업을 하시겠습니까?', mtInformation, [mbOk, mbCancel], 0) = mrCancel then
         Exit;

      ShowWait(101);
      Application.ProcessMessages;

      // 총 처리건수
      Rows := CDSet1.RecordCount;
      //메모리를 할당한다.
      PUTIN_NO  := VarArrayCreate([0, Rows - 1], VarOleStr);
      FIS_DTE   := VarArrayCreate([0, Rows - 1], VarOleStr);
      ROWNO     := VarArrayCreate([0, Rows - 1], VarOleStr);
      COST_UNT  := VarArrayCreate([0, Rows - 1], VarOleStr);
      FUNDS_CD  := VarArrayCreate([0, Rows - 1], VarOleStr);
      ACCT_CD   := VarArrayCreate([0, Rows - 1], VarOleStr);
      VENDOR_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      ID        := VarArrayCreate([0, Rows - 1], VarOleStr);
      MONY      := VarArrayCreate([0, Rows - 1], VarOleStr);
      TEXT      := VarArrayCreate([0, Rows - 1], VarOleStr);
      HOSPI     := VarArrayCreate([0, Rows - 1], VarOleStr);
      GCBGAGRT_NO := VarArrayCreate([0, Rows - 1], VarOleStr);
      i := 0;

      // 마직막 일자를 대체월의 마지막일자로 회계처리를 한다.
      wFisDte := GetLastDate(dtp_RplcDate.Date);

      CDSet1.DisableControls;
      CDSet1.First;
      with CDSet1 do
      begin
         while not eof do
         begin
            PUTIN_NO[i]     := FieldByName('PUTIN_NO').AsString;
            FIS_DTE[i]      := wFisDte;
            ROWNO[i]        := FieldByName('ROWNO').AsString;
            COST_UNT[i]     := FieldByName('COST_UNT').AsString;
            FUNDS_CD[i]     := '1';                   // 재고자료는 무조건 '자체자금'으로 처리 2004-07-12
            ACCT_CD[i]      := FieldByName('ACCT_CD').AsString;
            VENDOR_CD[i]    := FieldByName('VENDOR_CD').AsString;
            ID[i]           := FieldByName('ID').AsString;
            MONY[i]         := FieldByName('MONY').AsString;
            TEXT[i]         := FieldByName('TEXT').AsString;
            HOSPI[i]        := FieldByName('HOSPI').AsString;
            GCBGAGRT_NO[i]  := Trim(FieldByName('GCBGAGRT_NO').AsString);
            Inc(i);
            Next;
         end;
      end;
      CDSet1.EnableControls;

      // gca_p_30.pas
      rv := gca_p_saveGCSLIPFT(PUTIN_NO, FIS_DTE, ROWNO, COST_UNT, FUNDS_CD, ACCT_CD, VENDOR_CD, ID, MONY, TEXT, HOSPI, GCBGAGRT_NO, i);

      // 대체처리중 에러발생시
      if rv > 0 then
      begin
         MessageDlg('대체처리가 완료되었습니다.', mtInformation, [mbOK], 0);
         BitBtnSelClick(Sender);
      end;

   finally
      VarClear(PUTIN_NO);
      VarClear(FIS_DTE);
      VarClear(ROWNO);
      VarClear(COST_UNT);
      VarClear(FUNDS_CD);
      VarClear(ACCT_CD);
      VarClear(VENDOR_CD);
      VarClear(ID);
      VarClear(MONY);
      VarClear(TEXT);
      VarClear(HOSPI);
      VarClear(GCBGAGRT_NO);
      HideWait;
   end;
end;

// 추가시

procedure TGC1250S.DBLCBoxCUKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
      if TDBLookupComboBox(Sender) = DBLCBoxCU then
         edt_DEPT.Text := '';
      if TDBLookupComboBox(Sender) = DBLCBox_ACCT then
         edt_ACCTCD.Text := '';
      if TDBLookupComboBox(Sender) = DBLCBox_ACCT_1 then
         edt_ACCTCD_1.Text := '';
   end;
end;

procedure TGC1250S.DBGrid1ColEnter(Sender: TObject);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
   begin
      DBGrid1.Columns[1].ReadOnly := True;
      DBGrid1.Columns[1].Color := $00DADADA;
      DBGrid1.Columns[2].ReadOnly := True;
      DBGrid1.Columns[2].Color := $00DADADA;
      DBGrid1.Columns[3].ReadOnly := True;
      DBGrid1.Columns[3].Color := $00DADADA;
      DBGrid1.Columns[4].ReadOnly := True;
      DBGrid1.Columns[4].Color := $00DADADA;
   end
   else
   begin
      DBGrid1.Columns[1].ReadOnly := False;
      DBGrid1.Columns[1].Color := clWindow;
      DBGrid1.Columns[2].ReadOnly := False;
      DBGrid1.Columns[2].Color := clWindow;
      DBGrid1.Columns[3].ReadOnly := False;
      DBGrid1.Columns[3].Color := clWindow;
      DBGrid1.Columns[4].ReadOnly := False;
      DBGrid1.Columns[4].Color := clWindow;
   end;
end;

// 저장하기전 처리

procedure TGC1250S.CDSet1BeforePost(DataSet: TDataSet);
var
   i: Integer;
   sFisDte: TDateTime;
   sFieldName: string;
   sSeq: string;
begin
   sSeq := '';
   // 입력값을 체크한다.
   for i := 0 to 13 do
   begin
      if (i <> 6) and (i <> 8) and (i <> 10) and (i <> 11) and (i <> 12) then
      begin
         sFieldName := DBGrid1.Columns[i].FieldName;
         // 거래처와 계정은 코드/코드명을 모두 체크, 금액, 기타항목체크
         if ((i = 5) and ((CDSet1.FieldByName('ACCT_CD').Value = '') or
            (CDSet1.FieldByName('LuACCT_CD').Value = ''))) or
            ((i = 7) and ((CDSet1.FieldByName('VENDOR_CD').Value = '') or
            (CDSet1.FieldByName('LuVENDOR_CD').Value = ''))) or
            ((i = 9) and (CDSet1.FieldByName(sFieldName).Value = 0)) or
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
   if (CDSet1.FieldByName('VENDOR_CD').AsString = '') and (CDSet1.FieldByName('DEPT_CD').AsString <> '') then
      CDSet1.FieldByName('VENDOR_CD').AsString := UpperCase(CDSet1.FieldByName('DEPT_CD').AsString);

   sSeq := Trim(CDSet1.FieldByName('SEQ').AsString);
   if CDSet1.FieldByName('PUTIN_CLS').AsString = 'B' then
      sSeq := Copy('00000', 1, 5 - Length(sSeq)) + sSeq;
   CDSet1.FieldByName('SEQ').AsString := sSeq;
   // 검수입고번호처리
   CDSet1.FieldByName('PUTIN_NO').AsString :=
      Format('%-1s', [CDSet1.FieldByName('PUTIN_CLS').AsString]) +
   Format('%-5s', [UpperCase(CDSet1.FieldByName('DEPT_CD').AsString)]) +
   Format('%-4s', [CDSet1.FieldByName('YR').AsString]) +
   CDSet1.FieldByName('SEQ').AsString;
   //                            Format('%5.5d',  [StrToInt(CDSet1.FieldByName('SEQ').AsString)]) ;

   CDSet1.FieldByName('COMP_YN').AsString := 'M';
   CDSet1.FieldByName('REGDTE').AsString := CDSet1.FieldByName('FIS_DTE').AsString;
   CDSet1.FieldByName('ID').AsString := s_USERID;
end;

// 신규입력시

procedure TGC1250S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('FLAG').Value := 'I';
   CDSet1.FieldByName('COST_UNT').Value := gsAC;
   CDSet1.FieldByName('PUTIN_CLS').Value := 'A';
   CDSet1.FieldByName('YR').Value := Copy(gSysDate, 1, 4);
   CDSet1.FieldByName('MONY').Value := 0;
   CDSet1.FieldByName('DELAY_DAYS').Value := 0;
   CDSet1.FieldByName('DELAY_MONY').Value := 0;
   CDSet1.FieldByName('HOSPI').Value := gUserHospi;
   if edt_DEPT.Text <> '' then
      CDSet1.FieldByName('DEPT_CD').Value := edt_DEPT.Text;
   if edt_ACCTCD.Text <> '' then
      CDSet1.FieldByName('ACCT_CD').Value := edt_ACCTCD.Text;

end;

procedure TGC1250S.DBGrid1DrawColumnCell(Sender: TObject;
   const Rect: TRect; DataCol: Integer; Column: TColumn;
   State: TGridDrawState);
begin
   with (Sender as TDBGrid).Canvas do
   begin
      if (Column = DBGrid1.Columns[1]) or (Column = DBGrid1.Columns[2]) or
         (Column = DBGrid1.Columns[3]) or (Column = DBGrid1.Columns[4]) then
      begin
         if (CDSet1.FieldByName('FLAG').AsString = ' ') then
            Brush.Color := $00DADADA
         else
            Brush.Color := clWindow;
         // FillRect(Rect);
         // TextOut(Rect.Center, Rect.Center, Column.Field.DisplayText);
      end;
   end;
end;

procedure TGC1250S.edt_DEPTChange(Sender: TObject);
begin
   DBLCBoxCU.KeyValue := edt_DEPT.Text;
end;

procedure TGC1250S.edt_ACCTCDChange(Sender: TObject);
begin
   DBLCBox_ACCT.KeyValue := edt_ACCTCD.Text;
end;

procedure TGC1250S.DBGrid1ColExit(Sender: TObject);
var
   sFisDte: TDateTime;
begin
   if (CDSet1.State = dsEdit) or (CDSet1.State = dsInsert) then
   begin
      if CDSet1.FieldByName('DEPT_CD').AsString <> '' then
         CDSet1.FieldByName('DEPT_CD').AsString := UpperCase(CDSet1.FieldByName('DEPT_CD').AsString);
      if CDSet1.FieldByName('SEQ').AsString <> '' then
         CDSet1.FieldByName('SEQ').AsString := CDSet1.FieldByName('SEQ').AsString;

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
   end;
end;

// 계정은 입력계정만 입력이 가능하다.

procedure TGC1250S.DS1DataChange(Sender: TObject; Field: TField);
begin
   if (Field = CDSet1ACCT_CD) then
   begin
      // 입력계정체크
      if (CDSet1.State in [dsEdit, dsInsert]) and (CDSet1.FieldByName('ACCT_CD').AsString <> '') then
      begin
         if (CDSet1.FieldByName('LuACCT_CD').Value = Null) then
         begin
            MessageDlg('입력계정이 아닙니다.', mtInformation, [mbOK], 0);
            CDSet1.FieldByName('ACCT_CD').Value := Null;
            DBGrid1.SelectedIndex := 5;
            Abort;
         end;
      end;
   end;
end;

procedure TGC1250S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC1250S.DTP1Change(Sender: TObject);
begin
   // 조회기준월이 바뀌면 대체월도 변경된다.
   dtp_RplcDate.Date := DTP1.Date;
end;

procedure TGC1250S.bbtnDateSelectorClick(Sender: TObject);
begin
//// 2008-12-11 (+)
//   getSearchDateRange(dtp1, dtp2);
   try
      getSearchDateRange(dtp1, dtp2);
   finally
      dtp_RplcDate.Date := DTP1.Date;
   end;
/////////////////////
end;

procedure TGC1250S.edt_ACCTCD_1Change(Sender: TObject);
begin
   DBLCBox_ACCT_1.KeyValue := edt_ACCTCD_1.Text;
end;

procedure TGC1250S.DBLCBox_ACCT_1Click(Sender: TObject);
begin
   edt_ACCTCD_1.Text := DBLCBox_ACCT_1.KeyValue;
end;

end.
