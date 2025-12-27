unit GC3100T;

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
   ExtCtrls,
   Buttons,
   Mask,
   ComCtrls,
   Db,
   DBCtrls,
   DBClient,
   Grids,
   DBGrids,
   MaskUtils,
   ADODB;

type
   TGC3100S = class(TForm)
      DS1: TDataSource;
      pn_IJAT: TPanel;
      bbt_ijaExit: TBitBtn;
      DBGrid1: TDBGrid;
      DataSource1: TDataSource;
      Panel1: TPanel;
      Panel2: TPanel;
      pn_input: TPanel;
      Label17: TLabel;
      Label2: TLabel;
      Label4: TLabel;
      Label6: TLabel;
      combx_accno: TComboBox;
      ed_Kind: TEdit;
      dblcombx_funds_knd: TDBLookupComboBox;
      ed_Save: TEdit;
      dblcombx_save: TDBLookupComboBox;
      ed_Bank: TEdit;
      dblcombx_Bank: TDBLookupComboBox;
      ed_Seqno: TEdit;
      bbt_sel: TBitBtn;
      pn_data: TPanel;
      Label7: TLabel;
      Label9: TLabel;
      Label10: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      Label15: TLabel;
      Label16: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label22: TLabel;
      Label5: TLabel;
      Label3: TLabel;
      Label23: TLabel;
      Label24: TLabel;
      Label25: TLabel;
      Label8: TLabel;
      Label20: TLabel;
      lbl_msg: TLabel;
      Label21: TLabel;
      Label26: TLabel;
      pn_term: TPanel;
      bbt_ija: TBitBtn;
      dtp_cont_dte: TDateTimePicker;
      dtp_edte: TDateTimePicker;
      med_close_dte: TMaskEdit;
      DBE3: TDBEdit;
      DBE5: TDBEdit;
      DBE6: TDBEdit;
      DBE4: TDBEdit;
      DBE7: TDBEdit;
      dbed_acct_cd: TDBEdit;
      DBLookupComboBox2: TDBLookupComboBox;
      dbed_hospi: TDBEdit;
      DBLookupComboBox1: TDBLookupComboBox;
      DBEdit1: TDBEdit;
      DBLCBox11: TDBLookupComboBox;
      DBE1: TDBEdit;
      DTP4: TDateTimePicker;
      DBE2: TDBEdit;
      DBE8: TDBEdit;
      Panel3: TPanel;
      bbt_Delete: TBitBtn;
      bbt_New: TBitBtn;
      bbt_save: TBitBtn;
      bbt_exit: TBitBtn;
      bbt_acclist: TBitBtn;
      bbt_closlist: TBitBtn;
      Bevel1: TBevel;
      CDSetACC: TADOQuery;
      CDSet1: TADOQuery;
      CDSet1FUNDS_KND_CD: TStringField;
      CDSet1SVG_CD: TStringField;
      CDSet1ACCNO: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1BNK_CD: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1REG_USR: TStringField;
      CDSet1UPDT_DTETM: TDateTimeField;
      CDSet1UPDTPS: TStringField;
      CDSet1CONT_DTE: TStringField;
      CDSet1EDTE: TStringField;
      CDSet1CLOSE_DTE: TStringField;
      CDSet1IJA_CLS_CD: TStringField;
      CDSet1YR_RAT: TBCDField;
      CDSet1IJA_DTE: TStringField;
      CDSet1COTAX_RAT: TBCDField;
      CDSet1CONT_MONY: TBCDField;
      CDSet1SV_REMAINDER: TBCDField;
      CDSet1PY_DTE: TStringField;
      CDSet1MONTH_PY: TBCDField;
      CDSet1IJA_ACQ_DTE: TStringField;
      CDSet1TERM_CLS_CD: TStringField;
      CDSet1T_PY_CNT: TBCDField;
      CDSet1COMMENTS: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1hospi_lk: TStringField;
      CDSet1acct_cd_lk: TStringField;
      CDSet1ija_cls_cd_lk: TStringField;
      CDS_IJAT: TADOQuery;
      sgd_accnolist: TStringGrid;
      procedure FormShow(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_selClick(Sender: TObject);
      procedure bbt_ijaClick(Sender: TObject);
      procedure CDSet1AfterOpen(DataSet: TDataSet);
      procedure bbt_ijaExitClick(Sender: TObject);
      procedure bbt_exitClick(Sender: TObject);
      procedure bbt_NewClick(Sender: TObject);
      procedure combx_accnoKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_saveClick(Sender: TObject);
      procedure dtp_cont_dteChange(Sender: TObject);
      procedure bbt_acclistClick(Sender: TObject);
      procedure bbt_closlistClick(Sender: TObject);
      procedure DTP4Change(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBE3Change(Sender: TObject);
      procedure ed_KindChange(Sender: TObject);
      procedure combx_accnoDropDown(Sender: TObject);
      procedure DBLCBox11KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure sgd_accnolistKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure sgd_accnolistDblClick(Sender: TObject);
      procedure combx_accnoChange(Sender: TObject);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure CDSet1AfterInsert(DataSet: TDataSet);
      procedure ed_SeqnoChange(Sender: TObject);
      procedure ed_SaveChange(Sender: TObject);
      procedure ed_BankChange(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure dblcombx_funds_kndClick(Sender: TObject);
      procedure dblcombx_saveClick(Sender: TObject);
      procedure dblcombx_BankClick(Sender: TObject);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure sgd_accnolistExit(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure dbed_acct_cdChange(Sender: TObject);
      procedure DBLookupComboBox2Click(Sender: TObject);
      procedure dbed_hospiChange(Sender: TObject);
      procedure DBLookupComboBox1Click(Sender: TObject);
      procedure DBEdit1Change(Sender: TObject);
      procedure DBLCBox11Click(Sender: TObject);
      procedure CDSet1BeforeOpen(DataSet: TDataSet);

   private
      { Private declarations }
      procedure IsDataNull(ATarget: TObject; sMsg: string);
      function saveProc(AState: string): LongInt;

   public
      { Public declarations }
   end;

var
   GC3100S: TGC3100S;

implementation

uses GCCMNDMT,
   mUtils,
   GCCommon,
   GC3110T,
   GC3120T,
   GC3150T,
   gca_p_10;

{$R *.DFM}

function TGC3100S.saveProc(AState: string): LongInt;
var
   rc: LongInt;
   sSave, sToDate: string;
begin
   sSave := Trim(ed_Save.Text);
   sToDate := FormatDateTime('YYYYMMDD', dtp_edte.Date); //만기일

   if (sSave = 'A') or                            //현금,
   (sSave = 'B') or                               //당좌예금
   (sSave = 'C') or                               //보통예금
   (sSave = 'I') or                               //기업금전신탁 , 기업자유예금 은 만기성이 아님..(만기일 없음)
   (sSave = 'P') then
      sToDate := '';

   // gca_p_10.pas  (gca_p_10.pc)
   rc := gca_p_saveGCMSVMBT(AState,
      Trim(ed_Kind.Text),                         //자금종류코드
      CDSet1.FieldByName('ACCT_CD').AsString,     //계정과목 코드
      Trim(ed_Save.Text),                         //예금종목 코드
      Trim(ed_Bank.Text),                         //금융기관 코드
      Trim(ed_seqno.Text),
      Trim(combx_accno.Text),                     //계좌번호
      gUserId,                                    //등록자
      FormatDateTime('YYYYMMDD', dtp_cont_dte.Date), //계약일자
      sToDate,                                    //만기일자
      '',                                         //해지일자
      CDSet1.FieldByname('IJA_CLS_CD').AsString,  //이자지급구분코드
      CDSet1.FieldByname('YR_RAT').AsString,      //연이자율
      CDSet1.FieldByname('COTAX_RAT').AsString,   //법인세율
      CDSet1.FieldByname('CONT_MONY').AsString,   //계약금액
      CDSet1.FieldByname('SV_REMAINDER').AsString, //예치원금잔액
      CDSet1.FieldByname('PY_DTE').AsString,      //납입일자
      CDSet1.FieldByname('MONTH_PY').AsString,    //월 납입액
      '',                                         //이자수령일자
      '',                                         //기간구분코드
      CDSet1.FieldByname('T_PY_CNT').AsString,    //총납입횟수
      CDSet1.FieldByname('COMMENTS').AsString,    //적요
      FormatDateTime('YYYYMMDD', DTP4.Date),      //연이자율 적용일
      CDSet1.FieldByName('HOSPI').AsString);      //사업장구분        *)

   Result := rc;
end;

(*-----------------------------------------------------------------------
   함수명 : IsDataNull(ATarget : TObject; sMsg : String)
     인수 : ATarget : Null체크 Object
            sMsg    : 표시 메세지 (ex..'계좌번호'
 -----------------------------------------------------------------------*)

procedure TGC3100S.IsDataNull(ATarget: TObject; sMsg: string);
var
   sValue: string;
begin
   sValue := '';
   if ATarget.ClassName = 'TComboBox' then
      sValue := TComboBox(ATarget).Text
   else
      if ATarget.ClassName = 'TEdit' then
      sValue := TEdit(ATarget).Text
   else
      if ATarget.ClassName = 'TPanel' then
      sValue := TPanel(ATarget).Caption;

   if sValue = '' then
   begin
      MessageDlg(sMsg + '을(를) 입력하십시오', mtWarning, [mbOK], 0);
      if ATarget.ClassName = 'TComboBox' then
         TComboBox(ATarget).SetFocus
      else
         if ATarget.ClassName = 'TEdit' then
         TEdit(ATarget).SetFocus;
      Abort;
   end;
end;

procedure TGC3100S.FormCreate(Sender: TObject);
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
      // 이자지급코드
      CDSet11.Close;
      CDSet11.Open;
      // 사업장코드
      CDSet18.Close;
      CDSet18.Open;
   end;

   CDSetACC.Close;
   CDSetACC.Open;
end;

procedure TGC3100S.FormShow(Sender: TObject);
begin
     DetailEnabledChange(Self, pn_input, True);     //조건부분 활성화
     DetailEnabledChange(Self, pn_data, False);     //데이터부분 비활성화
     bbt_Save.Enabled := False;                     //저장버튼 비활성화
end;

procedure TGC3100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     //사용 데이터셋 닫기
     CDSet1.Close;
     CDS_IJAT.Close;
     Action := caFree;
     GC3100S := nil;
end;

procedure TGC3100S.bbt_selClick(Sender: TObject);
var
   sPreAccno: string;
begin
   if (Trim(ed_seqno.Text) <> '') and (Length(Trim(ed_seqno.Text)) = 3) then
      ed_seqno.Text := strPAD(ed_seqno.Text, 3, '0', 'L')
   else
      if (Trim(ed_seqno.Text) <> '') and (Length(Trim(ed_seqno.Text)) = 5) then
      ed_seqno.Text := strPAD(ed_seqno.Text, 5, '0', 'L');
   if (Trim(ed_kind.Text) <> '') and (Trim(ed_Save.Text) <> '') and (Trim(ed_Bank.Text) <> '') and (Trim(ed_Seqno.Text) <> '') then
   begin
      (* SelectAccnoList 위치 - mUtils.Pas *)
      sPreAccno := SelectAccnoList(combx_accno,
         Trim(ed_kind.Text),
         Trim(ed_save.Text),
         Trim(ed_bank.Text),
         ed_seqno.Text);

      if (sPreAccno <> Trim(combx_accno.Text)) and (sPreAccno <> '') and (Trim(combx_accno.Text) <> '') then
      begin
         if MessageDlg('해당관리번호는 ' + chr(13) + sPreAccno + chr(13) + '로 등록된 계좌입니다. 기존계좌로 조회하시겠습니까?'
            , mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
         begin
            combx_accno.SetFocus;
            Abort;
         end;
      end;

      if sPreAccno <> '' then
         combx_accno.Text := sPreAccno;
   end;

   if (Trim(combx_accno.Text) = '') then
   begin
      MessageDlg('계좌번호를 입력하십시오', mtWarning, [mbOK], 0);
      combx_accno.SetFocus;
      Abort;
   end;

   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT A.FUNDS_KND_CD             FUNDS_KND_CD,	                                        '
         + ' 		 A.SVG_CD                     SVG_CD    ,	 	                                        '
         + ' 		 A.ACCNO                      ACCNO     ,	                                          '
         + ' 		 A.ACCT_CD                    ACCT_CD	,	                                            '
         + ' 		 A.BNK_CD                     BNK_CD    , 		                                      '
         + ' 		 A.SEQNO                      SEQNO     ,                                           '
         + ' 		 A.REGDTE                     REGDTE    ,	                                          '
         + ' 		 A.REG_USR                    REG_USR   ,	                                          '
         + ' 		 A.UPDT_DTETM                 UPDT_DTETM,	                                          '
         + ' 		 A.UPDTPS                     UPDTPS,	                                              '
         + ' 		 A.CONT_DTE                   CONT_DTE,	                                            '
         + ' 		 A.EDTE                       EDTE,	                                                '
         + ' 		 A.CLOSE_DTE                  CLOSE_DTE	,	                                          '
         + ' 		 A.IJA_CLS_CD                 IJA_CLS_CD,	                                          '
         + ' 		 ISNULL(A.YR_RAT,0)           YR_RAT,	                                              '
         + ' 		 ISNULL(D.IJA_DTE,A.CONT_DTE) IJA_DTE,                                              '
         + ' 		 ISNULL(C.COTAX_RAT,0)        COTAX_RAT,	                                          '
         + ' 		 ISNULL(A.CONT_MONY,0)        CONT_MONY,	                                          '
         + ' 		 ISNULL(B.SV_REMAINDER,0)     SV_REMAINDER,	                                        '
         + ' 		 A.PY_DTE                     PY_DTE,	                                              '
         + ' 		 ISNULL(A.MONTH_PY,0)         MONTH_PY,	                                            '
         + ' 		 A.IJA_ACQ_DTE	              IJA_ACQ_DTE,	                                        '
         + ' 		 A.TERM_CLS_CD	              TERM_CLS_CD,	                                        '
         + ' 		 case ISNULL(A.MONTH_PY,0) WHEN 0 THEN 0 else (ISNULL(B.SV_REMAINDER,0)/A.MONTH_PY) END T_PY_CNT, '
         + ' 		 A.COMMENTS                   COMMENTS,                                             '
         + ' 		 A.HOSPI                      HOSPI                                                 '
         + '   FROM GCMSVMBT A,                                                                      '
         + '	    (                                                                                   '
         + '	        SELECT FUNDS_KND_CD,                                                            '
         + '	               SVG_CD,                                                                  '
         + '	               BNK_CD,                                                                  '
         + '	               SEQNO,                                                                   '
         + '	               MAX(UPDT_DTE)  IJA_DTE                                                   '
         + '	          FROM GCMNIJAT                                                                 '
         + '	         WHERE FUNDS_KND_CD    = rtrim(''' + ed_kind.Text + ''')                         '
         + '                   AND SVG_CD   = rtrim(''' + ed_save.Text + ''')                         '
         + '                   AND BNK_CD   = rtrim(''' + ed_bank.Text + ''')                         '
         + '                   AND SEQNO    = rtrim(''' + ed_seqno.Text + ''')                         '
         + '             GROUP BY FUNDS_KND_CD,SVG_CD,BNK_CD,SEQNO                                   '
         + '        ) D,                                                                             '
         + '	    (                                                                                   '
         + '	        SELECT AFT_COTAX   COTAX_RAT                                                    '
         + '              FROM GCCTXCHT                                                              '
         + '             WHERE UPDT_DTE = ( SELECT MAX(UPDT_DTE)                                     '
         + '                                  FROM GCCTXCHT                                          '
         + '                                 WHERE UPDT_DTE <= CONVERT(VARCHAR(10), GETDATE(), 112)) '
         + '        ) C,                                                                             '
         + '	    (                                                                                   '
         + '	        SELECT FUNDS_KND_CD,                                                            '
         + '	               SVG_CD,                                                                  '
         + '	               BNK_CD,                                                                  '
         + '	               SEQNO,                                                                   '
         + '	               (ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0)) SV_REMAINDER                   '
         + '	          FROM GCMSVDYT                                                                 '
         + '	         WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE) IN                    '
         + '	       ( SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)                   '
         + '	           FROM GCMSVDYT                                                                '
         + '	          WHERE FIS_DTE <= CONVERT(VARCHAR(10), GETDATE(), 112)                         '
         + '	            AND FUNDS_KND_CD = rtrim(''' + ed_kind.Text + ''')                           '
         + '             AND SVG_CD       = rtrim(''' + ed_save.Text + ''')                           '
         + '             AND BNK_CD       = rtrim(''' + ed_bank.Text + ''')                           '
         + '             AND SEQNO        = rtrim(''' + ed_seqno.Text + ''')                           '
         + '	          GROUP BY FUNDS_KND_CD, SVG_CD,BNK_CD, SEQNO )                                 '
         + '	    ) B                                                                                 '
         + '  WHERE B.FUNDS_KND_CD =* A.FUNDS_KND_CD                                                 '
         + '    AND B.SVG_CD       =* A.SVG_CD                                                       '
         + '    AND B.BNK_CD       =* A.BNK_CD                                                       '
         + '    AND B.SEQNO        =* A.SEQNO                                                        '
         + '    AND D.FUNDS_KND_CD =* A.FUNDS_KND_CD                                                 '
         + '    AND D.SVG_CD       =* A.SVG_CD                                                       '
         + '    AND D.BNK_CD       =* A.BNK_CD                                                       '
         + '    AND D.SEQNO        =* A.SEQNO                                                        '
         + '    AND A.ACCNO LIKE rtrim(''' + combx_accno.Text + ''') + ''%''                          '
         + '	   AND A.FUNDS_KND_CD = rtrim(''' + ed_kind.Text + ''')                                  '
         + '    AND A.SVG_CD       = rtrim(''' + ed_save.Text + ''')                                  '
         + '    AND A.BNK_CD       = rtrim(''' + ed_bank.Text + ''')                                  '
         + '    AND A.SEQNO        = rtrim(''' + ed_seqno.Text + ''')                                  ';

      SQLWriter(CDSet1);

      Open;

      bbt_acclist.Enabled := CDSet1.Active;
      bbt_closlist.Enabled := CDSet1.Active;

   end;
end;

procedure TGC3100S.bbt_ijaClick(Sender: TObject);
begin
   with CDS_IJAT do
   begin
      DisableControls;
      Close;
      Sql.Clear;
      SQL.Text := 'SELECT FUNDS_KND_CD ,                                    '
         + '       SVG_CD,	                                          '
         + '       BNK_CD,	                                          '
         + '       SEQNO,	                                          '
         + '       UPDT_DTE,                                         '
         + '       UPDTPS,                                           '
         + '       ISNULL(OLD_RAT,0) OLD_RAT,                        '
         + '       ISNULL(NEW_RAT,0) NEW_RAT                         '
         + '  FROM GCMNIJAT                                          '
         + ' WHERE FUNDS_KND_CD LIKE rtrim(:i_FUNDS_KND_CD) + ''%''  '
         + '   AND SVG_CD       LIKE rtrim(:i_SVG_CD) + ''%''        '
         + '   AND BNK_CD       LIKE rtrim(:i_BNK_CD) + ''%''        '
         + '   AND SEQNO        LIKE rtrim(:i_SEQNO)  + ''%''        ';

      Parameters.ParamByName('I_FUNDS_KND_CD').Value := Trim(ed_kind.Text);
      Parameters.ParamByName('I_SVG_CD').Value := Trim(ed_save.Text);
      Parameters.ParamByName('I_BNK_CD').Value := Trim(ed_bank.Text);
      Parameters.ParamByName('I_SEQNO').Value := ed_seqno.Text;
      Open;
      EnableControls;

      if RecordCount = 0 then
      begin
         pn_IJAT.Visible := False;
         pn_IJAT.SendToBack;
         CDS_IJAT.Close;
         MessageDlg('이자변경내역이 없습니다.', mtInformation, [mbOK], 0);
      end
      else
      begin
         pn_IJAT.Visible := True;
         pn_data.Enabled := False;
         pn_IJAT.BringToFront;
      end;
   end;
end;

procedure TGC3100S.CDSet1AfterOpen(DataSet: TDataSet);
begin
   lbl_msg.Visible := False;                      (*해지계좌 표시 label숨김*)

   //조회된 내용이 없으면
   if CDSet1.EOF then
   begin
      //필수입력값 체크 함수 호출
      IsDataNull(ed_kind, '자금종류');
      IsDataNull(ed_save, '예금종목');
      IsDataNull(ed_bank, '예치기관');

      //새로운 레코드 추가
      CDSet1.Append;
   end
      //조회내용이 있으면
   else
   begin
      if trim(CDSet1.FieldByName('CONT_DTE').AsString) <> '' then
         dtp_cont_dte.Date := StrToDate(FormatMaskText('####-##-##;0;', CDSet1.FieldByName('CONT_DTE').AsString));
      if trim(CDSet1.FieldByName('IJA_DTE').AsString) <> '' then
         DTP4.Date := StrToDate(FormatMaskText('####-##-##;0;', CDSet1.FieldByName('IJA_DTE').AsString));

      //개시일과 만기일간의 기간
      if trim(CDSet1.FieldByName('EDTE').AsString) <> '' then
      begin
         dtp_edte.Date := StrToDate(FormatMaskText('####-##-##;0;', CDSet1.FieldByName('EDTE').AsString));
         pn_Term.Caption := FormatFloat('#,##0', dtp_edte.Date - dtp_cont_dte.Date);
      end;
      med_close_dte.Visible := False;
      bbt_Delete.Enabled := True;

      if trim(CDSet1.FieldByName('CLOSE_DTE').AsString) <> '' then
      begin
         //해지된 통장일 경우 해지일 보여지고. 데이터부분 수정불가능
         med_close_dte.Text := CDSet1.FieldByName('CLOSE_DTE').AsString;
         med_close_dte.Visible := True;
         lbl_msg.Visible := True;                 //해지여부 표시 label보여짐
         //데이터 부분 비활성화 -GCCommon에 선언된 함수- DetailEnabledChange
         DetailEnabledChange(Self, pn_data, False);
         combx_accno.SetFocus;
         Abort;
      end;
   end;

   //데이터부분 활성화  GCCommon에 선언된 함수- DetailEnabledChange
   DetailEnabledChange(Self, pn_data, True);
   if combx_accno.Enabled then
      combx_accno.SetFocus;
end;

procedure TGC3100S.bbt_ijaExitClick(Sender: TObject);
begin
   pn_IJAT.Visible := False;                      //변경이율내역 Visible - False
   pn_data.Enabled := True;                       //데이터부분 활성화
   pn_IJAT.SendToBack;
   CDS_IJAT.Close;
end;

procedure TGC3100S.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC3100S.bbt_NewClick(Sender: TObject);
begin
   CDSet1.Close;

   combx_accno.Text := '';
   ed_kind.Text := '';
   ed_save.Text := '';
   ed_bank.Text := '';
   ed_seqno.Text := '';

   DetailEnabledChange(Self, pn_input, True);     //조건부분 활성화
   DetailEnabledChange(Self, pn_data, False);     //데이터부분 비활성화- mUtils안에 선언된 함수

   combx_accno.SetFocus;
end;

procedure TGC3100S.combx_accnoKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      bbt_SelClick(Sender);
end;

procedure TGC3100S.bbt_saveClick(Sender: TObject);
var
   rc: LongInt;
begin
   if CDSet1.State in [dsEdit, dsInsert] then
      CDset1.Post
   else
      if CDSet1.State <> dsInActive then
      Exit;

   rc := saveProc('SAVE');

   if rc > 0 then
   begin
      MessageDlg('저장이 완료되었습니다.', mtInformation, [mbOK], 0);
      DetailEnabledChange(Self, pn_input, True);
      combx_accno.SetFocus;
      GC3100S.bbt_NewClick(Sender);
   end;
end;

procedure TGC3100S.dtp_cont_dteChange(Sender: TObject);
var
   sTerm: string;
begin
   CDSet1.Edit;                                   //수정모드로 설정
   (* 개설일, 만기일 변경시 개설일 - 만기일의 기간을 보여준다 *)
   sTerm := IntToStr(Trunc(dtp_edte.Date - dtp_cont_dte.Date));
   pn_term.Caption := sTerm;
   DTP4.Date := dtp_cont_dte.Date;
end;

procedure TGC3100S.bbt_acclistClick(Sender: TObject);
begin
   GC3150S := TGC3150S.Create(Application);
   (* 현재 화면에 조회된 내용을 예금내역 화면에 Default로 보여준다) *)
   GC3150S.ed_kind.Text := ed_kind.Text;
   GC3150S.ed_save.Text := ed_save.Text;
   GC3150S.ed_bank.Text := ed_bank.Text;
   GC3150S.combx_accno.Text := combx_accno.Text;
   GC3150S.ed_seqno.Text := ed_seqno.Text;
   GC3150S.bbt_SelectClick(Sender);
   //GC3150S.Show;
end;

procedure TGC3100S.bbt_closlistClick(Sender: TObject);
begin
   try
      GC3120S := TGC3120S.Create(Application);

      (* 현재 화면에 조회된 내용을 예금내역 화면에 Default로 보여준다) *)
      GC3120S.combx_accno.Text := combx_accno.Text;
      GC3120S.ed_kind.Text := ed_kind.Text;
      GC3120S.ed_save.Text := ed_save.Text;
      GC3120S.ed_bank.Text := ed_bank.Text;
      GC3120S.ed_seqno.Text := ed_seqno.Text;

      if CDSet1.Active then
         GC3120S.ed_close_acct.Text := CDSet1.FieldByName('ACCT_CD').AsString
      else
         GC3120S.ed_close_acct.Text := EmptyStr;

      GC3120S.bbt_selClick(Sender);

   finally
   end;
end;

procedure TGC3100S.DTP4Change(Sender: TObject);
begin
   CDSet1.Edit;                                   //수정모드로 설정
end;

procedure TGC3100S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      if ActiveControl.Handle <> sgd_accnolist.Handle then
         PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC3100S.DBE3Change(Sender: TObject);
begin
   (* 신규입력일경우 계약금액과, 예치금액을 동일하게 셋팅 *)
   if CDSet1.State <> dsInsert then
      Exit;
   if CDSet1.FieldByName('CONT_MONY').AsString = '' then
      Exit;

   if (CDSet1.State = dsInsert) and (not DBE4.Enabled) then
      CDSet1.FieldByName('SV_REMAINDER').ASFloat := CDSet1.FieldByName('CONT_MONY').AsFloat;
end;

procedure TGC3100S.ed_KindChange(Sender: TObject);
begin
   dblcombx_funds_knd.KeyValue := ed_Kind.Text;
end;

procedure TGC3100S.combx_accnoDropDown(Sender: TObject);
begin
   (*자금종류, 계정과목, 예금종목, 예치기관입력에 해당되는
     모든 계좌번호를 계좌번호 콤보박스에 보여준다
     SelectAccnoList - 함수위치 : mUtils *)
   ed_seqno.Text := '';
   SelectAccnoList(combx_accno,
      Trim(ed_Kind.Text),
      Trim(ed_Save.Text),
      Trim(ed_Bank.Text),
      ed_seqno.Text);
end;

procedure TGC3100S.DBLCBox11KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_DOWN then
      SendMessage(ActiveControl.Handle, CB_SHOWDROPDOWN, Integer(True), 0);
end;

procedure TGC3100S.sgd_accnolistKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      sgd_accnolistDblClick(Sender);
end;

procedure TGC3100S.sgd_accnolistDblClick(Sender: TObject);
begin
   (* 그리드에서 선택한 계좌의 정보로 ComboBox재설정*)
   with sgd_accnolist do
   begin
      ed_kind.Text := Cells[6, Row];
      ed_Save.Text := Cells[8, Row];
      ed_Bank.Text := Cells[9, Row];
      ed_seqno.Text := Cells[5, Row];
      sgd_accnolist.Visible := False;
   end;
   (* 그리드 선택시 바로 조회하도록 함 *)
   bbt_SelClick(Sender);
end;

procedure TGC3100S.combx_accnoChange(Sender: TObject);
begin
   bbt_Delete.Enabled := False;
   CDSet1.Close;
   ed_Seqno.Text := '';

   if Trim(combx_accno.Text) = '' then
   begin
      ed_kind.Text := '';
      ed_Save.Text := '';
      ed_Bank.Text := '';
      Exit;
   end;

   (*DisplayAccInfo 함수 - mUtil에 선언
     계좌번호에 대한 계좌 등록내역을 조회하여
     1건이면 바로 해당 콤포넌트에 셋팅하고, 여러건일 경우 그리드에 표시한다*)
   sgd_accnoList.Visible := False;
   DisplayAccInfo(Self,
      combx_accno.Text,
      ed_kind,
      ed_Save,
      ed_Bank,
      ed_seqno,
      nil,
      sgd_accnolist,
      '',
      True);
end;

procedure TGC3100S.CDSet1AfterClose(DataSet: TDataSet);
begin
   dtp_cont_dte.Date := StrToDate(gSysDate_1);    //개설일
   dtp_edte.Date := StrToDate(gSysDate_1);        //만기일
   DTP4.Date := StrToDate(gSysDate_1);            //연이율 적용일
   med_close_dte.Text := gSysDate;
   pn_term.Caption := '';
   med_close_dte.Visible := False;                //해지일자 숨김
   lbl_msg.Visible := False;                      //해지계좌표시 메세지 숨김
   bbt_Save.Enabled := False;                     //저장버튼 비활성화
   DetailEnabledChange(Self, pn_data, False);     //데이터부분 비활성화
end;

procedure TGC3100S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   //조건 입력 부분 비 활성화
   DetailEnabledChange(Self, pn_input, False);
   //저장버튼 활성화
   bbt_Save.Enabled := True;
end;

procedure TGC3100S.CDSet1AfterInsert(DataSet: TDataSet);
begin
   //조건 입력 부분 비 활성화
   DetailEnabledChange(Self, pn_input, True);
   //저장버튼 활성화
   bbt_Save.Enabled := True;
end;

procedure TGC3100S.ed_SeqnoChange(Sender: TObject);
begin
   CDSet1.Close;
end;

procedure TGC3100S.ed_SaveChange(Sender: TObject);
var
   sSvg: string;
begin
   DBE3.Enabled := False;
   DBE4.Enabled := False;
   DBE5.Enabled := False;
   DBE6.Enabled := False;
   DBE7.Enabled := False;
   DBE3.Color := $00DADADA;                       //clSilver;
   DBE4.Color := $00DADADA;                       //clSilver;
   DBE5.Color := $00DADADA;                       //clSilver;
   DBE6.Color := $00DADADA;                       //clSilver;
   DBE7.Color := $00DADADA;                       //clSilver;

   sSvg := Trim(ed_save.Text);

   //현금,당좌예금,보통예금,기업금전신탁, 기업자유예금 은 만기성이 아님..(만기일 없음)
   if (sSvg = 'A') or (sSvg = 'B') or (sSvg = 'C') or (sSvg = 'I') or (sSvg = 'P') then
   begin
      dtp_edte.Visible := False;
      pn_term.Visible := False;
   end
   else
   begin
      dtp_edte.Visible := True;
      pn_term.Visible := True;
   end;

   //정기예금, 정기적금, 특정금전신탁, 표지어음, 양도성예금- 계약금액 활성화
   if (sSvg = 'D') or (sSvg = 'G') or
      (sSvg = 'F') or (sSvg = 'O') or
      (sSvg = 'E') then
   begin
      DBE3.Enabled := True;
      DBE3.Color := clWindow;
   end;

   //정기적금, 적립식 목적신탁  - 월납입액, 납입일자, 총납임횟수
   if (sSvg = 'G') or (sSvg = 'H') then
   begin
      DBE5.Enabled := True;
      DBE5.Color := clWindow;                     //월납입액
      DBE6.Enabled := True;
      DBE6.Color := clWindow;                     //납입일자
   end;

   dblCombx_Save.KeyValue := ed_Save.Text;
   CDSet1.Close;
end;

procedure TGC3100S.ed_BankChange(Sender: TObject);
begin
   dblCombx_Bank.KeyValue := ed_Bank.Text;
   CDSet1.Close;
end;

procedure TGC3100S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if (dtp_edte.Date < dtp_cont_dte.Date) and (dtp_edte.Visible) then
   begin
      MessageDlg('개설일과 만기일을 확인하십시오.', mtWarning, [mbOK], 0);
      dtp_cont_dte.SetFocus;
      Abort;
   end;

   if CDSet1.FieldByName('acct_cd_lk').AsString = '' then
   begin
      MessageDlg('계정과목을 입력하십시오.', mtWarning, [mbOK], 0);
      dbed_acct_cd.SetFocus;
      Abort;
   end;

   if CDSet1.FieldByName('hospi_lk').AsString = '' then
   begin
      MessageDlg('사업장을 입력하십시오.', mtWarning, [mbOK], 0);
      dbed_hospi.SetFocus;
      Abort;
   end;

   if CDSet1.FieldByName('IJA_CLS_CD').AsString = '' then
   begin
      MessageDlg('이자지급방식을 입력하십시오.', mtWarning, [mbOK], 0);
      DBLCBox11.SetFocus;
      Abort;
   end;

   // Numeric(4,2) 체크 - JJY
   if StrToFloatDef(CDSet1.FieldByName('YR_RAT').AsString, 0.0) >= 100 then
   begin
      MessageDlg('연이율은 100미만으로 입력하십시오.', mtWarning, [mbOK], 0);
      DBE1.SetFocus;
      Abort;
   end;
end;

procedure TGC3100S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   CanClose := True;

   if CDSet1.State in [dsInsert, dsEdit] then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + chr(13) +
         '변경된 내용을 저장하시겠습니까?',
         mtConfirmation, [mbYes] + [mbNo] + [mbCancel], 0) of
         mrYes:
            begin
               bbt_SaveClick(Sender);
            end;
         mrCancel:
            begin
               CanClose := False;
               GC3100S.BringToFront;
               GC3100S.SetFocus;
            end;
      end;
   end;
end;

procedure TGC3100S.dblcombx_funds_kndClick(Sender: TObject);
begin
   ed_Kind.Text := dblCombx_funds_Knd.KeyValue;
end;

procedure TGC3100S.dblcombx_saveClick(Sender: TObject);
begin
   ed_Save.Text := dblCombx_Save.KeyValue;
end;

procedure TGC3100S.dblcombx_BankClick(Sender: TObject);
begin
   ed_Bank.Text := dblCombx_Bank.KeyValue;
end;

procedure TGC3100S.bbt_DeleteClick(Sender: TObject);
var
   rc: LongInt;
   wADOQUery: TADOQuery;
begin
   try
      // ADOQuery Create
      wADOQuery := TADOQuery.Create(Application);
      wADOQuery.Connection := GCCmnDMS.ADOConnection1;

      // 예금계좌에 대한 거래내역 존재체크
      with wADOQuery do
      begin
         Close;
         Sql.Clear;
         SQL.Text := 'select /*+ INDEX_DESC(a pk_gcmsvtmt) */ FIS_DTE, SLPNO '
            + '  from GCMSVTMT  '
            + ' where FUNDS_KND_CD = ''' + ed_Kind.Text + ''''
            + '   and SVG_CD       = ''' + ed_Save.Text + ''''
            + '   and BNK_CD       = ''' + ed_Bank.Text + ''''
            + '   and SEQNO        = ''' + ed_Seqno.Text + '''';
         Open;

         if RecordCount > 0 then
         begin
            MessageDlg('해당계좌에 대해 거래가 존재합니다.' + chr(13) + chr(13) +
               ' 최종 거래일 : ' + FormatMaskText('####-##-##;0;', FieldByName('FIS_DTE').AsString) +
               ' 전 표 번 호 : ' + FieldByName('SLPNO').AsString + chr(13) +
               '삭제할수 없습니다.', mtInformation, [mbOK], 0);
            Exit;
         end;
      end;

   finally
      wADOQuery.Destroy;
   end;

   if MessageDlg('예금정보를 삭제하시겠습니까', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
      Exit;

   rc := saveProc('DEL');                         (* 저장프로시져 호출 -작업구분 - 'DEL' *)

   if rc <= 0 then
      MessageDlg('삭제 오류입니다.' + IntToStr(rc), mtWarning, [mbOK], 0)
   else
   begin
      MessageDlg('삭제되었습니다.', mtInformation, [mbOK], 0);
      bbt_NewClick(Sender);
   end;
end;

procedure TGC3100S.sgd_accnolistExit(Sender: TObject);
begin
   sgd_accnoList.Visible := False;
end;

procedure TGC3100S.dbed_acct_cdChange(Sender: TObject);
begin
   DBLookupComboBox2.KeyValue := dbed_acct_cd.Text;
end;

procedure TGC3100S.DBLookupComboBox2Click(Sender: TObject);
begin
   dbed_acct_cd.Text := DBLookupComboBox2.KeyValue;
end;

procedure TGC3100S.dbed_hospiChange(Sender: TObject);
begin
   DBLookupComboBox1.KeyValue := dbed_hospi.Text;
end;

procedure TGC3100S.DBLookupComboBox1Click(Sender: TObject);
begin
   dbed_hospi.Text := DBLookupComboBox1.KeyValue;
end;

procedure TGC3100S.DBEdit1Change(Sender: TObject);
begin
   DBLCBox11.KeyValue := DBEdit1.Text;
end;

procedure TGC3100S.DBLCBox11Click(Sender: TObject);
begin
   DBEdit1.Text := DBLCBox11.KeyValue;
end;

procedure TGC3100S.CDSet1BeforeOpen(DataSet: TDataSet);
begin
   bbt_Delete.Enabled := False;
end;

end.
