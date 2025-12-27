(*=============================================================================
   시스템  명 : 일반관리-재무회계
   작  성  일 : 1999
   작  성  자 : 이창남
   프로그램명 : GC1143S 월말입원 미수금현황
   관련 TABLE : GCSLPWNT, GCSLIPFT
   개      요 : 월말 입원 미수금현황 조회, 결의
   사용 RPC   : <DA서버 : gca_d_02.sql, gca_d_03.sql>
                1. gca_sel_GCSLPWNT  - (EP_Statst의 SelectRPC-gca_d_02)
                2. gca_sel_GCSLIPFT2 - (EP_Trs의 SelectRpc   -gca_d_03)

               <PC서버 : gca_p_20_c.pas  (gca_p_28.pc)
                1. gca_p_saveGCSLPWNT02 - 월말입원미수금결의 저장
                2. gca_p_delGCSLPWNT02  - 일일입원미수금결의 삭제
                3. gca_p_selGCSLPWNT    - 일일의료수입결의 기초데이터(원무데이터) Load
   특기  사항 : 사업장 전체일 경우는 결의된 내역만 조회가능하고. 결의처리는 불가능하다.
   수  정  일 :
   수  정  자 : 이창남
   수정  내용 :
 =============================================================================*)
unit GC1143T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Db, DBClient, Provider, Grids, DBGrids, ComCtrls, StdCtrls,
  Buttons, DBCtrls, ExtCtrls, Variants;

type
  TGC1143S = class(TForm)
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
    sttxt_amount11: TStaticText;
    sttxt_amount10: TStaticText;
    sttxt_amount15: TStaticText;
    Panel5: TPanel;
    sttxt_PreAmount: TStaticText;
    sttxt_amount02: TStaticText;
    sttxt_SlpAmount: TStaticText;
    sttxt_amount04: TStaticText;
    sttxt_amount05: TStaticText;
    Label2: TLabel;
    bbt_print1: TBitBtn;
    CDSetListaccutype: TStringField;
    CDSetListslpno: TStringField;
    CDSetListacct_cd: TStringField;
    CDSetListaccutype_nm: TStringField;
    CDSetListpre_amount: TFloatField;
    CDSetListamount02: TFloatField;
    CDSetListslp_amount: TFloatField;
    CDSetListitemtype04: TStringField;
    CDSetListamount04: TFloatField;
    CDSetListrowno04: TStringField;
    CDSetListitemtype05: TStringField;
    CDSetListamount05: TFloatField;
    CDSetListrowno05: TStringField;
    CDSetListitemtype06: TStringField;
    CDSetListamount06: TFloatField;
    CDSetListrowno06: TStringField;
    CDSetListitemtype17: TStringField;
    CDSetListamount12: TFloatField;
    CDSetListrowno12: TStringField;
    CDSetListitemtype12: TStringField;
    CDSetListamount17: TFloatField;
    CDSetListrowno17: TStringField;
    CDSetListitemtype90: TStringField;
    CDSetListamount90: TFloatField;
    CDSetListrowno90: TStringField;
    CDSetListcurr_amt: TFloatField;
    CDSetListdisamt: TFloatField;
    CDSetListamount10: TFloatField;
    CDSetListamount11: TFloatField;
    CDSetListamount13: TFloatField;
    CDSetListamount14: TFloatField;
    CDSetListamount15: TFloatField;
    CDSetListamount16: TFloatField;
    sttxt_disamt: TStaticText;
    sttxt_amount16: TStaticText;
    sttxt_CurrAmt: TStaticText;
    sttxt_amount17: TStaticText;
    sttxt_amount12: TStaticText;
    sttxt_amount06: TStaticText;
    CDSetListCaDate: TStringField;
    CDSetListCaHospi: TStringField;
    BitBtn1: TBitBtn;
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
    procedure CDSetListamount04SetText(Sender: TField; const Text: String);
    procedure BitBtn1Click(Sender: TObject);
    procedure CDSetListCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    procedure DisplaySummary;
  public
    { Public declarations }
  end;

