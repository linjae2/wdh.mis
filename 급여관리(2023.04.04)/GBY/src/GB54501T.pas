unit GB54501T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, jpeg, ExtCtrls, sButtonControl, sCustomButton;

type
  TGB54501S = class(TForm)
    Panel1: TPanel;
    Panel69: TPanel;
    Image1: TImage;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    lbl_sTotmon: TLabel;
    lbl_sAppbon: TLabel;
    lbl_sTotbon: TLabel;
    lbl_total1: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label11: TLabel;
    Label16: TLabel;
    lbl_sTotBbon: TLabel;
    lbl_sTotBmon: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Panel63: TPanel;
    Panel64: TPanel;
    Panel66: TPanel;
    Panel4: TPanel;
    Panel52: TPanel;
    lbl_sIncded: TLabel;
    Panel76: TPanel;
    lbl_sBasded: TLabel;
    lbl_bonins: TLabel;
    Panel77: TPanel;
    Panel78: TPanel;
    Panel79: TPanel;
    lbl_sSptype: TLabel;
    lbl_sSpuamt: TLabel;
    Panel80: TPanel;
    lbl_sByang1: TLabel;
    lbl_sFamded: TLabel;
    lbl_sOldded: TLabel;
    lbl_sOldnum: TLabel;
    Panel81: TPanel;
    Panel82: TPanel;
    Panel83: TPanel;
    lbl_sHndnum: TLabel;
    lbl_sHndded: TLabel;
    Panel84: TPanel;
    lbl_sWomtyp: TLabel;
    lbl_sWomded: TLabel;
    Panel85: TPanel;
    lbl_sRchild: TLabel;
    lbl_sRchded: TLabel;
    Panel86: TPanel;
    Panel87: TPanel;
    lbl_sSosded: TLabel;
    lbl_sPerded: TLabel;
    Panel88: TPanel;
    Panel89: TPanel;
    Label53: TLabel;
    Panel90: TPanel;
    Label55: TLabel;
    lbl_sInsded: TLabel;
    lbl_sMedded: TLabel;
    Panel97: TPanel;
    Label67: TLabel;
    lbl_sHusded: TLabel;
    Panel98: TPanel;
    Label69: TLabel;
    lbl_sGided1: TLabel;
    Panel99: TPanel;
    Label71: TLabel;
    lbl_sHusded3: TLabel;
    Panel100: TPanel;
    lbl_total3: TLabel;
    lbl_sPyjded: TLabel;
    Panel91: TPanel;
    Label54: TLabel;
    lbl_sEduded: TLabel;
    Panel92: TPanel;
    lbl_sRrincs: TLabel;
    lbl_sVenamt: TLabel;
    lbl_sSectax: TLabel;
    lbl_sJhtaxd: TLabel;
    Panel93: TPanel;
    Panel94: TPanel;
    Panel95: TPanel;
    Panel96: TPanel;
    lbl_sCarded: TLabel;
    lbl_11: TLabel;
    Panel101: TPanel;
    Panel102: TPanel;
    Label65: TLabel;
    Panel103: TPanel;
    Panel104: TPanel;
    lbl_sStdamt: TLabel;
    lbl_sOuttax: TLabel;
    Panel10: TPanel;
    Panel11: TPanel;
    lbl_sGamtax: TLabel;
    Panel12: TPanel;
    lbl_sInctax: TLabel;
    Panel13: TPanel;
    lbl_13: TLabel;
    Panel14: TPanel;
    lbl_sHustax: TLabel;
    Panel15: TPanel;
    lbl_14: TLabel;
    Panel16: TPanel;
    lbl_sForded: TLabel;
    Panel17: TPanel;
    Label9: TLabel;
    Panel18: TPanel;
    lbl_sTded03: TLabel;
    lbl_sRinamt: TLabel;
    lbl_total2: TLabel;
    Panel5: TPanel;
    Panel19: TPanel;
    Panel20: TPanel;
    Panel21: TPanel;
    Panel22: TPanel;
    Panel23: TPanel;
    Panel28: TPanel;
    Panel38: TPanel;
    sbtnPrint: TsBitBtn;
    lbl_sRedtax: TLabel;
    lbl_sRestax: TLabel;
    lbl_sNontax: TLabel;
    lbl_total4: TLabel;
    lbl_sBrdtax: TLabel;
    lbl_sBrstax: TLabel;
    lbl_sBrntax: TLabel;
    lbl_total5: TLabel;
    lbl_total7: TLabel;
    lbl_sTrntax: TLabel;
    lbl_sTrstax: TLabel;
    lbl_sTrdtax: TLabel;
    sBtnExit: TsBitBtn;
    Panel24: TPanel;
    lbl_sRchildbirth: TLabel;
    lbl_sRchildbired: TLabel;
    Edit1: TEdit;
    Panel25: TPanel;
    Label1: TLabel;
    lbl_sHouse: TLabel;
    procedure sButton2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sbtnPrintClick(Sender: TObject);
    procedure sBtnExitClick(Sender: TObject);
  private
    { Private declarations }
    fDestYear: String;
  public
    { Public declarations }
    procedure expected_CalcTax(DestDt, JobTypeCD, DestId: String);
    procedure DisplayTax;
  end;

