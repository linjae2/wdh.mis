unit GC3130T;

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
   Grids,
   DBGrids,
   Mask,
   DBCtrls,
   ComCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   ADODB,
   Variants,
   MaskUtils;

type
   TGC3130S = class(TForm)
      DS1: TDataSource;
      panel5: TPanel;
      pn_input: TPanel;
      Label4: TLabel;
      bbt_select: TBitBtn;
      Panel2: TPanel;
      Panel3: TPanel;
      bbt_save: TBitBtn;
      bbt_del: TBitBtn;
      bbt_close: TBitBtn;
      pn_data: TPanel;
      Label7: TLabel;
      pn_csum: TPanel;
      Label5: TLabel;
      Label6: TLabel;
      Label3: TLabel;
      ed_hospi: TEdit;
      ed_dept: TEdit;
      ed_comments: TEdit;
      Panel1: TPanel;
      DBLookupComboBox1: TDBLookupComboBox;
      DBLookupComboBox2: TDBLookupComboBox;
      DBLookupComboBox3: TDBLookupComboBox;
      dbed_acc_seqno: TDBEdit;
      pn_dsum: TPanel;
      Label8: TLabel;
      ed_seqno: TEdit;
      dtp_fisdte: TDateTimePicker;
      DBGrid1: TDBGrid;
      dbed_acc_funds_knd: TDBEdit;
      dbed_acc_svgcd: TDBEdit;
      dbed_acc_bnkcd: TDBEdit;
      dbed_acc_acctcd: TDBEdit;
      Edit1: TEdit;
      ed_slpcd: TEdit;
      bbt_print: TBitBtn;
      bbt_totprn: TBitBtn;
      bbt_New: TBitBtn;
      bbt_back: TBitBtn;
      bbt_list: TBitBtn;
      Label1: TLabel;
      pn_rslt: TPanel;
      Label9: TLabel;
      Bevel1: TBevel;
      ed_copyacct: TEdit;
      lbl_copyacct: TLabel;
      pn_sgd_title: TPanel;
      dblCombx_hospi: TDBLookupComboBox;
      dblCombx_dept_cd: TDBLookupComboBox;
      sgd_accnolist: TStringGrid;
      pn_SubJob: TPanel;
      bbt_Add: TBitBtn;
      bbt_RowDel: TBitBtn;
      CDSet1: TADOQuery;
      CDSet1FIS_DTE: TStringField;
      CDSet1SLP_CD: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1ROWNO: TIntegerField;
      CDSet1ACCT_CD: TStringField;
      CDSet1D_MONY: TBCDField;
      CDSet1C_MONY: TBCDField;
      CDSet1FUNDS_CD: TStringField;
      CDSet1ACCNO: TStringField;
      CDSet1SLP_ACT_CD: TStringField;
      CDSet1SDTE: TStringField;
      CDSet1EDTE: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1SVG_TRS_CD: TStringField;
      CDSet1MGTITEM1: TStringField;
      CDSet1ACC_FUNDS_KND_CD: TStringField;
      CDSet1ACC_ACCT_CD: TStringField;
      CDSet1ACC_SVG_CD: TStringField;
      CDSet1ACC_BANK_CD: TStringField;
      CDSet1ACC_SEQNO: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1acct_cdnm_lk: TStringField;
      CDSet1svg_trs_cdnm_lk: TStringField;
      CDSet1hospi_nm_lk: TStringField;
      CDSet1acc_funds_kndnm_lk: TStringField;
      CDSet1acc_svg_nm_lk: TStringField;
      CDSet1acc_banknm_lk: TStringField;
      CDSet1caRecNo: TIntegerField;
      CDSetACC: TADOQuery;
      CDSet2: TADOQuery;
      CDSet1FLAG: TStringField;
      CDSet1dept_nm_lk: TStringField;
      sgd_Data: TStringGrid;
    BitBtnReg: TBitBtn;
      procedure bbt_selectClick(Sender: TObject);
      procedure bbt_closeClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_printClick(Sender: TObject);
      procedure bbt_newClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure bbt_delClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbt_backClick(Sender: TObject);
      procedure ed_seqnoKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure sgd_accnolistDblClick(Sender: TObject);
      procedure sgd_accnolistKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed_deptChange(Sender: TObject);
      procedure ed_hospiChange(Sender: TObject);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure CDSet1SVG_TRS_CDChange(Sender: TField);
      procedure CDSet1acct_cdnm_lkchange(Sender: TField);
      procedure bbt_listClick(Sender: TObject);
      procedure sgd_DataDblClick(Sender: TObject);
      procedure sgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure ed_copyacctExit(Sender: TObject);
      procedure CDSet1BeforeInsert(DataSet: TDataSet);
      procedure ed_commentsExit(Sender: TObject);
      procedure ed_seqnoChange(Sender: TObject);
      procedure dtp_fisdteChange(Sender: TObject);
      procedure bbt_totprnClick(Sender: TObject);
      procedure dblCombx_hospiClick(Sender: TObject);
      procedure dblCombx_dept_cdClick(Sender: TObject);
      procedure bbt_AddClick(Sender: TObject);
      procedure bbt_RowDelClick(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure sgd_accnolistExit(Sender: TObject);
      procedure sgd_DataExit(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure DBGrid1TitleClick(Column: TColumn);
      procedure BitBtnRegClick(Sender: TObject);

   private
      fs_Rows: Integer;
      function SaveGCSLIPFT: LongInt;
      { Private declarations }
   public
      fs_sdte, fs_edte: string;
      fList, fAList: TStringList;                 // 결재라인용, 합의라인용
      { Public declarations }
   end;

var
   GC3130S: TGC3130S;

implementation

uses
   mUtils,
   GCCommon,
   GCCMNDMT,
   GC3131B,
   GC3120T,
   GC3132T,
   GC8000T,
   gca_p_20;

{$R *.DFM}

(*-----------------------------------------------------------------------------
   함수명 : SaveGCSLIPFT
   개요   : 결의서 신규/수정저장
   리턴값 : LongInt형-저장RPC호출후 결과값 리턴
-------------------------------------------------------------------------------*)

function TGC3130S.SaveGCSLIPFT: LongInt;
var
   rc: LongInt;
   iCnt: Integer;
   sSlp_seq: string;
   vState, vhospi, vrowno, vfis_acct, vaccno, vd_mony, vc_mony,
      vfunds_cd, vsvg_trs_cd, vcomments, vacc_funds_knd,
      vacc_svg_cd, vacc_bnk_cd, vacc_seqno: variant;
begin
   Result := 0;
   sSlp_seq := '';

   vState := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr); // 작업구분
   vrowno := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr); // 행번호
   vhospi := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr); // 사업장 코드
   vfis_acct := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr); // 회계상 계정과목코드
   vaccno := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr); // 계좌번호
   vd_mony := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr); // 차변금액
   vc_mony := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr); // 대변금액
   vfunds_cd := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr); // 자금코드
   vsvg_trs_cd := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr); // 예금처리코드
   vcomments := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr); // 적요
   vacc_funds_knd := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr); // 계좌에 대한 자금종류코드
   vacc_svg_cd := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr); // 예금종목 코드
   vacc_bnk_cd := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr); // 예치기관 코드
   vacc_seqno := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr); // 관리일련번호

   CDSet1.DisableControls;
   CDSet1.BeforePost := nil;
   CDSet1.First;
   iCnt := 0;

   while not (CDSet1.Eof) do
   begin
      if CDSet1.FieldByName('FLAG').AsString <> ' ' then
      begin
         vState[iCnt] := CDSet1.FieldByName('FLAG').AsString; // 입력이냐 수정이냐..
         vrowno[iCnt] := CDSet1.FieldByName('ROWNO').AsString; // 행번호
         vfis_acct[iCnt] := CDSet1.FieldByName('ACCT_CD').AsString; // 회계상 계정과목
         vhospi[iCnt] := Trim(ed_hospi.Text);     // 사업장구분
         vaccno[iCnt] := CDSet1.FieldByName('ACCNO').AsString; // 계좌번호
         vd_mony[iCnt] := CDSet1.FieldByName('D_MONY').AsString; // 대변금액
         vc_mony[iCnt] := CDSet1.FieldByName('C_MONY').AsString;
         vfunds_cd[iCnt] := '';                   // 자금구분(?)
         vsvg_trs_cd[iCnt] := CDSet1.FieldByName('SVG_TRS_CD').AsString; // 예금처리구분
         vcomments[iCnt] := CDSet1.FieldByName('COMMENTS').AsString; // 적요
         vacc_funds_knd[iCnt] := CDSet1.FieldByName('ACC_FUNDS_KND_CD').AsString; // 계좌의 자금종류
         vacc_svg_cd[iCnt] := CDSet1.FieldByName('ACC_SVG_CD').AsString; // 계좌의 예금종목
         vacc_bnk_cd[iCnt] := CDSet1.FieldByName('ACC_BANK_CD').AsString; // 계좌의 예치기관
         vacc_seqno[iCnt] := CDSet1.FieldByName('ACC_SEQNO').AsString; // 계좌의 관리일련번호

         iCnt := iCnt + 1;
      end;

      CDSet1.Next;
   end;
   CDSet1.BeforePost := CDSet1BeforePost;
   CDSet1.EnableControls;

   // 건수없으면 처리않음 JJY
   if iCnt = 0 then
      Exit;

   // gca_p_20.pas (gca_p_20.pc)
   rc := gca_p_saveGCSLIPFT2(sSlp_seq,
      IntToStr(iCnt),
      FormatDateTime('YYYYMMDD', dtp_fisdte.Date),
      ed_slpcd.Text,
      Trim(ed_seqno.Text),
      fs_sdte,
      fs_edte,
      Trim(ed_dept.Text),
      gUserId,
      vState,
      vhospi,
      vrowno,
      vfis_acct,
      vaccno,
      vd_mony,
      vc_mony,
      vfunds_cd,
      vsvg_trs_cd,
      vcomments,
      vacc_funds_knd,
      vacc_svg_cd,
      vacc_bnk_cd,
      vacc_seqno);
   // BIL_NO Display
   if rc > 0 then
      ed_seqno.Text := sSlp_seq;
   Result := rc;
