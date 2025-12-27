unit GC3120T;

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
   Buttons,
   ExtCtrls,
   ComCtrls,
   DBCtrls,
   Mask,
   DBGrids,
   Grids,
   MaskUtils,
   ADODB;

type
   TGC3120S = class(TForm)
      pn_input: TPanel;
      lbl_cap: TLabel;
      pn_data: TPanel;
      Panel2: TPanel;
      bbt_end: TBitBtn;
      bbt_del: TBitBtn;
      bbt_trs: TBitBtn;
      DS1: TDataSource;
      Label20: TLabel;
      Label19: TLabel;
      Label1: TLabel;
      Label3: TLabel;
      Bevel2: TBevel;
      Label5: TLabel;
      Label6: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      Label10: TLabel;
      Bevel3: TBevel;
      Label11: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      Label15: TLabel;
      Label16: TLabel;
      Label12: TLabel;
      Label18: TLabel;
      Label22: TLabel;
      Label23: TLabel;
      Label24: TLabel;
      Label25: TLabel;
      Bevel4: TBevel;
      dbed_slpno: TDBEdit;
      Label17: TLabel;
      Label2: TLabel;
      Label4: TLabel;
      Label7: TLabel;
      Bevel1: TBevel;
      bbt_sel: TBitBtn;
      Label26: TLabel;
      combx_accno: TComboBox;
      ed_Kind: TEdit;
      ed_Save: TEdit;
      ed_Bank: TEdit;
      ed_Seqno: TEdit;
      Label35: TLabel;
      Label36: TLabel;
      Panel1: TPanel;
      Label27: TLabel;
      Label29: TLabel;
      Label30: TLabel;
      Label31: TLabel;
      Label28: TLabel;
      Label32: TLabel;
      Label33: TLabel;
      Label34: TLabel;
      dbed_trans_kind: TDBEdit;
      dbed_trans_svg: TDBEdit;
      dbed_trans_bnk: TDBEdit;
      dbed_trans_seqno: TDBEdit;
      dbed_ija_kind: TDBEdit;
      dbed_ija_svg: TDBEdit;
      dbed_ija_bnk: TDBEdit;
      dbed_ija_seqno: TDBEdit;
      bbt_save: TBitBtn;
      bbt_New: TBitBtn;
      dblcombx_funds_knd: TDBLookupComboBox;
      dblcombx_save: TDBLookupComboBox;
      dblcombx_Bank: TDBLookupComboBox;
      sgd_accnolist: TStringGrid;
      bbt_CloseSet: TBitBtn;
      bbt_CloseNul: TBitBtn;
      dtp_fis_dte: TDateTimePicker;
      DBEdit1: TDBEdit;
      DBLCBox10: TDBLookupComboBox;
      ed_close_acct: TEdit;
      dblk_acct_nm: TDBLookupComboBox;
      DBE13: TDBEdit;
      DBE1: TDBEdit;
      DBE2: TDBEdit;
      DBE3: TDBEdit;
      ed_misu: TEdit;
      pn_ija: TPanel;
      pn_misu: TPanel;
      DBE6: TDBEdit;
      DBE7: TDBEdit;
      DBE8: TDBEdit;
      DBE9: TDBEdit;
      DBE10: TDBEdit;
      DBE11: TDBEdit;
      DBE12: TDBEdit;
      CDSet1: TADOQuery;
      CDSet1FUNDS_KND_CD: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1SVG_CD: TStringField;
      CDSet1BNK_CD: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1ACCNO: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1REG_USR: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1UPDTPS: TStringField;
      CDSet1UPDT_DTE: TStringField;
      CDSet1GET_MONY: TBCDField;
      CDSet1SVG_TRS_CD: TStringField;
      CDSet1TRANS_FUNDS_KND: TStringField;
      CDSet1TRANS_SVG_CD: TStringField;
      CDSet1TRANS_BNK_CD: TStringField;
      CDSet1TRANS_SEQNO: TStringField;
      CDSet1TRANS_ACCNO: TStringField;
      CDSet1IJA_FUNDS_KND: TStringField;
      CDSet1IJA_SVG_CD: TStringField;
      CDSet1IJA_BNK_CD: TStringField;
      CDSet1IJA_SEQNO: TStringField;
      CDSet1IJA_TRANS_ACCNO: TStringField;
      CDSet1T_INCOME_IJA: TBCDField;
      CDSet1TAXST: TBCDField;
      CDSet1COTAX: TBCDField;
      CDSet1EDUCT_MONY: TBCDField;
      CDSet1SLPNO_1: TStringField;
      CDSet1SLPNO_2: TStringField;
      CDSet1SLPNO_3: TStringField;
      CDSet1CLS_COMMENT: TStringField;
      CDSet1EDUCT_COMMENT: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1Ca_After_IJA: TFloatField;
      CDSet1Ca_Real_Get_Mony: TFloatField;
      CDSet1acct_cd_lk: TStringField;
      CDSet1FLAG: TStringField;
      Label21: TLabel;
      dbed_trans_acct: TDBEdit;
      dbed_ija_acct: TDBEdit;
      CDSet1TRANS_ACCT_CD: TStringField;
      CDSet1IJA_ACCT_CD: TStringField;
      procedure FormCreate(Sender: TObject);
      procedure combx_accnoKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormShow(Sender: TObject);
      procedure bbt_selClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure CDSet1AfterOpen(DataSet: TDataSet);
      procedure bbt_endClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure bbt_delClick(Sender: TObject);
      procedure bbt_newClick(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure bbt_trsClick(Sender: TObject);
      procedure DBE3Exit(Sender: TObject);
      procedure CDSet1FUNDS_KND_CDChange(Sender: TField);
      procedure ed_kindChange(Sender: TObject);
      procedure DBE3Change(Sender: TObject);
      procedure combx_accnoDropDown(Sender: TObject);
      procedure sgd_accnolistDblClick(Sender: TObject);
      procedure sgd_accnolistKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure combx_accnoChange(Sender: TObject);
      procedure DBE2Change(Sender: TObject);
      procedure DBE11Change(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure dbed_slpnoChange(Sender: TObject);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure DBE8Exit(Sender: TObject);
      procedure dblk_acct_nmEnter(Sender: TObject);
      procedure ed_SaveChange(Sender: TObject);
      procedure ed_BankChange(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure dblcombx_funds_kndClick(Sender: TObject);
      procedure dblcombx_saveClick(Sender: TObject);
      procedure ed_misuExit(Sender: TObject);
      procedure ed_misuChange(Sender: TObject);
      procedure bbt_CloseSetClick(Sender: TObject);
      procedure sgd_accnolistExit(Sender: TObject);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure ed_close_acctChange(Sender: TObject);
      procedure dblk_acct_nmClick(Sender: TObject);
   private
      fMisuAmt: Double;
      AccNoKbn: string;
      function SelectMisuAmt(ASlpNo: string): string;
      procedure DisplayCloslist;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3120S: TGC3120S;
implementation

uses GCCMNDMT,
   mUtils,
   GCCommon,
   GC3130T,
   gca_p_10;

{$R *.DFM}

(*-------------------------------------------------------------------------------
   함수명 : SelectMisuAmt
   개요   : 해지대상 게좌에 대한 미수이자 금액을 조회함.
            -전표번호가 없으면 기 미수이자 계상금액 조회(gca_sel_GCMSVTMT_24)
            -전표번호가 있으면 거래발생된 금액 조회 (gca_sel_GCMSVTMT_28)
--------------------------------------------------------------------------------*)

function TGC3120S.SelectMisuAmt(ASlpNo: string): string;
var
   rc: LongInt;
   vmisu_amt: variant;
   wADOQuery: TADOQuery;
begin
   Result := '0';

   try
      // ADOQuery Create
      wADOQuery := TADOQuery.Create(Application);
      wADOQuery.Connection := GCCmnDMS.ADOConnection1;

      with wADOQuery do
      begin
         if ASlpNo = '' then
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT ISNULL(SUM(D_MONY), 0) MISU_AMT        '
               + '   FROM GCMSVTMT                               '
               + '	 WHERE FUNDS_KND_CD = ''' + ed_kind.Text + ''''
               + '    AND SVG_CD       = ''' + ed_save.Text + ''''
               + '    AND BNK_CD       = ''' + ed_bank.Text + ''''
               + '    AND SEQNO        = ''' + ed_seqno.Text + ''''
               + '    AND SVG_TRS_CD   = ''8''                   '
               + '    AND FIS_DTE     <= ''' + gSysDate + ''''
               + '    AND ISNULL(VALID, ''Y'') = ''Y''           ';
            Open;
            vmisu_amt := Fields[0].AsFloat;
         end
         else
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT ISNULL(C_MONY,0) MISU_AMT '
               + '   FROM GCMSVTMT                  '
               + '  WHERE FIS_DTE      = ''' + FormatDateTime('YYYYMMDD', dtp_fis_dte.date) + ''''
               + '	   AND FUNDS_KND_CD = ''' + ed_kind.Text + ''''
               + '    AND SVG_CD       = ''' + ed_save.Text + ''''
               + '    AND BNK_CD       = ''' + ed_bank.Text + ''''
               + '    AND SEQNO        = ''' + ed_seqno.Text + ''''
               + '    AND SLPNO        = ''' + ASlpNo + ''''
               + '    AND SVG_TRS_CD   = ''7'' ';
            Open;
            vmisu_amt := Fields[0].AsFloat;
         end;
      end;

   finally
      wADOQuery.Close;
      wADOQuery.Destroy;
   end;

   if rc > 0 then
      Result := FormatFloat('#,##0', vmisu_amt[0]);
end;

procedure TGC3120S.FormCreate(Sender: TObject);
begin
   with GCCmnDMS do
   begin
      // 자금종류코드
      CDSet01.Close;
      CDSet01.Open;
      // 예치기관
      CDSet08.Close;
      CDSet08.Open;
      // 예금종목코드
      CDSet09.Close;
      CDSet09.Open;
      // 예금처리구분
      CDSet10.Close;
      CDSet10.Open;
      // 계정코드
      CDSetAC.Close;
      CDSetAC.Open;
   end;

   CDSet1.Close;
   DetailEnabledChange(Self, pn_data, False);
end;

procedure TGC3120S.combx_accnoKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
   if Key = VK_RETURN then
      bbt_SelClick(Sender);
end;

procedure TGC3120S.FormShow(Sender: TObject);
begin
   dtp_fis_dte.Date := StrToDate(gSysDate_1);
end;

procedure TGC3120S.bbt_selClick(Sender: TObject);
var
   sPreAccno: string;
begin
   sgd_accnolist.Visible := False;

   if (Trim(ed_kind.Text) <> '') and
      (Trim(ed_Save.Text) <> '') and
      (Trim(ed_Bank.Text) <> '') and
      (Trim(ed_Seqno.Text) <> '') then
   begin
      (* SelectAccnoList 위치 - mUtils.Pas
         계좌기본정보(Primary키값)입력시 계좌번호 조회*)
      sPreAccno := SelectAccnoList(combx_accno,
         Trim(ed_kind.Text),
         Trim(ed_save.Text),
         Trim(ed_bank.Text),
         ed_seqno.Text);
      if sPreAccno <> '' then
         combx_accno.Text := sPreAccno;
   end;

   if combx_accno.Text = '' then
   begin
      MessageDlg('계좌번호를 입력하십시오', mtWarning, [mbOK], 0);
      combx_accno.SetFocus;
      Abort;
   end;

   try
      Screen.Cursor := crHourGlass;

      (*--------------------------------------------------------------------------
       2. 해지내역 Select - 그리드 Display는 AfterOpen이벤트에서 처리함
      ---------------------------------------------------------------------------*)
      if (Trim(combx_accno.Text) <> '') and (Trim(ed_seqno.Text) <> '') then
      begin
         with CDSet1 do
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT B.FUNDS_KND_CD              FUNDS_KND_CD,  	    '
               + '        B.ACCT_CD	                 ACCT_CD,	            '
               + '        B.SVG_CD	                   SVG_CD,	            '
               + '        B.BNK_CD	                   BNK_CD,	            '
               + '        B.SEQNO                     SEQNO,               '
               + '        B.ACCNO	                   ACCNO,	              '
               + '        A.FIS_DTE	                 FIS_DTE,	            '
               + '        A.REG_USR	                 REG_USR,	            '
               + '        A.REGDTE	                   REGDTE,	            '
               + '        A.UPDTPS	                   UPDTPS,	            '
               + '        A.UPDT_DTE                  UPDT_DTE,	          '
               + '        ISNULL(A.GET_MONY, 0)       GET_MONY,            '
               + '        A.SVG_TRS_CD                SVG_TRS_CD,          '
               + '        A.TRANS_FUNDS_KND           TRANS_FUNDS_KND,     '
               + '        A.TRANS_SVG_CD              TRANS_SVG_CD,        '
               + '        A.TRANS_BNK_CD              TRANS_BNK_CD,        '
               + '        A.TRANS_SEQNO               TRANS_SEQNO,         '
               + '        C.ACCT_CD                   TRANS_ACCT_CD,       '
               + '        C.ACCNO                     TRANS_ACCNO,	        '
               + '        A.IJA_FUNDS_KND             IJA_FUNDS_KND,       '
               + '        A.IJA_SVG_CD                IJA_SVG_CD,          '
               + '        A.IJA_BNK_CD                IJA_BNK_CD,          '
               + '        A.IJA_SEQNO                 IJA_SEQNO,           '
               + '        D.ACCT_CD                   IJA_ACCT_CD,         '
               + '        D.ACCNO                     IJA_TRANS_ACCNO,	    '
               + '        ISNULL(A.T_INCOME_IJA, 0)   T_INCOME_IJA, 	      '
               + '        ISNULL(A.TAXST, 0)          TAXST,	              '
               + '        ISNULL(A.COTAX, 0)          COTAX,	              '
               + '        ISNULL(A.EDUCT_MONY,0)      EDUCT_MONY,          '
               + '        A.SLPNO_1                   SLPNO_1,             '
               + '        A.SLPNO_2                   SLPNO_2,             '
               + '        A.SLPNO_3                   SLPNO_3,	            '
               + '        A.CLS_COMMENT               CLS_COMMENT,         '
               + '        A.EDUCT_COMMENT             EDUCT_COMMENT,       '
               + '        B.HOSPI                     HOSPI,               '
               + ' 		   '' ''                       FLAG	                '
               + '   FROM GCMSVEXT A, GCMSVMBT B, GCMSVMBT C, GCMSVMBT D  	'
               + '  WHERE B.SEQNO        =  A.SEQNO                        '
               + '    AND B.FUNDS_KND_CD =  A.FUNDS_KND_CD                 '
               + '    AND B.SVG_CD       =  A.SVG_CD                       '
               + '    AND B.BNK_CD       =  A.BNK_CD                       '
               + '    AND C.FUNDS_KND_CD =* A.TRANS_FUNDS_KND              '
               + '    AND C.SVG_CD       =* A.TRANS_SVG_CD                 '
               + '    AND C.BNK_CD       =* A.TRANS_BNK_CD                 '
               + '    AND C.SEQNO        =* A.TRANS_SEQNO                  '
               + '    AND D.FUNDS_KND_CD =* A.IJA_FUNDS_KND                '
               + '    AND D.SVG_CD       =* A.IJA_SVG_CD                   '
               + '    AND D.BNK_CD       =* A.IJA_BNK_CD                   '
               + '    AND D.SEQNO        =* A.IJA_SEQNO                    '
               + '    AND A.FUNDS_KND_CD = rtrim(:i_FUNDS_KND_CD)          '
               + '    AND A.SVG_CD       = rtrim(:i_SVG_CD)                '
               + '    AND A.BNK_CD       = rtrim(:i_BNK_CD)                '
               + '    AND A.SEQNO        = rtrim(:i_SEQNO)                 ';

            Parameters.ParamByName('i_FUNDS_KND_CD').Value := ed_kind.Text;
            Parameters.ParamByName('i_SVG_CD').Value := ed_save.Text;
            Parameters.ParamByName('i_BNK_CD').Value := ed_bank.Text;
            Parameters.ParamByName('i_SEQNO').Value := ed_seqno.Text;
            Open;
         end;
      end
      else
      begin
         MessageDlg('등록되지 않은 계좌번호입니다.', mtWarning, [mbOK], 0);
         combx_accno.SetFocus;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC3120S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC3120S := nil;
end;

procedure TGC3120S.CDSet1AfterOpen(DataSet: TDataSet);
begin
   if CDSet1.Eof then
   begin
      if MessageDlg('해지정보가 없습니다. 신규등록하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
      begin
         combx_accno.SetFocus;
         Exit;
      end;

      CDSet1.Append;
      CDSet1.FieldByName('ACCT_CD').AsString := ed_close_acct.Text;
      DetailEnabledChange(Self, pn_input, False);
   end
   else
   begin
      ed_close_acct.Text := CDSet1.FieldByName('ACCT_CD').AsString;
      dtp_fis_dte.Date := StrToDate(FormatMaskText('####-##-##;0;', DataSet.FieldByName('FIS_DTE').Value));
   end;

   (* 결의되지 않았거나, 총수입이자 금액이 있을경우 미수이자 금액 조회 *)
   ed_misu.Text := SelectMisuAmt(CDSet1.FieldByName('SLPNO_1').AsString);
   fMIsuAmt := To_Number(ed_misu.Text);           //미수이자 최초 조회금액 가짐

   if CDSet1.State = dsEdit then
      CDSet1.Post;

   pn_Ija.Caption := FormatFloat('#,##0', To_Number(CDSet1.FieldByName('T_INCOME_IJA').AsString)
      - To_Number(ed_misu.Text));

   (* 결의서 등록되지 않은 해지내역만 수정가능함 *)
   if CDSet1.FieldByName('SLPNO_1').AsString = '' then
   begin
      DetailEnabledChange(Self, pn_data, True);
      dtp_fis_dte.Enabled := True;
      dblk_acct_nm.Color := $00DADADA;
      ed_close_acct.Color := $00DADADA;
      dbed_slpno.Color := $00DADADA;              //clSilver;    //전표번호
      DBE10.Color := $00DADADA;                   //clSilver;    //공제후수입이자
      pn_ija.Color := $00DADADA;                  //clSilver;    //수입이자
      DBE12.Color := $00DADADA;                   //clSilver;    //실인출금 color = clSilver
      DBLCBox10.Setfocus;
   end;

   bbt_Save.Enabled := True;                      (*저장버튼       활성화*)
   bbt_Del.Enabled := True;                       (*삭제버튼       활성화*)
   bbt_Trs.Enabled := True;                       (*결의서관리버튼 활성화*)

   if CDSet1.FieldByname('SLPNO_1').AsString = '' then
   begin
      bbt_CloseSet.Enabled := True;               (* 계좌해지확정   활성화*)
      bbt_CloseNul.Enabled := True;               (* 계좌해지취소   활성화*)
   end;
end;

procedure TGC3120S.bbt_endClick(Sender: TObject);
begin
   Close;
end;

procedure TGC3120S.bbt_saveClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc: Integer;
begin
   if Trim(CDSet1.FieldByName('SLPNO_1').AsString) <> '' then
   begin
      MessageDlg('대체 결의가 완료된 계좌입니다. ' + char(13) + '수정할 수 없습니다.', mtWarning, [mbOK], 0);
      Abort;
   end;

   if CDSet1.State in [dsInsert, dsEdit] then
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
               wQuery.SQL.Text := ' insert into GCMSVEXT  	'
                  + ' (    FUNDS_KND_CD      '
                  + '    , SVG_CD            '
                  + '    , BNK_CD            '
                  + '    , SEQNO             '
                  + '    , FIS_DTE           '
                  + '    , REG_USR           '
                  + '    , REGDTE            '
                  + '    , UPDTPS            '
                  + '    , UPDT_DTE          '
                  + '    , GET_MONY          '
                  + '    , SVG_TRS_CD        '
                  + '    , TRANS_FUNDS_KND   '
                  + '    , TRANS_SVG_CD      '
                  + '    , TRANS_BNK_CD      '
                  + '    , TRANS_SEQNO       '
                  + '    , IJA_FUNDS_KND     '
                  + '    , IJA_SVG_CD        '
                  + '    , IJA_BNK_CD        '
                  + '    , IJA_SEQNO         '
                  + '    , T_INCOME_IJA      '
                  + '    , TAXST             '
                  + '    , COTAX             '
                  + '    , EDUCT_MONY        '
                  + '    , SLPNO_1           '
                  + '    , SLPNO_2           '
                  + '    , SLPNO_3           '
                  + '    , CLS_COMMENT       '
                  + '    , EDUCT_COMMENT  )  '
                  + ' VALUES                 '
                  + ' (    rtrim(''' + FieldByName('FUNDS_KND_CD').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('SVG_CD').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('BNK_CD').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('SEQNO').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('FIS_DTE').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('REG_USR').AsString + ''') '
                  + '    , rtrim(''' + gSysdate + ''') '
                  + '    , rtrim(''' + FieldByName('UPDTPS').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('UPDT_DTE').AsString + ''') '
                  + '    , ' + FloatToStr(FieldByName('GET_MONY').AsFloat)
                  + '    , rtrim(''' + FieldByName('SVG_TRS_CD').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('TRANS_FUNDS_KND').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('TRANS_SVG_CD').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('TRANS_BNK_CD').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('TRANS_SEQNO').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('IJA_FUNDS_KND').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('IJA_SVG_CD').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('IJA_BNK_CD').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('IJA_SEQNO').AsString + ''') '
                  + '    , ' + FloatToStr(FieldByName('T_INCOME_IJA').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('TAXST').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('COTAX').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('EDUCT_MONY').AsFloat)
                  + '    , rtrim(''' + FieldByName('SLPNO_1').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('SLPNO_2').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('SLPNO_3').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('CLS_COMMENT').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('EDUCT_COMMENT').AsString + ''') ) ';
               wQuery.ExecSQL;
            end
            else
               if FieldByName('FLAG').AsString = 'U' then
            begin
               wQuery.SQL.Text := ' update GCMSVEXT  '
                  + '    set REG_USR	        = rtrim(''' + FieldByName('REG_USR').AsString + ''') '
                  + '      , REGDTE	        = rtrim(''' + FieldByName('REGDTE').AsString + ''') '
                  + '      , UPDTPS	        = rtrim(''' + FieldByName('UPDTPS').AsString + ''') '
                  + '      , UPDT_DTE	      = rtrim(''' + gSysDate + ''') '
                  + '      , GET_MONY	      = ' + FloatToStr(FieldByName('GET_MONY').AsFloat)
                  + '      , SVG_TRS_CD	    = rtrim(''' + FieldByName('SVG_TRS_CD').AsString + ''') '
                  + '      , TRANS_FUNDS_KND = rtrim(''' + FieldByName('TRANS_FUNDS_KND').AsString + ''') '
                  + '      , TRANS_SVG_CD	  = rtrim(''' + FieldByName('TRANS_SVG_CD').AsString + ''') '
                  + '      , TRANS_BNK_CD	  = rtrim(''' + FieldByName('TRANS_BNK_CD').AsString + ''') '
                  + '      , TRANS_SEQNO	    = rtrim(''' + FieldByName('TRANS_SEQNO').AsString + ''') '
                  + '      , IJA_FUNDS_KND	  = rtrim(''' + FieldByName('IJA_FUNDS_KND').AsString + ''') '
                  + '      , IJA_SVG_CD	    = rtrim(''' + FieldByName('IJA_SVG_CD').AsString + ''') '
                  + '      , IJA_BNK_CD	    = rtrim(''' + FieldByName('IJA_BNK_CD').AsString + ''') '
                  + '      , IJA_SEQNO	      = rtrim(''' + FieldByName('IJA_SEQNO').AsString + ''') '
                  + '      , T_INCOME_IJA	  = ' + FloatToStr(FieldByName('T_INCOME_IJA').AsFloat)
                  + '      , TAXST	          = ' + FloatToStr(FieldByName('TAXST').AsFloat)
                  + '      , COTAX	          = ' + FloatToStr(FieldByName('COTAX').AsFloat)
                  + '      , EDUCT_MONY	    = ' + FloatToStr(FieldByName('EDUCT_MONY').AsFloat)
                  + '      , SLPNO_1	        = rtrim(''' + FieldByName('SLPNO_1').AsString + ''') '
                  + '      , SLPNO_2	        = rtrim(''' + FieldByName('SLPNO_2').AsString + ''') '
                  + '      , SLPNO_3	        = rtrim(''' + FieldByName('SLPNO_3').AsString + ''') '
                  + '      , CLS_COMMENT	    = rtrim(''' + FieldByName('CLS_COMMENT').AsString + ''') '
                  + '      , EDUCT_COMMENT	  = rtrim(''' + FieldByName('EDUCT_COMMENT').AsString + ''') '
                  + '  where FUNDS_KND_CD	  = rtrim(''' + FieldByName('FUNDS_KND_CD').AsString + ''') '
                  + '    and SVG_CD	        = rtrim(''' + FieldByName('SVG_CD').AsString + ''') '
                  + '    and BNK_CD	        = rtrim(''' + FieldByName('BNK_CD').AsString + ''') '
                  + '    and SEQNO	          = rtrim(''' + FieldByName('SEQNO').AsString + ''') '
                  + '    and FIS_DTE	        = rtrim(''' + FieldByName('FIS_DTE').AsString + ''') ';
               wQuery.ExecSQL;
            end;

            FieldByName('FLAG').AsString := ' ';

            Next;
         end;
      end;
   except
      on E: Exception do
      begin
         SQLWriter(wQuery);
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
   MessageDlg('저장이 완료되었습니다.', mtInformation, [mbOK], 0);
end;

procedure TGC3120S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if CDSet1.State = dsInsert then
   begin
      CDSet1.FieldByName('FUNDS_KND_CD').AsString := Trim(ed_kind.Text);
      CDSet1.FieldByName('SVG_CD').AsString := Trim(ed_save.Text);
      CDSet1.FieldByName('BNK_CD').AsString := Trim(ed_bank.Text);
      CDSet1.FieldByName('SEQNO').AsString := Trim(ed_seqno.Text);
      CDSet1.FieldByName('FIS_DTE').AsString := FormatDateTime('YYYYMMDD', dtp_fis_dte.Date);
   end;

   if (CDSet1.FieldByName('GET_MONY').AsFloat = 0) and (CDSet1.FieldByName('T_INCOME_IJA').AsFloat = 0) then
      Exit;

   if (CDSet1.FieldByName('GET_MONY').AsFloat > 0) then
   begin
      if (Trim(CDSet1.FieldByName('trans_accno').AsString) = '') then
      begin
         MessageDlg('원금대체할 계좌번호를 입력하십시오', mtWarning, [mbOK], 0);
         DBE2.SetFocus;
         Abort;
      end
         //원금대체시 입력된 계좌번호가 올바른 정보인지 조회
      else
         if Trim(dbed_trans_seqno.Text) = '' then
      begin
         MessageDlg('원금대체 계좌가 등록되지 않은 계좌이거나 해지계좌입니다.', mtWarning, [mbOK], 0);
         DBE2.SetFocus;
         Abort;
      end
      else
         if (CDSet1.FieldByName('TRANS_FUNDS_KND').AsString = Trim(ed_kind.Text)) and
         (CDSet1.FieldByName('TRANS_SVG_CD').AsString = Trim(ed_Save.Text)) and
         (CDSet1.FieldByName('TRANS_BNK_CD').AsString = Trim(ed_bank.Text)) and
         (CDSet1.FieldByName('TRANS_SEQNO').AsString = Trim(ed_seqno.Text)) then
      begin
         MessageDlg('원금대체 계좌가 해지계좌와 동일계좌입니다.', mtWarning, [mbOK], 0);
         DBE2.SetFocus;
         Abort;
      end;
   end;

   if (CDSet1.FieldByName('T_INCOME_IJA').AsFloat > 0) then
   begin
      if (Trim(CDSet1.FieldByName('IJA_TRANS_ACCNO').AsString) = '') then
      begin
         MessageDlg('이자대체할 계좌번호를 입력하십시오', mtWarning, [mbOK], 0);
         DBE11.SetFocus;
         Abort;
      end
         //이자대체시 입력된 계좌번호가 올바른 정보인지 조회
      else
         if Trim(dbed_ija_seqno.Text) = '' then
      begin
         MessageDlg('이자대체 계좌가 등록되지 않은 계좌이거나 해지계좌입니다.', mtWarning, [mbOK], 0);
         DBE11.SetFocus;
         Abort;
      end
      else
         if (CDSet1.FieldByName('IJA_FUNDS_KND').AsString = Trim(ed_kind.Text)) and
         (CDSet1.FieldByName('IJA_SVG_CD').AsString = Trim(ed_Save.Text)) and
         (CDSet1.FieldByName('IJA_BNK_CD').AsString = Trim(ed_bank.Text)) and
         (CDSet1.FieldByName('IJA_SEQNO').AsString = Trim(ed_seqno.Text)) then
      begin
         MessageDlg('이자대체 계좌가 해지계좌와 동일계좌입니다.', mtWarning, [mbOK], 0);
         DBE11.SetFocus;
         Abort;
      end;
   end;
end;

procedure TGC3120S.bbt_delClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if CDSet1.State = dsInsert then
      Exit;

   //전표번호가 존재할 경우 삭제 할 수 없음.
   if Trim(CDSet1.FieldByName('SLPNO_1').AsString) <> '' then
   begin
      MessageDlg('대체 결의가 완료된 계좌입니다. ' + char(13) + '삭제할 수 없습니다.', mtInformation, [mbOK], 0);
      Exit;
   end;

   if MessageDlg('해지 내역을 삭제하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
      Exit;

   // 기존자료 삭제시
   if CDSet1.FieldByName('FLAG').AsString <> 'I' then
   begin
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      try
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCMSVEXT  '
            + '  where FUNDS_KND_CD	= rtrim(''' + CDSet1.FieldByName('FUNDS_KND_CD').AsString + ''')'
            + '    and SVG_CD	      = rtrim(''' + CDSet1.FieldByName('SVG_CD').AsString + ''')'
            + '    and BNK_CD	      = rtrim(''' + CDSet1.FieldByName('BNK_CD').AsString + ''')'
            + '    and BNK_CD	      = rtrim(''' + CDSet1.FieldByName('BNK_CD').AsString + ''')'
            + '    and FIS_DTE    	= rtrim(''' + CDSet1.FieldByName('FIS_DTE').AsString + ''')';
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
   MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
end;

procedure TGC3120S.bbt_newClick(Sender: TObject);
begin
   ed_kind.Text := '';
   combx_accno.Text := '';
   ed_save.Text := '';
   ed_bank.Text := '';
   ed_seqno.Text := '';
   if CDSet1.Active then
      CDSet1.Close;
   combx_accno.SetFocus;
end;

procedure TGC3120S.CDSet1CalcFields(DataSet: TDataSet);
begin
   (* 공제후 수입이자와 실 인출금액을 자동으로 계산함 *)
   with DataSet do
   begin
      (* To_Number위치- mUtils.Pas 에 선언된 사용자정의함수*)
      FieldByName('Ca_After_IJA').Value := To_Number(FieldByName('T_INCOME_IJA').AsString)
         - To_Number(FieldByName('COTAX').AsString)
         - To_Number(FieldByName('EDUCT_MONY').AsString);

      FieldByName('Ca_Real_Get_Mony').Value := To_Number(FieldByName('GET_MONY').AsString)
         + To_Number(FieldByName('T_INCOME_IJA').AsString)
         - To_Number(FieldByName('COTAX').AsString)
         - To_Number(FieldByName('EDUCT_MONY').AsString);
      //                                           - To_Number(FieldByName('Ca_After_IJA').AsString);

   end;
end;

procedure TGC3120S.bbt_trsClick(Sender: TObject);
begin
   if CDSet1.State in [dsInsert, dsEdit] then
   begin
      MessageDlg('수정된 내용을 먼저 저장하십시오', mtWarning, [mbOK], 0);
      Abort;
   end;

   if (fMisuAmt > 0) and (To_Number(ed_Misu.Text) = 0) then
      if MessageDlg('해지계좌에 대해 미수이자 계상금액이 있습니다.' + char(13) +
         '해지시 미수이자 계상금액은 더이상 유효하지 않습니다.' + chr(13) +
         '해지결의를 하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
         Exit;

   if (CDSet1.FieldByName('GET_MONY').AsFloat = 0) and (CDSet1.FieldByName('T_INCOME_IJA').AsFloat = 0) then
   begin
      MessageDlg('원금과 총수입이자금액이 없습니다.', mtWarning, [mbOK], 0);
      Abort;
   end;

   GC3130S := TGC3130S.Create(Application);
   GC3130S.ed_slpcd.Text := '7';                  (* 전표구분 - 7(예금대체) *)
   GC3130S.pn_input.Enabled := False;

   if (CDSet1.FieldByName('SLPNO_1').AsString = '') then
   begin
      GC3130S.dtp_fisdte.Date := dtp_fis_dte.Date;
      GC3130S.pn_csum.Caption := FormatFloat('#,##0',
         CDSet1.FieldByName('GET_MONY').Value +
         CDSet1.FieldByName('T_INCOME_IJA').Value);
      GC3130S.pn_dsum.Caption := FormatFloat('#,##0',
         CDSet1.FieldByName('GET_MONY').Value +
         CDSet1.FieldByName('T_INCOME_IJA').Value);

      GC3130S.ed_dept.Text := gUserDept;          //사용자 사업장, 부서로
      GC3130S.ed_hospi.Text := gUserHospi;
      GC3130S.ed_comments.Text := CDSet1.FieldByName('CLS_COMMENT').AsString;

      DisplayCloslist;                            //해지 분개내역을 결의서 화면에 Display
      //수정불가능하게 설정

      //mUtils선언 함수 (Enable False시 색깔 회색으로)
      DetailEnabledChange(GC3130S, GC3130S.pn_input, False);
      DetailEnabledChange(GC3130S, GC3130S.pn_data, False);
      GC3130S.DBGrid1.Color := $00DADADA;         //clSilver;
      GC3130S.DBGrid1.Options := GC3130S.DBGrid1.Options + [dgRowSelect] - [dgEditing] - [dgAlwaysShowSelection];
   end
   else
   begin
      GC3130S.dtp_fisdte.Date := StrToDate(FormatMaskText('####-##-##;0;', Copy(CDSet1.FieldByName('SLPNO_1').AsString, 1, 8)));
      GC3130S.ed_slpcd.Text := Copy(CDSet1.FieldByName('SLPNO_1').AsString, 9, 1);
      GC3130S.ed_seqno.Text := trim(Copy(CDSet1.FieldByName('SLPNO_1').AsString, 10, 5));
      GC3130S.bbt_selectClick(Sender);
   end;

   GC3130S.Show;
end;

(*----------------------------------------------------------------------------
   함수명 : DisplayCloslist
   개요   : 해지내역에 대한 분개내역을 결의서 화면에 Display
 ----------------------------------------------------------------------------*)

procedure TGC3120S.DisplayCloslist;
var
   iRowNo: Integer;
begin
   iRowNo := 1;

   with GC3130S.CDSet1 do
   begin
      Close;
      Open;
      DisableControls;
      BeforePost := nil;
      GC3130S.DS1.OnDataChange := nil;

      (*---------------------------------------------------------------------
        원금 대체 금액 분개(1과 2)
      ----------------------------------------------------------------------*)
      Append;                                     //1. 해지 출금되는 통장- 대변
      FieldByName('ROWNO').AsString := strPAD(IntToStr(iRowNo), 3, '0', 'L');
      FieldByName('ACCNO').AsString := Trim(combx_accno.Text); //계좌번호
      FieldByName('C_MONY').Value := GC3120S.CDSet1.FieldByName('GET_MONY').Value; //대변금액
      FieldByName('ACCT_CD').AsString := GC3120S.CDSet1.FieldByName('ACCT_CD').AsString; //계정과목
      FieldByName('SVG_TRS_CD').AsString := GC3120S.CDSet1.FieldByName('SVG_TRS_CD').AsString; //예금처리구분
      FieldByName('ACC_FUNDS_KND_CD').AsString := GC3120S.CDSet1.FieldByName('FUNDS_KND_CD').AsString;
      FieldByName('ACC_ACCT_CD').AsString := GC3120S.CDSet1.FieldByName('ACCT_CD').AsString;
      FieldByName('ACC_SVG_CD').AsString := GC3120S.CDSet1.FieldByName('SVG_CD').AsString;
      FieldByName('ACC_BANK_CD').AsString := GC3120S.CDSet1.FieldByName('BNK_CD').AsString;
      FieldByName('ACC_SEQNO').AsString := GC3120S.CDSet1.FieldByName('SEQNO').AsString;
      FieldByName('COMMENTS').AsString := GC3120S.CDSet1.FieldByName('CLS_COMMENT').AsString;
      FieldByName('DEPT_CD').AsString := gUserDept; //사용자 사업장, 부서로
      FieldByName('HOSPI').AsString := gUserHospi;

      iRowNo := iRowNo + 1;
      Append;                                     //2. 대체입금되는 통장- 차변
      FieldByName('ROWNO').AsString := strPAD(IntToStr(iRowNo), 3, '0', 'L');
      ;
      FieldByName('ACCNO').AsString := GC3120S.CDSet1.FieldByName('TRANS_ACCNO').AsString; //계좌번호
      FieldByName('D_MONY').Value := GC3120S.CDSet1.FieldByName('GET_MONY').Value;
      FieldByName('ACCT_CD').AsString := GC3120S.CDSet1.FieldByName('TRANS_ACCT_CD').AsString; //계정과목
      FieldByName('SVG_TRS_CD').AsString := '2';  //예금처리구분 -예금대체
      FieldByName('ACC_FUNDS_KND_CD').AsString := GC3120S.CDSet1.FieldByName('TRANS_FUNDS_KND').AsString;
      FieldByName('ACC_ACCT_CD').AsString := GC3120S.CDSet1.FieldByName('TRANS_ACCT_CD').AsString;
      FieldByName('ACC_SVG_CD').AsString := GC3120S.CDSet1.FieldByName('TRANS_SVG_CD').AsString;
      FieldByName('ACC_BANK_CD').AsString := GC3120S.CDSet1.FieldByName('TRANS_BNK_CD').AsString;
      FieldByName('ACC_SEQNO').AsString := GC3120S.CDSet1.FieldByName('TRANS_SEQNO').AsString;
      FieldByName('COMMENTS').AsString := GC3120S.CDSet1.FieldByName('CLS_COMMENT').AsString;
      FieldByName('DEPT_CD').AsString := gUserDept; //사용자 사업장, 부서로
      FieldByName('HOSPI').AsString := gUserHospi;

      (*----------------------------------------------------------------------
        이자발생에 따른 분개 (3, 4, 5, 6, 7)
      -----------------------------------------------------------------------*)
      if pn_ija.caption <> '0' then
      begin
         iRowNo := iRowNo + 1;
         Append;                                  //3. 수입이자(총수입이자-미수이자누계)에 대한 분개 -계좌번호는 해지통장번호
         FieldByName('ROWNO').AsString := strPAD(IntToStr(iRowNo), 3, '0', 'L');
         ;
         FieldByName('ACCNO').AsString := Trim(combx_accno.Text);
         ;
         FieldByName('C_MONY').Value := To_Number(pn_ija.Caption); //대변금액
         FieldByName('ACCT_CD').AsString := SUIBIJA; //계정과목- 수입이자 (당기이자수익)
         FieldByName('SVG_TRS_CD').AsString := '6'; // 예금처리구분(수입이자원금불산입)
         FieldByName('ACC_FUNDS_KND_CD').AsString := GC3120S.CDSet1.FieldByName('FUNDS_KND_CD').AsString;
         FieldByName('ACC_ACCT_CD').AsString := GC3120S.CDSet1.FieldByName('ACCT_CD').AsString;
         FieldByName('ACC_SVG_CD').AsString := GC3120S.CDSet1.FieldByName('SVG_CD').AsString;
         FieldByName('ACC_BANK_CD').AsString := GC3120S.CDSet1.FieldByName('BNK_CD').AsString;
         FieldByName('ACC_SEQNO').AsString := GC3120S.CDSet1.FieldByName('SEQNO').AsString;
         FieldByName('COMMENTS').AsString := GC3120S.CDSet1.FieldByName('CLS_COMMENT').AsString;
         FieldByName('DEPT_CD').AsString := gUserDept; //사용자 사업장, 부서로
         FieldByName('HOSPI').AsString := gUserHospi;
      end;

      if ed_Misu.text <> '0' then
      begin
         iRowNo := iRowNo + 1;
         Append;
         FieldByName('ROWNO').AsString := strPAD(IntToStr(iRowNo), 3, '0', 'L');
         ;
         FieldByName('ACCNO').AsString := Trim(combx_accno.Text);
         FieldByName('C_MONY').Value := To_Number(ed_misu.Text); //To_Number(pn_misu.Caption);    //대변금액
         FieldByName('ACCT_CD').AsString := MISUIJA; //계정과목-미수이자
         FieldByName('SVG_TRS_CD').AsString := '7'; //예금처리구분(미수이자상계)
         FieldByName('ACC_FUNDS_KND_CD').AsString := GC3120S.CDSet1.FieldByName('FUNDS_KND_CD').AsString;
         FieldByName('ACC_ACCT_CD').AsString := GC3120S.CDSet1.FieldByName('ACCT_CD').AsString;
         FieldByName('ACC_SVG_CD').AsString := GC3120S.CDSet1.FieldByName('SVG_CD').AsString;
         FieldByName('ACC_BANK_CD').AsString := GC3120S.CDSet1.FieldByName('BNK_CD').AsString;
         FieldByName('ACC_SEQNO').AsString := GC3120S.CDSet1.FieldByName('SEQNO').AsString;
         FieldByName('COMMENTS').AsString := GC3120S.CDSet1.FieldByName('CLS_COMMENT').AsString;
         FieldByName('DEPT_CD').AsString := gUserDept; //사용자 사업장, 부서로
         FieldByName('HOSPI').AsString := gUserHospi;
      end;

      if (GC3120S.CDSet1.FieldByName('COTAX').Value <> '0') and (not (GC3120S.CDSet1.FieldByName('COTAX').IsNull)) then
      begin
         iRowNo := iRowNo + 1;
         Append;                                  //6. 법인세 차감액에 대한 분개 -계좌번호는 해지통장번호
         FieldByName('ROWNO').AsString := strPAD(IntToStr(iRowNo), 3, '0', 'L');
         ;
         FieldByName('ACCNO').AsString := combx_accno.Text;
         FieldByName('D_MONY').Value := GC3120S.CDSet1.FieldByName('COTAX').Value; //차변금액
         FieldByName('ACCT_CD').AsString := PRETAX; //선급법인세
         FieldByName('SVG_TRS_CD').AsString := '9'; //예금처리구분(법인세지급)
         FieldByName('ACC_FUNDS_KND_CD').AsString := GC3120S.CDSet1.FieldByName('FUNDS_KND_CD').AsString;
         FieldByName('ACC_ACCT_CD').AsString := GC3120S.CDSet1.FieldByName('ACCT_CD').AsString;
         FieldByName('ACC_SVG_CD').AsString := GC3120S.CDSet1.FieldByName('SVG_CD').AsString;
         FieldByName('ACC_BANK_CD').AsString := GC3120S.CDSet1.FieldByName('BNK_CD').AsString;
         FieldByName('ACC_SEQNO').AsString := GC3120S.CDSet1.FieldByName('SEQNO').AsString;
         FieldByName('COMMENTS').AsString := GC3120S.CDSet1.FieldByName('CLS_COMMENT').AsString;
         FieldByName('DEPT_CD').AsString := gUserDept; //사용자 사업장, 부서로
         FieldByName('HOSPI').AsString := gUserHospi;
      end;

      if (GC3120S.CDSet1.FieldByName('EDUCT_MONY').Value <> '0') and (not (GC3120S.CDSet1.FieldByName('EDUCT_MONY').IsNull)) then
      begin
         iRowNo := iRowNo + 1;
         Append;                                  //7. 기타공제차감액에 대한 분개 -계좌번호는 해지통장번호
         FieldByName('ROWNO').AsString := strPAD(IntToStr(iRowNo), 3, '0', 'L');
         ;
         FieldByName('ACCNO').AsString := combx_accno.Text;
         FieldByName('D_MONY').Value := GC3120S.CDSet1.FieldByName('EDUCT_MONY').Value;
         FieldByName('ACCT_CD').AsString := SUSURYO; //기타지급수수료
         FieldByName('SVG_TRS_CD').AsString := '10'; // 예금처리구분(기타수수료지급)
         FieldByName('ACC_FUNDS_KND_CD').AsString := GC3120S.CDSet1.FieldByName('FUNDS_KND_CD').AsString;
         FieldByName('ACC_ACCT_CD').AsString := GC3120S.CDSet1.FieldByName('ACCT_CD').AsString;
         FieldByName('ACC_SVG_CD').AsString := GC3120S.CDSet1.FieldByName('SVG_CD').AsString;
         FieldByName('ACC_BANK_CD').AsString := GC3120S.CDSet1.FieldByName('BNK_CD').AsString;
         FieldByName('ACC_SEQNO').AsString := GC3120S.CDSet1.FieldByName('SEQNO').AsString;
         FieldByName('COMMENTS').AsString := GC3120S.CDSet1.FieldByName('CLS_COMMENT').AsString;
         FieldByName('DEPT_CD').AsString := gUserDept; //사용자 사업장, 부서로
         FieldByName('HOSPI').AsString := gUserHospi;
      end;

      if GC3120S.CDSet1.FieldByName('ija_trans_accno').AsString <> '' then
      begin
         iRowNo := iRowNo + 1;
         Append;                                  //5. 이자발생액이 대체입금되는 통장
         FieldByName('ROWNO').AsString := strPAD(IntToStr(iRowNo), 3, '0', 'L');
         ;
         FieldByName('ACCNO').AsString := GC3120S.CDSet1.FieldByName('IJA_TRANS_ACCNO').AsString;
         FieldByName('D_MONY').Value := GC3120S.CDSet1.FieldByName('Ca_After_IJA').Value; //차변금액
         FieldByName('ACCT_CD').AsString := GC3120S.CDSet1.FieldByName('IJA_ACCT_CD').AsString; //계정과목
         FieldByName('SVG_TRS_CD').AsString := '0'; //예금처리구분 -불입
         FieldByName('ACC_FUNDS_KND_CD').AsString := GC3120S.CDSet1.FieldByName('IJA_FUNDS_KND').AsString;
         FieldByName('ACC_ACCT_CD').AsString := GC3120S.CDSet1.FieldByName('IJA_ACCT_CD').AsString;
         FieldByName('ACC_SVG_CD').AsString := GC3120S.CDSet1.FieldByName('IJA_SVG_CD').AsString;
         FieldByName('ACC_BANK_CD').AsString := GC3120S.CDSet1.FieldByName('IJA_BNK_CD').AsString;
         FieldByName('ACC_SEQNO').AsString := GC3120S.CDSet1.FieldByName('IJA_SEQNO').AsString;
         FieldByName('COMMENTS').AsString := GC3120S.CDSet1.FieldByName('CLS_COMMENT').AsString;
         FieldByName('DEPT_CD').AsString := gUserDept; //사용자 사업장, 부서로
         FieldByName('HOSPI').AsString := gUserHospi;
      end;

      GC3130S.pn_DSum.Caption := Formatfloat('#,##0', GC3120S.CDSet1.FieldByName('Ca_Real_Get_Mony').AsFloat);
      GC3130S.pn_CSum.Caption := Formatfloat('#,##0', GC3120S.CDSet1.FieldByName('Ca_Real_Get_Mony').AsFloat);
      GC3130S.DS1.OnDataChange := GC3130S.DS1DataChange;
      BeforePost := CDSet1BeforePost;
      EnableControls;
   end;
end;

procedure TGC3120S.DBE3Exit(Sender: TObject);
begin
   pn_Ija.Caption := FormatFloat('#,##0', (CDSet1.FieldByName('T_Income_IJA').Value - To_Number(ed_misu.Text)));
end;

procedure TGC3120S.CDSet1FUNDS_KND_CDChange(Sender: TField);
begin
   CDSet1.Edit;
end;

procedure TGC3120S.ed_kindChange(Sender: TObject);
begin
   dblCombx_funds_Knd.KeyValue := ed_Kind.Text;
end;

procedure TGC3120S.DBE3Change(Sender: TObject);
begin
   if (CDSet1.State = dsInsert) then              //과세표준금액은 Default로 총수입이자
      CDSet1.FieldByName('taxst').Value := CDSet1.FieldByName('T_INCOME_IJA').Value;

   pn_ija.Caption := FormatFloat('#,##0', To_Number(CDSet1.FieldByName('T_INCOME_IJA').AsString)
      - To_Number(ed_misu.Text));
end;

procedure TGC3120S.combx_accnoDropDown(Sender: TObject);
begin
   (*자금종류, 계정과목, 예금종목, 예치기관입력에 해당되는
   모든 계좌번호를 계좌번호 콤보박스에 보여준다 - 함수위치 : mUtils.pas *)
   ed_seqno.Text := '';
   SelectAccnoList(combx_accno,
      Trim(ed_kind.Text),
      Trim(ed_save.Text),
      Trim(ed_bank.Text),
      ed_seqno.Text);
end;

procedure TGC3120S.sgd_accnolistDblClick(Sender: TObject);
begin
   sgd_accnolist.Visible := False;

   with sgd_accnolist do
   begin
      //해지계좌번호
      if AccNoKbn = '1' then
      begin
         ed_kind.Text := Cells[6, Row];
         ed_Save.Text := Cells[8, Row];
         ed_Bank.Text := Cells[9, Row];
         ed_seqno.Text := Cells[5, Row];          //계좌관리일련번호
         ed_close_acct.Text := Cells[7, Row];     //계좌계정과목코드

         bbt_selClick(Sender);
      end
         //원금대체계좌번호
      else
         if AccNoKbn = '2' then
      begin
         CDSet1.Edit;
         CDSet1.FieldByName('TRANS_SEQNO').AsString := Cells[5, Row];
         CDSet1.FieldByName('TRANS_FUNDS_KND').AsString := Cells[6, Row];
         CDSet1.FieldByName('TRANS_ACCT_CD').AsString := Cells[7, Row];
         CDSet1.FieldByName('TRANS_SVG_CD').AsString := Cells[8, Row];
         CDSet1.FieldByName('TRANS_BNK_CD').AsString := Cells[9, Row];
         DBE3.SetFocus;                           //총수입이자 Edit로 Focus이동
      end
         //이자대체계좌번호
      else
         if AccNoKbn = '3' then
      begin
         CDSet1.Edit;
         CDSet1.FieldByName('IJA_SEQNO').AsString := Cells[5, Row];
         CDSet1.FieldByName('IJA_FUNDS_KND').AsString := Cells[6, Row];
         CDSet1.FieldByName('IJA_ACCT_CD').AsString := Cells[7, Row];
         CDSet1.FieldByName('IJA_SVG_CD').AsString := Cells[8, Row];
         CDSet1.FieldByName('IJA_BNK_CD').AsString := Cells[9, Row];
         DBE11.SetFocus;                          //대체예금계좌Edit로 Focus이동
      end;
   end;
end;

procedure TGC3120S.sgd_accnolistKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      sgd_accnolistDblClick(Sender);
end;

procedure TGC3120S.combx_accnoChange(Sender: TObject);
begin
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
   AccNoKbn := '1';
   DisplayAccInfo(Self,
      combx_accno.Text,
      ed_kind,
      ed_Save,
      ed_Bank,
      ed_seqno,
      ed_close_acct,
      sgd_accnolist,
      '',
      True);
end;

procedure TGC3120S.DBE2Change(Sender: TObject);
begin
   if Trim(DBE2.Text) = '' then
      Exit;

   sgd_accnoList.Visible := False;
   AccNoKbn := '2';
   dbed_trans_seqno.Text := '';

   (*DisplayAccInfo 함수 - mUtil에 선언
     계좌번호에 대한 계좌 등록내역을 조회하여
     1건이면 바로 DBEdit에 셋팅하고, 여러건일 경우 그리드에 표시한다*)
   DisplayAccInfo(Self,
      Trim(DBE2.Text),
      dbed_trans_kind,
      dbed_trans_svg,
      dbed_trans_bnk,
      dbed_trans_seqno,
      dbed_trans_acct,
      sgd_accnolist,
      FormatDateTime('YYYYMMDD', dtp_fis_dte.Date),
      False);
end;

procedure TGC3120S.DBE11Change(Sender: TObject);
begin
   if Trim(DBE11.Text) = '' then
      Exit;

   sgd_accnoList.Visible := False;
   AccNoKbn := '3';
   dbed_ija_seqno.Text := '';

   (*DisplayAccInfo 함수 - mUtil에 선언
     계좌번호에 대한 계좌 등록내역을 조회하여
     1건이면 바로 DBEdit에 셋팅하고, 여러건일 경우 그리드에 표시한다*)
   DisplayAccInfo(Self,
      Trim(DBE11.Text),
      dbed_ija_kind,
      dbed_ija_svg,
      dbed_ija_bnk,
      dbed_ija_seqno,
      dbed_ija_acct,
      sgd_accnolist,
      FormatDateTime('YYYYMMDD', dtp_fis_dte.Date),
      False);
end;

procedure TGC3120S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   (* Enter 키를 Down시 TAB키처럼 이동함..
        (단, 계좌번호그리드는 제외함.... )    *)
   if Key = VK_RETURN then
      if ActiveControl.Handle <> sgd_accnolist.Handle then
         PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC3120S.CDSet1AfterClose(DataSet: TDataSet);
begin
   fMisuAmt := 0;
   dtp_fis_dte.Date := StrToDate(gSysDate_1);     //현재일
   pn_ija.Caption := '';
   ed_misu.Text := '';
   bbt_Save.Enabled := False;
   bbt_Del.Enabled := False;
   bbt_Trs.Enabled := False;
   bbt_CloseSet.Enabled := False;
   bbt_CloseNul.Enabled := False;

   (* 조회된 데이터를 모두 Clear *)
   if CDSet1.Active then
      ClearDetail(Self, pn_data);

   DetailEnabledChange(Self, pn_input, True);
   DetailEnabledChange(Self, pn_data, False);
end;

procedure TGC3120S.dbed_slpnoChange(Sender: TObject);
begin
   (* 결의서 등록된 해지내역은 수정불가능함 *)
   if dbed_slpno.Text <> '' then
   begin
      DetailEnabledChange(Self, pn_data, False);
      DetailEnabledChange(Self, pn_input, True);
      combx_accno.SetFocus;
      bbt_CloseSet.Enabled := False;
      bbt_CloseNul.Enabled := False;
   end
   else
   begin
      DetailEnabledChange(Self, pn_data, True);
      DetailEnabledChange(Self, pn_input, False);
      dbed_slpno.Color := $00DADADA;              //clSilver;    //전표번호
      DBE10.Color := $00DADADA;                   //clSilver;    //공제후수입이자
      //       pn_misu.Color    := $00DADADA; //clSilver;    //미수이자금액
      pn_ija.Color := $00DADADA;                  //clSilver;    //수입이자
      DBE12.Color := $00DADADA;                   //clSilver;    //실인출금 color = clSilver
      pn_input.Enabled := False;
      DBE13.SetFocus;
   end;
end;

procedure TGC3120S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   (*조건입력부 수정할수 없게 함*)
   DetailEnabledChange(Self, pn_input, False);
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC3120S.DBE8Exit(Sender: TObject);
begin
   //금액입력 필드는 null값일경우 0으로 설정함..
   if TDBEdit(Sender).Field.AsString = '' then
      TDBEdit(Sender).Field.AsString := '0';
end;

procedure TGC3120S.dblk_acct_nmEnter(Sender: TObject);
begin
   dblk_acct_nm.DropDown;
end;

procedure TGC3120S.ed_SaveChange(Sender: TObject);
begin
   dblCombx_Save.KeyValue := ed_Save.Text;
end;

procedure TGC3120S.ed_BankChange(Sender: TObject);
begin
   dblCombx_Bank.KeyValue := ed_Bank.Text;
end;

procedure TGC3120S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   CanClose := True;

   if CDSet1.State in [dsInsert, dsEdit] then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + chr(13) + '변경된 내용을 저장하시겠습니까?',
         mtConfirmation, [mbYes] + [mbNo] + [mbCancel], 0) of
         mrYes:
            begin
               bbt_SaveClick(Sender);
            end;
         mrCancel:
            begin
               CanClose := False;
               GC3120S.BringToFront;
               GC3120S.SetFocus;
            end;
      end;
   end;
end;

procedure TGC3120S.dblcombx_funds_kndClick(Sender: TObject);
begin
   ed_Kind.Text := dblCombx_funds_Knd.KeyValue;
end;

procedure TGC3120S.dblcombx_saveClick(Sender: TObject);
begin
   ed_Save.Text := dblCombx_Save.KeyValue;
end;

procedure TGC3120S.ed_misuExit(Sender: TObject);
begin
   ed_misu.Text := FormatFloat('#,##0', To_Number(ed_misu.Text));
end;

procedure TGC3120S.ed_misuChange(Sender: TObject);
begin
   if not (CDSet1.Active) then
      Exit;
   CDSet1.Edit;
   pn_ija.Caption := FormatFloat('#,##0', To_Number(CDSet1.FieldByName('t_income_ija').AsString)
      - To_Number(ed_misu.Text));
end;

procedure TGC3120S.bbt_CloseSetClick(Sender: TObject);
var
   rc: LongInt;
   sDate: string;
begin
   if CDSet1.State in [dsInsert, dsEdit] then
   begin
      MessageDlg('수정된 내용을 먼저 저장하십시오', mtWarning, [mbOK], 0);
      Abort;
   end;

   if Sender = bbt_CloseSet then
   begin
      if MessageDlg('대체결의서를 발행하지 않습니다. 해지를 확정하시겠습니까?',
         mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
         Exit;
      sDate := DateToStr2(dtp_fis_dte.Date);
   end
   else
      if Sender = bbt_CloseNul then
   begin
      if MessageDlg('기본계정 해지확정을 취소하시겠습니까?',
         mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
         Exit;
      sDate := '';
   end;

   // gca_p_10.pas  (gca_p_14.pc)
   rc := gca_p_updGCMSVMBT(sDate,
      gUserID,
      ed_Kind.Text,
      ed_Save.Text,
      ed_Bank.Text,
      ed_Seqno.Text);

   if rc > 0 then
   begin
      if sDate <> '' then
         MessageDlg('계좌해지확정이 완료되었습니다', mtInformation, [mbOK], 0)
      else
         MessageDlg('계좌해지취소가 완료되었습니다', mtInformation, [mbOK], 0);
   end;
end;

procedure TGC3120S.sgd_accnolistExit(Sender: TObject);
begin
   sgd_accnoList.Visible := False;
end;

procedure TGC3120S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('FLAG').AsString := 'I';
end;

procedure TGC3120S.ed_close_acctChange(Sender: TObject);
begin
   dblk_acct_nm.KeyValue := ed_close_acct.Text;
end;

procedure TGC3120S.dblk_acct_nmClick(Sender: TObject);
begin
   ed_close_acct.Text := dblk_acct_nm.KeyValue;
end;

end.