var
  GB54501S: TGB54501S;

implementation

uses gbyradjt_cls, gbyradjt_p_01_2005, mUtils, comfunc, GBDMT, GASPLHT,
     SERPMSGU, GBYRADJMT, GB54501B;

{$R *.dfm}

procedure TGB54501S.expected_CalcTax(DestDt, JobTypeCD, DestId: String);
var
  rc: integer;
  icheck1, icheck2: string;
begin
   {처리대상 직종 판단-mUtils.pas}
   icheck1 := '1';
   icheck2 := '0';
   fDestYear := Copy(DestDt, 1, 4);

   try
      rc := expected_gby_calc01_proc_2005(DestDt,
                                          JobTypeCD,
                                          DestId,    // 처리할 개인번호
                                          s_UserId,
                                          icheck1,   //정산연도 효도휴가비 적용
                                          icheck2);  //정산연도 효도휴가비 적용
   finally
   end;

end;

procedure TGB54501S.DisplayTax;
begin
   lbl_bonins.Caption  := '1 ';
   lbl_sTotmon.Caption := FormatFloat('#,##0 ', tad_NOW_P_SUM);
   lbl_sTotbon.Caption := FormatFloat('#,##0 ', tad_NOW_B_SUM);

   lbl_sTotBmon.Caption := FormatFloat('#,##0 ', tad_PRE_P_SUM1 + tad_PRE_P_SUM2); //종전
   lbl_sTotBbon.Caption := FormatFloat('#,##0 ', tad_PRE_B_SUM1 + tad_PRE_B_SUM2); //종전

   //인정상여
   lbl_sAppbon.Caption := FormatFloat('#,##0 ', tad_NOW_PB_SUM); //
   Label33.Caption     := FormatFloat('#,##0 ', tad_PRE_PB_SUM1 + tad_PRE_PB_SUM2);

   ///계
   lbl_total1.Caption := FormatFloat('#,##0 ', tad_NOW_P_SUM + tad_NOW_B_SUM + tad_NOW_PB_SUM);

   Label34.Caption    := FormatFloat('#,##0 ', tad_PRE_P_SUM1 + tad_PRE_P_SUM2 +
                                               tad_PRE_B_SUM1 + tad_PRE_B_SUM2 +
                                               tad_PRE_PB_SUM1 + tad_PRE_PB_SUM2);
//   lbl_sNontot.Caption := FormatFloat('#,##0 ', tad_OTHER_TAX);  //기타비과세

   lbl_total2.Caption  := FormatFloat('#,##0 ', tad_WK_P_SUM); //총급여
   lbl_sIncded.Caption := FormatFloat('#,##0 ', tad_WKINCM_D); //근로소득공제
   lbl_sRinamt.Caption := FormatFloat('#,##0 ', tad_WKINCM);   //근로소득금액

   lbl_sBasded.Caption := FormatFloat('#,##0 ', tad_G_PERSON);    //본인공제
   lbl_sSptype.Caption := FormatFloat('#,##0 ', tad_MATE_VAL);    //배우자공제인원
   lbl_sSpuamt.Caption := FormatFloat('#,##0 ', tad_G_MATE);      //부녀자공제금액
   lbl_sByang1.Caption := FormatFloat('#,##0 ', tad_SPSE_VAL);    //부양가족수
   lbl_sFamded.Caption := FormatFloat('#,##0 ', tad_G_SPSE_AMT);  //부양공제금액
   lbl_sHndded.Caption := FormatFloat('#,##0 ', tad_A_SPRT_AMT);  //장애자
   lbl_sHndnum.Caption := FormatFloat('#,##0 ', tad_SPRT_VAL);    //장애자
   lbl_sWomtyp.Caption := FormatFloat('#,##0 ', tad_WOMAN_CHK);   //부녀자
   lbl_sWomded.Caption := FormatFloat('#,##0 ', tad_A_HUSEH);     //부녀자
   lbl_sOldnum.Caption := FormatFloat('#,##0 ', tad_OLD60_VAL + tad_OLD70_VAL); //경로우대
   lbl_sOldded.Caption := FormatFloat('#,##0 ', tad_A_OLD_SAMT);  //경로우대
   lbl_sRchild.Caption := FormatFloat('#,##0 ', tad_CHILD_VAL);   //자녀양육
   lbl_sRchildbirth.Caption := FormatFloat('#,##0 ', tad_CHILDBIRTH_VAL);   //자녀양육
   lbl_sRchded.Caption := FormatFloat('#,##0 ', tad_A_CHILD_AMT);
   lbl_sRchildbired.Caption := FormatFloat('#,##0 ', tad_A_CHILDBIRTH_AMT);


   lbl_sSosded.Caption := FormatFloat('#,##0 ', tad_PRIME_AMT);   //소수
   ///----------------------- 기본,추가공제 항목 끝----------------------------//
   lbl_sPerded.Caption := FormatFloat('#,##0 ', tad_PENSI_AMT);    //연금보험료
   lbl_sInsded.Caption := FormatFloat('#,##0 ', tad_INSURE_AMT);   //보험료
   lbl_sMedded.Caption := FormatFloat('#,##0 ', tad_MEDI_AMT);     //의료비
   lbl_sEduded.Caption := FormatFloat('#,##0 ', tad_EDUCA_AMT);    //교육비
   lbl_sGided1.Caption := FormatFloat('#,##0 ', tad_GIFT_AMT);     //기부금

