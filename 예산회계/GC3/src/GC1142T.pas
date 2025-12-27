(*=============================================================================
   시스템  명 : 일반관리-재무회계
   작  성  일 : 1999
   작  성  자 : 이창남
   프로그램명 : GC1142S 월말외래의료수익 대체
   관련 TABLE : GCSLPWNT, GCSLIPFT
   개      요 : 월말 외래의료수익현황 조회, 결의
   사용 RPC   : <DA서버 : gca_d_02.sql, gca_d_03.sql>
                1. gca_sel_GCSLPWNT  - (EP_Statst의 SelectRPC-gca_d_02)
                2. gca_sel_GCSLIPFT2 - (EP_Trs의 SelectRpc   -gca_d_03)

               <PC서버 : gca_p_20_c.pas  (gca_p_28.pc)
                1. gca_p_saveGCSLPWNT02 - 월말외래의료수익결의 저장
                2. gca_p_delGCSLPWNT02  - 일일외래의료수익결의 삭제
                3. gca_p_selGCSLPWNT    - 일일의료수입결의 기초데이터(원무데이터) Load
   특기  사항 : 사업장 전체일 경우는 결의된 내역만 조회가능하고. 결의처리는 불가능하다.
   수  정  일 :
   수  정  자 : 이창남
   수정  내용 :
 =============================================================================*)
unit GC1142T;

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
   Provider,
   Grids,
   DBGrids,
   ComCtrls,
   StdCtrls,
   Buttons,
   DBCtrls,
   ExtCtrls,
   Variants;