end;

procedure TGC3130S.bbt_selectClick(Sender: TObject);
var
   isReadOnly: Boolean;                           (*읽기전용 설정여부*)
begin
   try
      isReadOnly := False;
      bbt_Add.Enabled := False;
      bbt_RowDel.Enabled := False;
      sgd_accnolist.Visible := False;

      with CDSet1 do
      begin
         //Close이벤트에서 pn_input 활성, pn_data 비활성
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT A.FIS_DTE             FIS_DTE ,                  '
            + '      	 A.SLP_CD              SLP_CD  ,                  '
            + '  	     A.BIL_NO              SEQNO   ,                  '
            + '  	     A.ROWNO               ROWNO   ,                  '
            + '  	     A.ACCT_CD             ACCT_CD,                   '
            + ' 		     ISNULL(A.D_MONY, 0)   D_MONY  ,                  '
            + '  	     ISNULL(A.C_MONY, 0)   C_MONY  , 		              '
            + '  	     A.FUNDS_CD            FUNDS_CD,                  '
            + '  	     A.ACCNO               ACCNO   ,                  '
            + '  	     A.SLP_ACT_CD          SLP_ACT_CD, 		            '
            + '  	     A.SDTE                SDTE    ,                  '
            + '  	     A.EDTE                EDTE    ,                  '
            + '  	     A.COMMENTS            COMMENTS ,                 '
            + '  	     A.SVG_TRS_CD          SVG_TRS_CD,                '
            + '  	     A.MGTITEM1            MGTITEM1  ,                '
            + '  	     B.FUNDS_KND_CD        ACC_FUNDS_KND_CD,          '
            + '  	     B.ACCT_CD             ACC_ACCT_CD,               '
            + '  	     B.SVG_CD              ACC_SVG_CD  ,              '
            + '  	     B.BNK_CD              ACC_BANK_CD ,              '
            + '  	     B.SEQNO               ACC_SEQNO   ,              '
            + '  	     A.HOSPI               HOSPI       ,              '
            + '  	     A.DEPT_CD             DEPT_CD,     		 	        '
            + '  	     '' ''                 FLAG         		 	        '
            + '    FROM GCSLIPFT A, GCMSVMBT B                           '
            + '   WHERE B.FUNDS_KND_CD =* A.FUNDS_KND_CD	                '
            + '     AND B.ACCNO        =* A.ACCNO                        '
            + '     AND B.BNK_CD       =* A.BNK_CD                       '
            + '     AND B.SEQNO        =* A.MGTNO    	                  '
            + '     AND B.ACCT_CD      =* A.ACCT_CD  	                  '
            + '     AND A.FIS_DTE      = :i_FIS_DTE                      '
            + '     AND A.SLP_CD       = :i_SLP_CD                       '
            + '     AND A.BIL_NO  BETWEEN :i_FROM_SEQNO AND :i_TO_SEQNO  '
            + '   ORDER BY FIS_DTE, SLP_CD, SEQNO, ROWNO	                ';

         Parameters.ParamByName('i_FIS_DTE').Value := FormatDateTime('YYYYMMDD', dtp_fisdte.Date);
         Parameters.ParamByName('i_SLP_CD').Value := ed_slpcd.Text;
         Parameters.ParamByName('i_FROM_SEQNO').Value := ed_seqno.Text;
         Parameters.ParamByName('i_TO_SEQNO').Value := ed_seqno.Text;
         Open;

         if Eof then
         begin
            if ed_seqno.Text <> '' then
            begin
               MessageDlg('전표가 존재하지 않습니다.', mtWarning, [mbOK], 0);
               ed_seqno.SetFocus;
               Close;
               Abort;
            end;

            ed_hospi.Text := gUserHospi;          //기본-사용자사업장
            ed_dept.Text := gUserDept;            //기본-사용자부서
            CDSet1.Append;
            ed_seqno.Text := '';
         end
         else
         begin
            bbt_print.Enabled := True;
            CDSet1.First;
            ed_comments.Text := CDSet1.FieldByName('COMMENTS').AsString;
            ed_dept.Text := CDSet1.FieldByName('DEPT_CD').AsString;
            ed_hospi.Text := CDSet1.FieldByName('HOSPI').AsString;

            while not Eof do
            begin
               // 중도해지, 만기해지, 미수이자계상(자동분개사항인 경우) 수정불가능
               if (StrToIntDef(CDSet1.FieldByName('SVG_TRS_CD').AsString, 0) in [3, 4]) or
                  ((CDSet1.FieldByName('SVG_TRS_CD').AsString = '8') and (CDSet1.FieldByName('ACCNO').AsString = '')) then
               begin
                  bbt_Add.Enabled := False;
                  bbt_RowDel.Enabled := False;
                  isReadOnly := True;
                  break;
               end;

               Next;
            end;
         end;
         // Last;
         EnableControls;
      end;

      bbt_Save.enabled := True;
      bbt_Del.Enabled := True;
      pn_SubJob.Enabled := True;

      (* 자동분개된 내용이거나, 회계일자가 현재일 전일경우는 수정불가능 *)
      (*  or (dtp_fisdte.Date < StrToDate(gSysDate)) *)
      if (isReadOnly) then
      begin
         //mUtils선언 함수 (Enable False시 색깔 회색으로)
         DetailEnabledChange(Self, pn_data, False);
         DBGrid1.Color := $00DADADA;              //clSilver;
         DBGrid1.Options := DBGrid1.Options + [dgRowSelect] - [dgEditing] - [dgAlwaysShowEditor];
         // DBGrid1.SetFocus;
         bbt_Save.SetFocus;
      end
      else
      begin
         DetailEnabledChange(Self, pn_data, True);
         //편집가능상태로
         //mUtils선언 함수 (Enable True-흰색 입력가능)
         if CDSet1.State = dsInsert then
            DetailEnabledChange(Self, pn_Input, False);
         bbt_Add.Enabled := True;
         bbt_RowDel.Enabled := True;
         DBGrid1.Color := clWhite;
         DBGrid1.Options := DBGrid1.Options - [dgRowSelect] + [dgEditing] + [dgAlwaysShowEditor];
         pn_csum.Color := $00DADADA;              //clSilver;
         pn_dsum.Color := $00DADADA;              //clSilver;
         pn_rslt.Color := $00DADADA;
         ed_hospi.SetFocus;
      end;

   finally
   end;