//2010.01.22값이 표기되지 않아서 추가
    lbl_sHusded.Caption := FormatFloat('#,##0 ', tad_HFUND_AMT_2);    //주택임차차입금원리금상환액
    lbl_sHusded3.Caption    := FormatFloat('#,##0 ', tad_HFUND_AMT_3);     //장기주택저당차입금이자상환액
{//2010.01.22 (2008년 연말정산까지 혼인이사로 사용)
 lbl_sHusded.Caption := FormatFloat('#,##0 ', tad_HFUND_AMT); //주택자금
 Label72.Caption    := FormatFloat('#,##0 ', tad_MARR_AMT);     //혼인,이사,...
}
  lbl_total3.Caption  := FormatFloat('#,##0 ', tad_INSURE_AMT + tad_MEDI_AMT  +
                                               tad_EDUCA_AMT  + tad_HFUND_AMT +
                                               tad_GIFT_AMT   + tad_MARR_AMT);
   lbl_sPyjded.Caption := FormatFloat('#,##0 ', tad_STAND_TAX); //표준

   lbl_sRrincs.Caption := FormatFloat('#,##0 ', tad_DED_WKINCM); //차감소득
   lbl_sJhtaxd.Caption := FormatFloat('#,##0 ', tad_JP_INCOM_D); //개인연금
   lbl_sSectax.Caption := FormatFloat('#,##0 ', tad_JS_INCOM_D); //연금저축
///2010.01.19주택마련 추가 -start
    lbl_sHouse.Caption := FormatFloat('#,##0 ', tad_HFUND_AMT_1);    //주택자금
///2010.01.19주택마련 추가 -end
   lbl_sVenamt.Caption := FormatFloat('#,##0 ', tad_JT_INCOM_D); //투자조합
   lbl_sCarded.Caption := FormatFloat('#,##0 ', tad_JP_CARD_D);  //신용카드
   lbl_11.Caption      := FormatFloat('#,##0 ', tad_JP_COMP_D);  //우리사주
   lbl_sStdamt.Caption := FormatFloat('#,##0 ', tad_TS_INCOM_D); //종합소득과세
   lbl_sOuttax.Caption := FormatFloat('#,##0 ', tad_CALC_INCOM); //산출세액
   lbl_sGamtax.Caption := FormatFloat('#,##0 ', tad_REMIT_TAX);  //감면세액
   lbl_sInctax.Caption := FormatFloat('#,##0 ', tad_WK_INCOM);   //근로소득세액
   lbl_13.Caption      := FormatFloat('#,##0 ', tad_JNAP_TAX);   //납세조합세액
   lbl_sHustax.Caption := FormatFloat('#,##0 ', tad_H_INCOM);    //주택차입금세액
   Label9.Caption      := FormatFloat('#,##0 ', tad_GOVE_GIFT);  //정치자금세액공제
   lbl_14.Caption      := FormatFloat('#,##0 ', tad_FUND_AMT);  //장기주식형펀드공제
