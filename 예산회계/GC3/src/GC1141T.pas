(*=============================================================================
   시스템  명 : 일반관리-재무회계
   작  성  일 : 1999
   작  성  자 : 이창남
   프로그램명 : GC1142S 월말입원의료수익 대체
   관련 TABLE : GCSLPWNT, GCSLIPFT
   개      요 : 월말 외래의료수익현황 조회, 결의
   사용 RPC   : <DA서버 : gca_d_02.sql, gca_d_03.sql>
                1. gca_sel_GCSLPWNT  - (EP_Statst의 SelectRPC-gca_d_02)
                2. gca_sel_GCSLIPFT2 - (EP_Trs의 SelectRpc   -gca_d_03)

               <PC서버 : gca_p_20_c.pas  (gca_p_28.pc)
                1. gca_p_saveGCSLPWNT02 - 월말입원의료수익결의 저장
                2. gca_p_delGCSLPWNT02  - 일일입원의료수익결의 삭제
                3. gca_p_selGCSLPWNT    - 일일의료수입결의 기초데이터(원무데이터) Load
   특기  사항 : 사업장 전체일 경우는 결의된 내역만 조회가능하고. 결의처리는 불가능하다.
   수  정  일 :
   수  정  자 : 이창남
   수정  내용 :
 =============================================================================*)
unit GC1141T;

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
   ComCtrls,
   StdCtrls,
   Buttons,
   DBCtrls,
   ExtCtrls,
   Variants,
   ADODB;