end;

procedure TGC3130S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGC3130S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC3130S := nil;
end;

procedure TGC3130S.bbt_printClick(Sender: TObject);
var
   iTrsAmt: Double;
   i: Integer;

   DispPreCheck: Boolean;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   // 걸재라인을 세팅한다.
   try
      fList := TStringList.Create;
      fAList := TStringList.Create;

      GC8000S := TGC8000S.Create(Application);
      GC8000S.Position := poScreenCenter;
      GC8000S.cb_pass.Visible := True;
      GC8000S.ShowModal;
      // 결재라인을 세팅.
      for i := 0 to GC8000S.LSB_Line.Items.Count - 1 do
      begin
         fList.Add(GC8000S.LSB_Line.Items[i]);
      end;

      // 합의라인을 세팅.
      for i := 0 to GC8000S.LSB_Agre.Items.Count - 1 do
      begin
         if GC8000S.LSB_Agre.Items[i] <>'전결' then
         fAList.Add(GC8000S.LSB_Agre.Items[i]);
      end;
      
      DispPreCheck := GC8000S.cb_pass.Checked;
   finally
      GC8000S.Free;
   end;

   try
      // 레포트화면생성 (낱장출력)
      Application.CreateForm(TGC3131R, GC3131R);

      GC3131R.fLIST  := TStringList.Create;
      GC3131R.fALIST := TStringList.Create;

      CDSet1.DisableControls;

      for i := 0 to fLIST.Count - 1 do
      begin
         GC3131R.fList.Add(fLIST.Strings[i]);
      end;

      for i := 0 to fALIST.Count - 1 do
      begin
         GC3131R.fAList.Add(fALIST.Strings[i]);
      end;

      with GC3131R do
      begin
         qrlbl_bank.Caption := '';
         sBnkNm := '';

         CDSet1.First;
         while not (CDSet1.Eof) do
         begin
            iTrsAmt := iTrsAmt + To_Number(CDSet1.FieldByName('d_mony').Value);

            (* 결의서에 <조흥은행 외>로 표시되어야 하므로 하나만 조흥으로 설정 *)
            if CDSet1.FieldByName('svg_trs_cd').AsString = '8' then
               qrlbl_bank.Caption := '조흥은행 외'
            else
            begin
               (* 예치기관 하나이상일때만 XXX은행 외 로 표시 *)
               if (CDSet1.FieldByName('acc_banknm_lk').AsString <> sBnkNm) then
               begin
                  if sBnkNm <> '' then
                     qrlbl_bank.Caption := sBnkNm + '외 '
                  else
                  begin
                     sBnkNm := CDSet1.FieldByName('acc_banknm_lk').AsString;
                     qrlbl_bank.Caption := sBnkNm;
                  end;
               end;
            end;
            CDSet1.Next;
         end;

         CDSet1.EnableControls;
         QRL_Hospi.Caption := CDSet1.FieldByName('hospi_nm_lk').AsString;
         Qrl_Dept.Caption := CDSet1.FieldByName('dept_nm_lk').AsString;
         QRl_SheetNo.Caption := DateToStr2(dtp_fisdte.Date) + '-' + ed_slpcd.Text + '-' + ed_seqno.Text;
         QRL_DrSum.Caption := Trim(Pn_DSum.Caption);
         QRL_CrSum.Caption := Trim(Pn_CSum.Caption);

         // 적요
         QRL_TITLE.Caption := CDSet1.FieldByName('COMMENTS').AsString;
         //금액
         QRL_Mony.Caption := '金' + To_KorNumber(StrToFloat(DeleteComma(Trim(Pn_DSum.Caption)))) + '원정'
            + '(' + Trim(pn_DSum.Caption) + ')';


         if DispPreCheck then
            GC3131R.QRPreSign.Caption := '전결'
         else
             GC3131R.QRPreSign.Caption := '';

         
         QuickRep1.Preview;
      end;

   finally
      GC3131R := nil;
      GC3131R.Free;
      fList.Free;
      fAList.Free;
      CDSet1.Last;
   end;