type
   TGC1142S = class(TForm)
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
      PnlD_MONY: TPanel;
      PnlC_MONY: TPanel;
      CDSetTrs: TClientDataSet;
      CDSetTrsFIS_DTE: TStringField;
      CDSetTrsSLP_CD: TStringField;
      CDSetTrsSEQNO: TStringField;
      CDSetTrsROWNO: TIntegerField;
      CDSetTrsCaRowNo: TIntegerField;
      CDSetTrsHOSPI: TStringField;
      CDSetTrsLuHOSPI: TStringField;
      CDSetTrsVALID: TStringField;
      CDSetTrsTITLE: TStringField;
      CDSetTrsDET_REQ_NO: TStringField;
      CDSetTrsBUD_AGRE_NO: TStringField;
      CDSetTrsACCT_CD: TStringField;
      CDSetTrsLuACCT_CD: TStringField;
      CDSetTrsDEPT_CD: TStringField;
      CDSetTrsCOST_UNT: TStringField;
      CDSetTrsOCC_DTE: TStringField;
      CDSetTrsREGDTE: TStringField;
      CDSetTrsREG_USR: TStringField;
      CDSetTrsUPDT_DTE: TStringField;
      CDSetTrsUPDTPS: TStringField;
      CDSetTrsFUNDS_KND_CD: TStringField;
      CDSetTrsFUNDS_CD: TStringField;
      CDSetTrsRPLC_SLPNO: TStringField;
      CDSetTrsSLP_ACT_CD: TStringField;
      CDSetTrsCOMMENTS: TMemoField;
      CDSetTrsSVG_TRS_CD: TStringField;
      CDSetTrsVENDOR: TStringField;
      CDSetTrsBNK_CD: TStringField;
      CDSetTrsACCNO: TStringField;
      CDSetTrsMGTNO: TStringField;
      CDSetTrsBIL_CD: TStringField;
      CDSetTrsBIL_NO: TStringField;
      CDSetTrsCUR_CD: TStringField;
      CDSetTrsEXC_RAT: TFloatField;
      CDSetTrsSDTE: TStringField;
      CDSetTrsEDTE: TStringField;
      CDSetTrsMGTITEM1: TStringField;
      CDSetTrsMGTITEM2: TStringField;
      CDSetTrsMGTITEM3: TStringField;
      CDSetTrsD_MONY: TFloatField;
      CDSetTrsC_MONY: TFloatField;
      CDSetTrsCHECK_NO: TStringField;
      DS_Trs: TDataSource;
      CDSetList: TClientDataSet;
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
      sttxt_amount90: TStaticText;
      sttxt_amount02: TStaticText;
      sttxt_SlpAmt: TStaticText;
      sttxt_disamt: TStaticText;
      CDSetListaccutype: TStringField;
      CDSetListslpno: TStringField;
      CDSetListacct_cd: TStringField;
      CDSetListaccutype_nm: TStringField;
      CDSetListamount01: TFloatField;
      CDSetListitemtype90: TStringField;
      CDSetListamount90: TFloatField;
      CDSetListrowno90: TStringField;
      CDSetListitemtype02: TStringField;
      CDSetListamount02: TFloatField;
      CDSetListrowno02: TStringField;
      CDSetListdisamt: TFloatField;
      CDSetListslp_amount: TFloatField;
      CDSetListitemtype10: TStringField;
      CDSetListamount10: TFloatField;
      CDSetListrowno10: TStringField;
      CDSetListitemtype11: TStringField;
      CDSetListamount11: TFloatField;
      CDSetListrowno11: TStringField;
      CDSetListitemtype12: TStringField;
      CDSetListamount12: TFloatField;
      CDSetListrowno12: TStringField;
      CDSetListitemtype13: TStringField;
      CDSetListamount13: TFloatField;
      CDSetListrowno13: TStringField;
      CDSetListitemtype14: TStringField;
      CDSetListamount14: TFloatField;
      CDSetListrowno14: TStringField;
      CDSetListitemtype15: TStringField;
      CDSetListamount15: TFloatField;
      CDSetListrowno15: TStringField;
      CDSetListitemtype16: TStringField;
      CDSetListamount16: TFloatField;
      CDSetListrowno16: TStringField;
      CDSetListitemtype20: TStringField;
      CDSetListamount20: TFloatField;
      CDSetListrowno20: TStringField;
      sttxt_Amount20: TStaticText;
      sttxt_regdte: TPanel;
      Label9: TLabel;
      Label2: TLabel;
      bbt_print1: TBitBtn;
      BitBtn1: TBitBtn;
      CDSetListCahospi: TStringField;
      CDSetListCaDate: TStringField;
      Label1: TLabel;
      dtp_FisMonth: TDateTimePicker;
      Label7: TLabel;
      dtp_FisDte: TDateTimePicker;
      Label5: TLabel;
      ed_Hospi: TEdit;
      dblcombx_hospi: TDBLookupComboBox;
      bbt_select: TBitBtn;
      procedure bbt_selectClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure dtp_FisMonthChange(Sender: TObject);
      procedure CDSetListBeforeInsert(DataSet: TDataSet);
      procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBGrid2KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBGrid1ColEnter(Sender: TObject);
      procedure DBGrid2ColEnter(Sender: TObject);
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
      procedure CDSetListamount02SetText(Sender: TField; const Text: string);
      procedure CDSetListamount10SetText(Sender: TField; const Text: string);
      procedure bbt_print1Click(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure CDSetListCalcFields(DataSet: TDataSet);
   private
      { Private declarations }
      sAcctItem03: array[5121..5129] of string;

      procedure DisplaySummary;
   public
      { Public declarations }
   end;
   { const
      sAcctItem03 : array[5121..5129] of String = ( '11611'
                                                   ,'11612'
                                                   ,'11613'
                                                   ,'11614'
                                                   ,'11615'
                                                   ,'11616'
                                                   ,''
                                                   ,''
                                                   ,'11619' );  }
var
   GC1142S: TGC1142S;

implementation

{$R *.DFM}
uses GCCommon,
   mUtils,
   GCCMNDMT,
   GC1142B;

procedure TGC1142S.DisplaySummary;
var
   tmpCDSet: TClientDataSet;
   totAmt01, totAmt02,
      totAmt90, totAmt10,
      totAmt11, totAmt12,
      totAmt13, totAmt14,
      totAmt15, totAmt16,
      totDisAmt, totSlpAmt, totAmt20: Double;
begin
   try
      tmpCDSet := nil;
      totAmt01 := 0;
      totAmt02 := 0;
      totAmt90 := 0;
      totAmt10 := 0;
      totAmt11 := 0;
      totAmt12 := 0;
      totAmt13 := 0;
      totAmt14 := 0;
      totAmt15 := 0;
      totAmt16 := 0;
      totDisAmt := 0;
      totAmt20 := 0;
      totSlpAmt := 0;
      tmpCDSet := TClientDataSet.Create(Application);
      tmpCDSet.Data := CDSetList.Data;
      tmpCDSet.First;
      while not (tmpCDSet.Eof) do
      begin
         totAmt01 := totAmt01 + tmpCDSet.FieldByName('amount01').AsFloat;
         totAmt90 := totAmt90 + tmpCDSet.FieldByName('amount90').AsFloat;
         totSlpAmt := totSlpAmt + tmpCDSet.FieldByName('slp_amount').AsFloat;
         totDisAmt := totDisAmt + tmpCDSet.FieldByName('disamt').AsFloat;
         totAmt02 := totAmt02 + tmpCDSet.FieldByName('amount02').AsFloat;
         totAmt10 := totAmt10 + tmpCDSet.FieldByName('amount10').AsFloat;
         totAmt11 := totAmt11 + tmpCDSet.FieldByName('amount11').AsFloat;
         totAmt12 := totAmt12 + tmpCDSet.FieldByName('amount12').AsFloat;
         totAmt13 := totAmt13 + tmpCDSet.FieldByName('amount13').AsFloat;
         totAmt14 := totAmt14 + tmpCDSet.FieldByName('amount14').AsFloat;
         totAmt15 := totAmt15 + tmpCDSet.FieldByName('amount15').AsFloat;
         totAmt16 := totAmt16 + tmpCDSet.FieldByName('amount16').AsFloat;
         totAmt20 := totAmt20 + tmpCDSet.FieldByName('amount20').AsFloat;

         tmpCDSet.Next;
      end;
   finally
      tmpCDSet := nil;
      sttxt_Amount01.Caption := FormatFloat('#,##0', totAmt01);
      sttxt_Amount02.Caption := FormatFloat('#,##0', totAmt02);
      sttxt_Amount90.Caption := FormatFloat('#,##0', totAmt90);
      sttxt_SlpAmt.Caption := FormatFloat('#,##0', totSlpAmt);
      sttxt_disAmt.Caption := FormatFloat('#,##0', totDisAmt);
      sttxt_Amount10.Caption := FormatFloat('#,##0', totAmt10);
      sttxt_Amount11.Caption := FormatFloat('#,##0', totAmt11);
      sttxt_Amount12.Caption := FormatFloat('#,##0', totAmt12);
      sttxt_Amount13.Caption := FormatFloat('#,##0', totAmt13);
      sttxt_Amount14.Caption := FormatFloat('#,##0', totAmt14);
      sttxt_Amount15.Caption := FormatFloat('#,##0', totAmt15);
      sttxt_Amount16.Caption := FormatFloat('#,##0', totAmt16);
      sttxt_Amount20.Caption := FormatFloat('#,##0', totAmt20);
   end;
end;

procedure TGC1142S.bbt_selectClick(Sender: TObject);
var
   rc: LongInt;
   sErrMsg: string;
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      (*1. 전표결의된 내역이 있는지 filter *)
      CDSetList.Filtered := False;
      CDSetList.Filter := 'slpno > ''0'' ';
      CDSetList.Filtered := True;

      CDSetList.Close;

      CDSetList.Open;

      if (ed_Hospi.Text <> '') and (CDSetList.Eof) then
      begin
         (*2-1. filter해제 *)
         CDSetList.Filtered := False;
         CDSetList.Filter := '';
         CDSetList.Filtered := True;
         (*2-2. 원무정보로 기초데이터 Load
             서버위치 : gca_p_20_c.pas  (gca_p_26.pc)
           rc := gca_p_selGCSLPWNT(sErrMsg ,
                                   DateToStr2(dtp_FisDte.Date),
                                   Copy(DateToStr2(dtp_FisMonth.Date),1,6) + '01',
                                   GetLastDate(dtp_FisMonth.Date),
                                   ed_Hospi.Text,
                                   '02' ,   //외래
                                   gUserID);      *)

         if rc = 0 then
            MessageDlg('서버가 기동되어있지 않습니다. 의료정보실에 문의하십시오', mtWarning, [mbOK], 0)
         else
            if rc = (-1403) then
         begin
            MessageDlg(sErrMsg, mtWarning, [mbOK], 0);
            dtp_FisDte.SetFocus;
         end
         else
            if rc < 0 then
            MessageDlg(sErrMsg + '오류번호 : ' + IntToStr(rc), mtWarning, [mbOK], 0);

         CDSetList.Close;

         CDSetList.Open;
      end;
   finally
      Hidewait;

   end;
end;

procedure TGC1142S.FormShow(Sender: TObject);
begin
   ps_Data.ActivePage := ts_List;
   dtp_FisMonth.Date := StrToDate(gSysDate);
   dtp_FisDte.Date := StrToDate2(GetLastDate(dtp_FisMonth.Date));
   if DayOfWeek(dtp_Fisdte.Date) = 1 then
      dtp_FisDte.Date := dtp_FisDte.Date - 1;

   sAcctItem03[5121] := '11611';
   sAcctItem03[5122] := '11612';
   sAcctItem03[5123] := '11613';
   sAcctItem03[5124] := '11614';
   sAcctItem03[5125] := '11615';
   sAcctItem03[5126] := '11616';
   sAcctItem03[5129] := '11619';

end;

procedure TGC1142S.dtp_FisMonthChange(Sender: TObject);
begin
   CDSetList.Close;
   dtp_FisDte.Date := StrToDate2(GetLastDate(dtp_FisMonth.Date));
   if DayOfWeek(dtp_Fisdte.Date) = 1 then
      dtp_FisDte.Date := dtp_FisDte.Date - 1;
end;

procedure TGC1142S.CDSetListBeforeInsert(DataSet: TDataSet);
begin
   Abort;
end;

procedure TGC1142S.DBGrid1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (key <> vk_RETURN) and (Key <> vk_TAB) then
      Exit;

   if DBGrid1.SelectedField = CDSetList.FieldByName('amount02') then
   begin
      DBGrid2.SelectedField := CDSetList.FieldByName('amount10');
      DBGrid2.SetFocus;
   end
   else
      if key = vk_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC1142S.DBGrid2KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (key <> vk_RETURN) and (Key <> vk_TAB) then
      Exit;

   if DBGrid2.SelectedField = CDSetList.FieldByName('amount20') then
   begin
      if not (CDSetList.Eof) and (key = vk_RETURN) then
         CDSetList.Next;
      DBGrid1.SelectedIndex := 5;
      DBGrid1.SetFocus;
   end
   else
      if key = vk_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);

