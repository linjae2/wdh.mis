unit GC1520T;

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
   ComCtrls,
   Grids,
   Db,
   DBClient,
   Buttons,
   DBGrids,
   ExtCtrls,
   DBCtrls,
   ADODB,
   Mask,
   MaskUtils,
   Variants;

type
   TGC1520S = class(TForm)
      DS_Pay: TDataSource;
      DS1: TDataSource;
      Panel1: TPanel;
      Label7: TLabel;
      Label1: TLabel;
      Label2: TLabel;
      Label9: TLabel;
      dtp_PyDt: TDateTimePicker;
      ed_hospi: TEdit;
      dblcombx_hospi: TDBLookupComboBox;
      combx_JobType: TComboBox;
      DBLCBoxCU1: TDBLookupComboBox;
      bbt_select: TBitBtn;
      PageControl1: TPageControl;
      ts_PayList: TTabSheet;
      DBGrid1: TDBGrid;
      Panel3: TPanel;
      Label5: TLabel;
      Label6: TLabel;
      Label4: TLabel;
      sttxt_totInWon: TStaticText;
      sttxt_CheckAmt: TStaticText;
      dtp_FisDte: TDateTimePicker;
      ts_TrsList: TTabSheet;
      DBGrid2: TDBGrid;
      Panel4: TPanel;
      Label3: TLabel;
      Label29: TLabel;
      PnlD_MONY: TPanel;
      PnlC_MONY: TPanel;
      sttxt_regdte: TPanel;
      pn_SlpNo: TPanel;
      Panel2: TPanel;
      bbt_trs: TBitBtn;
      bbt_Delete: TBitBtn;
      bbt_exit: TBitBtn;
      BitBtn1: TBitBtn;
      CDSetAC: TADOQuery;
      CDSetPay: TADOQuery;
      CDSetPayPY_DT: TStringField;
      CDSetPayPY_YYMM: TStringField;
      CDSetPayACCT_CD: TStringField;
      CDSetPayCD_YN: TStringField;
      CDSetPayTITLE: TStringField;
      CDSetPayINWON: TBCDField;
      CDSetPayPY_AMT: TBCDField;
      CDSetPayAC_AMT: TBCDField;
      CDSetPayAC_ROW: TIntegerField;
      CDSetPayCC_ACCT: TStringField;
      CDSetPayCC_AMT: TBCDField;
      CDSetPayCC_ROW: TIntegerField;
      CDSetPayDD_ACCT: TStringField;
      CDSetPayDD_AMT: TBCDField;
      CDSetPayDD_ROW: TIntegerField;
      CDSetPaySLPNO: TStringField;
      CDSetPaySLP_REGDTE: TStringField;
      CDSetPayHOSPI: TStringField;
      CDSetPayPART: TStringField;
      CDSetPayLuDD_Acct: TStringField;
      CDSetPayLuAcct_cd: TStringField;
      CDSetPayLuCC_Acct: TStringField;
      CDSetPayLuhospi: TStringField;
      CDSetPaycahospi: TStringField;
      CDSetTrs: TADOQuery;
      CDSetTrsFIS_DTE: TStringField;
      CDSetTrsSLP_CD: TStringField;
      CDSetTrsSEQNO: TStringField;
      CDSetTrsROWNO: TIntegerField;
      CDSetTrsHOSPI: TStringField;
      CDSetTrsVALID: TStringField;
      CDSetTrsDET_REQ_NO: TStringField;
      CDSetTrsBUD_AGRE_NO: TStringField;
      CDSetTrsACCT_CD: TStringField;
      CDSetTrsDEPT_CD: TStringField;
      CDSetTrsCOST_UNT: TStringField;
      CDSetTrsOCC_DTE: TStringField;
      CDSetTrsREGDTE: TStringField;
      CDSetTrsREG_USR: TStringField;
      CDSetTrsUPDT_DTE: TStringField;
      CDSetTrsUPDTPS: TStringField;
      CDSetTrsFUNDS_KND_CD: TStringField;
      CDSetTrsD_MONY: TBCDField;
      CDSetTrsC_MONY: TBCDField;
      CDSetTrsFUNDS_CD: TStringField;
      CDSetTrsRPLC_SLPNO: TStringField;
      CDSetTrsSLP_ACT_CD: TStringField;
      CDSetTrsTITLE: TStringField;
      CDSetTrsVENDOR: TStringField;
      CDSetTrsBNK_CD: TStringField;
      CDSetTrsACCNO: TStringField;
      CDSetTrsMGTNO: TStringField;
      CDSetTrsBIL_CD: TStringField;
      CDSetTrsBIL_NO: TStringField;
      CDSetTrsCUR_CD: TStringField;
      CDSetTrsEXC_RAT: TBCDField;
      CDSetTrsSDTE: TStringField;
      CDSetTrsEDTE: TStringField;
      CDSetTrsCOMMENTS: TStringField;
      CDSetTrsSVG_TRS_CD: TStringField;
      CDSetTrsMGTITEM1: TStringField;
      CDSetTrsMGTITEM2: TStringField;
      CDSetTrsMGTITEM3: TStringField;
      CDSetTrsCHECK_NO: TStringField;
      CDSetTrsFLAG: TStringField;
      CDSetTrsLuACCT_CD: TStringField;
      CDSetTrsLuHOSPI: TStringField;
      CDSetTrsCaRowNo: TIntegerField;
      sttxt_totPyAmt: TStaticText;
      CDSetTrsLuSAC: TStringField;
      BitBtnPri: TBitBtn;
      CDSetTrsLuDEPT_CD: TStringField;
      sttxt_CheckRow: TStaticText;
      CDSetPayDays: TADOQuery;
      bbtnDateSelector: TBitBtn;
      DataSource1: TDataSource;
      CDSetPayDaysPY_DT: TStringField;
      CDSetPayDaysJOBTYPE1_CD: TStringField;
      CDSetPayDaysHOSPI: TStringField;
      Panel5: TPanel;
      DBGrid3: TDBGrid;
      Panel6: TPanel;
      SpeedButton1: TSpeedButton;
      SpeedButton2: TSpeedButton;
      CDSetPayDaysJOBTYPE1_NM: TStringField;
      procedure bbt_SelectClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure ed_hospiChange(Sender: TObject);
      procedure dblcombx_hospiClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSetPayBeforePost(DataSet: TDataSet);
      procedure dtp_PyDtChange(Sender: TObject);
      procedure bbt_trsClick(Sender: TObject);
      procedure CDSetTrsCalcFields(DataSet: TDataSet);
      procedure CDSetPayAc_amtChange(Sender: TField);
      procedure CDSetPayAfterOpen(DataSet: TDataSet);
      procedure CDSetPayAfterClose(DataSet: TDataSet);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure CDSetTrsAfterOpen(DataSet: TDataSet);
      procedure CDSetPayBeforeInsert(DataSet: TDataSet);
      procedure bbt_exitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure BitBtn1Click(Sender: TObject);
      procedure CDSetPayCalcFields(DataSet: TDataSet);
      procedure FormCreate(Sender: TObject);
      procedure BitBtnPriClick(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
      procedure DBGrid3DblClick(Sender: TObject);
      procedure PayDateReload(Sender: TObject);
   private
      { Private declarations }
      fSlp_act_cd: string;
      function SaveData: LongInt;
      function openPayData(asHospi, asPart, asPyDt: string): integer;
   public
      fList, fAList: TStringList;                 // 결재라인용, 합의라인용
      fExeName: string;
   end;

var
   GC1520S: TGC1520S;

implementation

uses GCCMNDMT,
   GCCommon,
   mUtils,
   gca_p_20,
   GC8000T,
   GC1520T1,
   GC8100T;

{$R *.DFM}

(*----------------------------------------------------------------
  함수명 : SaveData
  개요   : 급여 결의저장처리
  RPC서버위치 : gca_p_20_cas  (gca_p_24.pc)
  리턴값      : Rpc Call 한 결과
------------------------------------------------------------------*)

function TGC1520S.SaveData: LongInt;
var
   rc: LongInt;
   iCnt, iRow: Integer;
   sSlpNo: string;
   vstate,
      vhospi,
      vacct_cd,
      vacct_nm,
      vcd_yn,
      vtitle,
      vac_amt,
      vac_row,
      vcc_acct,
      vcc_amt,
      vcc_row,
      vdd_acct,
      vdd_amt,
      vdd_row: Variant;
begin
   if CDSetPay.State in [dsInsert, dsEdit] then
      CDSetPay.Post;

   iRow := CDSetPay.RecordCount * 2;
   vstate := VarArrayCreate([0, iRow], VarOleStr);
   vhospi := VarArrayCreate([0, iRow], VarOleStr);
   vacct_cd := VarArrayCreate([0, iRow], VarOleStr);
   vacct_nm := VarArrayCreate([0, iRow], VarOleStr);
   vcd_yn := VarArrayCreate([0, iRow], VarOleStr);
   vtitle := VarArrayCreate([0, iRow], VarOleStr);
   vac_amt := VarArrayCreate([0, iRow], VarOleStr);
   vac_row := VarArrayCreate([0, iRow], VarOleStr);
   vcc_acct := VarArrayCreate([0, iRow], VarOleStr);
   vcc_amt := VarArrayCreate([0, iRow], VarOleStr);
   vcc_row := VarArrayCreate([0, iRow], VarOleStr);
   vdd_acct := VarArrayCreate([0, iRow], VarOleStr);
   vdd_amt := VarArrayCreate([0, iRow], VarOleStr);
   vdd_row := VarArrayCreate([0, iRow], VarOleStr);
   try

      try
         CDSetPay.DisableControls;
         CDSetPay.BeforePost := nil;
         CDSetPay.First;
         iCnt := 0;

         while not (CDSetPay.EOF) do
         begin
            if pn_SlpNo.Caption <> '' then
               vstate[iCnt] := 'U'
            else
               vstate[iCnt] := 'I';

            vhospi[icnt] := ed_Hospi.Text;
            vacct_cd[icnt] := CDSetPay.FieldByName('ACCT_CD').AsString;
            vacct_nm[iCnt] := CDSetPay.FieldByName('LUACCT_CD').AsString;
            vtitle[iCnt] := CDSetPay.FieldByName('TITLE').AsString;
            vac_row[iCnt] := CDSetPay.FieldByName('AC_ROW').AsString;
            vcc_acct[iCnt] := CDSetPay.FieldByName('CC_ACCT').AsString;
            vcc_amt[iCnt] := CDSetPay.FieldByName('CC_AMT').AsString;
            vcc_row[iCnt] := CDSetPay.FieldByName('CC_ROW').AsString;
            vdd_acct[iCnt] := CDSetPay.FieldByName('DD_ACCT').AsString;
            vdd_amt[iCnt] := CDSetPay.FieldByName('DD_AMT').AsString;
            vdd_row[iCnt] := CDSetPay.FieldByName('DD_ROW').AsString;

            // 기타의수당(511449)인 경우 차변일수도 있고 대변일수도 있다 (2004-11-04)
            if Trim(CDSetPay.FieldByName('ACCT_CD').AsString) = PAY_ECT_SUDANG_ACCTCD then
            begin

               // 차변금액과 대변금액이 모두 존재할 경우 건수를 하나 늘려줘야 한다. (2004-11-04)
               // 2005-05-19 차변 대변금액을 비교한다면서 둘다 DD_AMT만 비교를 하고 있어서 조건변경함.
               //if (CDSetPay.FieldByName('DD_AMT').AsFloat > 0) and (CDSetPay.FieldByName('DD_AMT').AsFloat > 0) then begin

               if (CDSetPay.FieldByName('CC_AMT').AsFloat > 0) and (CDSetPay.FieldByName('DD_AMT').AsFloat > 0) then
               begin
                  // 차변부터 처리한다.
                  vcd_yn[iCnt] := 'D';
                  vac_amt[iCnt] := CDSetPay.FieldByName('DD_AMT').AsString;

                  // 건수늘려서 대변을 처리한다.
                  iCnt := iCnt + 1;
                  vstate[iCnt] := 'I';
                  vhospi[icnt] := ed_Hospi.Text;
                  vacct_cd[icnt] := CDSetPay.FieldByName('ACCT_CD').AsString;
                  vacct_nm[iCnt] := CDSetPay.FieldByName('LUACCT_CD').AsString;
                  vtitle[iCnt] := CDSetPay.FieldByName('TITLE').AsString;
                  vac_row[iCnt] := CDSetPay.FieldByName('AC_ROW').AsString;
                  vcc_acct[iCnt] := CDSetPay.FieldByName('CC_ACCT').AsString;
                  vcc_amt[iCnt] := CDSetPay.FieldByName('CC_AMT').AsString;
                  vcc_row[iCnt] := CDSetPay.FieldByName('CC_ROW').AsString;
                  vdd_acct[iCnt] := CDSetPay.FieldByName('DD_ACCT').AsString;
                  vdd_amt[iCnt] := CDSetPay.FieldByName('DD_AMT').AsString;
                  vdd_row[iCnt] := CDSetPay.FieldByName('DD_ROW').AsString;

                  vcd_yn[iCnt] := 'C';
                  vac_amt[iCnt] := CDSetPay.FieldByName('CC_AMT').AsString
               end
               else
               begin
                  if CDSetPay.FieldByName('DD_AMT').AsFloat > 0 then
                  begin
                     vcd_yn[iCnt] := 'D';
                     vac_amt[iCnt] := CDSetPay.FieldByName('DD_AMT').AsString;
                  end
                  else
                     if CDSetPay.FieldByName('CC_AMT').AsFloat > 0 then
                  begin
                     vcd_yn[iCnt] := 'C';
                     vac_amt[iCnt] := CDSetPay.FieldByName('CC_AMT').AsString;
                  end;
               end;
            end
            else
            begin
               vcd_yn[iCnt] := CDSetPay.FieldByName('CD_YN').AsString;
               vac_amt[iCnt] := CDSetPay.FieldByName('AC_AMT').AsString;
            end;

            CDSetPay.Next;
            iCnt := iCnt + 1;
         end;
      finally
         CDSetPay.First;
         CDSetPay.BeforePost := CDSetPayBeforePost;
         CDSetPay.EnableControls;
      end;

      (* RPC 위치 - gca_p_20_c.pas  (gca_p_22.pc) *)
      rc := gca_p_saveGCSLPAYT(sSlpNo,
         gUserID,
         gsPAY,                                   //작성부서(원무과)
         VarToStr(DBLCBoxCU1.KeyValue),           //신청부서(복지과)
         DateToStr2(dtp_PyDt.Date),               //급여정산일
         IntToStr(combx_JobType.ItemIndex + 1),   //직종
         DateToStr2(dtp_FisDte.Date),             //지출예정일자
         CDSetPay.FieldByName('SLP_REGDTE').AsString, //전표등록일자
         Replace(pn_SlpNo.Caption, '-', ''),      //전표번호
         Replace(sttxt_CheckRow.Caption, ',', ''), //급여정산당좌예금row
         FloatToStr(To_Number(sttxt_CheckAmt.Caption)), //급여정산당좌예금금액
         icnt,                                    //총저장할 건수
         vstate,                                  //작업상태
         vhospi,                                  //사업장
         vacct_cd,                                //급여계정
         vacct_nm,                                //급여계정명
         vcd_yn,                                  //차대여부
         vtitle,                                  //적요
         vac_amt,                                 //급여회계처리액
         vac_row,                                 //급여계정row
         vcc_acct,                                //미불or충당금차변계정
         vcc_amt,                                 //미불or충당금차변계정 금액
         vcc_row,                                 //미불or충당금차변계정 row
         vdd_acct,                                //미불or충당금대변계정
         vdd_amt,                                 //미불or충당금대변계정 금액
         vdd_row);                                //미불or충당금대변계정 row

      if rc < 0 then
         MessageDlg('급여결의 전표처리 중 오류가 발생하였습니다.', mtWarning, [mbOK], 0);

      Result := rc;
   finally
      VarClear(vstate);
      VarClear(vhospi);
      VarClear(vacct_cd);
      VarClear(vacct_nm);
      VarClear(vcd_yn);
      VarClear(vtitle);
      VarClear(vac_amt);
      VarClear(vac_row);
      VarClear(vcc_acct);
      VarClear(vcc_amt);
      VarClear(vcc_row);
      VarClear(vdd_acct);
      VarClear(vdd_amt);
      VarClear(vdd_row);
   end;
end;

function TGC1520S.openPayData(asHospi, asPart, asPyDt: string): integer;
begin
   Result := 0;
   (* 1. 전표결의된 급여관리내역이 있는지 조회한다. *)
   CDSetTrs.Close;

   with CDSetPay do
   begin
      Close;

      Filter := EmptyStr;
      Filtered := False;
      // 사업장이 지정된경우만 전표번호 입력되었는지 검사.
      if not SameText(asHospi, EmptyStr) then
      begin
         Filter := 'SLPNO > '' ''';
         Filtered := True;
      end;

      Sql.Clear;
      SQL.Text := ' SELECT A.PY_DT                             PY_DT   ,                           ' + #13
         + '        A.PY_YYMM                           PY_YYMM ,                           ' + #13
         + '        A.ACCT_CD                           ACCT_CD ,                           ' + #13
         + '        (CASE WHEN A.ACCT_CD = ''' + gsGIACCT_CD + ''' THEN ''C'' ELSE ' + #13
         + '              (CASE WHEN  A.ACCT_CD = ''' + EDUCATIONROOM_CHARGE + ''' THEN ''D'' ELSE MAX(B.CD_YN) END) END) CD_YN, ' + #13
         + '        SUBSTRING(A.PY_YYMM,1,4) + ''년 '' + SUBSTRING(A.PY_YYMM,5,2) + ''월 '' + ' + #13
         + '        (CASE MAX(A.PART) WHEN ''1'' THEN ''일반직''                            ' + #13
         + '                          WHEN ''2'' THEN ''전공직''                            ' + #13
         + '                          WHEN ''3'' THEN ''교수직''                            ' + #13
         + '                          WHEN ''4'' THEN ''단시간'' END) + '' 급여 및 제수당'' TITLE ,    ' + #13
         + '        SUM(A.INWON)                        INWON   ,                           ' + #13
         + '        ISNULL(SUM(A.PY_AMT), 0)            PY_AMT  ,                           ' + #13
         + '        ISNULL(SUM(A.AC_AMT), 0)            AC_AMT  ,                           ' + #13
         + '        MAX(A.AC_ROW)                       AC_ROW  ,                           ' + #13
         + '        MAX(A.CC_ACCT)                      CC_ACCT ,                           ' + #13
         + '        ISNULL(SUM(A.CC_AMT), 0)            CC_AMT  ,                           ' + #13
         + '        MAX(A.CC_ROW)                       CC_ROW  ,                           ' + #13
         + '        MAX(A.DD_ACCT)                      DD_ACCT ,                           ' + #13
         + '        ISNULL(SUM(A.DD_AMT), 0)            DD_AMT  ,                           ' + #13
         + '        MAX(A.DD_ROW)                       DD_ROW  ,                           ' + #13
         + '        MAX(A.SLPNO)                        SLPNO   ,                           ' + #13
         + '        MAX(A.SLP_REGDTE)                   SLP_REGDTE,                         ' + #13;

      if not SameText(asHospi, EmptyStr) then
         SQL.Text := SQL.Text
            + '        MAX(A.HOSPI)                        HOSPI,                              ' + #13
      else
         SQL.Text := SQL.Text
            + '        ''*''                               HOSPI,                              ' + #13;

      SQL.Text := SQL.Text
         + '        (case MAX(A.PART) WHEN ''1'' THEN ''일반직''                            ' + #13
         + '                          WHEN ''2'' THEN ''전공직''                            ' + #13
         + '                          WHEN ''3'' THEN ''교수직''                            ' + #13
         + '                          WHEN ''4'' THEN ''단시간'' END) PART                  ' + #13
         + '   FROM GCSLPAYT A, GCCACCTT B                                                  ' + #13
         + '  WHERE A.PY_DT  LIKE rtrim(''' + asPyDt + ''') + ''%''          ' + #13
         + '    AND A.HOSPI  LIKE ''' + asHospi + '%''                     ' + #13
         + '    AND A.PART   LIKE rtrim(''' + asPart + ''')+''%'' ' + #13;

      // 전체사업장이면 전표번호 있는것만 조회한다.
      //if SameText(asHospi, EmptyStr) then
      //   SQL.Text := SQL.Text + '    AND ISNULL(RTRIM(A.SLPNO), ''0'') != ''0''                            ' + #13;

      SQL.Text := SQL.Text
         + '    AND B.ACCT_CD  = A.ACCT_CD                                                  ' + #13
         + '  GROUP BY A.PY_DT, A.GPART, A.PY_YYMM, A.ACCT_CD                                        ' + #13
         + '  ORDER BY B.CD_YN DESC, A.ACCT_CD                                              ' + #13;

      SQLWriter(CDSetPay);

      Open;
      Result := RecordCount;
   end;
end;

procedure TGC1520S.bbt_SelectClick(Sender: TObject);
var
   rc: Integer;
   sHospi, sPart, sPyDt: string;
begin

   if combx_JobType.ItemIndex = -1 then
   begin
      MessageDlg('직종을 선택하십시오', mtInformation, [mbOK], 0);
      combx_JobType.SetFocus;
      Abort;
   end;

   {
   if SameText(Trim(ed_hospi.Text), EmptyStr) then
   begin
      MessageDlg('사업장을 선택하십시오', mtInformation, [mbOK], 0);
      dblcombx_hospi.SetFocus;
      Abort;
   end;
   }

   sHospi := Trim(ed_hospi.Text);
   sPart := IntToStr(combx_JobType.ItemIndex + 1);
   sPyDt := DateToStr2(dtp_PyDt.Date);

   try
      if Sender <> nil then
      begin
         ShowWait(001);
         Application.ProcessMessages;
         PageControl1.ActivePage := ts_PayList;
      end;

      (* 전표내역이 있으면 Exit *)
      if (openPayData(sHospi, sPart, sPyDt) >= 1) then
      begin
         Exit;
      end;

      (* 2. 전표결의되지 않았으면 급여정보로 자료를 재생성한다. *)
      CDSetPay.Close;

      (* RPC위치 : gca_p_20_c.pas  (gca_p_22.pc) *)
      rc := gca_p_selGCSLPAYT(DateToStr2(dtp_PyDt.Date), Trim(ed_Hospi.Text), sPart);

      if rc = (-1403) then
         dtp_PyDt.SetFocus
      else
         if rc = 0 then
      begin
         MessageDlgTimer('급여자료 조회시 오류가 발생하였습니다.');
         Exit;
      end
      else
      begin
         with CDSetPay do
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT A.PY_DT                             PY_DT   ,                           ' + #13
               + '        A.PY_YYMM                           PY_YYMM ,                           ' + #13
               + '        A.ACCT_CD                           ACCT_CD ,                           ' + #13
               + '        (CASE WHEN A.ACCT_CD = ''' + gsGIACCT_CD + ''' THEN ''C'' ELSE ' + #13
               + '              (CASE WHEN  A.ACCT_CD = ''' + EDUCATIONROOM_CHARGE + ''' THEN ''D'' ELSE MAX(B.CD_YN) END) END) CD_YN, ' + #13
               + '        SUBSTRING(A.PY_YYMM,1,4) + ''년 '' + SUBSTRING(A.PY_YYMM,5,2) + ''월 '' + ' + #13
               + '        (CASE MAX(A.PART) WHEN ''1'' THEN ''일반직''                            ' + #13
               + '                          WHEN ''2'' THEN ''전공직''                            ' + #13
               + '                          WHEN ''3'' THEN ''교수직''                            ' + #13
               + '                          WHEN ''4'' THEN ''단시간'' END) + '' 급여 및 제수당'' TITLE ,    ' + #13
               + '        SUM(A.INWON)                        INWON   ,                           ' + #13
               + '        ISNULL(SUM(A.PY_AMT), 0)            PY_AMT  ,                           ' + #13
               + '        ISNULL(SUM(A.AC_AMT), 0)            AC_AMT  ,                           ' + #13
               + '        MAX(A.AC_ROW    )                   AC_ROW  ,                           ' + #13
               + '        MAX(A.CC_ACCT   )                   CC_ACCT ,                           ' + #13
               + '        ISNULL(SUM(A.CC_AMT), 0)            CC_AMT  ,                           ' + #13
               + '        MAX(A.CC_ROW)                       CC_ROW  ,                           ' + #13
               + '        MAX(A.DD_ACCT)                      DD_ACCT ,                           ' + #13
               + '        ISNULL(SUM(A.DD_AMT), 0)            DD_AMT  ,                           ' + #13
               + '        MAX(A.DD_ROW)                       DD_ROW  ,                           ' + #13
               + '        MAX(A.SLPNO)                        SLPNO   ,                           ' + #13
               + '        MAX(A.SLP_REGDTE)                   SLP_REGDTE,                         ' + #13
               + '        MAX(A.HOSPI)                        HOSPI,                              ' + #13
               + '        (case MAX(A.PART) WHEN ''1'' THEN ''일반직''                            ' + #13
               + '                          WHEN ''2'' THEN ''전공직''                            ' + #13
               + '                          WHEN ''3'' THEN ''교수직''                            ' + #13
               + '                          WHEN ''4'' THEN ''단시간'' END) PART                  ' + #13
               + '   FROM GCSLPAYT A, GCCACCTT B                                                  ' + #13
               + '  WHERE A.PY_DT  LIKE rtrim(''' + DateToStr2(dtp_PyDt.Date) + ''') + ''%''          ' + #13
               + '    AND A.HOSPI  LIKE rtrim(''' + sHospi + ''') + ''%''                      ' + #13
               + '    AND A.PART   LIKE rtrim(''' + sPart + ''')+''%'' ' + #13;

            // 전체사업장이면 전표번호 있는것만 조회한다. + #13
            if ed_Hospi.Text = '' then
               SQL.Text := SQL.Text + '    AND ISNULL(A.SLPNO, ''0'') != ''0''                            ' + #13;

            SQL.Text := SQL.Text
               + '    AND B.ACCT_CD  = A.ACCT_CD                                                ' + #13
               + '  GROUP BY A.PY_DT, A.GPART, A.PY_YYMM, A.ACCT_CD                                      ' + #13
               + '  ORDER BY B.CD_YN DESC, A.ACCT_CD                                            ' + #13;

            SQLWriter(CDSetPay);

            Open;
         end;
      end;

   finally
      //사업장 전체이거나 전표처리된것은  수정불가능
      DBGrid1.ReadOnly := ((sHospi = '') or (fSlp_act_cd >= '7'));

      if Sender <> nil then
         HideWait;
   end;
end;

procedure TGC1520S.FormCreate(Sender: TObject);
begin
   GCCmnDMS.CDSet04.Close;
   GCCmnDMS.CDSet04.Open;
   GCCmnDMS.CDSet07.Close;
   GCCmnDMS.CDSet07.Open;
   GCCmnDMS.CDSet18.Close;
   GCCmnDMS.CDSet18.Open;
   GCCmnDMS.CDSetCU.Close;
   GCCmnDMS.CDSetCU.Open;
   CDSetAC.Close;
   CDSetAC.Open;
end;

procedure TGC1520S.FormShow(Sender: TObject);
begin
   fExeName := Copy(Application.ExeName, Length(Application.ExeName) - 6, 3);

   dtp_PyDt.Date := StrToDate(gSysDate_1);
   dtp_FisDte.Date := StrToDate(gSysDate_1);
   PageControl1.ActivePage := ts_PayList;
   ts_TrsList.TabVisible := False;
   // 2004-09-17
   DBLCBoxCU1.KeyValue := gsPAY;                  // 예전엔 복지과.. 현재는 '총무과'로 변경함.

   dblcombx_hospi.KeyValue := '1';
   ed_hospi.Text := '1';
   combx_JobType.ItemIndex := 0;

   // 재무회계에선 급여결의관리 조회기능만 부여한다.
   bbt_Trs.Visible := (fExeName <> 'GC1');
   bbt_Delete.Visible := (fExeName <> 'GC1');
   BitBtnPri.Visible := (fExeName <> 'GC1');
   BitBtn1.Visible := (fExeName <> 'GC1');
   if (fExeName <> 'GC1') then
      DBGrid1.Options := DBGrid1.Options - [dgEditing]
   else
      DBGrid1.Options := DBGrid1.Options + [dgEditing];

end;

procedure TGC1520S.ed_hospiChange(Sender: TObject);
begin
   dblcombx_Hospi.KeyValue := ed_Hospi.Text;
end;

procedure TGC1520S.dblcombx_hospiClick(Sender: TObject);
begin
   ed_Hospi.Text := dblcombx_Hospi.KeyValue;
   CDSetPay.Close;
   CDSetTrs.Close;
end;

procedure TGC1520S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC1520S.CDSetPayBeforePost(DataSet: TDataSet);
begin
   if (CDSetPay.FieldByName('AC_AMT').AsFloat > 0) and
      (CDSetPay.FieldByName('CC_AMT').AsFloat > 0) and
      (CDSetPay.FieldByName('DD_AMT').AsFloat > 0) then
   begin
      MessageDlg('미지급비용or충당금에 대해 차변,대변금액이 모두 존재합니다.',
         mtWarning, [mbOK], 0);
      DBGrid1.SelectedField := CDSetPay.FieldByName('AC_AMT');
      Abort;
   end;

   if (CDSetPay.FieldByName('DD_AMT').AsFloat > 0) and
      (CDSetPay.FieldByName('DD_ACCT').AsString = '') then
   begin
      MessageDlg('미지급비용or충당금에 대해 차변계정과목을 입력하십시오.',
         mtWarning, [mbOK], 0);
      DBGrid1.SelectedField := CDSetPay.FieldByName('DD_ACCT');
      Abort;
   end;

   if (CDSetPay.FieldByName('CC_AMT').AsFloat > 0) and
      (CDSetPay.FieldByName('CC_ACCT').AsString = '') then
   begin
      MessageDlg('미지급비용or충당금에 대해 대변계정과목을 입력하십시오.',
         mtWarning, [mbOK], 0);
      DBGrid1.SelectedField := CDSetPay.FieldByName('CC_ACCT');
      Abort;
   end;

   if (CDSetPay.FieldByName('DD_AMT').AsFloat = 0) and
      (CDSetPay.FieldByName('DD_ACCT').AsString <> '') then
   begin
      MessageDlg('미지급비용or충당금에 대해 차변금액을 입력하십시오.',
         mtWarning, [mbOK], 0);
      DBGrid1.SelectedField := CDSetPay.FieldByName('DD_AMT');
      Abort;
   end;

   if (CDSetPay.FieldByName('CC_AMT').AsFloat = 0) and
      (CDSetPay.FieldByName('CC_ACCT').AsString <> '') then
   begin
      MessageDlg('미지급비용or충당금에 대해 대변금액을 입력하십시오.',
         mtWarning, [mbOK], 0);
      DBGrid1.SelectedField := CDSetPay.FieldByName('CC_AMT');
      Abort;
   end;

   if (CDSetPay.FieldByName('LuDD_ACCT').AsString = '') and
      (CDSetPay.FieldByName('DD_ACCT').AsString <> '') then
   begin
      MessageDlg('미지급비용or충당금에 대해 차변계정과목을 정확히입력하십시오.',
         mtWarning, [mbOK], 0);
      DBGrid1.SelectedField := CDSetPay.FieldByName('DD_ACCT');
      Abort;
   end;

   if (CDSetPay.FieldByName('LuCC_ACCT').AsString = '') and
      (CDSetPay.FieldByName('CC_ACCT').AsString <> '') then
   begin
      MessageDlg('미지급비용or충당금에 대해 대변계정과목을 정확히입력하십시오.',
         mtWarning, [mbOK], 0);
      DBGrid1.SelectedField := CDSetPay.FieldByName('CC_ACCT');
      Abort;
   end;
end;

procedure TGC1520S.dtp_PyDtChange(Sender: TObject);
begin
   dtp_FisDte.Date := dtp_PyDt.Date;
   CDSetPay.Close;
   CDSetTrs.Close;
end;

procedure TGC1520S.bbt_trsClick(Sender: TObject);
begin
   if (pn_SlpNo.Caption <> '') then
   begin
      MessageDlgTimer('이미 등록된 전표입니다.');
      Exit;
   end;

   if not (CDSetPay.Active) then
      Exit;

   try
      ShowWait(112);
      Application.ProcessMessages;

      (* 데이터 저장함수 호출 *)
      if SaveData > 0 then
      begin
         MessageDlgTimer('전표처리가 완료되었습니다.' + #13 + '전표분개내역을 확인하십시오.');
         bbt_SelectClick(nil);
         PageControl1.ActivePage := ts_TrsList;
      end;

   finally
      HideWait;
   end;
end;

procedure TGC1520S.CDSetTrsCalcFields(DataSet: TDataSet);
begin
   if CDSetTrs.RecNo > 0 then
      CDSetTrs.FieldByName('CaRowNo').Value := CDSetTrs.RecNo
   else
      CDSetTrs.FieldByName('CaRowNo').Value := CDSetTrs.RecordCount;
end;

procedure TGC1520S.CDSetPayAc_amtChange(Sender: TField);
var
   tmpCDSet: TADOQuery;
   totAcAmt: Double;
begin
   tmpCDSet := TADOQuery.Create(CDSetPay);
   try
      tmpCDSet.Clone(CDSetPay);
      tmpCDSet.First;

      totAcAmt := 0;
      while not (tmpCDSet.EOF) do
      begin
         if tmpCDSet.FieldByName('ACCT_CD').AsString <> CDSetPay.FieldByName('ACCT_CD').AsString then
         begin
            if tmpCDSet.FieldByName('CD_YN').AsString = 'D' then
               totAcAmt := totAcAmt + tmpCDSet.FieldByName('AC_AMT').AsFloat
            else
               totAcAmt := totAcAmt - tmpCDSet.FieldByName('AC_AMT').AsFloat;
         end;

         tmpCDSet.Next;
      end;

      sttxt_CheckAmt.Caption := FloatToStrF(totAcAmt + Sender.newValue, ffCurrency, 16, 0);

   finally
      tmpCDSet.Free;                              // := nil;
   end;
end;

procedure TGC1520S.CDSetPayAfterOpen(DataSet: TDataSet);
var
   tmpCDSet: TADOQuery;
   totPyAmt, totInWon: Double;
begin
   if CDSetPay.Eof then
      Exit;

   totPyAmt := 0;
   totInWon := 0;

   tmpCDSet := TADOQuery.Create(CDSetPay);
   try
      (* 총급여정산액과 급여에 대한 당좌예산 정산금액 계산하여 하단에 보여준다 *)
      tmpCDSet.Clone(CDSetPay);
      tmpCDSet.First;

      while not (tmpCDSet.EOF) do
      begin
         if tmpCDSet.FieldByName('CD_YN').AsString = 'D' then
            totInWon := totInWon + To_Number(tmpCDSet.FieldByName('INWON').AsString);

         if CDSetPay.FieldByName('SLPNO').AsString <> '' then
         begin
            if tmpCDSet.FieldByName('ACCT_CD').AsString = '11113' then
            begin
               sttxt_CheckAmt.Caption := FloatToStrF(tmpCDSet.FieldByName('AC_AMT').AsFloat, ffCurrency, 16, 0);
               sttxt_CheckRow.Caption := tmpCDSet.FieldByName('AC_ROW').AsString;
            end;
         end;

         if tmpCDSet.FieldByName('CD_YN').AsString = 'D' then
            totPyAmt := totPyAmt + tmpCDSet.FieldByName('PY_AMT').AsFloat
         else
            if tmpCDSet.FieldByName('CD_YN').AsString = 'C' then
            totPyAmt := totPyAmt - tmpCDSet.FieldByName('PY_AMT').AsFloat;

         tmpCDSet.Next;
      end;

      sttxt_totInWon.Caption := FormatFloat('#,##0', totInWon) + '명';
      sttxt_totPyAmt.Caption := FloatToStrF(totPyAmt, ffCurrency, 16, 0);
      if CDSetPay.FieldByName('SLPNO').AsString <> '' then
         pn_SlpNo.Caption := CDSetPay.FieldByName('SLPNO').DisplayText;

      if sttxt_CheckAmt.Caption = '' then
      begin
         sttxt_CheckAmt.Caption := sttxt_totPyAmt.Caption;
         Exit;
      end;

      if ed_Hospi.Text <> '' then
      begin
         //가전표테이블을 조회하는 루틴.
         CDSetTrs.DisableControls;
         CDSetTrs.Close;
         CDSetTrs.Sql.Clear;
         CDSetTrs.Sql.Text := 'select FIS_DTE,		                  '
            + ' 		  ISNULL(SLP_CD,'' '') SLP_CD,  '
            + '  		  SEQNO,	                      '
            + '  		  ROWNO,		                    '
            + '  		  HOSPI,                        '
            + '  		  VALID,                        '
            + '  		  DET_REQ_NO	,	                '
            + '  		  BUD_AGRE_NO	,	                '
            + '  		  ACCT_CD	,	                    '
            + ' 		  ISNULL(DEPT_CD,'' '') DEPT_CD,'
            + '  		  ISNULL(COST_UNT,'' '') COST_UNT,'
            + '  		  OCC_DTE	,	                    '
            + '  		  REGDTE	,	                    '
            + '  		  REG_USR	,	                    '
            + '  		  UPDT_DTE,	                    '
            + '  		  UPDTPS,	                      '
            + '  		  ISNULL(FUNDS_KND_CD,'' '') FUNDS_KND_CD, '
            + '  		  ISNULL(D_MONY,0)  D_MONY,	    '
            + '  		  ISNULL(C_MONY,0)  C_MONY,	    '
            + '  		  ISNULL(FUNDS_CD,'' '') FUNDS_CD, '
            + '  		  RPLC_SLPNO,	                  '
            + '  		  SLP_ACT_CD,                   '
            + '  		  TITLE	,                       '
            + '  		  ISNULL(VENDOR,'' '') VENDOR,  '
            + '  		  ISNULL(BNK_CD,'' '') BNK_CD,  '
            + '  		  ACCNO	,                       '
            + '  		  MGTNO	,                       '
            + '  		  BIL_CD,                       '
            + '  		  BIL_NO	,                     '
            + '  		  CUR_CD	,                     '
            + '  		  EXC_RAT	,                     '
            + '  		  SDTE	,                       '
            + '  		  EDTE	,                       '
            + '  		  COMMENTS,                     '
            + '  		  SVG_TRS_CD,                   '
            + '  		  MGTITEM1,	                    '
            + '  		  MGTITEM2,                     '
            + '  		  MGTITEM3,                     '
            + '       CHECK_NO,                     '
            + '  		  '' '' 	FLAG                  '
            + '  from GCPSLPFT                      '
            + ' where REGDTE  = ''' + CDSetPay.FieldByName('SLP_REGDTE').AsString + ''' '
            + '   and	SLP_CD  = ''' + Copy(CDSetPay.FieldByName('SLPNO').AsString, 9, 1) + ''' '
            + '   and	SEQNO   = ''' + Copy(CDSetPay.FieldByName('SLPNO').AsString, 10, 3) + ''' '
            + '   and FIS_DTE LIKE ''' + Copy(CDSetPay.FieldByName('SLPNO').AsString, 1, 8) + '%'' '
            + '   and	DEPT_CD LIKE ''' + gsPAY + '%'' '
            + ' order by FIS_DTE, SLP_CD, SEQNO, ROWNO';

         SQLWriter(CDSetTrs);

         CDSetTrs.Open;
         CDSetTrs.EnableControls;
         CDSetTrs.Last;
         // 전표만 삭제하고 급여내역은 있는 경우 전표번호를 지운다.
         if CDSetTrs.RecordCount = 0 then
            pn_SlpNo.Caption := '';
         pn_SlpNo.Visible := True;
      end;

   finally
      tmpCDSet.Free;

      if not (CDSetPay.EOF) then
      begin
         CDSetPay.Filtered := False;
         if CDSetPay.Filter <> '' then
            CDSetPay.Filter := CDSetPay.Filter + ' and ';
         CDSetPay.Filter := CDSetPay.Filter + 'ACCT_CD <> ''11113''';
         CDSetPay.Filtered := True;
         DBGrid1.SetFocus;
         DBGrid1.SelectedField := CDSetPay.FieldByName('AC_AMT');
      end;

      bbt_Trs.Enabled := ((CDSetPay.RecordCount > 0) and (ed_Hospi.Text <> ''));
      ts_TrsList.TabVisible := (CDSetTrs.ACtive) and ((CDSetTrs.RecordCount > 0) and (ed_Hospi.Text <> ''));
      bbt_Delete.Enabled := (CDSetTrs.ACtive) and ((CDSetTrs.RecordCount > 0) and (ed_Hospi.Text <> ''));
   end;
end;

procedure TGC1520S.CDSetPayAfterClose(DataSet: TDataSet);
begin
   pn_SlpNo.Caption := '';
   sttxt_totInWon.Caption := '';
   sttxt_totPyAmt.Caption := '';
   sttxt_CheckAmt.Caption := '';
   sttxt_CheckRow.Caption := '';
   dtp_FisDte.Enabled := True;
   bbt_Delete.Enabled := False;
   bbt_Trs.Enabled := False;
   ts_TrsList.TabVisible := False;

   CDSetPay.Filtered := False;
   CDSetPay.Filter := '';
   CDSetPay.Filtered := True;
   fSlp_act_cd := '1';
end;

procedure TGC1520S.bbt_DeleteClick(Sender: TObject);
var
   wQuery: TADOQuery;
begin
   if (not CDSetTrs.Active) or (CDSetTrs.RecordCount = 0) then
      exit;

   if CDSetTrs.FieldByName('SLP_ACT_CD').AsString > '1' then
   begin
      MessageDlg('이미 처리된 전표입니다. 삭제할 수 없습니다.', mtWarning, [mbOK], 0);
      Exit;
   end;

   if MessageDlg('급여결의내역을 전체 삭제하시겠습니까 ?', mtConfirmation, [mbYes] + [mbNO], 0) = mrNo then
      Exit;

   wQuery := TADOQuery.Create(Application);
   wQuery.Connection := GCCmnDMS.ADOConnection1;
   begin_work(wQuery);

   try
      wQuery.SQL.Clear;
      wQuery.SQL.Text := ' delete GCSLPAYT  '
         + '  where PY_DT = ''' + CDSetPay.FieldByName('PY_DT').AsString + ''''
         + '    and PART  = ''' + IntToStr(combx_JobType.ItemIndex + 1) + ''''
         + '    and HOSPI LIKE rtrim(''' + ed_Hospi.Text + ''') + ''%''           ';
      wQuery.ExecSQL;

      wQuery.SQL.Clear;
      wQuery.SQL.Text := ' delete GCPSLPFT  '
         + '  where REGDTE  = ''' + CDSetPay.FieldByName('SLP_REGDTE').AsString + ''''
         + '    and SLP_CD  = ''' + Copy(CDSetPay.FieldByName('SLPNO').AsString, 9, 1) + ''''
         + '    and SEQNO   = ''' + Copy(CDSetPay.FieldByName('SLPNO').AsString, 10, 3) + ''''
         + '    and HOSPI LIKE rtrim(''' + ed_Hospi.Text + ''') + ''%''           ';
      wQuery.ExecSQL;

   except
      on E: Exception do
      begin
         rollback_work(wQuery);
         wQuery.Destroy;
         MessageDlgTimer('삭제중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
         Exit;
      end;
   end;

   commit_work(wQuery);
   wQuery.Destroy;

   MessageDlg('급여결의가 삭제되었습니다', mtInformation, [mbOK], 0);
   CDSetPay.Close;
   CDSetTrs.Close;
end;

procedure TGC1520S.CDSetTrsAfterOpen(DataSet: TDataSet);
var
   tmpCDSet: TADOQuery;
   totAmt: Double;
begin
   if CDSetTrs.Eof then
      Exit;

   tmpCDSet := TADOQuery.Create(CDSetTrs);
   try

      fSlp_act_cd := CDSetTrs.FieldByName('SLP_ACT_CD').AsString;

      (* 가전표 차변/대변 합계 구하기 *)
      tmpCDSet.Clone(CDSetTrs);
      tmpCDSet.First;
      totAmt := 0;

      while not (tmpCDSet.Eof) do
      begin
         totAmt := totAmt + tmpCDSet.FieldByName('D_MONY').AsFloat;
         tmpCDSet.Next;
      end;

      dtp_FisDte.Enabled := False;
      sttxt_Regdte.Caption := CDSetTrs.FieldByName('REGDTE').DisplayText;
      pnlD_Mony.Caption := FloatToStrF(totAmt, ffCurrency, 16, 0);
      pnlC_Mony.Caption := FloatToStrF(totAmt, ffCurrency, 16, 0);

   finally
      tmpCDSet.Free;
   end;
end;

procedure TGC1520S.CDSetPayBeforeInsert(DataSet: TDataSet);
begin
   Abort;                                         //신규등록불가능
end;

procedure TGC1520S.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1520S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC1520S := nil;
end;

procedure TGC1520S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if not (CDSetPay.State in [dsInsert, dsEdit]) then
      Exit;

   case MessageDlg('급여정산내역에 대한 회계처리내역이 변경되었습니다.' + chr(13) +
      '수정사항을 저장하시겠습니까?', mtConfirmation, [mbYes] + [mbNo] + [mbCancel], 0) of

      mrYes:
         if SaveData <= 0 then
            CanClose := False;
      mrCancel: CanClose := False;
   end;

   if CanClose = False then
      DBGrid1.SetFocus;
end;

procedure TGC1520S.BitBtn1Click(Sender: TObject);
begin
   if (not CDSetPay.Active) or (CDSetPay.RecordCount = 0) then
      exit;
   CDSToExcel(CDSetPay);
end;

procedure TGC1520S.CDSetPayCalcFields(DataSet: TDataSet);
begin
   if dblcombx_hospi.Text <> '' then
      CDSetPay.FieldByName('CaHospi').AsString := dblcombx_hospi.Text
   else
      CDSetPay.FieldByName('CaHospi').AsString := '전체';
end;

procedure TGC1520S.BitBtnPriClick(Sender: TObject);
var
   wDateFrom: TDateTime;
   sDateFrom: string;
begin
   // 급여지출결의서 출력은 지출경의 요청서 관리화면에서 조회하여 출력하도록
   // 지출결의 요청화면만 띄워준다.
   CreateChildForm(TForm(GC8100S), TGC8100S);

   with GC8100S do
   begin
      RBtnReg.Checked := True;

      sDateFrom := Copy(pn_SlpNo.Caption, 1, 8);
      sDateFrom := FormatMaskText('####-##-##;0;', sDateFrom);

      if not TryStrToDate(sDateFrom, wDateFrom) then
      begin
         MessageDlgTimer('급여결의 요청서 번호가 잘못되었습니다.');
         Exit;
      end;

      Dtp_Start.Date := wDateFrom;
      Dtp_End.Date := wDateFrom;

      Med_StNo.Text := Copy(pn_SlpNo.Caption, 10, 3);
      Med_EdNo.Text := Copy(pn_SlpNo.Caption, 10, 3);

      Edt_Dept.Text := gsPAY;

      BitBtnSel.Click;
   end;

   {
      if (not CDSetTrs.Active) or (CDSetTrs.RecordCount = 0) then
         exit;

      // 걸재라인을 세팅한다.
      try
         fList := TStringList.Create;
         fAList := TStringList.Create;

         GC8000S := TGC8000S.Create(Application);
         GC8000S.ShowModal;
         // 결재라인을 세팅.
         for i := 0 to GC8000S.LSB_Line.Items.Count - 1 do
         begin
            fList.Add(GC8000S.LSB_Line.Items[i]);
         end;
         // 합의라인을 세팅.
         for i := 0 to GC8000S.LSB_Agre.Items.Count - 1 do
         begin
            fAList.Add(GC8000S.LSB_Agre.Items[i]);
         end;

      finally
         GC8000S.Free;
      end;

      try
         // 레포트화면생성 (낱장출력)
         Application.CreateForm(TGC1520S1, GC1520S1);

         GC1520S1.fLIST := TStringList.Create;
         GC1520S1.fALIST := TStringList.Create;

         for i := 0 to fLIST.Count - 1 do
         begin
            GC1520S1.fList.Add(fLIST.Strings[i]);
         end;

         for i := 0 to fALIST.Count - 1 do
         begin
            GC1520S1.fAList.Add(fALIST.Strings[i]);
         end;

         CDSetTrs.DisableControls;
         CDSetTrs.First;

         with GC1520S1 do
         begin
            QRL_Hospi.Caption := CDSetTrs.FieldByName('LuHOSPI').AsString;
            Qrl_Dept.Caption := CDSetTrs.FieldByName('LuDEPT_CD').AsString;
            // Title 처리
            if CDSetTrs.Locate('ACCT_CD', '11291', [loCaseInsensitive]) then
               PHeader.Caption := '전도금지출예정서'
            else
               PHeader.Caption := '지출결의요청서';
            QRl_SheetNo.Caption := CDSetTrs.FieldByName('FIS_DTE').AsString + '-' +
               '2' + '-' +
               CDSetTrs.FieldByName('SEQNO').AsString;
            if CDSetTrs.FieldByName('DET_REQ_NO').Value = '' then
            begin
               QRLabel14.Caption := '';
               QRL_GAEYAK.Caption := '';
            end
            else
            begin
               QRL_GAEYAK.Caption := CDSetTrs.FieldByName('DET_REQ_NO').AsString;
            end;

            QRL_DrSum.Caption := Trim(PnlD_MONY.Caption);
            QRL_CrSum.Caption := Trim(PnlC_MONY.Caption);

            //작성년월일
            wFisDte := CDSetTrs.FieldByName('REGDTE').AsString;
            QRL_DTE.Caption := Copy(wFisDte, 1, 4) + '-' + Copy(wFisDte, 5, 2) + '-' + Copy(wFisDte, 7, 2);
            // 적요
            QRL_TITLE.Caption := CDSetTrs.FieldByName('TITLE').AsString;
            //금액
            QRL_Mony.Caption := '金' + To_KorNumber(StrToFloat(DeleteComma(Trim(PnlD_MONY.Caption)))) + '원정'
               + '(' + Trim(PnlC_MONY.Caption) + ')';

            QRl_VendorNm.Caption := CDSetTrs.FieldByName('VENDOR').AsString;
            QRL_Name.Caption := CDSetTrs.FieldByName('COMMENTS').AsString;

            QuickRep1.Preview;
         end;

      finally
         GC1520S1 := nil;
         GC1520S1.Free;
         fList.Free;
         fAList.Free;
         CDSetTrs.EnableControls;
         CDSetTrs.Last;
      end;
   }
end;

procedure TGC1520S.bbtnDateSelectorClick(Sender: TObject);
begin
   Panel5.Visible := not Panel5.Visible;

   with CDSetPayDays do
   begin
      Close;
      SQL.Clear;
      SQL.Add('      SELECT DISTINCT A.PY_DT, ');
      SQL.Add('        A.JOBTYPE1_CD, ');
      SQL.Add('        (CASE WHEN A.JOBTYPE1_CD = ''1'' THEN ''1. 일반직'' ');
      SQL.Add('              WHEN A.JOBTYPE1_CD = ''2'' THEN ''2. 전공의'' ');
      SQL.Add('              WHEN A.JOBTYPE1_CD = ''3'' THEN ''3. 교수직'' ');
      SQL.Add('              WHEN A.JOBTYPE1_CD = ''4'' THEN ''4. 단시간'' ELSE A.JOBTYPE1_CD END) JOBTYPE1_NM, ');
      SQL.Add('        (CASE WHEN A.COST_UNT_CD IN (SELECT CD.DEPT_CD FROM CCDEPART CD WHERE ''' + DEPART_IMSANG_CD + ''' IN (CD.DEPT_CD, CD.SUP_DEPT_CD)) THEN ''2'' ELSE ''1'' END) HOSPI ');
      SQL.Add('  FROM GBMOSALT A ');
      SQL.Add('  WHERE A.PY_DT LIKE ''' + FormatDateTime('yyyyMM%', dtp_PyDt.Date) + '''');
   end;

   CDSetPayDays.Active := Panel5.Visible

end;

procedure TGC1520S.DBGrid3DblClick(Sender: TObject);
begin
   try
      dtp_PyDt.DateTime := StrToDateTime(FormatMaskText('####-##-##;0;', CDSetPayDays.FieldByName('PY_DT').AsString));
      combx_JobType.ItemIndex := CDSetPayDays.FieldByName('JOBTYPE1_CD').AsInteger - 1;
      ed_hospi.Text := CDSetPayDays.FieldByName('HOSPI').AsString;
      dblcombx_hospi.KeyValue := CDSetPayDays.FieldByName('HOSPI').AsString;

      bbt_select.Click;
   except
      dtp_PyDt.DateTime := now;
   end;

   CDSetPayDays.Close;

   Panel5.Visible := False;
end;

procedure TGC1520S.PayDateReload(Sender: TObject);
begin
   dtp_PyDt.Date := incMonth(dtp_PyDt.Date, TSpeedButton(Sender).Tag);

   with CDSetPayDays do
   begin
      Close;
      SQL.Clear;
      SQL.Add('      SELECT DISTINCT A.PY_DT, ');
      SQL.Add('        A.JOBTYPE1_CD, ');
      SQL.Add('        (CASE WHEN A.JOBTYPE1_CD = ''1'' THEN ''1. 일반직'' ');
      SQL.Add('              WHEN A.JOBTYPE1_CD = ''2'' THEN ''2. 전공의'' ');
      SQL.Add('              WHEN A.JOBTYPE1_CD = ''3'' THEN ''3. 교수직'' ');
      SQL.Add('              WHEN A.JOBTYPE1_CD = ''4'' THEN ''4. 단시간'' ELSE A.JOBTYPE1_CD END) JOBTYPE1_NM, ');
      SQL.Add('        (case WHEN A.COST_UNT_CD in (SELECT CD.DEPT_CD FROM CCDEPART CD WHERE ''' + DEPART_IMSANG_CD + ''' in (CD.DEPT_CD, CD.SUP_DEPT_CD)) then ''2'' ELSE ''1'' END) HOSPI ');
      SQL.Add('  FROM GBMOSALT A ');
      SQL.Add('  WHERE A.PY_DT LIKE ''' + FormatDateTime('yyyyMM%', dtp_PyDt.Date) + '''');

      Open;
   end;
end;

end.