end;

procedure TGC3130S.bbt_newClick(Sender: TObject);
begin
   //현재 데이터 셋을 닫고..
   //새로운 전표를 조회하거나, 신규등록할수 있도록 일련번호란으로 이동
   CDSet1.Close;
   ClearDetail(Self, pn_data);                    // 데이터입력 판넬 Clear;
   ed_seqno.Text := '';
end;

procedure TGC3130S.bbt_saveClick(Sender: TObject);
begin
   // 읽기전용모드이면 저장루틴 타지 않는다.
   if (CDSet1.State = dsInActive) then
      Exit;

   if CDset1.State in [dsInsert, dsEdit] then
      CDSet1.Post;

   if trim(ed_hospi.Text) = '' then
   begin
      MessageDlg('사업장을 입력하십시오', mtWarning, [mbOK], 0);
      ed_hospi.SetFocus;
      Abort;
   end;

   if trim(ed_dept.Text) = '' then
   begin
      MessageDlg('담당부서를 입력하십시오', mtWarning, [mbOK], 0);
      ed_dept.SetFocus;
      Abort;
   end;

   if pn_csum.Caption <> pn_dsum.Caption then
   begin
      MessageDlg('차변과 대변금액이 일치하지 않습니다.' + chr(13) +
         '차액 : ' + pn_rslt.Caption, mtWarning, [mbOK], 0);
      DBGrid1.SelectedField := CDSet1.FieldByName('D_MONY'); //차변금액란으로 포커스 이동
      DBGrid1.SetFocus;
      Abort;
   end;

   if SaveGCSLIPFT > 0 then
   begin
      bbt_SelectClick(Sender);                    //정상 저장후 재조회
      DBGrid1.SelectedIndex := 0;
      DBGrid1.SetFocus;
      MessageDlgTimer('예금대체전표 입력이 완료되었습니다.');
   end;
end;

procedure TGC3130S.CDSet1BeforePost(DataSet: TDataSet);
var
   wADOQuery: TADOQuery;
   iLp: Integer;