end;

procedure TGC1142S.DBGrid1ColEnter(Sender: TObject);
begin
   //  CDSetList.ReadOnly := ( Not(DBGrid1.SelectedIndex in [5]) and
   //                          (ed_Hospi.Text <> '') );
end;

procedure TGC1142S.DBGrid2ColEnter(Sender: TObject);
begin
   //  CDSetList.ReadOnly := ( (DBGrid2.SelectedIndex < 3)  and
   //                          (ed_Hospi.Text <> '') );;
end;

procedure TGC1142S.bbt_trsClick(Sender: TObject);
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
   tmpCDSet: TClientDataSet;

   procedure CreateDataArrary(AItemType, ATitle: string);
   var
      sAcct_cd, sItemType: string;
   begin
      sItemType := Copy(AItemType, 1, 2);
      case StrToIntDef(AItemType, 0) of
         90: sAcct_cd := tmpCDSet.FieldByName('acct_cd').AsString;
         02, 12: sAcct_cd := sAcctItem03[StrToInt(tmpCDSet.FieldByName('acct_cd').AsString)];
         10: sAcct_cd := '63151';                 //직원가족감면
         11: sAcct_cd := '5221';                  //일반진료비감면
         13, 14, 15: sAcct_cd := '5222';          //기관,감염,기타감면
         16: sAcct_cd := '7790';                  //잡손실
      end;

      vaccutype[iCnt] := tmpCDSet.FieldByName('accutype').AsString;
      vacct_cd[iCnt] := sAcct_cd;
      vitemtype[iCnt] := tmpCDSet.FieldByName('itemtype' + sItemType).AsString;
      vcd_yn[iCnt] := 'D';
      //외래미수금대체(90)은 대변
      if StrToIntDef(AItemType, 0) = 90 then
         vcd_yn[iCnt] := 'C';
      vamount[iCnt] := tmpCDSet.FieldByName('amount' + sItemType).AsString;
      vrowno[iCnt] := tmpCDSet.FieldByName('rowno' + sItemType).AsString;
      vtitle[iCnt] := tmpCDSet.FieldByName('accutype_nm').AsString + ' ' + ATitle;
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

      tmpCDSet := TClientDataSet.Create(Application);
      tmpCDSet.Data := CDSetList.Data;

      tmpCDSet.IndexFieldNames := 'accutype';

      tmpCDSet.First;
      while not (tmpCDSet.Eof) do
      begin
         if (pn_SlpNo.Caption = '') or
            (tmpCDSet.UpdateStatus <> usUnModified) then
         begin
            CreateDataArrary('90', '월외래미수금');
            CreateDataArrary('02', '월외래미수금대체');
            CreateDataArrary('10', '직원가족감면');
            CreateDataArrary('11', '국립암센터직원감면');
            CreateDataArrary('12', '헌혈감면+기관미수');
            CreateDataArrary('13', '기관감면');
            CreateDataArrary('14', '감염감면');
            CreateDataArrary('15', '기타감면');
            CreateDataArrary('16', '절사감면');
            //         CreateDataArrary('20' , '공상'    );
         end;
         tmpCDSet.Next;
      end;
      (* 서버위치 : gca_p_20_c.pas  (gca_p_28.pc)
     rc := gca_p_saveGCSLPWNT02(sErrMsg,
                                sSlpNo,
                                ed_Hospi.Text,
                                gUserId,
                                gsAC,
                                gsAC,
                                DateToStr2(dtp_FisDte.Date),
                                Replace(pn_SlpNo.Caption, '-',''),
                                '02',  //외래
                                IntToStr(icnt),
                                vaccutype,
                                vacct_cd,
                                vitemtype,
                                vcd_yn,
                                vamount,
                                vrowno,
                                vtitle) ;        *)

      if rc = 0 then
         MessageDlg('서버가 기동되어있지 않습니다. 의료정보실에 문의하십시오', mtWarning, [mbOK], 0)
      else
         if rc < 0 then
         MessageDlg(sErrMsg + '오류번호 : ' + IntToStr(rc), mtWarning, [mbOK], 0)
      else
         bbt_SelectClick(Sender);

   finally
      tmpCDSet := nil;
   end;