type
   TGC1141S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      ps_Data: TPageControl;
      ts_List: TTabSheet;
      ts_Trs: TTabSheet;
      pn_SlpNo: TPanel;
      Label4: TLabel;
      DBGrid5: TDBGrid;
      Panel20: TPanel;
      Label6: TLabel;
      Label9: TLabel;
      PnlD_MONY: TPanel;
      PnlC_MONY: TPanel;
      sttxt_regdte: TPanel;
      DS_Trs: TDataSource;
      DS_List: TDataSource;
      DBGrid1: TDBGrid;
      DBGrid2: TDBGrid;
      bbt_trs: TBitBtn;
      bbt_Delete: TBitBtn;
      bbt_exit: TBitBtn;
      Panel4: TPanel;
      sttxt_amount14: TStaticText;
      sttxt_amount13: TStaticText;
      sttxt_amount12: TStaticText;
      sttxt_amount11: TStaticText;
      sttxt_amount10: TStaticText;
      sttxt_amount16: TStaticText;
      sttxt_amount15: TStaticText;
      Panel5: TPanel;
      sttxt_amount01: TStaticText;
      sttxt_amount02: TStaticText;
      sttxt_amount20: TStaticText;
      sttxt_amount03: TStaticText;
      sttxt_disamt: TStaticText;
      Label2: TLabel;
      bbt_print1: TBitBtn;
      BitBtn1: TBitBtn;
      Label1: TLabel;
      dtp_FisMonth: TDateTimePicker;
      Label7: TLabel;
      dtp_FisDte: TDateTimePicker;
      ed_Hospi: TEdit;
      Label5: TLabel;
      dblcombx_hospi: TDBLookupComboBox;
      bbt_select: TBitBtn;
      CDSetList: TADOQuery;
      CDSetListACCUTYPE: TStringField;
      CDSetListACCT_CD: TStringField;
      CDSetListACCUTYPE_NM: TStringField;
      CDSetListAMOUNT01: TBCDField;
      CDSetListITEMTYPE02: TStringField;
      CDSetListAMOUNT02: TBCDField;
      CDSetListROWNO02: TBCDField;
      CDSetListITEMTYPE03: TStringField;
      CDSetListAMOUNT03: TBCDField;
      CDSetListROWNO03: TBCDField;
      CDSetListDISAMT: TBCDField;
      CDSetListITEMTYPE10: TStringField;
      CDSetListAMOUNT10: TBCDField;
      CDSetListROWNO10: TBCDField;
      CDSetListITEMTYPE11: TStringField;
      CDSetListAMOUNT11: TBCDField;
      CDSetListROWNO11: TBCDField;
      CDSetListITEMTYPE12: TStringField;
      CDSetListAMOUNT12: TBCDField;
      CDSetListROWNO12: TBCDField;
      CDSetListITEMTYPE13: TStringField;
      CDSetListAMOUNT13: TBCDField;
      CDSetListROWNO13: TBCDField;
      CDSetListITEMTYPE14: TStringField;
      CDSetListAMOUNT14: TBCDField;
      CDSetListROWNO14: TBCDField;
      CDSetListITEMTYPE15: TStringField;
      CDSetListAMOUNT15: TBCDField;
      CDSetListROWNO15: TBCDField;
      CDSetListITEMTYPE16: TStringField;
      CDSetListAMOUNT16: TBCDField;
      CDSetListROWNO16: TBCDField;
      CDSetListITEMTYPE20: TStringField;
      CDSetListAMOUNT20: TBCDField;
      CDSetListROWNO20: TBCDField;
      CDSetListCadate: TStringField;
      CDSetListcahospi: TStringField;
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
      CDSetTrsCaRowNo: TIntegerField;
      CDSetTrsLuACCT_CD: TStringField;
      CDSetTrsLuHOSPI: TStringField;
      procedure bbt_selectClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure dtp_FisMonthChange(Sender: TObject);
      procedure CDSetListBeforeInsert(DataSet: TDataSet);
      procedure CDSetListamount02SetText(Sender: TField; const Text: string);
      procedure CDSetListamount20SetText(Sender: TField; const Text: string);
      procedure CDSetListamount10SetText(Sender: TField; const Text: string);
      procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBGrid2KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_trsClick(Sender: TObject);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure CDSetListAfterClose(DataSet: TDataSet);
      procedure CDSetListAfterOpen(DataSet: TDataSet);
      procedure CDSetTrsAfterOpen(DataSet: TDataSet);
      procedure bbt_exitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure CDSetTrsCalcFields(DataSet: TDataSet);
      procedure ed_HospiChange(Sender: TObject);
      procedure dblcombx_hospiClick(Sender: TObject);
      procedure dtp_FisMonthKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_print1Click(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure CDSetListCalcFields(DataSet: TDataSet);
      procedure FormCreate(Sender: TObject);
   private
      { Private declarations }
      sAcctItem03: array[5111..5119] of string;
      procedure DisplaySummary;
   public
      { Public declarations }
   end;
var
   GC1141S: TGC1141S;

implementation

{$R *.DFM}

uses GCCommon,
   mUtils,
   GCCMNDMT,
   GC1141B,
   gca_p_20,
   gca_p_40;

procedure TGC1141S.DisplaySummary;
var
   tmpCDSet: TADOQuery;
   totAmt01, totAmt02,
      totAmt03, totAmt10,
      totAmt11, totAmt12,
      totAmt13, totAmt14,
      totAmt15, totAmt16,
      totDisAmt, totAmt20: Double;
begin
   try
      tmpCDSet := nil;
      totAmt01 := 0;
      totAmt02 := 0;
      totAmt03 := 0;
      totAmt10 := 0;
      totAmt11 := 0;
      totAmt12 := 0;
      totAmt13 := 0;
      totAmt14 := 0;
      totAmt15 := 0;
      totAmt16 := 0;
      totDisAmt := 0;
      totAmt20 := 0;

      tmpCDSet := TADOQuery.Create(Application);
      tmpCDSet.Clone(CDSetList);
      tmpCDSet.First;
      while not (tmpCDSet.Eof) do
      begin
         totAmt01 := totAmt01 + tmpCDSet.FieldByName('AMOUNT01').AsFloat;
         totAmt02 := totAmt02 + tmpCDSet.FieldByName('AMOUNT02').AsFloat;
         totAmt03 := totAmt03 + tmpCDSet.FieldByName('AMOUNT03').AsFloat;
         totAmt10 := totAmt10 + tmpCDSet.FieldByName('AMOUNT10').AsFloat;
         totAmt11 := totAmt11 + tmpCDSet.FieldByName('AMOUNT11').AsFloat;
         totAmt12 := totAmt12 + tmpCDSet.FieldByName('AMOUNT12').AsFloat;
         totAmt13 := totAmt13 + tmpCDSet.FieldByName('AMOUNT13').AsFloat;
         totAmt14 := totAmt14 + tmpCDSet.FieldByName('AMOUNT14').AsFloat;
         totAmt15 := totAmt15 + tmpCDSet.FieldByName('AMOUNT15').AsFloat;
         totAmt16 := totAmt16 + tmpCDSet.FieldByName('AMOUNT16').AsFloat;
         totDisAmt := totDisAmt + tmpCDSet.FieldByName('DISAMT').AsFloat;
         totAmt20 := totAmt20 + tmpCDSet.FieldByName('AMOUNT20').AsFloat;

         tmpCDSet.Next;
      end;
   finally
      tmpCDSet := nil;
      sttxt_Amount01.Caption := FormatFloat('#,##0', totAmt01);
      sttxt_Amount02.Caption := FormatFloat('#,##0', totAmt02);
      sttxt_Amount03.Caption := FormatFloat('#,##0', totAmt03);
      sttxt_Amount10.Caption := FormatFloat('#,##0', totAmt10);
      sttxt_Amount11.Caption := FormatFloat('#,##0', totAmt11);
      sttxt_Amount12.Caption := FormatFloat('#,##0', totAmt12);
      sttxt_Amount13.Caption := FormatFloat('#,##0', totAmt13);
      sttxt_Amount14.Caption := FormatFloat('#,##0', totAmt14);
      sttxt_Amount15.Caption := FormatFloat('#,##0', totAmt15);
      sttxt_Amount16.Caption := FormatFloat('#,##0', totAmt16);
      sttxt_disAmt.Caption := FormatFloat('#,##0', totDisAmt);
      sttxt_Amount20.Caption := FormatFloat('#,##0', totAmt20);
   end;
end;

procedure TGC1141S.bbt_selectClick(Sender: TObject);
var
   rc: LongInt;
   sErrMsg: string;

   // 일일의료수익현황조회

   procedure SelectList;
   begin
      with CDSetList do
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT ACCUTYPE                                    ACCUTYPE,                       '
            + '        CASE ACCUTYPE WHEN ''01'' THEN ''41110''                                    '
            + '                      WHEN ''02'' THEN ''41120''                                    '
            + '                      WHEN ''03'' THEN ''41130''                                    '
            + '                      WHEN ''04'' THEN ''41140''                                    '
            + '                      WHEN ''05'' THEN ''41150''                                    '
            + '                      WHEN ''06'' THEN ''41160''                                    '
            + '                      WHEN ''07'' THEN ''41171''                                    '
            + '                      WHEN ''08'' THEN ''41179''                                    '
            + '                      ELSE ACCUTYPE  END            ACCT_CD,                        '
            + '        CASE ACCUTYPE WHEN ''01'' THEN ''일반환자''                                 '
            + '                      WHEN ''02'' THEN ''선택진료''                                 '
            + '                      WHEN ''03'' THEN ''건강보험''                                 '
            + '                      WHEN ''04'' THEN ''의료급여''                                 '
            + '                      WHEN ''05'' THEN ''자동차보험''                               '
            + '                      WHEN ''06'' THEN ''산재환자''                                 '
            + '                      WHEN ''07'' THEN ''학구환자''                                 '
            + '                      WHEN ''08'' THEN ''기타환자''                                 '
            + '                      ELSE ACCUTYPE  END            ACCUTYPE_NM,                    '
            + '        SUM( CASE ITEMTYPE WHEN ''02'' THEN AMOUNT                                  '
            + '                           WHEN ''20'' THEN AMOUNT                                  '
            + '                           ELSE 0 END )             AMOUNT01,                       '
            + '        ''02''                                      ITEMTYPE02,                     '
            + '        SUM( CASE ITEMTYPE WHEN ''02'' THEN AMOUNT                                  '
            + '                           ELSE 0 END )             AMOUNT02,                       '
            + '        MAX( CASE ITEMTYPE WHEN ''02'' THEN ROWNO                                   '
            + '                           ELSE 0 END )             ROWNO02,                        '
            + '        ''03''                                      ITEMTYPE03,                     '
            + '        SUM( CASE ITEMTYPE WHEN ''03'' THEN AMOUNT                                  '
            + '                           ELSE ( CASE SUBSTRING(ITEMTYPE,1,1) WHEN ''1'' THEN (-1)*ISNULL(AMOUNT,0) '
            + '                                  ELSE 0 END ) END) AMOUNT03,                       '
            + '        MAX( CASE ITEMTYPE WHEN ''03'' THEN ROWNO                                   '
            + '                           ELSE 0 END )             ROWNO03,                        '
            + '        SUM( CASE SUBSTRING(ITEMTYPE,1,1) WHEN ''1'' THEN AMOUNT                    '
            + '                                          ELSE 0 END )    DISAMT,                   '
            + '        ''10''                                      ITEMTYPE10,                     '
            + '        SUM( CASE ITEMTYPE WHEN ''10'' THEN AMOUNT                                  '
            + '                           ELSE 0 END )             AMOUNT10,                       '
            + '        MAX( CASE ITEMTYPE WHEN ''10'' THEN ROWNO                                   '
            + '                           ELSE 0 END )             ROWNO10,                        '
            + '        ''11''                                      ITEMTYPE11,                     '
            + '        SUM( CASE ITEMTYPE WHEN ''11'' THEN AMOUNT                                  '
            + '                           ELSE 0 END )             AMOUNT11,                       '
            + '        MAX( CASE ITEMTYPE WHEN ''11'' THEN ROWNO                                   '
            + '                           ELSE 0 END )             ROWNO11,                        '
            + '        ''12''                                      ITEMTYPE12,                     '
            + '        SUM( CASE ITEMTYPE WHEN ''12'' THEN AMOUNT                                  '
            + '                           ELSE 0 END )             AMOUNT12,                       '
            + '        MAX( CASE ITEMTYPE WHEN ''12'' THEN ROWNO                                   '
            + '                           ELSE 0 END )             ROWNO12,                        '
            + '        ''13''                                      ITEMTYPE13,                     '
            + '        SUM( CASE ITEMTYPE WHEN ''13'' THEN AMOUNT                                  '
            + '                           ELSE 0 END )             AMOUNT13,                       '
            + '        MAX( CASE ITEMTYPE WHEN ''13'' THEN ROWNO                                   '
            + '                           ELSE 0 END )             ROWNO13,                        '
            + '        ''14''                                      ITEMTYPE14,                     '
            + '        SUM( CASE ITEMTYPE WHEN ''14'' THEN AMOUNT                                  '
            + '                           ELSE 0 END )             AMOUNT14,                       '
            + '        MAX( CASE ITEMTYPE WHEN ''14'' THEN ROWNO                                   '
            + '                           ELSE 0 END )             ROWNO14,                        '
            + '        ''15''                                      ITEMTYPE15,                     '
            + '        SUM( CASE ITEMTYPE WHEN ''15'' THEN AMOUNT                                  '
            + '                           ELSE 0 END )             AMOUNT15,                       '
            + '        MAX( CASE ITEMTYPE WHEN ''15'' THEN ROWNO                                   '
            + '                           ELSE 0 END )             ROWNO15,                        '
            + '        ''16''                                      ITEMTYPE16,                     '
            + '        SUM( CASE ITEMTYPE WHEN ''16'' THEN AMOUNT                                  '
            + '                           ELSE 0 END )             AMOUNT16,                       '
            + '        MAX( CASE ITEMTYPE WHEN ''16'' THEN ROWNO                                   '
            + '                           ELSE 0 END )             ROWNO16,                        '
            + '        ''20''                                      ITEMTYPE20,                     '
            + '        SUM( CASE ITEMTYPE WHEN ''20'' THEN AMOUNT                                  '
            + '                           ELSE 0 END )             AMOUNT20,                       '
            + '        MAX( CASE ITEMTYPE WHEN ''20'' THEN ROWNO                                   '
            + '                           ELSE 0 END )             ROWNO20                         '
            + '  FROM GCSLPWNT                                                                     '
            + ' WHERE FIS_DTE   = ''' + DateToStr2(dtp_FisDte.Date) + '''                          '
            + '   AND WORKTYPE  = ''03''                                                           '
            + '   AND HOSPI LIKE rtrim(''' + ed_Hospi.Text + ''') || ''%''                             '
            + ' GROUP BY ACCUTYPE                                                                  ';
         Open;
      end;
   end;
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      (*1. 전표결의된 내역이 있는지 filter *)
      CDSetList.Filtered := False;
      CDSetList.Filter := 'SLPNO > ''0'' ';
      CDSetList.Filtered := True;

      SelectList;

      if (ed_Hospi.Text <> '') and (CDSetList.Eof) then
      begin
         (*2-1. filter해제 *)
         CDSetList.Filtered := False;
         CDSetList.Filter := '';
         CDSetList.Filtered := True;

         (*2-2. 원무정보로 기초데이터 Load   *)
         rc := gca_p_selGCSLPWNT(DateToStr2(dtp_FisDte.Date),
            Copy(DateToStr2(dtp_FisMonth.Date), 1, 6) + '01',
            GetLastDate(dtp_FisMonth.Date),
            ed_Hospi.Text,
            '03',                                 //입원
            gUserID);

         if rc > 0 then
            SelectList;
      end;

   finally
      Hidewait;
   end;
end;

procedure TGC1141S.FormShow(Sender: TObject);
begin
   ps_Data.ActivePage := ts_List;
   dtp_FisMonth.Date := StrToDate(gSysDate);
   dtp_FisDte.Date := StrToDate2(GetLastDate(dtp_FisMonth.Date));

   if DayOfWeek(dtp_Fisdte.Date) = 1 then
      dtp_FisDte.Date := dtp_FisDte.Date - 1;

   sAcctItem03[5111] := '11411';
   sAcctItem03[5112] := '11412';
   sAcctItem03[5113] := '11413';
   sAcctItem03[5114] := '11414';
   sAcctItem03[5115] := '11415';
   sAcctItem03[5116] := '11416';
   sAcctItem03[5117] := '';
   sAcctItem03[5118] := '';
   sAcctItem03[5119] := '11419';
end;

procedure TGC1141S.dtp_FisMonthChange(Sender: TObject);
begin
   CDSetList.Close;
   dtp_FisDte.Date := StrToDate2(GetLastDate(dtp_FisMonth.Date));
   if DayOfWeek(dtp_Fisdte.Date) = 1 then
      dtp_FisDte.Date := dtp_FisDte.Date - 1;
end;

procedure TGC1141S.CDSetListBeforeInsert(DataSet: TDataSet);
begin
   Abort;
end;

procedure TGC1141S.CDSetListamount02SetText(Sender: TField;
   const Text: string);
begin
   CDSetList.FieldByName('AMOUNT02').AsFloat := To_Number(Text);
   CDSetList.FieldByName('AMOUNT01').AsFloat := CDSetList.FieldByName('AMOUNT02').AsFloat
      + CDSetList.FieldByName('AMOUNT20').AsFloat;
   CDSetList.FieldByName('AMOUNT03').AsFloat := CDSetList.FieldByName('AMOUNT02').AsFloat
      - CDSetList.FieldByName('DISAMT').AsFloat;
   DisplaySummary;
end;

procedure TGC1141S.CDSetListamount20SetText(Sender: TField;
   const Text: string);
begin
   CDSetList.FieldByName('AMOUNT20').AsFloat := To_Number(Text);
   CDSetList.FieldByName('AMOUNT01').AsFloat := CDSetList.FieldByName('AMOUNT02').AsFloat
      + CDSetList.FieldByName('AMOUNT20').AsFloat;
end;

procedure TGC1141S.CDSetListamount10SetText(Sender: TField;
   const Text: string);
begin
   Sender.OnSetText := nil;
   CDSetList.FieldByName('DISAMT').AsFloat := CDSetList.FieldByName('DISAMT').AsFloat
      - TField(Sender).AsFloat
      + To_Number(Text);
   CDSetList.FieldByName('AMOUNT03').AsFloat := CDSetList.FieldByName('AMOUNT02').AsFloat
      - CDSetList.FieldByName('DISAMT').AsFloat;
   TField(Sender).AsFloat := To_Number(Text);
   DisplaySummary;
   Sender.OnSetText := CDSetListamount10SetText;
end;

procedure TGC1141S.DBGrid1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (key <> vk_RETURN) and (Key <> vk_TAB) then
      Exit;

   if DBGrid1.SelectedField = CDSetList.FieldByName('AMOUNT20') then
   begin
      DBGrid2.SelectedField := CDSetList.FieldByName('AMOUNT10');
      DBGrid2.SetFocus;
   end
   else
      if key = vk_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC1141S.DBGrid2KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (key <> vk_RETURN) and (Key <> vk_TAB) then
      Exit;

   if DBGrid2.SelectedField = CDSetList.FieldByName('AMOUNT16') then
   begin
      if not (CDSetList.Eof) and (key = vk_RETURN) then
         CDSetList.Next;
      DBGrid1.SelectedIndex := 4;
      DBGrid1.SetFocus;
   end
   else
      if key = vk_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC1141S.bbt_trsClick(Sender: TObject);
var
   rc: LongInt;
   sErrMsg, sSlpNo: string;
   vaccutype,
      vacct_cd,
      vitemtype,
      vcd_yn,
      vamount,
      vrowno,
      vtitle: variant;
   iMaxCnt, iCnt: Integer;
   tmpCDSet: TADOQuery;

   procedure CreateDataArrary(AItemType, ATitle: string);
   var
      sAcct_cd, sItemType: string;
   begin
      sItemType := Copy(AItemType, 1, 2);
      case StrToIntDef(AItemType, 0) of
         02: sAcct_cd := tmpCDSet.FieldByName('ACCT_CD').AsString;
         03, 12, 201: sAcct_cd := sAcctItem03[StrToInt(tmpCDSet.FieldByName('ACCT_CD').AsString)];
         10: sAcct_cd := '513111';                //직원가족감면
         11: sAcct_cd := '5221';                  //일반진료비감면
         13, 14, 15: sAcct_cd := '41294';         //기타감면
         16: sAcct_cd := '7790';                  //잡손실
         202: sAcct_cd := '41930';                //제증명료수익
      end;

      vaccutype[iCnt] := tmpCDSet.FieldByName('ACCUTYPE').AsString;
      vacct_cd[iCnt] := sAcct_cd;
      vitemtype[iCnt] := tmpCDSet.FieldByName('ITEMTYPE' + sItemType).AsString;
      vcd_yn[iCnt] := 'D';

      //원의료수익(02), 제증병료(202)는 대변
      if StrToIntDef(AItemType, 0) in [02, 202] then
         vcd_yn[iCnt] := 'C';
      vamount[iCnt] := tmpCDSet.FieldByName('AMOUNT' + sItemType).AsString;
      vrowno[iCnt] := tmpCDSet.FieldByName('ROWNO' + sItemType).AsString;
      vtitle[iCnt] := tmpCDSet.FieldByName('ACCUTYPE_NM').AsString + ' ' + ATitle;
      iCnt := iCnt + 1;
   end;
begin
   try
      tmpCDSet := nil;
      iCnt := 0;
      iMaxCnt := 0;

      iMaxCnt := CDSetList.RecordCount * CDSetList.FieldDefs.Count;

      vaccutype := VarArrayCreate([0, iMaxCnt], VarOleStr);
      vacct_cd := VarArrayCreate([0, iMaxCnt], VarOleStr);
      vitemtype := VarArrayCreate([0, iMaxCnt], VarOleStr);
      vcd_yn := VarArrayCreate([0, iMaxCnt], VarOleStr);
      vamount := VarArrayCreate([0, iMaxCnt], VarOleStr);
      vrowno := VarArrayCreate([0, iMaxCnt], VarOleStr);
      vtitle := VarArrayCreate([0, iMaxCnt], VarOleStr);

      tmpCDSet := TADOQuery.Create(Application);
      tmpCDSet.Clone(CDSetList);

      tmpCDSet.First;
      while not (tmpCDSet.Eof) do
      begin
         if (pn_SlpNo.Caption = '') or (tmpCDSet.UpdateStatus <> usUnModified) then
         begin
            CreateDataArrary('02', '월의료수익');
            CreateDataArrary('03', '월의료수익대체');
            CreateDataArrary('10', '직원가족감면');
            CreateDataArrary('11', '국립암센터직원감면');
            CreateDataArrary('12', '헌혈감면+기관미수');
            CreateDataArrary('13', '기관감면');
            CreateDataArrary('14', '감염감면');
            CreateDataArrary('15', '기타감면');
            CreateDataArrary('16', '절사감면');
            CreateDataArrary('201', '제증명료');
            CreateDataArrary('202', '제증명료');
         end;
         tmpCDSet.Next;
      end;

      (* 서버위치 : gca_p_40 *)
      rc := gca_p_saveGCSLPWNT02(sSlpNo,
         ed_Hospi.Text,
         gUserId,
         gsAC,
         gsAC,
         DateToStr2(dtp_FisDte.Date),
         Replace(pn_SlpNo.Caption, '-', ''),
         '03',                                    //입원
         IntToStr(icnt),
         vaccutype,
         vacct_cd,
         vitemtype,
         vcd_yn,
         vamount,
         vrowno,
         vtitle);

      if rc > 0 then
         bbt_SelectClick(Sender);

   finally
      tmpCDSet := nil;
   end;
end;

procedure TGC1141S.bbt_DeleteClick(Sender: TObject);
var
   rc: LongInt;
   sErrMsg: string;
begin
   (* 서버위치 : gca_p_20_c.pas  (gca_p_28.pc)   *)
   rc := gca_p_delGCSLPWNT02(DateToStr2(dtp_FisDte.Date),
      ed_Hospi.Text,
      Replace(pn_SlpNo.Caption, '-', ''),
      '03');                                      //입원
   if rc > 0 then
   begin
      MessageDlg('삭제완료되었습니다', mtInformation, [mbOK], 0);
      CDSetTrs.Close;
      CDSetList.Close;
   end;
end;

procedure TGC1141S.CDSetListAfterClose(DataSet: TDataSet);
begin
   CDSetTrs.Close;
   sttxt_Regdte.Caption := '';
   pn_SlpNo.Caption := '';
   ps_Data.ActivePage := ts_List;
   ts_Trs.TabVisible := False;
   bbt_Print1.Enabled := False;
   pnlD_Mony.Caption := '';
   pnlC_Mony.Caption := '';
   sttxt_Amount01.Caption := '';
   sttxt_Amount02.Caption := '';
   sttxt_Amount03.Caption := '';
   sttxt_disAmt.Caption := '';
   sttxt_Amount10.Caption := '';
   sttxt_Amount11.Caption := '';
   sttxt_Amount12.Caption := '';
   sttxt_Amount13.Caption := '';
   sttxt_Amount14.Caption := '';
   sttxt_Amount15.Caption := '';
   sttxt_Amount16.Caption := '';
   sttxt_Amount20.Caption := '';
end;

procedure TGC1141S.CDSetListAfterOpen(DataSet: TDataSet);
begin
   if CDSetList.Eof then
      Exit;

   DisplaySummary;

   DBGrid1.SelectedIndex := 4;
   DBGrid1.SetFocus;
   if CDSetList.FieldByName('SLPNO').AsString <> '' then
   begin
      pn_SlpNO.Caption := CDSetList.FieldByName('SLPNO').DisplayText;
      bbt_Print1.Enabled := True;
   end;

   if (pn_SlpNo.Caption <> '') and (ed_Hospi.Text <> '') then
   begin
      ts_Trs.TabVisible := True;
      CDSetTrs.Close;
      bbt_Delete.Enabled := True;

      //전표테이블의 조회조건 세팅
      with CDSetTrs do
      begin
         DisableControls;
         CLose;
         Sql.Clear;
         Sql.Text := 'select FIS_DTE,		                             '
            + ' 		  ISNULL(SLP_CD,'' '') SLP_CD,             '
            + '  		  SEQNO,	                                 '
            + '  		  ROWNO,		                               '
            + '  		  HOSPI,                                   '
            + '  		  VALID,                                   '
            + '  		  DET_REQ_NO	,	                           '
            + '  		  BUD_AGRE_NO	,	                           '
            + '  		  ACCT_CD	,	                               '
            + ' 		  ISNULL(DEPT_CD,'' '') DEPT_CD,           '
            + '  		  ISNULL(COST_UNT,'' '') COST_UNT,         '
            + '  		  OCC_DTE	,	                               '
            + '  		  REGDTE	,	                               '
            + '  		  REG_USR	,	                               '
            + '  		  UPDT_DTE,	                               '
            + '  		  UPDTPS,	                                 '
            + '  		  ISNULL(FUNDS_KND_CD,'' '') FUNDS_KND_CD, '
            + '  		  ISNULL(D_MONY,0)  D_MONY,	               '
            + '  		  ISNULL(C_MONY,0)  C_MONY,	               '
            + '  		  ISNULL(FUNDS_CD,'' '') FUNDS_CD,         '
            + '  		  RPLC_SLPNO,	                             '
            + '  		  SLP_ACT_CD,                              '
            + '  		  TITLE	,                                  '
            + '  		  ISNULL(VENDOR,'' '') VENDOR,             '
            + '  		  ISNULL(BNK_CD,'' '') BNK_CD,             '
            + '  		  ACCNO	,                                  '
            + '  		  MGTNO	,                                  '
            + '  		  BIL_CD,                                  '
            + '  		  BIL_NO	,                                '
            + '  		  CUR_CD	,                                '
            + '  		  EXC_RAT	,                                '
            + '  		  SDTE	,                                  '
            + '  		  EDTE	,                                  '
            + '  		  COMMENTS,                                '
            + '  		  SVG_TRS_CD,                              '
            + '  		  MGTITEM1,	                               '
            + '  		  MGTITEM2,                                '
            + '  		  MGTITEM3,                                '
            + '       CHECK_NO,                                '
            + '  		  '' '' 	FLAG                             '
            + '  from GCPSLPFT                                 '
            + ' where SLP_CD  = ''' + Copy(Replace(pn_SlpNo.Caption, '-', ''), 9, 1) + ''' '
            + '   and	SEQNO   = ''' + Copy(Replace(pn_SlpNo.Caption, '-', ''), 10, 3) + ''' '
            + '   and FIS_DTE = ''' + Copy(Replace(pn_SlpNo.Caption, '-', ''), 1, 8) + ''' '
            + '   and	DEPT_CD LIKE RTRIM(''' + gsAC + ''') + ''%'' '
            + ' order by FIS_DTE, SLP_CD, SEQNO, ROWNO, HOSPI';
         pn_SlpNo.Visible := True;
         Open;
         EnableControls;
      end;
   end;
end;

procedure TGC1141S.CDSetTrsAfterOpen(DataSet: TDataSet);
var
   tmpCDSet: TADOQuery;
   totDAmt, totCAmt: Double;
begin
   tmpCDSet := nil;
   try
      if CDSetTrs.Eof then
         Exit;
      sttxt_Regdte.Caption := CDSetTrs.FieldByName('REGDTE').DisplayText;

      (* 가전표 차변/대변 합계 구하기 *)
      tmpCDSet := TADOQuery.Create(CDSetTrs);
      tmpCDSet.Clone(CDSetTrs);
      tmpCDSet.First;
      totDAmt := 0;
      totCAmt := 0;
      while not (tmpCDSet.Eof) do
      begin
         totDAmt := totDAmt + tmpCDSet.FieldByName('D_MONY').AsFloat;
         totCAmt := totCAmt + tmpCDSet.FieldByName('C_MONY').AsFloat;
         tmpCDSet.Next;
      end;

      pnlD_Mony.Caption := FloatToStrF(totDAmt, ffCurrency, 16, 0);
      pnlC_Mony.Caption := FloatToStrF(totCAmt, ffCurrency, 16, 0);

   finally
      tmpCDSet := nil;
   end;
end;

procedure TGC1141S.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1141S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC1141S := nil;
end;

procedure TGC1141S.CDSetTrsCalcFields(DataSet: TDataSet);
begin
   if CDSetTrs.RecNo > 0 then
      CDSetTrs.FieldByName('CaRowNo').Value := CDSetTrs.RecNo
   else
      CDSetTrs.FieldByName('CaRowNo').Value := CDSetTrs.RecordCount + 1;
end;

procedure TGC1141S.ed_HospiChange(Sender: TObject);
begin
   dblcombx_Hospi.KeyValue := ed_Hospi.Text;
end;

procedure TGC1141S.dblcombx_hospiClick(Sender: TObject);
begin
   ed_Hospi.Text := dblcombx_Hospi.KeyValue;
end;

procedure TGC1141S.dtp_FisMonthKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC1141S.bbt_print1Click(Sender: TObject);
begin
   try
      GC1141R := TGC1141R.Create(Application);

      with GC1141R do
      begin
         CDSetList.Clone(CDSetList);

         qrlbl_Hospi.Caption := dblcombx_Hospi.Text;
         qrlbl_FisMonth.Caption := Copy(DateToStr(dtp_FisMonth.Date), 1, 7);
         QuickRep1.PreView;
         Free;
      end;

   finally
      GC1141R := nil;
   end;
end;

procedure TGC1141S.BitBtn1Click(Sender: TObject);
begin
   if not CDSetList.Active then
      Exit;
   CDSToExcel(CDSetList);
end;

procedure TGC1141S.CDSetListCalcFields(DataSet: TDataSet);
begin
   CDSetList.FieldByName('CaDate').AsString := DateToStr2(dtp_FisDte.Date);

   if dblcombx_hospi.Text <> '' then
      CDSetList.FieldByName('CaHospi').AsString := dblcombx_hospi.Text
   else
      CDSetList.FieldByName('CaHospi').AsString := '전체';
end;

procedure TGC1141S.FormCreate(Sender: TObject);
begin
   with GCCmnDMS do
   begin
      CDSetAC.Close;
      CDSetAC.Open;
      CDSet07.Close;
      CDSet07.Open;
      CDSet18.Close;
      CDSet18.Open;
   end;
end;

end.