begin
   (*현금계정이 아니면 예금처리구분 입력해야 만 함*)
   if (CDSet1.FieldByName('SVG_TRS_CD').AsString = '') and (CDSet1.FieldByName('ACCT_CD').AsString <> '11111') then
   begin
      MessageDlg('예금처리구분을 입력하십시오', mtWarning, [mbOK], 0);
      DBGrid1.SelectedField := CDSet1.FieldByName('svg_trs_cdnm_lk');
      //DBGrid1.SelectedIndex := 4;
      DBGrid1.SetFocus;
      Abort;
   end;

   if CDSet1.FieldByName('ACCT_CD').AsString = '' then
   begin
      MessageDlg('계정과목을 입력하십시오', mtWarning, [mbOK], 0);
      DBGrid1.SelectedField := CDSet1.FieldByName('ACCT_CD');
      //DBGrid1.SelectedIndex := 2;
      DBGrid1.SetFocus;
      Abort;
   end;

   if CDSet1.FieldByName('acct_cdnm_lk').AsString = '' then
   begin
      MessageDlg('계정과목을 정확히 입력하십시오' + chr(13) +
         '(계정과목은 입력계정만 등록할수 있습니다.)', mtWarning, [mbOK], 0);
      DBGrid1.SelectedField := CDSet1.FieldByName('ACCT_CD');
      //DBGrid1.SelectedIndex := 2;
      DBGrid1.SetFocus;
      Abort;
   end;

   (* 미수이자계상거래, 현금계정 아니면 계좌번호 입력해야함.*)
   if (CDSet1.FieldByName('SVG_TRS_CD').AsString <> '8') and
      (CDSet1.FieldByName('ACCT_CD').AsString <> '11111') then
   begin
      (* 계좌의 관리일련번호가 존재하지 않을 경우 *)
      if CDSet1.FieldByName('ACC_SEQNO').AsString = '' then
      begin
         if CDSet1.FieldByName('ACCNO').AsString <> '' then
            MessageDlg('해지된 계좌이거나 등록되지 않은 계좌입니다.', mtWarning, [mbOK], 0)
         else
            MessageDlg('계좌번호를 입력하십시오.', mtWarning, [mbOK], 0);
         DBGrid1.SelectedField := CDSet1.FieldByName('ACCNO');
         //DBGrid1.SelectedIndex := 1;
         DBGrid1.SetFocus;
         Abort;
      end;
   end;


   // 2020.07.17 세미샘 요청...이미 해지된 계좌로 예금대체 결의를 생성해도 생성이 되므로, 해지된 계좌로 예금대체 시에는 팝업을 띄워달라 Start..
   if CDSet1.FieldByName('ACCNO').AsString <> '' then
   begin
       try
          Screen.Cursor := crHourGlass;

          // ADOQuery Create
          wADOQuery := TADOQuery.Create(Application);
          wADOQuery.Connection := GCCmnDMS.ADOConnection1;

          with wADOQuery do
          begin
             Close;
             Sql.Clear;
             SQL.Text := ' SELECT ACCNO, REGDTE, CONT_DTE, EDTE, CLOSE_DTE                '
                       + '   FROM GCMSVMBT                                                '
                       + '  WHERE ACCNO = ''' + CDSet1.FieldByName('ACCNO').AsString + '''';
             Open;

             if RecordCount > 0 then
             begin
                if FieldByName('CLOSE_DTE').AsString <> '' then
                begin
                    MessageDlg('해지된 계좌이거나 등록되지 않은 계좌입니다.', mtWarning, [mbOK], 0);
                    DBGrid1.SelectedField := CDSet1.FieldByName('ACCNO');
                    DBGrid1.SetFocus;
                    Abort;
                end;
             end
          end;

       finally
          Screen.Cursor := crDefault;
          wADOQuery.Destroy;
       end;
   end;
   // 2020.07.17 세미샘 요청...이미 해지된 계좌로 예금대체 결의를 생성해도 생성이 되므로, 해지된 계좌로 예금대체 시에는 팝업을 띄워달라 End...


   if (Replace(CDSet1.FieldByName('D_MONY').AsString, '0', '') = '') and
      (Replace(CDSet1.FieldByName('C_MONY').AsString, '0', '') = '') then
   begin
      MessageDlg('거래금액을 입력하십시오', mtWarning, [mbOK], 0);
      DBGrid1.SelectedField := CDSet1.FieldByName('D_MONY');
      //DBGrid1.SelectedIndex := 5;
      DBGrid1.SetFocus;
      Abort;
   end
   else
      if (Replace(CDSet1.FieldByName('D_MONY').AsString, '0', '') <> '') and
      (Replace(CDSet1.FieldByName('C_MONY').AsString, '0', '') <> '') then
   begin
      MessageDlg('차변금액이나 대변금액 하나만 등록하십시오.', mtWarning, [mbOK], 0);
      DBGrid1.SelectedField := CDSet1.FieldByName('d_mony');
      //DBGrid1.SelectedIndex := 5;
      DBGrid1.SetFocus;
      Abort;
   end;

   //   CDSet1.FieldByName('comments').AsString := ed_comments.Text;
end;

procedure TGC3130S.bbt_delClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if Trim(ed_seqno.Text) = '' then
      Exit;

   if MessageDlg('결의서를 삭제하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
      Exit;

   // 기존자료 삭제시
   if CDSet1.FieldByName('FLAG').AsString <> 'I' then
   begin
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      try
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCSLIPFT  '
            + '  where FIS_DTE = ''' + FormatDateTime('YYYYMMDD', dtp_fisdte.Date) + ''''
            + '    and SLP_CD  = ''7'''
            + '    and BIL_NO  = ''' + ed_seqno.Text + '''';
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

   CDSet1.Close;
   ClearDetail(Self, pn_data);                    // 데이터입력 판넬 Clear;
   MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
   ed_seqno.SetFocus;
end;

procedure TGC3130S.FormCreate(Sender: TObject);
begin
   with GCCmnDMS do
   begin
      CDSet01.Close;
      CDSet01.Open;
      CDSet08.Close;
      CDSet08.Open;
      CDSet09.Close;
      CDSet09.Open;
      CDSet10.Close;
      CDSet10.Open;
      CDSet18.Close;
      CDSet18.Open;
      CDSetCU.Close;
      CDSetCU.Open;
   end;

   CDSetACC.Close;
   CDSetACC.Open;

   CDSet1.Close;
   DetailEnabledChange(Self, pn_data, False);
   DetailEnabledChange(Self, pn_input, True);
   sgd_data.Cells[1, 0] := ' 전 표';
   sgd_data.Cells[2, 0] := '번';
   sgd_data.Cells[3, 0] := '호';
   sgd_data.Cells[4, 0] := '적요';
   sgd_data.Cells[5, 0] := '총결의금액';

   DBGrid1.Color := $00DADADA;                    //clSilver;
end;

procedure TGC3130S.bbt_backClick(Sender: TObject);
begin
   //해지관리 화면이 생성되어있으면 포커스 이동
   // HandleAllocated는 window handle이 존재하는지 검사한다
   if (GC3120S <> nil) and (GC3120S.HandleAllocated) then
   begin
      GC3120S.SetFocus;                           // 있으면 focus를 준다
      GC3120S.WindowState := wsNormal;
   end;
   Close;
end;

procedure TGC3130S.ed_seqnoKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      bbt_selectClick(Sender);
end;

procedure TGC3130S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   (* Enter 키를 Down시 TAB키처럼 이동함..
      (단, 계좌번호그리드는 제외함.... )    *)
   if Key = VK_RETURN then
      if ActiveControl.Handle <> sgd_accnolist.Handle then
         PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC3130S.sgd_accnolistDblClick(Sender: TObject);
begin
   //여러건의 계좌가 있을경우 그리드에서 한 례코드를 선택하면..
   //해당하는 계좌정보를 DataSet에 반영함..
   with sgd_accnolist do
   begin
      CDSet1.FieldByName('ACC_FUNDS_KND_CD').AsString := Cells[6, Row];
      CDSet1.FieldByName('ACC_SVG_CD').AsString := Cells[8, Row];
      CDSet1.FieldByName('ACC_BANK_CD').AsString := Cells[9, Row];
      CDSet1.FieldByName('ACC_SEQNO').AsString := Cells[5, Row];
      CDSet1.FieldByName('ACCT_CD').AsString := Cells[7, Row];
      sgd_accnolist.Visible := False;
      (* 계정과목 입력컬럼으로 포커스 이동 *)
      DBGrid1.SelectedField := CDSet1.FieldByName('ACCT_CD');
      DBGrid1.SetFocus;
   end;
end;

procedure TGC3130S.sgd_accnolistKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      sgd_accnolistDblClick(Sender);
end;

procedure TGC3130S.ed_deptChange(Sender: TObject);
begin
   dblCombx_dept_cd.KeyValue := ed_dept.Text;
end;

procedure TGC3130S.ed_hospiChange(Sender: TObject);
begin
   dblCombx_hospi.KeyValue := ed_hospi.Text;
end;

procedure TGC3130S.CDSet1AfterClose(DataSet: TDataSet);
begin
   fs_Rows := 0;

   //  ClearDetail(Self, pn_data);  //데이터입력 판넬 Clear;
   DetailEnabledChange(Self, pn_data, False);
   DetailEnabledChange(Self, pn_input, True);
   DBGrid1.Color := $00DADADA;                    //clSilver;

   dtp_fisdte.SetFocus;
   bbt_print.Enabled := False;
   lbl_copyacct.Visible := False;
   ed_copyacct.Visible := False;
   pn_SubJob.Enabled := False;
end;

procedure TGC3130S.CDSet1SVG_TRS_CDChange(Sender: TField);
begin
   //예금처리구분 변경되면 다음컬럼으로 이동함..
   if DBGrid1.SelectedField = CDSet1.FieldByName('svg_trs_cdnm_lk') then
      DBGrid1.SelectedField := CDSet1.FieldByName('D_MONY');
end;

procedure TGC3130S.CDSet1acct_cdnm_lkChange(Sender: TField);
begin
   //계정과목명 변경되면 다음컬럼으로 이동함..
   if DBGrid1.SelectedField = CDSet1.FieldByName('acct_cdnm_lk') then
      DBGrid1.SelectedField := CDSet1.FieldByName('SVG_TRS_CD');
end;

procedure TGC3130S.bbt_listClick(Sender: TObject);
var
   wADOQuery: TADOQuery;
   iLp: Integer;
begin
   try
      Screen.Cursor := crHourGlass;

      ClearStringGrid(sgd_Data, 2);
      CDSet1.Close;
      iLp := 1;

      // ADOQuery Create
      wADOQuery := TADOQuery.Create(Application);
      wADOQuery.Connection := GCCmnDMS.ADOConnection1;

      with wADOQuery do
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT FIS_DTE          FIS_DTE,   '
            + '        SLP_CD           SLP_CD ,   '
            + '        BIL_NO           SEQNO  ,   '
            + '        MAX(COMMENTS)    COMMENTS,  '
            + '        SUM(D_MONY)      TOT_AMT    '
            + '   FROM GCSLIPFT A                  '
            + '  WHERE FIS_DTE = ''' + FormatDateTime('YYYYMMDD', dtp_FisDte.Date) + ''''
            + '    AND SLP_CD  = ''7''             '
            + '    AND SEQNO  IN ( SELECT SEQNO    '
            + '                      FROM GCSLIPFT '
            + '                     WHERE FIS_DTE     = ''' + FormatDateTime('YYYYMMDD', dtp_FisDte.Date) + ''''
            + '                       AND SLP_CD      = ''7'' '
            + '                       AND SVG_TRS_CD >= ''0'')'
            + '  GROUP BY FIS_DTE, SLP_CD, BIL_NO  ';
         Open;
         First;

         if RecordCount > 0 then
         begin
            sgd_Data.RowCount := RecordCount + 1;
            sgd_data.Visible := True;
            sgd_data.BringToFront;
            pn_sgd_title.Visible := True;

            if (sgd_data.DefaultRowHeight * sgd_Data.RowCount + 10) <= 157 then
               sgd_data.Height := (sgd_data.DefaultRowHeight * sgd_Data.RowCount + 10);

            while not eof do
            begin
               sgd_Data.Cells[1, iLp] := FieldByName('FIS_DTE').AsString;
               sgd_Data.Cells[2, iLp] := FieldByName('SLP_CD').AsString;
               sgd_Data.Cells[3, iLp] := FieldByName('SEQNO').AsString;
               sgd_Data.Cells[4, iLp] := FieldByName('COMMENTS').AsString;
               sgd_Data.Cells[5, iLp] := FormatFloat('#,##0', To_Number(FieldByName('TOT_AMT').AsString));
               sgd_Data.Cells[6, iLp] := 'N';

               Inc(iLp);
               Next;
            end;
            sgd_Data.Row := 1;
         end
         else
            MessageDlg('해당일자에 대한 결의내역이 없습니다.', mtInformation, [mbOK], 0);
      end;

   finally
      Screen.Cursor := crDefault;
      wADOQuery.Destroy;
   end;
end;

procedure TGC3130S.sgd_DataDblClick(Sender: TObject);
begin
   dtp_fisdte.Date := StrToDate(FormatMaskText('####-##-##;0;', sgd_Data.Cells[1, sgd_Data.Row]));
   ed_slpcd.Text := sgd_Data.Cells[2, sgd_Data.Row];
   ed_seqno.Text := sgd_Data.Cells[3, sgd_Data.Row];
   sgd_data.Visible := False;
   pn_sgd_title.Visible := False;

   bbt_SelectClick(Sender);
end;

procedure TGC3130S.sgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   (* 컬럼들의 left, center, right 정렬하기 *)
   with sgd_Data.Canvas do
   begin
      FillRect(Rect);
      TW := TextWidth(sgd_Data.Cells[ACol, ARow]);

      if (ARow = 0) or (ACol = 6) then            //title행과 출력구분(6열)은 중앙 정렬
         TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_data.Cells[ACol, ARow])
      else
      begin
         if ACol = 5 then                         //결의금액는 오른쪽 정렬
            TextOut(Rect.Right - TW - 2, Rect.Top + 2, sgd_data.Cells[ACol, ARow])
         else
            TextOut(Rect.Left + 2, Rect.Top + 2, sgd_data.Cells[ACol, ARow])
      end;
   end;
end;

procedure TGC3130S.DS1DataChange(Sender: TObject; Field: TField);
var
   newDmony, newCmony: Double;
   Dsum, Csum: Double;
begin
   if (CDSet1.IsEmpty) then
      Exit;
   if (CDSet1.State = dsInsert) and (pn_data.Enabled = False) then
      Exit;

   (*차변/대변결의금액 합계를 구하기 위해서 현재 조회내용CDSet1을 Cursor로 CDSet2선언함.*)
   CDSet2.Clone(CDSet1);
   CDSet2.First;
   Dsum := 0;
   Csum := 0;

   (*조회데이터일경우는 차변.대변결의금액구하기*)
   if (Field = nil) then
   begin
      CDSet2.First;
      while not CDSet2.Eof do
      begin
         Dsum := Dsum + To_Number(CDSet2.FieldByName('D_MONY').AsString);
         Csum := Csum + To_Number(CDSet2.FieldByName('C_MONY').AsString);
         CDSet2.Next
      end;
      pn_Dsum.Caption := FormatFloat('\#,##0', Dsum);
      pn_Csum.Caption := FormatFloat('\#,##0', Csum);
      pn_rslt.Caption := FormatFloat('\#,##0', Dsum - Csum);
      Exit;
   end;

   (*신규/수정데이터일경우 차변.대변결의금액 총계 다시구하기*)
   if (Field.Name = 'CDSet1D_MONY') or (Field.Name = 'CDSet1C_MONY') then
   begin
      CDSet2.First;

      while not CDSet2.Eof do
      begin
         (* 전표수정하는 Row를 제외한 행에 대하여 차변금액,대변결의금액 구함*)
         if CDSet2.FieldByName('ROWNO').AsString <> CDSet1.FieldByName('ROWNO').AsString then
         begin
            Dsum := Dsum + To_Number(CDSet2.FieldByName('D_MONY').AsString);
            Csum := Csum + To_Number(CDSet2.FieldByName('C_MONY').AsString);
         end;
         CDSet2.Next;
      end;

      (* 현재수정한 행의 값을 차변결의금액or대변결의금액에 더해준다*)
      if Field.Name = 'CDSet1D_MONY' then
      begin
         if (Field.newValue = null) then
            newDmony := 0
         else
            newDmony := To_Number(Field.NewValue);

         pn_Dsum.Caption := FormatFloat('#,##0', Dsum + newDmony);
         pn_rslt.Caption := FormatFloat('#,##0', To_Number(pn_Dsum.Caption)
            - To_Number(pn_Csum.Caption));
      end
      else
         if Field.Name = 'CDSet1C_MONY' then
      begin
         if (Field.newValue = null) then
            newCmony := 0
         else
            newCmony := To_Number(Field.NewValue);

         pn_Csum.Caption := FormatFloat('#,##0', Csum + newCmony);
         pn_rslt.Caption := FormatFloat('#,##0', To_Number(pn_Dsum.Caption)
            - To_Number(pn_Csum.Caption));
      end;
      CDSet2.Close;
   end
      (*계좌번호 변경일경우 계좌정보찾아오기*)
   else
      if (Field.Name = 'CDSet1ACCNO') then
   begin
      dbed_acc_seqno.Text := '';
      CDSet1.FieldByName('ACCT_CD').AsString := '';

      (* mUtils.pas에 선언된 사용자 정의함수..
         계좌번호에 대하여 여러건의 계좌기본정보 존재시는
         sgd_accnolist그리드가 Visible True 된다          *)
      DisplayAccInfo(Self,
         Field.Text,
         dbed_acc_funds_knd,
         dbed_acc_svgcd,
         dbed_acc_bnkcd,
         dbed_acc_seqno,
         dbed_acc_acctcd,
         sgd_accnolist,
         FormatDateTime('YYYYMMDD', dtp_fisdte.Date),
         True);

      (*계좌에 대하여 유일한 값 존재할 경우 *)
      if (sgd_accnolist.Visible = False) and (dbed_acc_seqno.Text <> '') then
      begin
         CDSet1.FieldByName('ACC_FUNDS_KND_CD').AsString := dbed_acc_funds_knd.Text;
         CDSet1.FieldByName('ACC_SVG_CD').AsString := dbed_acc_svgcd.Text;
         CDSet1.FieldByName('ACC_BANK_CD').AsString := dbed_acc_bnkcd.Text;
         CDSet1.FieldByName('ACC_SEQNO').AsString := dbed_acc_seqno.Text;
         CDSet1.FieldByName('ACCT_CD').AsString := dbed_acc_acctcd.Text;
      end;
   end;
end;

procedure TGC3130S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if CDSet1.State = dsInActive then
      Exit;

   if pn_csum.Caption <> pn_dsum.Caption then
   begin
      MessageDlg('차변과 대변금액이 일치하지 않습니다.' + chr(13) +
         '차액 : ' + pn_rslt.Caption, mtWarning, [mbOK], 0);
      DBGrid1.SelectedField := CDSet1.FieldByName('D_MONY'); //차변금액란으로 포커스 이동
      DBGrid1.SetFocus;
      // 화면을 닫을 수 없다..
      CanClose := False;
      Abort;
   end;

   if (CDSet1.State in [dsInsert, dsEdit]) then
      case MessageDlg('ProgramID : ' + Self.Caption + chr(13) + '변경된 내용을 저장하시겠습니까?',
         mtConfirmation, [mbYes] + [mbNo] + [mbCancel], 0) of
         mrYes:
            begin
               bbt_SaveClick(Sender);
            end;
         mrCancel:
            begin
               CanClose := False;
               GC3130S.BringToFront;
               GC3130S.SetFocus;
            end;
      end;
end;

procedure TGC3130S.CDSet1NewRecord(DataSet: TDataSet);
begin
   if bbt_Save.Enabled = False then
   begin
      bbt_save.Enabled := True;
      bbt_del.Enabled := True;
   end;

   CDSet1.FieldByName('FLAG').AsString := 'I';
   CDSet1.FieldByName('COMMENTS').AsString := ed_comments.Text;
   CDSet1.FieldByName('ACCNO').AsString := ed_copyacct.Text;
   DBGrid1.SelectedField := CDSet1ACCNO;
   if not sgd_accnolist.Visible then
      DBGrid1.SetFocus
   else
      sgd_accnolist.SetFocus;
end;

procedure TGC3130S.ed_copyacctExit(Sender: TObject);
begin
   (*신규등록일경우이고 첫번째 row일경우 기본계좌를 설정함 기본계좌등록시 바로 적용*)
   if (CDSet1.RecordCount = 0) and (CDSet1.State = dsInsert) then
   begin
      if (CDSet1.FieldByName('ACCNO').AsString = '') then
         CDSet1.FieldByName('ACCNO').AsString := ed_copyacct.text;
   end;

   DBGrid1.SelectedField := CDSet1.FieldByName('ACCNO');
   DBGrid1.SetFocus;
end;

procedure TGC3130S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   (*기본계좌등록할수 있도록 표시 component Visible = True*)
   lbl_copyacct.Visible := True;
   ed_copyacct.Visible := True;
end;

procedure TGC3130S.ed_commentsExit(Sender: TObject);
begin
   (*신규등록일경우이고 첫번째 row일경우 기본계좌를 설정함 기본계좌등록시 바로 적용*)
   if (CDSet1.RecordCount = 0) and (CDSet1.State = dsInsert) then
   begin
      if (CDSet1.FieldByName('COMMENTS').AsString = '') then
         CDSet1.FieldByName('COMMENTS').AsString := ed_comments.text;
   end;
end;

procedure TGC3130S.ed_seqnoChange(Sender: TObject);
begin
   CDSet1.Close;
end;

procedure TGC3130S.dtp_fisdteChange(Sender: TObject);
begin
   CDSet1.Close;
end;

procedure TGC3130S.bbt_totprnClick(Sender: TObject);
begin
   GC3132S := TGC3132S.Create(Application);
   GC3132S.dtp_FisDte.Date := dtp_FisDte.Date;
   GC3132S.Show;
   GC3132S.SetFocus;
   GC3132S.WindowState := wsNormal;
end;

procedure TGC3130S.dblCombx_hospiClick(Sender: TObject);
begin
   ed_hospi.Text := dblCombx_hospi.KeyValue;
end;

procedure TGC3130S.dblCombx_dept_cdClick(Sender: TObject);
begin
   ed_dept.Text := dblCombx_dept_cd.KeyValue;
end;

procedure TGC3130S.bbt_AddClick(Sender: TObject);
begin
   CDSet1.Append;
end;

procedure TGC3130S.bbt_RowDelClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if CDSet1.FieldByName('ROWNO').AsString = '' then
      Exit;

   if MessageDlg('해당 전표행을 삭제하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
      Exit;

   // 기존자료 삭제시
   if CDSet1.FieldByName('FLAG').AsString <> 'I' then
   begin
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      try
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCSLIPFT  '
            + '  where FIS_DTE = ''' + FormatDateTime('YYYYMMDD', dtp_fisdte.Date) + ''''
            + '    and SLP_CD  = ''7'''
            + '    and BIL_NO  = ''' + ed_seqno.Text + ''''
            + '    and ROWNO   = ' + CDSet1.FieldByName('ROWNO').AsString;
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

procedure TGC3130S.CDSet1CalcFields(DataSet: TDataSet);
var
 i : integer;
begin
   if CDSet1.State = dsInsert then
      CDSet1.FieldByName('caRecNo').Value := CDSet1.RecordCount + 1
   else
   begin
      if CDSet1.RecNo > 0 then
         CDSet1.FieldByName('caRecNo').Value := CDSet1.RecNo
      else
         CDSet1.FieldByName('caRecNo').Value := CDSet1.RecordCount;
   end;
end;

procedure TGC3130S.sgd_accnolistExit(Sender: TObject);
begin
   sgd_accnoList.Visible := False;
end;

procedure TGC3130S.sgd_DataExit(Sender: TObject);
begin
   sgd_Data.Visible := False;
end;

procedure TGC3130S.FormShow(Sender: TObject);
begin
   dtp_fisdte.Date := StrToDate(gSysDate_1);
   fs_Rows := 0;
end;

procedure TGC3130S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC3130S.DBGrid1TitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

procedure TGC3130S.BitBtnRegClick(Sender: TObject);
begin
  // 2020.07.17 세미샘 요청...Clear →조회 후 등록하는 과정을 '신규등록' 버튼을 만들어 한번 클릭으로 입력 가능하게 해달라...
  bbt_New.Click;
  bbt_select.Click;
end;

end.
