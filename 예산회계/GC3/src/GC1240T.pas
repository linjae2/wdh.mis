unit GC1240T;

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
   variants,
   ADODB;

type
   TGC1240S = class(TForm)
      pn_err: TPanel;
      Label5: TLabel;
      BitBtn1: TBitBtn;
      sgd_err: TStringGrid;
      Panel1: TPanel;
      Label6: TLabel;
      Label7: TLabel;
      Label1: TLabel;
      Label3: TLabel;
      Label2: TLabel;
      Label4: TLabel;
      stxt_sumMony: TStaticText;
      stxt_sumDealyMony: TStaticText;
      cbx_All: TCheckBox;
      BitBtnSel: TBitBtn;
      sgd_data: TStringGrid;
      Panel3: TPanel;
      bbt_RPC: TBitBtn;
      BitBtnEnd: TBitBtn;
      Label9: TLabel;
      dtp_from: TDateTimePicker;
      dtp_to: TDateTimePicker;
      ed_DEPT: TEdit;
      dblcombx_dept_cd: TDBLookupComboBox;
      ed_ACCTCD: TEdit;
      dblcombx_acct_cd: TDBLookupComboBox;
      med_Vendorcd: TMaskEdit;
      Bevel1: TBevel;
      CDSet1: TADOQuery;
      CDSet1PUTIN_DISNO: TStringField;
      CDSet1PUTIN_NO: TStringField;
      CDSet1COMP_YN: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1BIZSNO: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1PUTIN_MONY: TBCDField;
      CDSet1DELAY_MONY: TBCDField;
      CDSet1TEXT: TStringField;
      CDSet1CONT_EDTE: TStringField;
      CDSet1DELAY_DAY: TIntegerField;
      Label8: TLabel;
      stxt_count: TStaticText;
      CDSet1EZTRAN: TStringField;
      bbtnDateSelector: TBitBtn;
    ed_PRESI: TEdit;
    Label10: TLabel;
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
      procedure displayData;
   public
      { Public declarations }
   end;

var
  GC1240S: TGC1240S;

implementation

uses
  GCCommon, mUtils, GCCMNDMT, GC1250T, GC1210T, gca_p_30
, DebugPrint, uLoggerConst, uLogger;

{$R *.DFM}

// 엔터키