//   lbl_14.Caption      := FormatFloat('#,##0 ', tad_STOCK_AMT);  //장기증권
   lbl_sForded.Caption := FormatFloat('#,##0 ', tad_NAP_FORE);   //외국인납부세액
   Label65.Caption     := FormatFloat('#,##0 ', tad_JR_INCOM_D); //

   lbl_sRedtax.Caption := FormatFloat('#,##0 ', tad_CALC_JITAX); //결정세액 소득세
   lbl_sRestax.Caption := FormatFloat('#,##0 ', tad_CALC_JSTAX); //결정세액 주민세
   lbl_sNontax.Caption := FormatFloat('#,##0 ', tad_CALC_JRTAX); //결정세액 농특세

   lbl_sBrdtax.Caption := FormatFloat('#,##0 ', tad_PRE_JITAX + tad_NOW_JITAX); //종전세액 소득세
   lbl_sBrstax.Caption := FormatFloat('#,##0 ', tad_PRE_JSTAX + tad_NOW_JSTAX); //종전세액 주민세
   lbl_sBrntax.Caption := FormatFloat('#,##0 ', tad_PRE_JRTAX + tad_NOW_JRTAX); //종전세액 농특세

//   lbl_sPrrtax.Caption := FormatFloat('#,##0 ', tad_NOW_JITAX); //현세액 소득세
//   lbl_sPrstax.Caption := FormatFloat('#,##0 ', tad_NOW_JSTAX); //현세액 주민세
//   lbl_sPrntax.Caption := FormatFloat('#,##0 ', tad_NOW_JRTAX); //현세액 농특세

   lbl_sTrdtax.Caption := FormatFloat('#,##0 ', tad_GAP_JITAX); //차감징수세액 소득세
   lbl_sTrstax.Caption := FormatFloat('#,##0 ', tad_GAP_JSTAX); //차감징수세액 주민세
   lbl_sTrntax.Caption := FormatFloat('#,##0 ', tad_GAP_JRTAX); //차감징수세액 농특세

   lbl_sTded03.Caption := FormatFloat('#,##0 ', tad_TAX_SUM); //세액공제계
   lbl_total4.Caption  := FormatFloat('#,##0 ', tad_CALC_JITAX + tad_CALC_JSTAX + tad_CALC_JRTAX);
   lbl_total5.Caption  := FormatFloat('#,##0 ', tad_PRE_JITAX + tad_PRE_JSTAX + tad_PRE_JRTAX +
                                                tad_NOW_JITAX + tad_NOW_JSTAX + tad_NOW_JRTAX);
//   lbl_total6.Caption  := FormatFloat('#,##0 ', tad_NOW_JITAX + tad_NOW_JSTAX + tad_NOW_JRTAX);
   lbl_total7.Caption  := FormatFloat('#,##0 ', tad_GAP_JITAX + tad_GAP_JSTAX + tad_GAP_JRTAX);
end;

procedure TGB54501S.sButton2Click(Sender: TObject);
begin
   Close;
end;

procedure TGB54501S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB54501S := nil;
   Action := caFree;
end;

procedure TGB54501S.sbtnPrintClick(Sender: TObject);
var
   sDate: string;
   s_RepDt: string;