var
  GC1143S: TGC1143S;

implementation

{$R *.DFM}
uses GCCommon, mUtils, GCCMNDMT, GC1143B;

procedure TGC1143S.DisplaySummary;
var
  tmpCDSet : TClientDataSet;
  totPreAmt , totAmt02,
  totSlpAmt , totAmt04,
  totAmt05  , totAmt06,
  totAmt12  , totAmt17 ,
  totCurrAmt,
  totAmt10,  totAmt11 ,
  totAmt13, totAmt14,
  totAmt15, totAmt16,
  totDisAmt : Double;
begin
  try
    tmpCDSet := nil;
    totPreAmt:= 0;   totAmt02 := 0;
    totSlpAmt:= 0;   totAmt04 := 0;
    totAmt05 := 0;   totAmt06 := 0;
    totAmt12 := 0;   totAmt17 := 0;
    totCurrAmt:= 0;

    totAmt10 := 0;    totAmt11 := 0;
    totAmt13 := 0;    totAmt14 := 0;
    totAmt15 := 0;    totAmt16 := 0;
    totDisAmt:= 0;

    tmpCDSet := TClientDataSet.Create(Application);
    tmpCDSet.Data := CDSetList.Data;
    tmpCDSet.First;
    while Not(tmpCDSet.Eof) do
    begin
      totPreAmt := totPreAmt+ tmpCDSet.FieldByName('pre_amount').AsFloat;
      totAmt02  := totAmt02+ tmpCDSet.FieldByName('amount02').AsFloat;
      totSlpAmt := totSlpAmt+ tmpCDSet.FieldByName('slp_amount').AsFloat;
      totAmt04  := totAmt04 + tmpCDSet.FieldByName('amount04').AsFloat;
      totAmt05  := totAmt05 + tmpCDSet.FieldByName('amount05').AsFloat;
      totAmt06  := totAmt06 + tmpCDSet.FieldByName('amount06').AsFloat;
      totAmt12  := totAmt12 + tmpCDSet.FieldByName('amount12').AsFloat;
      totAmt17  := totAmt17 + tmpCDSet.FieldByName('amount17').AsFloat;
      totCurrAmt:= totCurrAmt+ tmpCDSet.FieldByName('curr_amt').AsFloat;

      totDisAmt:= totDisAmt+ tmpCDSet.FieldByName('disamt').AsFloat;
      totAmt10 := totAmt10+ tmpCDSet.FieldByName('amount10').AsFloat;
      totAmt11 := totAmt11+ tmpCDSet.FieldByName('amount11').AsFloat;
      totAmt13 := totAmt13+ tmpCDSet.FieldByName('amount13').AsFloat;
      totAmt14 := totAmt14+ tmpCDSet.FieldByName('amount14').AsFloat;
      totAmt15 := totAmt15+ tmpCDSet.FieldByName('amount15').AsFloat;
      totAmt16 := totAmt16+ tmpCDSet.FieldByName('amount16').AsFloat;

      tmpCDSet.Next;
    end;
  finally
    tmpCDSet := nil;
    sttxt_PreAmount.Caption := FormatFloat('#,##0', totPreAmt);
    sttxt_Amount02.Caption  := FormatFloat('#,##0', totAmt02);
    sttxt_SlpAmount.Caption := FormatFloat('#,##0', totSlpAmt);
    sttxt_Amount04.Caption  := FormatFloat('#,##0', totAmt04);
    sttxt_Amount05.Caption  := FormatFloat('#,##0', totAmt05);
    sttxt_Amount06.Caption  := FormatFloat('#,##0', totAmt06);
    sttxt_Amount12.Caption  := FormatFloat('#,##0', totAmt12);
    sttxt_Amount17.Caption  := FormatFloat('#,##0', totAmt17);
    sttxt_CurrAmt.Caption   := FormatFloat('#,##0', totCurrAmt);

    sttxt_disAmt.Caption   := FormatFloat('#,##0', totDisAmt);
    sttxt_Amount10.Caption := FormatFloat('#,##0', totAmt10);
    sttxt_Amount11.Caption := FormatFloat('#,##0', totAmt11);
    sttxt_Amount13.Caption := FormatFloat('#,##0', totAmt13);
    sttxt_Amount14.Caption := FormatFloat('#,##0', totAmt14);
    sttxt_Amount15.Caption := FormatFloat('#,##0', totAmt15);
    sttxt_Amount16.Caption := FormatFloat('#,##0', totAmt16);


  end;