end;

procedure TGC1142S.bbt_DeleteClick(Sender: TObject);
var
   rc: LongInt;
   sErrMsg: string;
begin
   (* 서버위치 : gca_p_20_c.pas  (gca_p_28.pc)
   rc := gca_p_delGCSLPWNT02(sErrMsg,
  DateToStr2(dtp_FisDte.Date),
  ed_Hospi.Text,
  Replace(pn_SlpNo.Caption, '-',''),
         '02' ); //외래        *)

   if rc = 0 then
      MessageDlg('서버가 기동되어있지 않습니다. 의료정보실에 문의하십시오', mtWarning, [mbOK], 0)
   else
      if rc < 0 then
      MessageDlg(sErrMsg + '오류번호 : ' + IntToStr(rc), mtWarning, [mbOK], 0)
   else
   begin
      MessageDlg('삭제완료되었습니다', mtInformation, [mbOK], 0);
      CDSetTrs.EmptyDataSet;
      CDSetList.EmptyDataSet;
      CDSetList.Close;
   end;
end;

procedure TGC1142S.CDSetListAfterClose(DataSet: TDataSet);
begin
   CDSetTrs.Close;
   pn_SlpNo.Caption := '';
   sttxt_Regdte.Caption := '';
   ps_Data.ActivePage := ts_List;
   ts_Trs.TabVisible := False;
   bbt_Print1.Enabled := False;
   pnlD_Mony.Caption := '';
   pnlC_Mony.Caption := '';
   sttxt_Amount01.Caption := '';
   sttxt_Amount02.Caption := '';
   sttxt_Amount90.Caption := '';
   sttxt_SlpAmt.Caption := '';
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

procedure TGC1142S.CDSetListAfterOpen(DataSet: TDataSet);
begin
   if CDSetList.Eof then
      Exit;

   DisplaySummary;
   DBGrid1.SelectedIndex := 5;
   DBGrid1.SetFocus;
   if CDSetList.FieldByName('slpno').AsString <> '' then
   begin
      pn_SlpNO.Caption := Copy(CDSetList.FieldByName('slpno').DisplayText, 1, 8) + '-' +
         Copy(CDSetList.FieldByName('slpno').DisplayText, 9, 1) + '-' +
         Copy(CDSetList.FieldByName('slpno').DisplayText, 10, 3);
      bbt_Print1.Enabled := True;
   end;

   if (pn_SlpNo.Caption <> '') and (ed_Hospi.Text <> '') then
   begin
      ts_Trs.TabVisible := True;
      CDSetTrs.Close;
      bbt_Delete.Enabled := True;
      //전표테이블의 조회조건 세팅

      CDSetTrs.Open;
   end;

end;

procedure TGC1142S.CDSetTrsAfterOpen(DataSet: TDataSet);
var
   tmpCDSet: TClientDataSet;
   totDAmt, totCAmt: Double;
begin
   tmpCDSet := nil;
   try
      if CDSetTrs.Eof then
         Exit;
      sttxt_Regdte.Caption := CDSetTrs.FieldByName('regdte').DisplayText;
      (* 가전표 차변/대변 합계 구하기 *)
      tmpCDSet := TClientDataSet.Create(CDSetTrs);
      tmpCDSet.Data := CDSetTrs.Data;
      tmpCDSet.First;
      totDAmt := 0;
      totCAmt := 0;
      while not (tmpCDSet.Eof) do
      begin
         totDAmt := totDAmt + tmpCDSet.FieldByName('d_mony').AsFloat;
         totCAmt := totCAmt + tmpCDSet.FieldByName('c_mony').AsFloat;
         tmpCDSet.Next;
      end;

      CDSetTrs.IndexFieldNames := 'FIS_DTE;SLP_CD;SEQNO;ROWNO';
      //    sttxt_Regdte.Caption     := CDSetTrs.FieldByName('regdte').DisplayText ;
      pnlD_Mony.Caption := FloatToStrF(totDAmt, ffCurrency, 16, 0);
      pnlC_Mony.Caption := FloatToStrF(totCAmt, ffCurrency, 16, 0);
   finally
      tmpCDSet := nil;
   end;
end;

procedure TGC1142S.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1142S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC1142S := nil;
end;

procedure TGC1142S.CDSetTrsCalcFields(DataSet: TDataSet);
begin
   if CDSetTrs.RecNo > 0 then
      CDSetTrs.FieldByName('CaRowNo').Value := CDSetTrs.RecNo
   else
      CDSetTrs.FieldByName('CaRowNo').Value := CDSetTrs.RecordCount + 1;
end;

procedure TGC1142S.ed_HospiChange(Sender: TObject);
begin
   dblcombx_Hospi.KeyValue := ed_Hospi.Text;
end;

procedure TGC1142S.dblcombx_hospiClick(Sender: TObject);
begin
   ed_Hospi.Text := dblcombx_Hospi.KeyValue;
end;

procedure TGC1142S.dtp_FisMonthKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC1142S.CDSetListamount02SetText(Sender: TField;
   const Text: string);
begin
   CDSetList.FieldByname('amount02').AsFloat := To_Number(Text);
   CDSetList.FieldByName('amount90').AsFloat :=
      CDSetList.FieldByName('amount02').AsFloat +
      CDSetList.FieldByName('disamt').AsFloat;
   DisplaySummary;
end;

procedure TGC1142S.CDSetListamount10SetText(Sender: TField;
   const Text: string);
begin
   Sender.OnSetText := nil;
   CDSetList.FieldByName('disamt').AsFloat := CDSetList.FieldByName('disamt').AsFloat
      - TField(Sender).AsFloat
      + To_Number(Text);
   CDSetList.FieldByName('amount90').AsFloat := CDSetList.FieldByName('amount02').AsFloat
      - CDSetList.FieldByName('disamt').AsFloat;
   TField(Sender).AsFloat := To_Number(Text);
   DisplaySummary;
   Sender.OnSetText := CDSetListamount10SetText;
end;

procedure TGC1142S.bbt_print1Click(Sender: TObject);
begin
   try
      GC1142R := TGC1142R.Create(Application);
      with GC1142R do
      begin
         qrlbl_Hospi.Caption := dblcombx_Hospi.Text;
         qrlbl_FisMOnth.Caption := Copy(DateToStr(dtp_FisMonth.Date), 1, 7); //ed)1999-11
         CDSetList.Close;

         CDSetList.Open;
         QuickRep1.PreView;
         Free;
      end;
   finally
      GC1142R := nil;
   end;
end;

procedure TGC1142S.BitBtn1Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;
      CDSetList.Close;

      CDSetList.Open;

      if (CDSetList.RecordCount = 0) then
      begin
         MessageDlg('자료가 존재하지 않습니다.', mtInformation, [mbOK], 0);
         Exit;
      end;

      //  CDSToExcel(CDSetList);

   finally
      Screen.Cursor := crDefault;
   end;

end;

procedure TGC1142S.CDSetListCalcFields(DataSet: TDataSet);
begin
   CDSetList.FieldByName('CaDate').AsString := DateToStr2(dtp_FisDte.Date);

   if dblcombx_hospi.Text <> '' then
      CDSetList.FieldByName('CaHospi').AsString := dblcombx_hospi.Text
   else
      CDSetList.FieldByName('CaHospi').AsString := '전체';

end;

end.
