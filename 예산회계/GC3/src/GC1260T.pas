unit GC1260T;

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
   DBCtrls,
   StdCtrls,
   ComCtrls,
   Buttons,
   ExtCtrls,
   Db,
   DBClient,
   Mask,
   Variants,
   ADODB;

type
   TGC1260S = class(TForm)
      pn_err: TPanel;
      Label5: TLabel;
      BitBtn1: TBitBtn;
      Panel1: TPanel;
      Label6: TLabel;
      Label1: TLabel;
      Label3: TLabel;
      Label2: TLabel;
      Label4: TLabel;
      stxt_sumMony: TStaticText;
      dtp_from: TDateTimePicker;
      dtp_to: TDateTimePicker;
      ed_DEPT: TEdit;
      dblcombx_dept_cd: TDBLookupComboBox;
      ed_ACCTCD: TEdit;
      dblcombx_acct_cd: TDBLookupComboBox;
      cbx_All: TCheckBox;
      BitBtnSel: TBitBtn;
      sgd_data: TStringGrid;
      Panel3: TPanel;
      bbt_RPC: TBitBtn;
      BitBtnEnd: TBitBtn;
      sgd_err: TStringGrid;
      med_Vendorcd: TMaskEdit;
      Label9: TLabel;
      Bevel1: TBevel;
      CDSet1: TADOQuery;
      CDSet1HOSPI: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1MGTNO: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1VENDOR: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1ACQ_PRC: TBCDField;
      CDSet1TEXT: TStringField;
      CDSet1DELAY_DAY: TIntegerField;
      CDSet1DELAY_MONY: TBCDField;
      Label8: TLabel;
      stxt_count: TStaticText;
      CDSet1EZTRAN: TStringField;
      bbtnDateSelector: TBitBtn;
      procedure ed_DEPTChange(Sender: TObject);
      procedure dblcombx_dept_cdClick(Sender: TObject);
      procedure ed_ACCTCDChange(Sender: TObject);
      procedure dblcombx_acct_cdClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure cbx_AllClick(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure bbt_RPCClick(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure sgd_errDrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure BitBtnEndClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure sgd_dataClick(Sender: TObject);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure FormCreate(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
   private
      { Private declarations }
      procedure displayData;
   public
      { Public declarations }
   end;

var
   GC1260S: TGC1260S;

implementation

uses GCCommon,
   mUtils,
   GCCMNDMT,
   gca_p_30;

{$R *.DFM}

procedure TGC1260S.displayData;
var
   sOldKey, sCurKey: string;
   iRowno, iCnt: Integer;
   dSumAmt: Double;
begin
   sOldKey := '';
   sCurKey := '';
   iRowno := 0;
   dSumAmt := 0;

   stxt_sumMony.Caption := '0';
   stxt_count.Caption := '0';

   ClearStringGrid(sgd_Data, 2);

   with CDSet1 do
   begin
      DisableControls;
      First;

      while not eof do
      begin
         sOldKey := CDSet1.FieldByName('FIS_DTE').AsString + CDSet1.FieldByName('MGTNO').AsString + CDSet1.FieldByName('ACCT_CD').AsString;

         if sOldKey <> sCurKey then
            iRowno := 0;

         if sgd_data.Cells[1, 1] <> '' then
            sgd_data.RowCount := sgd_data.RowCount + 1;

         iCnt := sgd_data.RowCount - 1;
         iRowno := irowno + 1;

         sgd_data.Cells[1, iCnt] := 'Y';          //전체선택으로
         sgd_data.Cells[1, iCnt] := Copy(CDSet1.FieldByName('FIS_DTE').AsString, 1, 4) + '-' +
            Copy(CDSet1.FieldByName('FIS_DTE').AsString, 5, 2) + '-' +
            Copy(CDSet1.FieldByName('FIS_DTE').AsString, 7, 2); // 입고일자
         sgd_data.Cells[2, iCnt] := CDSet1.FieldByName('MGTNO').AsString; // 관리번호
         sgd_data.Cells[3, iCnt] := IntToStr(iRowno); // 행번호
         sgd_data.Cells[4, iCnt] := CDSet1.FieldByName('COST_UNT').AsString; // 부서
         sgd_data.Cells[5, iCnt] := CDSet1.FieldByName('ACCT_CD').AsString +
            ' ' +
            CDSet1.FieldByName('ACCT_NM').AsString; // 계정과목
         sgd_data.Cells[6, iCnt] := CDSet1.FieldByName('VENDOR').AsString +
            ' ' +
            CDSet1.FieldByName('VENDOR_NM').AsString; // 거래처
         sgd_data.Cells[7, iCnt] := Format('%m', [To_Number(CDSet1.FieldByName('ACQ_PRC').AsString)]); // 취득금액
         sgd_data.Cells[8, iCnt] := CDSet1.FieldByName('TEXT').AsString; // 품명

         (*아래부분은 정보field를 가집니다.hide column *)
         sgd_data.Cells[9, iCnt] := CDSet1.FieldByName('HOSPI').AsString; // 사업장
         sgd_data.Cells[10, iCnt] := CDSet1.FieldByName('VENDOR').AsString; // 사업자등록번호
         sgd_data.Cells[11, iCnt] := IntToStr(iCnt); // 조회일련번호
         sgd_data.Cells[12, iCnt] := CDSet1.FieldByName('ACCT_CD').AsString; // 계정과목
         sgd_data.Cells[13, iCnt] := CDSet1.FieldByName('DELAY_DAY').AsString; // 지체일수
         sgd_data.Cells[14, iCnt] := CDSet1.FieldByName('DELAY_MONY').AsString; // 지체상금
         sgd_data.Cells[15, iCnt] := CDSet1.FieldByName('EZTRAN').AsString;

         dSumAmt := dSumAmt + To_number(CDSet1.FieldByName('ACQ_PRC').AsString);

         Next;
      end;
   end;

   // 합계
   stxt_sumMony.Caption := Format('%m', [dSumAmt]);

   // 총건수
   if not (CDSet1.IsEmpty) then
      stxt_count.Caption := InsertComma(IntToStr(sgd_data.RowCount - 1));
end;

procedure TGC1260S.ed_DEPTChange(Sender: TObject);
begin
   dblCombx_dept_cd.KeyValue := ed_Dept.Text;
end;

procedure TGC1260S.dblcombx_dept_cdClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_dept_cd.KeyValue;
end;

procedure TGC1260S.ed_ACCTCDChange(Sender: TObject);
begin
   dblCombx_acct_cd.KeyValue := ed_AcctCd.Text;
end;

procedure TGC1260S.dblcombx_acct_cdClick(Sender: TObject);
begin
   ed_AcctCd.Text := dblCombx_acct_cd.KeyValue;
end;

procedure TGC1260S.FormCreate(Sender: TObject);
begin
   // 부서코드
   GCCmnDMS.CDSetCU.Close;
   GCCmnDMS.CDSetCU.Open;
   // 계정코드
   GCCmnDMS.CDSetAC.Close;
   GCCmnDMS.CDSetAC.Open;
end;

procedure TGC1260S.FormShow(Sender: TObject);
begin
   sgd_data.Cells[1, 0] := '취득일자';
   sgd_data.Cells[2, 0] := '관리/계약번호';
   sgd_data.Cells[3, 0] := '행번호';
   sgd_data.Cells[4, 0] := '관리부서';
   sgd_data.Cells[5, 0] := '계정과목';
   sgd_data.Cells[6, 0] := '거래처';
   sgd_data.Cells[7, 0] := '입고금액';
   sgd_data.Cells[8, 0] := '품명';
   sgd_data.Cells[9, 0] := '사업장';

   sgd_err.Rows[0] := sgd_data.Rows[0];
   // 일자세팅
   dtp_from.Date := StrToDate(gSysDate_1);
   dtp_to.Date := StrToDate(gSysDate_1);
end;

procedure TGC1260S.cbx_AllClick(Sender: TObject);
var
   i: integer;
begin

   if cbx_All.Checked then
      for i := 1 to sgd_Data.Cols[0].Count - 1 do
         sgd_Data.Cols[0].Strings[i] := 'Y'
   else
      sgd_Data.Cols[0].Clear;
   {
      if cbx_All.Checked then
      begin
         ed_dept.Text := '';
         ed_AcctCd.Text := '';
      end;
     }
end;

procedure TGC1260S.BitBtnSelClick(Sender: TObject);
begin
   try
      showwait(1);
      Application.ProcessMessages;

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := 'SELECT C.HOSPI                   HOSPI   ,                                   ' + #13
            + '       A.ACQ_DTE                 FIS_DTE ,                                   ' + #13
            + '       A.MGTNO                   MGTNO   ,                                   ' + #13
            + '       ISNULL(A.COST_UNT,'' '')  COST_UNT,                                   ' + #13
            + '       ISNULL(A.VENDOR,'' '')    VENDOR  ,                                   ' + #13
            + '       A.VENDOR_NM               VENDOR_NM,                                  ' + #13
            + '       ISNULL(A.ACCT_CD,'' '')   ACCT_CD ,                                   ' + #13
            + '       A.ACCT_NM                 ACCT_NM ,                                   ' + #13
            + '       ISNULL(A.ACQ_PRC,0)       ACQ_PRC ,                                   ' + #13
            + '       case A.CNT WHEN 1 THEN B.MODEL_NM else B.MODEL_NM + '' 외'' + CONVERT(VARCHAR(5), A.CNT-1) + ''건'' END  TEXT, ' + #13
            + '       ISNULL(A.DELAY_DAY,0)     DELAY_DAY,                                  ' + #13
            + '       ISNULL(A.DELAY_MONY,0)    DELAY_MONY,                                 ' + #13
            + '       ISNULL(RTRIM(C.EZTRAN),''N'') EZTRAN                                  ' + #13
            + '  FROM (                                                                     ' + #13
            + '          SELECT aa.MGTNO,                          ' + #13
            + '                 aa.MODEL_NM                          ' + #13
            + '            FROM GCFXASDT aa                          ' + #13
            + '           WHERE aa.ACQ_DTE BETWEEN :iACQ_DTE1 AND :iACQ_DTE2                           ' + #13
            + '             AND aa.DEAL_DTE IS NULL                                                   ' + #13
            + '             AND aa.CAPITALYN <> ''1''                                                   ' + #13
            + '             AND EXISTS ( SELECT 1                                                     ' + #13
            + '                            FROM GCFXASDT                                              ' + #13
            + '                           WHERE MGTNO = aa.MGTNO                                      ' + #13
            + '                     HAVING MIN(SEQNO) = aa.SEQNO )                                    ' + #13
            + '          UNION ALL                                                                    ' + #13
            + '          SELECT am.MGTNO,                                                             ' + #13
            + '                 am.MODEL_NM                                                           ' + #13
            + '            FROM GCFXASDT am                                                           ' + #13
            + '           WHERE am.ACQ_DTE BETWEEN :iACQ_DTE5 AND :iACQ_DTE6                           ' + #13
            + '             AND am.DEAL_DTE IS NULL                                                   ' + #13
            + '             AND am.CAPITALYN = ''1''                                                    ' + #13
            + '             AND EXISTS ( SELECT 1                                                     ' + #13
            + '                            FROM GCFXASDT                                              ' + #13
            + '                           WHERE MGTNO = am.MGTNO                                      ' + #13
            + '                     HAVING MAX(SEQNO) = am.SEQNO )                          ' + #13
            + '       ) B,                                                                  ' + #13
            + '       (                                                                     ' + #13
            + '         SELECT A.ACQ_DTE       ACQ_DTE ,                                    ' + #13
            + '                ISNULL(SUBSTRING(A.CONT_NO,1,15), A.MGTNO)  MGTNO ,          ' + #13
            + '                B.COST_UNT      COST_UNT  ,                                  ' + #13
            + '                C.BIZSNO        VENDOR    ,                                  ' + #13
            + '                C.VENDOR_NM     VENDOR_NM ,                                  ' + #13
            + '                A.ACCT_CD       ACCT_CD   ,                                  ' + #13
            + '                D.ACCT_NM       ACCT_NM   ,                                  ' + #13
            + '                SUM(A.ACQ_PRC)  ACQ_PRC   ,                                  ' + #13
            + '                MIN(A.MGTNO)    LOW_MGTNO ,                                  ' + #13
            + '                COUNT(*)        CNT       ,                                  ' + #13
            // 변영만 선생님 요구사항 2006-12-15 : 이주희씨 일반계약건에 대해서 계약시 납품기한내에 검수된 자료에 대해서 지체상금이 발생하였다.
            // 기존에는 (납품기한 - 검수일자) 이였으나 잘못된 로직으로 판단하여 (검수일자 - 납품기한) 로 쿼리를 수정함.
            // 차이나는 일수에 대해서 음수 일경우 -1을 반환하고 0으로 처리한다. 그렇지 않은경우는 일수만큼 지체상금을 발생시킨다.
            + '	            case SIGN(ISNULL(MAX(DATEDIFF(day, ISNULL(CONVERT(DATE, E.CONT_EDTE),GETDATE()), ISNULL(CONVERT(DATE, A.ACQ_DTE),GETDATE()))), 0))                ' + #13
            + '	                 WHEN -1 THEN 0                                                                                           ' + #13
            + '	                 else ISNULL(MAX(DATEDIFF(day, ISNULL(CONVERT(DATE, E.CONT_EDTE),GETDATE()), ISNULL(CONVERT(DATE, A.ACQ_DTE),GETDATE()))), 0) END DELAY_DAY , ' + #13
            + '	            ISNULL(FLOOR(SUM(A.ACQ_PRC) *                                                                               ' + #13
            + '	              case SIGN(ISNULL(MAX(DATEDIFF(day, ISNULL(CONVERT(DATE, E.CONT_EDTE),GETDATE()), ISNULL(CONVERT(DATE, A.ACQ_DTE),GETDATE()))), 0))              ' + #13
            + '	                   WHEN -1 THEN 0                                                                                         ' + #13
           //2018.12.26까지 사용본
           // + '	                   else ISNULL(MAX(DATEDIFF(day, ISNULL(CONVERT(DATE, E.CONT_EDTE),GETDATE()), ISNULL(CONVERT(DATE, A.ACQ_DTE),GETDATE()))), 0) END * (1.5/1000)),0) DELAY_MONY ' + #13
            //2018.12.26 14:16 김혜지 쌤 0.8로 변경
            + '	                   else ISNULL(MAX(DATEDIFF(day, ISNULL(CONVERT(DATE, E.CONT_EDTE),GETDATE()), ISNULL(CONVERT(DATE, A.ACQ_DTE),GETDATE()))), 0) END * (0.8/1000)),0) DELAY_MONY ' + #13
            + '           FROM GCFXASDT A, GCFXMGDT B,                                      ' + #13
            + '               (                                                             ' + #13
            + '                  SELECT BIZSNO, VENDOR_NM, VENDOR_CD                        ' + #13
            + '                    FROM GEVNDIFT                                            ' + #13
            + '                   WHERE ISNULL(VALID, ''Y'') <> ''N''                       ' + #13
            + '               )  C,                                                         ' + #13
            + '                  GCCACCTT D, GECDCMNT E                                     ' + #13
            + '          WHERE A.ACQ_DTE BETWEEN :iACQ_DTE3 AND :iACQ_DTE4                  ' + #13
            + '            AND B.COST_UNT LIKE rtrim(:iCOST_UNT) + ''%''                    ' + #13
            + '            AND B.ACCT_CD  LIKE rtrim(:iACCT_CD) + ''%''                     ' + #13
            + '            AND A.ACCT_CD      = B.ACCT_CD                                   ' + #13
            + '            AND D.ACCT_CD      = A.ACCT_CD                                   ' + #13
            + '            AND A.VENDOR_CD   *= C.VENDOR_CD                                 ' + #13
            + '            AND E.CONT_SEND_CD =* SUBSTRING(A.CONT_NO,1,1)                   ' + #13
            + '            AND E.DEPT_CD      =* RTRIM(Str_replace(SUBSTRING(A.CONT_NO,2,5),''-'','''')) ' + #13
            + '	           AND E.YR           =* SUBSTRING(A.CONT_NO,7,4)                   ' + #13
            + '            AND E.SEQ          =* CONVERT(NUMERIC(5),SUBSTRING(A.CONT_NO,11,5)) ' + #13
            + '         GROUP BY A.ACQ_DTE, ISNULL(SUBSTRING(A.CONT_NO,1,15),A.MGTNO), B.COST_UNT, C.BIZSNO, C.VENDOR_NM, A.ACCT_CD , D.ACCT_NM ' + #13
            + '       ) A,                                                                  ' + #13
            + '         GCFXASTT C                                                          ' + #13
            + ' WHERE B.MGTNO = A.LOW_MGTNO                                                 ' + #13
            + '   AND B.MGTNO = C.MGTNO                                                     ' + #13
            + ' ORDER BY A.ACQ_DTE, A.MGTNO, A.ACCT_CD                                      ';

         Parameters.ParamByName('iACQ_DTE1').Value := DateToStr2(dtp_from.Date);
         Parameters.ParamByName('iACQ_DTE2').Value := DateToStr2(dtp_to.Date);
         Parameters.ParamByName('iACQ_DTE3').Value := DateToStr2(dtp_from.Date);
         Parameters.ParamByName('iACQ_DTE4').Value := DateToStr2(dtp_to.Date);
         Parameters.ParamByName('iACQ_DTE5').Value := DateToStr2(dtp_from.Date);
         Parameters.ParamByName('iACQ_DTE6').Value := DateToStr2(dtp_to.Date);
         Parameters.ParamByName('iCOST_UNT').Value := ed_Dept.Text;
         Parameters.ParamByName('iACCT_CD').Value := ed_AcctCd.Text;

         SQLWriter(CDSet1);

         Open;
         EnableControls;
      end;

      CDSet1.Filtered := False;
      CDSet1.Filter := '';
      if Trim(med_Vendorcd.Text) <> '' then
         CDSet1.Filter := ' VENDOR = ''' + med_VendorCd.Text + '''';
      CDSet1.Filtered := True;

      displayData;                                //데이터셋의 내용을 스트링그리드로

   finally
      HideWait;
   end;
end;

procedure TGC1260S.bbt_RPCClick(Sender: TObject);
var
   rc, iCnt, iLp: LongInt;
   vmgtno,
      vfis_dte,
      vrowno,
      vcost_unt,
      vacct_cd,
      vvendor_cd,
      vuser_id,
      vputin_mony,
      vtext,
      vhospi,
      vdelay_days,
      vdelay_mony,
      vrow,
      vErrRow,
      vEZTran: Variant;
begin
   iCnt := 0;

   if MessageDlg('고정자산 입고자료를 생성하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
      Exit;

   try
      ShowWait(001);
      Application.ProcessMessages;

      vmgtno := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
      vfis_dte := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
      vrowno := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
      vcost_unt := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
      vacct_cd := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
      vvendor_cd := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
      vuser_id := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
      vputin_mony := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
      vtext := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
      vhospi := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
      vrow := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
      vdelay_days := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
      vdelay_mony := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
      vEZTran := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);

      for iLp := 1 to sgd_data.RowCount do
      begin
         if sgd_Data.Cells[0, iLp] <> 'Y' then
            Continue;

         vmgtno[iCnt] := sgd_data.Cells[2, iLp];  // 관리번호
         vfis_dte[iCnt] := Replace(sgd_data.Cells[1, iLp], '-', ''); // 입고일자
         vrowno[iCnt] := To_Number(sgd_data.Cells[3, iLp]); // 행번호
         vcost_unt[iCnt] := sgd_data.Cells[4, iLp]; // 부서
         vacct_cd[iCnt] := sgd_data.Cells[12, iLp]; // 계정과목
         vvendor_cd[iCnt] := sgd_data.Cells[10, iLp]; // 거래처
         vuser_id[iCnt] := s_UserId;              // 등록자
         vputin_mony[iCnt] := To_Number(sgd_data.Cells[7, iLp]); // 입고금액
         vtext[iCnt] := sgd_data.Cells[8, iLp];   // 품명
         vhospi[iCnt] := sgd_data.Cells[9, iLp];  // 사업장'
         vrow[iCnt] := sgd_data.Cells[11, iLp];   // 조회일련번호
         vdelay_days[iCnt] := sgd_data.Cells[13, iLp]; // 지체일수
         vdelay_mony[iCnt] := sgd_data.Cells[14, iLp]; // 지체상금
         vEZTran[iCnt] := sgd_data.Cells[15, iLp];

         Inc(iCnt);
      end;

      // 체크된 건수가 없으면 처리하지 않는다. JJY
      if iCnt = 0 then
         Exit;

      // 서버위치 : gca_p_30.pas
      rc := gca_p_saveGCSLNPYT02(vErrRow,
         IntToStr(iCnt),
         vmgtno,
         vfis_dte,
         vrowno,
         vcost_unt,
         vacct_cd,
         vvendor_cd,
         vuser_id,
         vputin_mony,
         vtext,
         vhospi,
         vrow,
         vdelay_days,
         vdelay_mony,
         vEZTran);

      if rc > 1 then
      begin
         ClearStringGrid(sgd_err, 2);
         for iLp := 0 to (rc - 1) do
            sgd_err.Rows[iLp + 1] := sgd_data.Rows[vErrRow[iLp]];
         pn_err.BringToFront;
      end
      else
         if rc = 1 then
      begin
         MessageDlg('고정자산 입고자료를 생성하였습니다.', mtInformation, [mbOK], 0);
         BitBtnSelClick(Sender);
      end;

   finally
      HideWait;
   end;
end;

procedure TGC1260S.BitBtn1Click(Sender: TObject);
begin
   pn_err.SendToBack;
end;

procedure TGC1260S.sgd_errDrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   (* 컬럼들의 left, center, right 정렬하기 *)
   with TStringGrid(Sender).Canvas do
   begin
      FillRect(Rect);
      TW := TextWidth(TStringGrid(Sender).Cells[ACol, ARow]);

      if ARow = 0 then                            //title행은 중앙 정렬
         TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, TStringGrid(Sender).Cells[ACol, ARow])
      else
      begin
         if ACol in [3, 7] then                   //행번호,입고금액,지체상금 컬럼은 오른쪽 정렬
            TextOut(Rect.Right - TW - 2, Rect.Top + 2, TStringGrid(Sender).Cells[ACol, ARow])
         else
            if ACol in [1] then                   //입고일자 중앙정렬
            TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, TStringGrid(Sender).Cells[ACol, ARow])
         else                                     //그외는 왼쪽정렬
            TextOut(Rect.Left + 2, Rect.Top + 2, TStringGrid(Sender).Cells[ACol, ARow]);
      end;
   end;

end;

procedure TGC1260S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC1260S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1260S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC1260S := nil;
end;

procedure TGC1260S.sgd_dataClick(Sender: TObject);
begin
   //2001-06-22이창남 수정
   with sgd_Data do
   begin
      if Cells[0, Row] = 'Y' then
      begin
         Cells[0, Row] := '';
      end
      else
      begin
         Cells[0, Row] := 'Y';
      end;
   end;

end;

procedure TGC1260S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if TMaskEdit(Sender) = med_Vendorcd then
      begin
         if (CDSet1.Active) and (CDSet1.RecordCount > 0) then
         begin
            CDSet1.Filtered := False;
            CDSet1.Filter := '';

            if med_Vendorcd.Text <> '' then
            begin
               CDSet1.Filter := 'VENDOR = ''' + med_Vendorcd.Text + '''';
               CDSet1.Filtered := True;

               // 해당수표번호  자료가 없는 경우에는 조건을 푼다.
               if CDSet1.RecordCount = 0 then
               begin
                  CDSet1.Filter := '';
                  MessageDlg('[' + med_Vendorcd.Text + '] 거래처의 자료가 존재하지 않습니다.', mtInformation, [mbOK], 0);
               end;
            end;
         end
         else
         begin
            CDSet1.Filtered := True;
         end;
         // 사업자등록번호로 계속 조회가능케 한다.
         med_Vendorcd.SetFocus;
         med_Vendorcd.SelectAll;
         Exit;
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC1260S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_from, dtp_to);
end;

end.