end;


procedure TGC1143S.bbt_selectClick(Sender: TObject);
var
  rc : LongInt;
  sErrMsg : String;
begin
  try
    ShowWait(001);
    Application.ProcessMessages;

    (*1. 전표결의된 내역이 있는지 filter *)
    CDSetList.Filtered := False;
    CDSetList.Filter   := 'slpno > ''0'' ';
    CDSetList.Filtered := True;

    CDSetList.Close;

    CDSetList.Open;

    if (ed_Hospi.Text <> '') and (CDSetList.Eof) then
    begin
      (*2-1. filter해제 *)
        CDSetList.Filtered := False;
        CDSetList.Filter   := '';
        CDSetList.Filtered := True;
      (*2-2. 원무정보로 기초데이터 Load
          서버위치 : gca_p_20_c.pas  (gca_p_26.pc)
        rc := gca_p_selGCSLPWNT(sErrMsg ,
                                DateToStr2(dtp_FisDte.Date),
                                Copy(DateToStr2(dtp_FisMonth.Date),1,6) + '01',
                                GetLastDate(dtp_FisMonth.Date),
                                ed_Hospi.Text,
                                '04' ,   //입원미수금
                                gUserID);      *)

        if rc = 0 then
          MessageDlg('서버가 기동되어있지 않습니다. 의료정보실에 문의하십시오', mtWarning, [mbOK], 0)
        else if rc = (-1403) then
        begin
          MessageDlg(sErrMsg, mtWarning, [mbOK],0);
          dtp_FisDte.SetFocus;
        end
        else if rc < 0 then
          MessageDlg(sErrMsg + '오류번호 : ' + IntToStr(rc), mtWarning, [mbOK], 0);

        CDSetList.Close;
        CDSetList.Open;
     end;
  finally
     Hidewait;

  end;
end;

procedure TGC1143S.FormShow(Sender: TObject);
begin
  ps_Data.ActivePage := ts_List;
  dtp_FisMonth.Date  := StrToDate(gSysDate);
  dtp_FisDte.Date := StrToDate2(GetLastDate(dtp_FisMonth.Date));
  if DayOfWeek(dtp_Fisdte.Date)  = 1 then  dtp_FisDte.Date := dtp_FisDte.Date - 1;
end;

procedure TGC1143S.dtp_FisMonthChange(Sender: TObject);
begin
  CDSetList.Close;
  dtp_FisDte.Date := StrToDate2(GetLastDate(dtp_FisMonth.Date));
  if  DayOfWeek(dtp_Fisdte.Date)  = 1 then  dtp_FisDte.Date := dtp_FisDte.Date - 1;
end;

procedure TGC1143S.CDSetListBeforeInsert(DataSet: TDataSet);
begin
  Abort;
end;

procedure TGC1143S.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key <> vk_RETURN) then Exit;
  PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC1143S.bbt_trsClick(Sender: TObject);