procedure TGC1240S.EnterKeyPress(Sender: TObject; var Key: Char);
begin

  if Key = #13 then begin
    if TMaskEdit(Sender) = med_Vendorcd then begin
      if (CDSet1.Active) and (CDSet1.RecordCount > 0) then begin
        CDSet1.Filtered   := False;
        CDSet1.Filter     := '';

        if med_Vendorcd.Text <> '' then begin
          CDSet1.Filter     := 'BIZSNO = ''' + med_Vendorcd.Text + '''';
          CDSet1.Filtered   := True;

          // 해당수표번호  자료가 없는 경우에는 조건을 푼다.
          if CDSet1.RecordCount = 0 then begin
            CDSet1.Filter := '';
            MessageDlg('[' + med_Vendorcd.Text + '] 거래처의 자료가 존재하지 않습니다.', mtInformation, [mbOK], 0);
          end;
        end;
      end
      else begin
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

procedure TGC1240S.displayData;
var
  sOldKey, sCurKey: string;
  iRowno, iCnt: Integer;
  dSumAmt, dDealyAmt: Double;
begin
  sOldKey := '';
  sCurKey := '';
  iRowno := 0;

  ClearStringGrid(sgd_Data, 2);
  stxt_sumMony.Caption := '0';
  stxt_sumDealyMony.Caption := '0';
  stxt_count.Caption := '0';

  with CDSet1 do begin
    DisableControls;
    First;

    while not eof do begin
      sOldKey := FieldByName('FIS_DTE').AsString + FieldByName('PUTIN_NO').AsString + FieldByName('ACCT_CD').AsString;

      if sOldKey <> sCurKey then iRowno := 0;

         if sgd_data.Cells[1, 1] <> '' then
            sgd_data.RowCount := sgd_data.RowCount + 1;

         iCnt := sgd_data.RowCount - 1;
         iRowno := irowno + 1;

         sgd_data.Cells[0, iCnt] := 'Y';          // 검수입고여부선택
         sgd_data.Cells[1, iCnt] := FieldByName('FIS_DTE').AsString; // 입고일자
         sgd_data.Cells[2, iCnt] := FieldByName('PUTIN_DISNO').AsString; // 입고번호(표시)
         sgd_data.Cells[3, iCnt] := IntToStr(iRowno); // 행번호
         sgd_data.Cells[4, iCnt] := FieldByName('COST_UNT').AsString; // 부서
         sgd_data.Cells[5, iCnt] := FieldByName('ACCT_CD').AsString + // 계정과목
         ' ' +
            FieldByName('ACCT_NM').AsString;      // 거래처
         sgd_data.Cells[6, iCnt] := FieldByName('BIZSNO').AsString +
            ' ' +
            FieldByName('VENDOR_NM').AsString;
         sgd_data.Cells[7, iCnt] := Format('%m', [To_Number(CDSet1.FieldByName('PUTIN_MONY').AsString)]); // 입고금액
         sgd_data.Cells[8, iCnt] := FormatFloat('#,##0', To_Number(CDSet1.FieldByName('DELAY_DAY').AsString)); // 지체일수
         sgd_data.Cells[9, iCnt] := Format('%m', [To_Number(CDSet1.FieldByName('DELAY_MONY').AsString)]); // 지체상금
         sgd_data.Cells[10, iCnt] := FieldByName('CONT_EDTE').AsString; // 납품지시일
         sgd_data.Cells[11, iCnt] := FieldByName('TEXT').AsString; // 품명

         // 아래부분은 정보field를 가집니다.hide column
         sgd_data.Cells[12, iCnt] := gUserHospi;  // FieldByName('HOSPI').AsString;        // 사업장
         sgd_data.Cells[13, iCnt] := FieldByName('PUTIN_NO').AsString; // 입고번호
         sgd_data.Cells[14, iCnt] := FieldByName('BIZSNO').AsString; // 사업자등록번호
         sgd_data.Cells[15, iCnt] := IntToStr(iCnt); // 조회일련번호
         sgd_data.Cells[16, iCnt] := FieldByName('ACCT_CD').AsString; // 계정과목코드
         sgd_data.Cells[17, iCnt] := FieldByName('EZTRAN').AsString; // EZ전송여부

         // 금액합계
         dSumAmt := dSumAmt + To_number(FieldByName('PUTIN_MONY').AsString);
         dDealyAmt := dDealyAmt + To_number(FieldByName('DELAY_MONY').AsString);

         Next;
      end;
   end;

   // 입고금액합계
   stxt_sumMony.Caption := Format('%m', [dSumAmt]);
   // 지체상금합계
   stxt_sumDealyMony.Caption := Format('%m', [dDealyAmt]);
   // 총건수
   if not CDSet1.IsEmpty then
      stxt_count.Caption := InsertComma(IntToStr(sgd_data.RowCount - 1));
end;

procedure TGC1240S.FormCreate(Sender: TObject);
begin
   // 부서코드
   GCCmnDMS.CDSetCU.Close;
   GCCmnDMS.CDSetCU.Open;
   // 계정코드
   GCCmnDMS.CDSetAC.Close;
   GCCmnDMS.CDSetAC.Open;
end;

procedure TGC1240S.FormShow(Sender: TObject);
begin
   sgd_data.Cells[1, 0] := '입고일자';
   sgd_data.Cells[2, 0] := '입고번호';
   sgd_data.Cells[3, 0] := '행번호';
   sgd_data.Cells[4, 0] := '부서';
   sgd_data.Cells[5, 0] := '계정과목';
   sgd_data.Cells[6, 0] := '거래처';
   sgd_data.Cells[7, 0] := '입고금액';
   sgd_data.Cells[8, 0] := '지체일수';
   sgd_data.Cells[9, 0] := '지체상금';
   sgd_data.Cells[10, 0] := '납품지시일';
   sgd_data.Cells[11, 0] := '품명';
   sgd_data.Cells[12, 0] := '사업장';

   sgd_err.Rows[0] := sgd_data.Rows[0];
   // 일자세팅
   dtp_from.Date := Date;
   dtp_to.Date := Date;
end;

procedure TGC1240S.cbx_AllClick(Sender: TObject);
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

procedure TGC1240S.BitBtnSelClick(Sender: TObject);
var
   ADOQuery1: TADOQuery;
begin

  //2019.07.15-start
  ed_PRESI.Text :='';

  if Trim(med_Vendorcd.Text) <> '' then
  begin
      ADOQuery1 := TADOQuery.Create(Self);
      ADOQuery1.Connection := GCCmnDMS.ADOConnection1;

       With ADOQuery1 Do
       Begin
       Sql.Clear;
       Sql.ADD('SELECT PRESI FROM GEVNDIFT                  ');
       Sql.ADD('WHERE BIZSNO = ''' + med_Vendorcd.Text + '''');
       Open;
       if ADOQuery1.RecordCount > 0 then
        begin
        ed_PRESI.Text := ADOQuery1.FieldByName('PRESI').AsString ;
        end;
       End;
      ADOQuery1.Close;
      ADOQuery1.Free;
  end;
  //2019.07.15-end



  try
    ShowWait(1);
    Application.ProcessMessages;

    with CDSet1 do begin
      DisableControls;
      Close;
      Sql.Clear;
      SQL.Text :=
//2015.09.24-s막음
          ' SELECT AA.PUTIN_NUM       PUTIN_DISNO,                    ' + #13
        + '        AA.PUTIN_CLS+(AA.DEPT_CD+REPLICATE('' '',5-LEN(AA.DEPT_CD)))+AA.YR+CONVERT(VARCHAR(4),AA.SEQ)   PUTIN_NO, ' + #13
        + '        ''M''              COMP_YN,                        ' + #13
        + '        AA.PUTIN_DTE       FIS_DTE,                        ' + #13
        + '        AA.DEPT_CD         COST_UNT,                       ' + #13
        + '        ISNULL(DD.BIZSNO, DD.VENDOR_CD)          BIZSNO,   ' + #13
        + '        DD.VENDOR_NM       VENDOR_NM ,                     ' + #13
        + '        AA.ACCT_CD         ACCT_CD,                        ' + #13
        + '        EE.ACCT_NM         ACCT_NM,                        ' + #13
        + '        CONVERT(INT, AA.DELAY_DAY)       DELAY_DAY,        ' + #13
        + '        AA.TOT_MONY        PUTIN_MONY,                     ' + #13
        + '        AA.DELAY_MONY      DELAY_MONY,                     ' + #13
        + '        ISNULL(RTRIM(AA.EZTRAN),''N'')          EZTRAN,    ' + #13
        + '        case AA.MTR_CNT WHEN 1 THEN ISNULL(CC.MTR_NM_KOR, CC.MTR_NM_ENG2) ' + #13
        + '                        else ISNULL(CC.MTR_NM_KOR, CC.MTR_NM_ENG2)+'' (외 ''+( CONVERT(VARCHAR(4),AA.MTR_CNT-1))+'' 건)'' END TEXT, ' + #13
        + '        FF.CONT_EDTE       CONT_EDTE                       ' + #13
        + '   FROM (                                                  ' + #13
        + '          SELECT /*+ ORDERED */                            ' + #13
        + '                 A.PUTIN_DTE           PUTIN_DTE,          ' + #13
        + '                 ''Y''                 EZTRAN,             ' + #13
        + '                 B.PUTIN_CLS           PUTIN_CLS,          ' + #13
        + '                 B.DEPT_CD             DEPT_CD,            ' + #13
        + '                 B.YR YR,                                  ' + #13
        + '                 B.SEQ                 SEQ,                ' + #13
        + '                 C.ACCT_CD             ACCT_CD,            ' + #13
        + '                 B.PUTIN_CLS+''-''+B.DEPT_CD+''-''+B.YR+''-''+CONVERT(VARCHAR(4), B.SEQ) PUTIN_NUM, ' + #13
        + '                 A.VENDOR_CD           VENDOR_CD,          ' + #13
        + '                 A.SUB_DOC_NO          SUB_DOC_NO,         ' + #13
        + '                 SUM(B.PUTIN_MONY)     TOT_MONY,           ' + #13
        + '                 MAX(A.DELAY_DAYS)     DELAY_DAY,          ' + #13
        //2018.12.26까지 사용본
        //+ '                 FLOOR(SUM(B.PUTIN_MONY) * MAX(A.DELAY_DAYS) * (1.5/1000))   DELAY_MONY, ' + #13
            //2018.12.26 14:16 김혜지 쌤 0.8로 변경
        + '                 FLOOR(SUM(B.PUTIN_MONY) * MAX(A.DELAY_DAYS) * (0.8/1000))   DELAY_MONY, ' + #13
        + '                 MIN(B.LINE_NO)        MIS_LINE_NO         ' + #13
        + '                 , COUNT(B.MTR_CD)       MTR_CNT             ' + #13
        + '            FROM GEMDPICT A, GEMDPIDT B, GEMTCDIT C      ' + #13
        + '           WHERE A.PUTIN_DTE   BETWEEN ''' + DateToStr(dtp_from.Date) + ''' AND ''' + DateToStr(dtp_to.Date) + '''' + #13
        + '             AND A.DEPT_CD     LIKE  rtrim(''' + ed_Dept.Text + ''') + ''%'' ' + #13
        + '             AND A.PUTIN_CLS   IN (''A'')                  ' + #13
        + '             AND B.PUTIN_CLS   = A.PUTIN_CLS               ' + #13
        + '             AND B.DEPT_CD     = A.DEPT_CD                 ' + #13
        + '             AND B.YR          = A.YR                      ' + #13
        + '             AND B.SEQ         = A.SEQ                     ' + #13
        + '             AND C.ACCT_CD LIKE ''%'' + rtrim(''' + ed_AcctCd.Text + ''')  ' + #13
        + '             AND C.ASSET_CLS   = B.ASSET_CLS               ' + #13
        + '             AND C.MTR_CD      = B.MTR_CD                  ' + #13
        + '             AND C.MTR_SUBCD   = B.MTR_SUBCD               ' + #13
        // 재고자산계정들만 가져와야 함. (04-12-06) + #13
        + '             AND C.ACCT_CD IN (SELECT ACCT_CD FROM GCCACCTT WHERE BUD_CD <> ''2'' AND BUD_CD <> ''4'')    ' + #13
        + '           GROUP BY A.PUTIN_DTE, B.PUTIN_CLS, B.DEPT_CD, B.YR, B.SEQ, C.ACCT_CD, A.VENDOR_CD, A.SUB_DOC_NO ' + #13
//        + '           GROUP BY A.PUTIN_DTE, B.EZTRAN, B.PUTIN_CLS, B.DEPT_CD, B.YR, B.SEQ,C.ACCT_CD, A.VENDOR_CD, A.SUB_DOC_NO ' + #13
        + '        ) AA,                                              ' + #13
        + '          GEMDPIDT  BB, GEMTCDIT  CC,                      ' + #13
        + '       (                                                   ' + #13
        + '          SELECT a.VENDOR_CD, a.VENDOR_NM, a.BIZSNO, Str_replace(b.CODNAME,''은행'','''')+'' ''+a.ACCNO ACCNO, a.PRESI, a.PHONE1 ' + #13
        + '            FROM GEVNDIFT  a, (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''107'') b ' + #13
        //+ '           WHERE ISNULL(a.VALID, ''Y'') <> ''N''           ' + #13
        //+ '             AND a.BNK_CD *= b.CCD                         ' + #13
        // 거래처 코드로 조인하기때문에 valid 체크 필요없음.
        + '           WHERE a.BNK_CD *= b.CCD                         ' + #13
        + '       ) DD,                                               ' + #13
        + '         GCCACCTT EE, GECDCMNT FF                          ' + #13
        + '  WHERE AA.PUTIN_CLS    = BB.PUTIN_CLS                     ' + #13
        + '    AND AA.DEPT_CD      = BB.DEPT_CD                       ' + #13
        + '    AND AA.YR           = BB.YR                            ' + #13
        + '    AND AA.SEQ          = BB.SEQ                           ' + #13
        + '    AND CC.ASSET_CLS    = BB.ASSET_CLS                     ' + #13
        + '    AND CC.MTR_CD       = BB.MTR_CD                        ' + #13
        + '    AND CC.MTR_SUBCD    = BB.MTR_SUBCD                     ' + #13
        + '    AND AA.VENDOR_CD   *= DD.VENDOR_CD                     ' + #13
        + '    AND AA.ACCT_CD     *= EE.ACCT_CD                       ' + #13
        + '    AND FF.CONT_SEND_CD =* SUBSTRING(AA.SUB_DOC_NO, 1,1)   ' + #13
        + '    AND FF.DEPT_CD      =* RTRIM(Str_replace(SUBSTRING(AA.SUB_DOC_NO, 2,5),''-'',''''))    ' + #13
        + '    AND FF.YR           =* SUBSTRING(AA.SUB_DOC_NO, 7,4)                                   ' + #13
        + '    AND FF.SEQ          =* CONVERT(NUMERIC(4), SUBSTRING(AA.SUB_DOC_NO,11,5))              ' + #13

        // 2016.04.18
        // 같은 입고번호에 다른 계정의 내용으로 품명 중복되는 것 수정 BY In-Jae
        + '    AND BB.LINE_NO =  MIS_LINE_NO'                                                           + #13
        //+ '    AND BB.LINE_NO =  ( SELECT MIN(F.LINE_NO)                                              ' + #13
        //+ '                          FROM GEMDPIDT F                                                  ' + #13
        //+ '                         WHERE F.PUTIN_CLS = BB.PUTIN_CLS                                  ' + #13
        //+ '                           AND F.DEPT_CD   = BB.DEPT_CD                                    ' + #13
        //+ '                           AND F.YR        = BB.YR                                         ' + #13
        //+ '                           AND F.SEQ       = BB.SEQ )                                      ' + #13
        + 'ORDER BY FIS_DTE, VENDOR_NM, PUTIN_DISNO, ACCT_CD                                          ';
//2015.09.24-e막음


        // 2016.04.18
        // 이하 김동철 작업내역 원복  By In-Jae
//2015.09.24-s new
//          ' SELECT AA.PUTIN_NUM       PUTIN_DISNO,                    ' + #13
//        + '        AA.PUTIN_CLS+(AA.DEPT_CD+REPLICATE('' '',5-LEN(AA.DEPT_CD)))+AA.YR+CONVERT(VARCHAR(4),AA.SEQ)   PUTIN_NO, ' + #13
//        + '        ''M''              COMP_YN,                        ' + #13
//        + '        AA.PUTIN_DTE       FIS_DTE,                        ' + #13
//        + '        AA.DEPT_CD         COST_UNT,                       ' + #13
//        + '        ISNULL(DD.BIZSNO, DD.VENDOR_CD)          BIZSNO,   ' + #13
//        + '        DD.VENDOR_NM       VENDOR_NM ,                     ' + #13
//        + '        AA.ACCT_CD         ACCT_CD,                        ' + #13
//        + '        EE.ACCT_NM         ACCT_NM,                        ' + #13
//        + '        CONVERT(INT, AA.DELAY_DAY)       DELAY_DAY,        ' + #13
//        + '        AA.TOT_MONY        PUTIN_MONY,                     ' + #13
//        + '        AA.DELAY_MONY      DELAY_MONY,                     ' + #13
//        + '        ISNULL(RTRIM(AA.EZTRAN),''N'')          EZTRAN,    ' + #13
//        + '        case AA.MTR_CNT WHEN 1 THEN ISNULL(CC.MTR_NM_KOR, CC.MTR_NM_ENG2) ' + #13
//        + '                        else ISNULL(CC.MTR_NM_KOR, CC.MTR_NM_ENG2)+'' (외 ''+( CONVERT(VARCHAR(4),AA.MTR_CNT-1))+'' 건)'' END TEXT, ' + #13
//        + '        FF.CONT_EDTE       CONT_EDTE                       ' + #13
//        + '   FROM (                                                  ' + #13
//        + '          SELECT /*+ ORDERED */                            ' + #13
//        + '                 A.PUTIN_DTE           PUTIN_DTE,          ' + #13
//        + '                 ''Y''                 EZTRAN,             ' + #13
//        + '                 B.PUTIN_CLS           PUTIN_CLS,          ' + #13
//        + '                 B.DEPT_CD             DEPT_CD,            ' + #13
//        + '                 B.YR YR,                                  ' + #13
//        + '                 B.SEQ                 SEQ,                ' + #13
//        + '                 C.ACCT_CD             ACCT_CD,            ' + #13
//        + '                 B.PUTIN_CLS+''-''+B.DEPT_CD+''-''+B.YR+''-''+CONVERT(VARCHAR(4), B.SEQ) PUTIN_NUM, ' + #13
//        + '                 A.VENDOR_CD           VENDOR_CD,          ' + #13
//        + '                 A.SUB_DOC_NO          SUB_DOC_NO,         ' + #13
//        + '                 SUM(B.PUTIN_MONY)     TOT_MONY,           ' + #13
//        + '                 MAX(A.DELAY_DAYS)     DELAY_DAY,          ' + #13
//        + '                 FLOOR(SUM(B.PUTIN_MONY) * MAX(A.DELAY_DAYS) * (1.5/1000))   DELAY_MONY, ' + #13
//        + '                 COUNT(B.MTR_CD)       MTR_CNT             ' + #13
//        + '                 , B.MTR_CD MTR_CD                         ' + #13 //new
//        + '            FROM GEMDPICT A, GEMDPIDT B, GEMTCDIT C      ' + #13
//        + '           WHERE A.PUTIN_DTE   BETWEEN ''' + DateToStr(dtp_from.Date) + ''' AND ''' + DateToStr(dtp_to.Date) + '''' + #13
//        + '             AND A.DEPT_CD     LIKE  rtrim(''' + ed_Dept.Text + ''') + ''%'' ' + #13
//        + '             AND A.PUTIN_CLS   IN (''A'')                  ' + #13
//        + '             AND B.PUTIN_CLS   = A.PUTIN_CLS               ' + #13
//        + '             AND B.DEPT_CD     = A.DEPT_CD                 ' + #13
//        + '             AND B.YR          = A.YR                      ' + #13
//        + '             AND B.SEQ         = A.SEQ                     ' + #13
//        + '             AND C.ACCT_CD LIKE ''%'' + rtrim(''' + ed_AcctCd.Text + ''')  ' + #13
//        + '             AND C.ACCT_CD in (''11311'', ''11312'',''11313'')           ' + #13   //new
//        + '             AND C.ASSET_CLS   = B.ASSET_CLS               ' + #13
//        + '             AND C.MTR_CD      = B.MTR_CD                  ' + #13
//        + '             AND C.MTR_SUBCD   = B.MTR_SUBCD               ' + #13
//        // 재고자산계정들만 가져와야 함. (04-12-06) + #13
//        + '             AND C.ACCT_CD IN (SELECT ACCT_CD FROM GCCACCTT WHERE BUD_CD <> ''2'' AND BUD_CD <> ''4'')    ' + #13
//        + '           GROUP BY A.PUTIN_DTE, B.PUTIN_CLS, B.DEPT_CD, B.YR, B.SEQ, C.ACCT_CD, A.VENDOR_CD, A.SUB_DOC_NO ' + #13
//        + '                 ,  B.MTR_CD                                                                               ' + #13 //new
////        + '           GROUP BY A.PUTIN_DTE, B.EZTRAN, B.PUTIN_CLS, B.DEPT_CD, B.YR, B.SEQ,C.ACCT_CD, A.VENDOR_CD, A.SUB_DOC_NO ' + #13
//        + '        ) AA,                                              ' + #13
//        + '          GEMDPIDT  BB, GEMTCDIT  CC,                      ' + #13
//        + '       (                                                   ' + #13
//        + '          SELECT a.VENDOR_CD, a.VENDOR_NM, a.BIZSNO, Str_replace(b.CODNAME,''은행'','''')+'' ''+a.ACCNO ACCNO, a.PRESI, a.PHONE1 ' + #13
//        + '            FROM GEVNDIFT  a, (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''107'') b ' + #13
//        + '           WHERE ISNULL(a.VALID, ''Y'') <> ''N''           ' + #13
//        + '             AND a.BNK_CD *= b.CCD                         ' + #13
//        + '       ) DD,                                               ' + #13
//        + '         GCCACCTT EE, GECDCMNT FF                          ' + #13
//        + '  WHERE AA.PUTIN_CLS    = BB.PUTIN_CLS                     ' + #13
//        + '    AND AA.DEPT_CD      = BB.DEPT_CD                       ' + #13
//        + '    AND AA.YR           = BB.YR                            ' + #13
//        + '    AND AA.SEQ          = BB.SEQ                           ' + #13
//        + '    AND CC.ASSET_CLS    = BB.ASSET_CLS                     ' + #13
//        + '    AND AA.MTR_CD = BB.MTR_CD                              ' + #13  //new
//        + '    AND CC.MTR_CD       = BB.MTR_CD                        ' + #13
//        + '    AND CC.MTR_SUBCD    = BB.MTR_SUBCD                     ' + #13
//        + '    AND AA.VENDOR_CD   *= DD.VENDOR_CD                     ' + #13
//        + '    AND AA.ACCT_CD     *= EE.ACCT_CD                       ' + #13
//        + '    AND FF.CONT_SEND_CD =* SUBSTRING(AA.SUB_DOC_NO, 1,1)   ' + #13
//        + '    AND FF.DEPT_CD      =* RTRIM(Str_replace(SUBSTRING(AA.SUB_DOC_NO, 2,5),''-'',''''))    ' + #13
//        + '    AND FF.YR           =* SUBSTRING(AA.SUB_DOC_NO, 7,4)                                   ' + #13
//        + '    AND FF.SEQ          =* CONVERT(NUMERIC(4), SUBSTRING(AA.SUB_DOC_NO,11,5))              ' + #13
//
//        + 'union all                                                                                  ' + #13
//
//        + ' SELECT AA.PUTIN_NUM       PUTIN_DISNO,                    ' + #13
//        + '        AA.PUTIN_CLS+(AA.DEPT_CD+REPLICATE('' '',5-LEN(AA.DEPT_CD)))+AA.YR+CONVERT(VARCHAR(4),AA.SEQ)   PUTIN_NO, ' + #13
//        + '        ''M''              COMP_YN,                        ' + #13
//        + '        AA.PUTIN_DTE       FIS_DTE,                        ' + #13
//        + '        AA.DEPT_CD         COST_UNT,                       ' + #13
//        + '        ISNULL(DD.BIZSNO, DD.VENDOR_CD)          BIZSNO,   ' + #13
//        + '        DD.VENDOR_NM       VENDOR_NM ,                     ' + #13
//        + '        AA.ACCT_CD         ACCT_CD,                        ' + #13
//        + '        EE.ACCT_NM         ACCT_NM,                        ' + #13
//        + '        CONVERT(INT, AA.DELAY_DAY)       DELAY_DAY,        ' + #13
//        + '        AA.TOT_MONY        PUTIN_MONY,                     ' + #13
//        + '        AA.DELAY_MONY      DELAY_MONY,                     ' + #13
//        + '        ISNULL(RTRIM(AA.EZTRAN),''N'')          EZTRAN,    ' + #13
//        + '        case AA.MTR_CNT WHEN 1 THEN ISNULL(CC.MTR_NM_KOR, CC.MTR_NM_ENG2) ' + #13
//        + '                        else ISNULL(CC.MTR_NM_KOR, CC.MTR_NM_ENG2)+'' (외 ''+( CONVERT(VARCHAR(4),AA.MTR_CNT-1))+'' 건)'' END TEXT, ' + #13
//        + '        FF.CONT_EDTE       CONT_EDTE                       ' + #13
//        + '   FROM (                                                  ' + #13
//        + '          SELECT /*+ ORDERED */                            ' + #13
//        + '                 A.PUTIN_DTE           PUTIN_DTE,          ' + #13
//        + '                 ''Y''                 EZTRAN,             ' + #13
//        + '                 B.PUTIN_CLS           PUTIN_CLS,          ' + #13
//        + '                 B.DEPT_CD             DEPT_CD,            ' + #13
//        + '                 B.YR YR,                                  ' + #13
//        + '                 B.SEQ                 SEQ,                ' + #13
//        + '                 C.ACCT_CD             ACCT_CD,            ' + #13
//        + '                 B.PUTIN_CLS+''-''+B.DEPT_CD+''-''+B.YR+''-''+CONVERT(VARCHAR(4), B.SEQ) PUTIN_NUM, ' + #13
//        + '                 A.VENDOR_CD           VENDOR_CD,          ' + #13
//        + '                 A.SUB_DOC_NO          SUB_DOC_NO,         ' + #13
//        + '                 SUM(B.PUTIN_MONY)     TOT_MONY,           ' + #13
//        + '                 MAX(A.DELAY_DAYS)     DELAY_DAY,          ' + #13
//        + '                 FLOOR(SUM(B.PUTIN_MONY) * MAX(A.DELAY_DAYS) * (1.5/1000))   DELAY_MONY, ' + #13
//        + '                 COUNT(B.MTR_CD)       MTR_CNT             ' + #13
//        + '            FROM GEMDPICT A, GEMDPIDT B, GEMTCDIT C      ' + #13
//        + '           WHERE A.PUTIN_DTE   BETWEEN ''' + DateToStr(dtp_from.Date) + ''' AND ''' + DateToStr(dtp_to.Date) + '''' + #13
//        + '             AND A.DEPT_CD     LIKE  rtrim(''' + ed_Dept.Text + ''') + ''%'' ' + #13
//        + '             AND A.PUTIN_CLS   IN (''A'')                  ' + #13
//        + '             AND B.PUTIN_CLS   = A.PUTIN_CLS               ' + #13
//        + '             AND B.DEPT_CD     = A.DEPT_CD                 ' + #13
//        + '             AND B.YR          = A.YR                      ' + #13
//        + '             AND B.SEQ         = A.SEQ                     ' + #13
//        + '             AND C.ACCT_CD LIKE ''%'' + rtrim(''' + ed_AcctCd.Text + ''')  ' + #13
//        + '             AND C.ACCT_CD not in (''11311'', ''11312'',''11313'')  ' + #13 //new
//        + '             AND C.ASSET_CLS   = B.ASSET_CLS               ' + #13
//        + '             AND C.MTR_CD      = B.MTR_CD                  ' + #13
//        + '             AND C.MTR_SUBCD   = B.MTR_SUBCD               ' + #13
//        // 재고자산계정들만 가져와야 함. (04-12-06) + #13
//        + '             AND C.ACCT_CD IN (SELECT ACCT_CD FROM GCCACCTT WHERE BUD_CD <> ''2'' AND BUD_CD <> ''4'')    ' + #13
//        + '           GROUP BY A.PUTIN_DTE, B.PUTIN_CLS, B.DEPT_CD, B.YR, B.SEQ, C.ACCT_CD, A.VENDOR_CD, A.SUB_DOC_NO ' + #13
////        + '           GROUP BY A.PUTIN_DTE, B.EZTRAN, B.PUTIN_CLS, B.DEPT_CD, B.YR, B.SEQ,C.ACCT_CD, A.VENDOR_CD, A.SUB_DOC_NO ' + #13
//        + '        ) AA,                                              ' + #13
//        + '          GEMDPIDT  BB, GEMTCDIT  CC,                      ' + #13
//        + '       (                                                   ' + #13
//        + '          SELECT a.VENDOR_CD, a.VENDOR_NM, a.BIZSNO, Str_replace(b.CODNAME,''은행'','''')+'' ''+a.ACCNO ACCNO, a.PRESI, a.PHONE1 ' + #13
//        + '            FROM GEVNDIFT  a, (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''107'') b ' + #13
//        + '           WHERE ISNULL(a.VALID, ''Y'') <> ''N''           ' + #13
//        + '             AND a.BNK_CD *= b.CCD                         ' + #13
//        + '       ) DD,                                               ' + #13
//        + '         GCCACCTT EE, GECDCMNT FF                          ' + #13
//        + '  WHERE AA.PUTIN_CLS    = BB.PUTIN_CLS                     ' + #13
//        + '    AND AA.DEPT_CD      = BB.DEPT_CD                       ' + #13
//        + '    AND AA.YR           = BB.YR                            ' + #13
//        + '    AND AA.SEQ          = BB.SEQ                           ' + #13
//        + '    AND CC.ASSET_CLS    = BB.ASSET_CLS                     ' + #13
//        + '    AND CC.MTR_CD       = BB.MTR_CD                        ' + #13
//        + '    AND CC.MTR_SUBCD    = BB.MTR_SUBCD                     ' + #13
//        + '    AND AA.VENDOR_CD   *= DD.VENDOR_CD                     ' + #13
//        + '    AND AA.ACCT_CD     *= EE.ACCT_CD                       ' + #13
//        + '    AND FF.CONT_SEND_CD =* SUBSTRING(AA.SUB_DOC_NO, 1,1)   ' + #13
//        + '    AND FF.DEPT_CD      =* RTRIM(Str_replace(SUBSTRING(AA.SUB_DOC_NO, 2,5),''-'',''''))    ' + #13
//        + '    AND FF.YR           =* SUBSTRING(AA.SUB_DOC_NO, 7,4)                                   ' + #13
//        + '    AND FF.SEQ          =* CONVERT(NUMERIC(4), SUBSTRING(AA.SUB_DOC_NO,11,5))              ' + #13
//        + '    AND BB.LINE_NO =  ( SELECT MIN(F.LINE_NO)                                              ' + #13
//        + '                          FROM GEMDPIDT F                                                  ' + #13
//        + '                         WHERE F.PUTIN_CLS = BB.PUTIN_CLS                                  ' + #13
//        + '                           AND F.DEPT_CD   = BB.DEPT_CD                                    ' + #13
//        + '                           AND F.YR        = BB.YR                                         ' + #13
//        + '                           AND F.SEQ       = BB.SEQ )                                      ' + #13
//        + 'ORDER BY FIS_DTE, VENDOR_NM, PUTIN_DISNO, ACCT_CD                                          ';
//
////2015.09.24-e new