begin
   GB54501R := TGB54501R.Create(Application);
   with GB54501R do
   begin
      qlbl_Title.Caption  := fDestYear + '년 연말정산자동계산';
      qlblNowDate.Caption := FormatDateTime('YYYY년 MM월 DD일', Now);
      qlbl_ID.Caption  := tad_ID;
      qlbl_NM.Caption  := tad_NM;
      qlbl_SSN.Caption := Copy(tad_SSN, 1, 6) + '-' + Copy(tad_SSN, 7, 8);

      if (Trim(tad_ID) = '') then
      begin
         MessageDlg('해당데이터가 존재하지 않습니다',mtInformation, [mbOK], 0);
         GB54501R.Close;
         exit;
      end;

      qlbl_bonins.Caption    :=  lbl_bonins.Caption;
      qlbl_sTotmon.Caption   :=  lbl_sTotmon.Caption;
      qlbl_sTotbon.Caption   :=  lbl_sTotbon.Caption;
      qlbl_sTotBmon.Caption  :=  lbl_sTotBmon.Caption;
      qlbl_sTotBbon.Caption  :=  lbl_sTotBbon.Caption;
      qlbl_sAppbon.Caption   :=  lbl_sAppbon.Caption;
      qLabel33.Caption       :=  Label33.Caption;
      qlbl_total1.Caption    :=  lbl_total1.Caption;
      qLabel34.Caption       :=  Label34.Caption;
      qlbl_total2.Caption    :=  lbl_total2.Caption;
      qlbl_sIncded.Caption   :=  lbl_sIncded.Caption;
      qlbl_sRinamt.Caption   :=  lbl_sRinamt.Caption;
      qlbl_sBasded.Caption   :=  lbl_sBasded.Caption;
      qlbl_sSptype.Caption   :=  lbl_sSptype.Caption;
      qlbl_sSpuamt.Caption   :=  lbl_sSpuamt.Caption;
      qlbl_sByang1.Caption   :=  lbl_sByang1.Caption;
      qlbl_sFamded.Caption   :=  lbl_sFamded.Caption;
      qlbl_sHndded.Caption   :=  lbl_sHndded.Caption;
      qlbl_sHndnum.Caption   :=  lbl_sHndnum.Caption;
      qlbl_sWomtyp.Caption   :=  lbl_sWomtyp.Caption;
      qlbl_sWomded.Caption   :=  lbl_sWomded.Caption;
      qlbl_sOldnum.Caption   :=  lbl_sOldnum.Caption;
      qlbl_sOldded.Caption   :=  lbl_sOldded.Caption;
      qlbl_sRchild.Caption   :=  lbl_sRchild.Caption;
      qlbl_sRchded.Caption   :=  lbl_sRchded.Caption;
      qlbl_sRchildbirth.Caption := lbl_sRchildbirth.Caption;
      qlbl_sRchildbired.Caption := lbl_sRchildbired.Caption;
      qlbl_sSosded.Caption   :=  lbl_sSosded.Caption;
      qlbl_sPerded.Caption   :=  lbl_sPerded.Caption;
      qlbl_sInsded.Caption   :=  lbl_sInsded.Caption;
      qlbl_sMedded.Caption   :=  lbl_sMedded.Caption;
      qlbl_sEduded.Caption   :=  lbl_sEduded.Caption;
      qlbl_sHusded.Caption   :=  lbl_sHusded.Caption;
      qlbl_sGided1.Caption   :=  lbl_sGided1.Caption;
      qLabel72.Caption       :=  lbl_sHusded3.Caption;
      qlbl_total3.Caption    :=  lbl_total3.Caption;
      qlbl_sPyjded.Caption   :=  lbl_sPyjded.Caption;
      qlbl_sRrincs.Caption   :=  lbl_sRrincs.Caption;
      qlbl_sJhtaxd.Caption   :=  lbl_sJhtaxd.Caption;
      qlbl_sSectax.Caption   :=  lbl_sSectax.Caption;
      qlbl_ju.Caption         :=  lbl_sHouse.Caption;
      qlbl_sVenamt.Caption   :=  lbl_sVenamt.Caption;
      qlbl_sCarded.Caption   :=  lbl_sCarded.Caption;
      qlbl_11.Caption        :=  lbl_11.Caption;
      qlbl_sStdamt.Caption   :=  lbl_sStdamt.Caption;
      qlbl_sOuttax.Caption   :=  lbl_sOuttax.Caption;
      qlbl_sGamtax.Caption   :=  lbl_sGamtax.Caption;
      qlbl_sInctax.Caption   :=  lbl_sInctax.Caption;
      qlbl_13.Caption        :=  lbl_13.Caption;
      qlbl_sHustax.Caption   :=  lbl_sHustax.Caption;
      qLabel9.Caption        :=  Label9.Caption;
      qlbl_14.Caption        :=  lbl_14.Caption;
      qlbl_sForded.Caption   :=  lbl_sForded.Caption;
      qLabel65.Caption       :=  Label65.Caption;
      qlbl_sRedtax.Caption   :=  lbl_sRedtax.Caption;
      qlbl_sRestax.Caption   :=  lbl_sRestax.Caption;
      qlbl_sNontax.Caption   :=  lbl_sNontax.Caption;
      qlbl_sBrdtax.Caption   :=  lbl_sBrdtax.Caption;
      qlbl_sBrstax.Caption   :=  lbl_sBrstax.Caption;
      qlbl_sBrntax.Caption   :=  lbl_sBrntax.Caption;
      qlbl_sTrdtax.Caption   :=  lbl_sTrdtax.Caption;
      qlbl_sTrstax.Caption   :=  lbl_sTrstax.Caption;
      qlbl_sTrntax.Caption   :=  lbl_sTrntax.Caption;
      qlbl_sTded03.Caption   :=  lbl_sTded03.Caption;
      qlbl_total4.Caption    :=  lbl_total4.Caption;
      qlbl_total5.Caption    :=  lbl_total5.Caption;
      qlbl_total7.Caption    :=  lbl_total7.Caption;
      GB54501R.QuickRep1.Print;
      GB54501R.Close;
   end;

end;

procedure TGB54501S.sBtnExitClick(Sender: TObject);
begin
   Close;
end;

end.