var
  rc : LongInt;
  sErrMsg, sSlpNo: String;
  vaccutype,
  vacct_cd,
  vitemtype,
  vcd_yn,
  vamount,
  vrowno,
  vtitle  : variant;
  iMaxCnt, iCnt : Integer;
  tmpCDSet : TClientDataSet;
  procedure CreateDataArrary(AItemType, ATitle : String);
  var
    sAcct_cd, sItemType: String;
  begin
    sItemType := Copy(AItemType, 1,2);
    case StrToIntDef(AItemType, 0) of
     90       : sAcct_cd := tmpCDSet.FieldByName('acct_cd').AsString;
     04       : sAcct_cd := '5121' ;
     05       : sAcct_cd := '11519';   //퇴원미수
     06       : sAcct_cd := '11511';   //보험과(심사청구)
     12       : sAcct_cd := '33919';   //가수금
     17       : sAcct_cd := '9110' ;   //이상현
    end;

    vaccutype[iCnt] := tmpCDSet.FieldByName('accutype').AsString;
    vacct_cd [iCnt] := sAcct_cd;
    vitemtype[iCnt] := tmpCDSet.FieldByName('itemtype' + sItemType).AsString;
    vcd_yn   [iCnt] := 'D';

    //입원미수금대체(90), 퇴원미수(05)는 대변 
    if StrToIntDef(AItemType, 0) in [90, 05] then vcd_yn[iCnt] := 'C';
    vamount  [iCnt] := tmpCDSet.FieldByName('amount' + sItemType).AsString;
    vrowno   [iCnt] := tmpCDSet.FieldByName('rowno'  + sItemType).AsString;
    vtitle   [iCnt] := tmpCDSet.FieldByName('accutype_nm').AsString + ' ' + ATitle ;
    iCnt := iCnt +1;
  end;
begin
  try
    tmpCDSet := nil;
    iCnt     := 0;
    iMaxCnt  := 0;

    iMaxCnt := CDSetList.RecordCount * CDSetList.FieldDefs.Count;

    vaccutype  := VarArrayCreate([0,iMaxCnt ], VarOleStr);
    vacct_cd   := VarArrayCreate([0,iMaxCnt ], VarOleStr);
    vitemtype  := VarArrayCreate([0,iMaxCnt ], VarOleStr);
    vcd_yn     := VarArrayCreate([0,iMaxCnt ], VarOleStr);
    vamount    := VarArrayCreate([0,iMaxCnt ], VarOleStr);
    vrowno     := VarArrayCreate([0,iMaxCnt ], VarOleStr);
    vtitle     := VarArrayCreate([0,iMaxCnt ], VarOleStr);

    tmpCDSet := TClientDataSet.Create(Application);
    tmpCDSet.Data := CDSetList.Data;

    tmpCDSet.IndexFieldNames := 'accutype';

    tmpCDSet.First;
    while Not(tmpCDSet.Eof) do
    begin
      if (pn_SlpNo.Caption = '') or
         (tmpCDSet.UpdateStatus <> usUnModified) then
      begin
         CreateDataArrary('90', '입원미수금대체');
         CreateDataArrary('04', '외래정산액');
         CreateDataArrary('05', '퇴원미수');
         CreateDataArrary('06', '보험과(심사청구)');
         CreateDataArrary('12', '가수금');
         CreateDataArrary('17', '이상현');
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
                              '04' ,     //입원미수금
                              IntToStr(icnt),
                              vaccutype,
                              vacct_cd,
                              vitemtype,
                              vcd_yn,
                              vamount,
                              vrowno,
                              vtitle) ;          *)
    if rc = 0 then
      MessageDlg('서버가 기동되어있지 않습니다. 의료정보실에 문의하십시오', mtWarning, [mbOK], 0)
    else if rc < 0 then
      MessageDlg(sErrMsg + '오류번호 : ' + IntToStr(rc), mtWarning, [mbOK], 0)
    else
      bbt_SelectClick(Sender);

  finally
    tmpCDSet := nil;
  end;

end;

procedure TGC1143S.bbt_DeleteClick(Sender: TObject);
var
  rc : LongInt;
  sErrMsg : string;