//      SQL.SaveToFile('c:\'+FormatDateTime('yyyyMMddHHmisss',now)+'.sql');
     // LogWrite(TraceValue, 'TGC1240S', 'BitBtnSelClick' + CRLF + SQLDebug(CDSet1));
      SQLWriter(CDSet1);
      Open;
      EnableControls;
    end;

    // 거래처로 조회
    CDSet1.Filtered   := False;
    CDSet1.Filter     := '';
    if Trim(med_Vendorcd.Text) <> '' then CDSet1.Filter := ' BIZSNO = ''' + med_Vendorcd.Text + '''';
    CDSet1.Filtered := True;

    //데이터셋의 내용을 스트링그리드로
    displayData;
  finally
    HideWait;
  end;
end;

procedure TGC1240S.bbt_RPCClick(Sender: TObject);
var
  iCnt, iLp, rc: Integer;
  vputin_no, vfis_dte, vrowno, vcost_unt, vacct_cd
, vvendor_cd, vuser_id, vputin_mony, vdelay_days, vdelay_mony
, vtext, vcont_edte, vhospi, vrow, eztran, vErrRow: Variant;
begin
  icnt := 0;

  if MessageDlg('검수입고 자료를 생성하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then Exit;
  try
    vputin_no   := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
    vfis_dte    := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
    vrowno      := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
    vcost_unt   := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
    vacct_cd    := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
    vvendor_cd  := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
    vuser_id    := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
    vputin_mony := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
    vdelay_days := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
    vdelay_mony := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
    vtext       := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
    vcont_edte  := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
    vhospi      := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
    vrow        := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);
    eztran      := VarArrayCreate([0, sgd_data.RowCount - 1], VarOleStr);

    for iLp := 1 to sgd_data.RowCount do begin
      // 선택되지 않은것은 제외
      if (sgd_data.Cells[0, iLp] <> 'Y') then Continue;

      // Data
      vputin_no[iCnt]   := sgd_data.Cells[13, iLp];                   // 입고번호
      vfis_dte[iCnt]    := Replace(sgd_data.Cells[1, iLp], '-', '');  // 입고일자
      vrowno[iCnt]      := To_Number(sgd_data.Cells[3, iLp]);         // 행번호
      vcost_unt[iCnt]   := sgd_data.Cells[4, iLp];                    // 부서
      vacct_cd[iCnt]    := sgd_data.Cells[16, iLp];                   // 계정과목코드
      vvendor_cd[iCnt]  := sgd_data.Cells[14, iLp];                   // 거래처
      vuser_id[iCnt]    := s_UserId;                                  // 등록자
      vputin_mony[iCnt] := To_Number(sgd_data.Cells[7, iLp]);         // 입고금액
      vdelay_days[iCnt] := To_Number(sgd_data.Cells[8, iLp]);         // 지체일수
      vdelay_mony[iCnt] := To_Number(sgd_data.Cells[9, iLp]);         // 지체상금
      vcont_edte[iCnt]  := Replace(sgd_data.Cells[10, iLp], '-', ''); // 납품지시일
      vtext[iCnt]       := sgd_data.Cells[11, iLp];                   // 품명
      vhospi[iCnt]      := sgd_data.Cells[12, iLp];                   // 사업장
      vrow[iCnt]        := sgd_data.Cells[15, iLp];                   // 조회일련번호
      eztran[iCnt]      := 'Y';//sgd_data.Cells[17, iLp];                   // ez 전송여부

      Inc(iCnt);
    end;

    // 체크된 건수가 없으면 처리하지 않는다. JJY
    if iCnt = 0 then Exit;

    ShowWait(1);
    Application.ProcessMessages;

    // gca_p_30.pas
    rc := gca_p_saveGCSLNPYT(vErrRow, IntToStr(ICnt), vputin_no, vfis_dte, vrowno
                           , vcost_unt, vacct_cd, vvendor_cd, vuser_id, vputin_mony
                           , vdelay_days, vdelay_mony, vtext, vcont_edte, vhospi, vrow, eztran);
    if rc > 1 then begin
      // Display Error Grid
      ClearStringGrid(sgd_err, 2);
      for iLp := 0 to (rc - 1) do
        sgd_err.Rows[iLp + 1] := sgd_data.Rows[vErrRow[iLp]];

      pn_err.Visible := True;
      //pn_err.BringToFront;
    end else
    if rc = 1 then begin
      MessageDlg('검수입고자료가 생성되었습니다.', mtInformation, [mbOK], 0);
      BitBtnSelClick(Sender);
    end;

  finally
    HideWait;
  end;
end;

// 오류화면 닫기

procedure TGC1240S.BitBtn1Click(Sender: TObject);
begin
  pn_err.Visible := False;
  //pn_err.SendToBack;
end;

procedure TGC1240S.sgd_errDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
var
  TW: Integer;
begin
  // 컬럼들의 left, center, right 정렬하기
  with TStringGrid(Sender).Canvas do begin
    FillRect(Rect);
    TW := TextWidth(TStringGrid(Sender).Cells[ACol, ARow]);

    //title행은 중앙 정렬
    if ARow = 0 then
      TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, TStringGrid(Sender).Cells[ACol, ARow])
    else
    begin
      //행번호,입고금액,지체상금 컬럼은 오른쪽 정렬
      if ACol in [3, 7, 8, 9] then
        TextOut(Rect.Right - TW - 2, Rect.Top + 2, TStringGrid(Sender).Cells[ACol, ARow])
               //입고일자 중앙정렬
      else
        if ACol in [1] then
          TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, TStringGrid(Sender).Cells[ACol, ARow])
               //그외는 왼쪽정렬
        else
          TextOut(Rect.Left + 2, Rect.Top + 2, TStringGrid(Sender).Cells[ACol, ARow]);
      end;
   end;
end;

procedure TGC1240S.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
    PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC1240S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1240S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GC1240S := nil;
end;

procedure TGC1240S.sgd_dataClick(Sender: TObject);
begin
  if sgd_Data.Cells[0, sgd_Data.Row] = 'Y' then
    sgd_Data.Cells[0, sgd_Data.Row] := ''
  else
    sgd_Data.Cells[0, sgd_Data.Row] := 'Y';
end;

// 대체처리

procedure TGC1240S.ed_DEPTChange(Sender: TObject);
begin
  dblCombx_dept_cd.KeyValue := ed_Dept.Text;
end;

procedure TGC1240S.dblcombx_dept_cdClick(Sender: TObject);
begin
  ed_Dept.Text := dblcombx_dept_cd.KeyValue;
end;

procedure TGC1240S.ed_ACCTCDChange(Sender: TObject);
begin
  dblCombx_acct_cd.KeyValue := ed_AcctCd.Text;
end;

procedure TGC1240S.dblcombx_acct_cdClick(Sender: TObject);
begin
  ed_AcctCd.Text := dblCombx_acct_cd.KeyValue;
end;

procedure TGC1240S.bbtnDateSelectorClick(Sender: TObject);
begin
  getSearchDateRange(dtp_from, dtp_to);
end;

end.