begin
  (* 서버위치 : gca_p_20_c.pas  (gca_p_28.pc)
  rc := gca_p_delGCSLPWNT02(sErrMsg,
	DateToStr2(dtp_FisDte.Date),
	ed_Hospi.Text,
	Replace(pn_SlpNo.Caption, '-',''),
        '04' );   //입원미수금       *)

  if rc = 0 then
    MessageDlg('서버가 기동되어있지 않습니다. 의료정보실에 문의하십시오', mtWarning, [mbOK], 0)
  else if rc < 0 then
    MessageDlg(sErrMsg + '오류번호 : ' + IntToStr(rc), mtWarning, [mbOK], 0)
  else
  begin
    MessageDlg('삭제완료되었습니다', mtInformation, [mbOK], 0);
    CDSetTrs.EmptyDataSet;
    CDSetList.EmptyDataSet;
    CDSetList.Close;
  end;
end;

procedure TGC1143S.CDSetListAfterClose(DataSet: TDataSet);
begin
  CDSetTrs.Close;
  sttxt_Regdte.Caption:= '';
  pn_SlpNo.Caption   := '';
  ps_Data.ActivePage := ts_List;
  ts_Trs.TabVisible  := False;
  bbt_Print1.Enabled := False;
  pnlD_Mony.Caption  := '';
  pnlC_Mony.Caption  := '';
  sttxt_PreAmount.Caption := '';
  sttxt_Amount02.Caption  := '';
  sttxt_SlpAmount.Caption := '';
  sttxt_Amount04.Caption  := '';
  sttxt_Amount05.Caption  := '';
  sttxt_Amount06.Caption  := '';
  sttxt_Amount12.Caption  := '';
  sttxt_Amount17.Caption  := '';
  sttxt_CurrAmt.Caption   := '';
  sttxt_disAmt.Caption   := '';
  sttxt_Amount10.Caption := '';
  sttxt_Amount11.Caption := '';
  sttxt_Amount13.Caption := '';
  sttxt_Amount14.Caption := '';
  sttxt_Amount15.Caption := '';
  sttxt_Amount16.Caption := '';

end;

procedure TGC1143S.CDSetListAfterOpen(DataSet: TDataSet);
begin
  if CDSetList.Eof then Exit;

  DisplaySummary;

  DBGrid1.SelectedIndex := 6;
  DBGrid1.SetFocus;
  if CDSetList.FieldByName('slpno').AsString <> '' then
  begin
    pn_SlpNO.Caption := Copy(CDSetList.FieldByName('slpno').DisplayText, 1,8) + '-' +
                        Copy(CDSetList.FieldByName('slpno').DisplayText, 9,1) + '-' +
                        Copy(CDSetList.FieldByName('slpno').DisplayText, 10,3)    ;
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

procedure TGC1143S.CDSetTrsAfterOpen(DataSet: TDataSet);
var
  tmpCDSet: TClientDataSet;
  totDAmt, totCAmt  : Double;
begin
  tmpCDSet := nil;
  try
    if CDSetTrs.Eof then Exit;
    sttxt_Regdte.Caption     := CDSetTrs.FieldByName('regdte').DisplayText ;

    (* 가전표 차변/대변 합계 구하기 *)
    tmpCDSet := TClientDataSet.Create(CDSetTrs);
    tmpCDSet.Data := CDSetTrs.Data;
    tmpCDSet.First;
    totDAmt := 0;
    totCAmt := 0;
    while Not(tmpCDSet.Eof) do
    begin
      totDAmt := totDAmt + tmpCDSet.FieldByName('d_mony').AsFloat;
      totCAmt := totCAmt + tmpCDSet.FieldByName('c_mony').AsFloat;
      tmpCDSet.Next;
    end;

    CDSetTrs.IndexFieldNames := 'FIS_DTE;SLP_CD;SEQNO;ROWNO';
//    sttxt_Regdte.Caption     := CDSetTrs.FieldByName('regdte').DisplayText ;
    pnlD_Mony.Caption        := FloatToStrF(totDAmt, ffCurrency, 16,0);
    pnlC_Mony.Caption        := FloatToStrF(totCAmt, ffCurrency, 16,0);
  finally
    tmpCDSet := nil;
  end;
end;

procedure TGC1143S.bbt_exitClick(Sender: TObject);
begin
  Close;
end;

procedure TGC1143S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GC1143S := NIL;
end;

procedure TGC1143S.CDSetTrsCalcFields(DataSet: TDataSet);
begin
  if CDSetTrs.RecNo > 0 then CDSetTrs.FieldByName('CaRowNo').Value := CDSetTrs.RecNo
  else CDSetTrs.FieldByName('CaRowNo').Value := CDSetTrs.RecordCount + 1;
end;

procedure TGC1143S.ed_HospiChange(Sender: TObject);
begin
  dblcombx_Hospi.KeyValue := ed_Hospi.Text;
end;

procedure TGC1143S.dblcombx_hospiClick(Sender: TObject);
begin
  ed_Hospi.Text := dblcombx_Hospi.KeyValue;
end;

procedure TGC1143S.dtp_FisMonthKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_RETURN then PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC1143S.bbt_print1Click(Sender: TObject);
begin
  try
    GC1143R := TGC1143R.Create(Application);
    with GC1143R do
    begin
      qrlbl_Hospi.Caption := dblcombx_Hospi.Text;
      qrlbl_FisMOnth.Caption := Copy(DateToStr(dtp_FisMonth.Date), 1, 7);  //ed)1999-11
      CDSetList.Close;

      CDSetList.Open;
      QuickRep1.PreView;
      Free;
    end;
  finally
    GC1143R := nil;
  end;
end;

procedure TGC1143S.CDSetListamount04SetText(Sender: TField; const Text: String);
begin
  Sender.OnSetText := nil;
  if DBGrid1.SelectedIndex = 7 then   (*퇴원미수금 차감 *)
     CDSetList.FieldByName('amount90').AsFloat :=  CDSetList.FieldByName('amount90').AsFloat
                                                  + TField(Sender).AsFloat
                                                  - To_Number(Text)
  else                                (*그외는 가산 *)
    CDSetList.FieldByName('amount90').AsFloat :=  CDSetList.FieldByName('amount90').AsFloat
                                                 - TField(Sender).AsFloat
                                                 + To_Number(Text);

    CDSetList.FieldByName('curr_amt').AsFloat   := CDSetList.FieldByName('pre_amount').AsFloat
                                                 + CDSetList.FieldByName('amount02').AsFloat
                                                 - CDSetList.FieldByName('slp_amount').AsFloat
                                                 - CDSetList.FieldByName('amount90').AsFloat ;

  TField(Sender).AsFloat := To_Number(Text);
  DisplaySummary;
  Sender.OnSetText := CDSetListamount04SetText;

end;

procedure TGC1143S.BitBtn1Click(Sender: TObject);
begin
  try
    Screen.Cursor := crHourGlass;
    CDSetList.Close;

    CDSetList.Open;

    if (CDSetList.RecordCount = 0) then begin
      MessageDlg('자료가 존재하지 않습니다.', mtInformation, [mbOK], 0);
      Exit;
    end;

//    CDSToExcel(CDSetList);

  finally
    Screen.Cursor := crDefault;
  end;

end;

procedure TGC1143S.CDSetListCalcFields(DataSet: TDataSet);
begin
  CDSetList.FieldByName('CaDate').AsString := DateToStr2(dtp_FisDte.Date);

  If dblcombx_hospi.Text <> '' Then
     CDSetList.FieldByName('CaHospi').AsString := dblcombx_hospi.Text
  else
     CDSetList.FieldByName('CaHospi').AsString := '전체';

end;

end.
