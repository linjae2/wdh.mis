(*=============================================================================
   시스템  명 : 일반관리-재무회계
   작  성  일 : 1999
   작  성  자 : 이창남
   프로그램명 : GC1140R 일일의료수입현황 출력
   개      요 : 일일의료수입현황 출력
   특기사항   : *GC1140S의 폼에 있는 데이터셋을 사용한다.
                *SubDetail을 4개사용하여 각각의 데이터 셋을 별도록 출력한다.
                1.SubDeatil1 : 발생의료수입   - GC1140S.CDSetAmt
                2.SubDeatil2 : 발생카드수입   - GC1140S.CDSetCard
                3.SubDeatil3 : 입금카드수입   - GC1140S.CDSetCardIn
                4.SubDeatil4 : 입금카드수수료 - GC1140S.CDSetSuSu
                *각 SubDeatil의 HasBand프로퍼티에서 HasFooter를 선택하여
                해당 FooterBand에 합계표시(GC1140S의 각 폼의 합계해당하는 항목Assign)
   수  정  일 :
   수  정  자 : 이창남
   수정  내용 :
 =============================================================================*)
unit GC1140B;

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
   Qrctrls,
   QuickRpt,
   ExtCtrls,
   GC1140T;

type
   TGC1140R = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      DetailBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRShape8: TQRShape;
      QRLabel2: TQRLabel;
      QRShape9: TQRShape;
      QRShape10: TQRShape;
      QRShape11: TQRShape;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      QRShape15: TQRShape;
      QRShape16: TQRShape;
      QRShape17: TQRShape;
      QRShape18: TQRShape;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRSubDetail1: TQRSubDetail;
      QRShape19: TQRShape;
      QRShape20: TQRShape;
      QRShape21: TQRShape;
      QRShape22: TQRShape;
      QRShape23: TQRShape;
      QRShape24: TQRShape;
      QRShape25: TQRShape;
      QRShape26: TQRShape;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText11: TQRDBText;
      QRDBText12: TQRDBText;
      QRDBText13: TQRDBText;
      QRDBText14: TQRDBText;
      QRSubDetail2: TQRSubDetail;
      QRShape27: TQRShape;
      QRShape28: TQRShape;
      QRShape29: TQRShape;
      QRShape30: TQRShape;
      QRShape31: TQRShape;
      QRShape32: TQRShape;
      QRShape33: TQRShape;
      QRShape34: TQRShape;
      QRDBText15: TQRDBText;
      QRDBText16: TQRDBText;
      QRDBText17: TQRDBText;
      QRDBText18: TQRDBText;
      QRDBText19: TQRDBText;
      QRDBText20: TQRDBText;
      QRDBText21: TQRDBText;
      QRSubDetail3: TQRSubDetail;
      QRShape35: TQRShape;
      QRShape36: TQRShape;
      QRShape37: TQRShape;
      QRShape38: TQRShape;
      QRShape39: TQRShape;
      QRShape40: TQRShape;
      QRShape41: TQRShape;
      QRShape42: TQRShape;
      QRDBText22: TQRDBText;
      QRDBText23: TQRDBText;
      QRDBText24: TQRDBText;
      QRDBText25: TQRDBText;
      QRDBText26: TQRDBText;
      QRDBText27: TQRDBText;
      QRDBText28: TQRDBText;
      QRSubDetail4: TQRSubDetail;
      QRShape43: TQRShape;
      QRShape44: TQRShape;
      QRShape45: TQRShape;
      QRShape46: TQRShape;
      QRShape47: TQRShape;
      QRShape48: TQRShape;
      QRShape49: TQRShape;
      QRShape50: TQRShape;
      QRDBText29: TQRDBText;
      QRDBText30: TQRDBText;
      QRDBText31: TQRDBText;
      QRDBText32: TQRDBText;
      QRDBText33: TQRDBText;
      QRDBText34: TQRDBText;
      QRDBText35: TQRDBText;
      GroupFooterBand1: TQRBand;
      GroupFooterBand2: TQRBand;
      QRShape7: TQRShape;
      qrlbl_Misu: TQRLabel;
      QRShape6: TQRShape;
      QRShape5: TQRShape;
      QRShape4: TQRShape;
      QRShape2: TQRShape;
      QRShape1: TQRShape;
      QRShape3: TQRShape;
      qrsp_line1: TQRShape;
      QRShape59: TQRShape;
      qrlbl_totAmt: TQRLabel;
      QRShape60: TQRShape;
      QRShape61: TQRShape;
      QRShape62: TQRShape;
      QRShape63: TQRShape;
      QRShape64: TQRShape;
      QRShape65: TQRShape;
      QRShape66: TQRShape;
      QRShape67: TQRShape;
      qrlbl_totAmt4: TQRLabel;
      QRShape68: TQRShape;
      QRShape69: TQRShape;
      QRShape70: TQRShape;
      QRShape71: TQRShape;
      QRShape72: TQRShape;
      QRShape73: TQRShape;
      QRShape74: TQRShape;
      QRLabel20: TQRLabel;
      QRLabel22: TQRLabel;
      QRLabel23: TQRLabel;
      qrlbl_totAmt3: TQRLabel;
      qrlbl_Misu3: TQRLabel;
      qrlbl_Misu1: TQRLabel;
      qrlbl_Misu2: TQRLabel;
      qrlbl_totAmt1: TQRLabel;
      qrlbl_totAmt2: TQRLabel;
      QRShape75: TQRShape;
      qrlbl_Card: TQRLabel;
      QRShape76: TQRShape;
      QRShape77: TQRShape;
      QRShape78: TQRShape;
      QRShape79: TQRShape;
      QRShape80: TQRShape;
      QRShape81: TQRShape;
      QRLabel18: TQRLabel;
      qrlbl_Card3: TQRLabel;
      qrlbl_Card1: TQRLabel;
      qrlbl_Card2: TQRLabel;
      QRShape83: TQRShape;
      qrlbl_Amt: TQRLabel;
      QRShape84: TQRShape;
      QRShape85: TQRShape;
      QRShape86: TQRShape;
      QRShape87: TQRShape;
      QRShape88: TQRShape;
      QRShape89: TQRShape;
      QRLabel19: TQRLabel;
      qrlbl_Amt3: TQRLabel;
      qrlbl_Amt2: TQRLabel;
      qrlbl_Amt1: TQRLabel;
      QRShape98: TQRShape;
      qrlbl_Pre: TQRLabel;
      QRShape99: TQRShape;
      QRShape100: TQRShape;
      QRShape101: TQRShape;
      QRShape102: TQRShape;
      QRShape103: TQRShape;
      QRShape104: TQRShape;
      QRShape105: TQRShape;
      QRLabel27: TQRLabel;
      qrlbl_Pre3: TQRLabel;
      QRLabel29: TQRLabel;
      QRShape106: TQRShape;
      QRShape107: TQRShape;
      QRShape108: TQRShape;
      QRShape109: TQRShape;
      QRShape110: TQRShape;
      qrlbl_PreIn3: TQRLabel;
      QRShape111: TQRShape;
      qrlbl_PreIn: TQRLabel;
      QRShape112: TQRShape;
      QRShape114: TQRShape;
      qrlbl_Pre2: TQRLabel;
      qrlbl_Pre1: TQRLabel;
      qrlbl_PreIn2: TQRLabel;
      qrlbl_Prein1: TQRLabel;
      GroupFooterBand3: TQRBand;
      QRLabel36: TQRLabel;
      QRShape115: TQRShape;
      QRShape116: TQRShape;
      QRShape117: TQRShape;
      QRShape118: TQRShape;
      QRShape119: TQRShape;
      qrlbl_CardIn3: TQRLabel;
      QRShape120: TQRShape;
      qrlbl_CardIn: TQRLabel;
      QRShape121: TQRShape;
      qrlbl_CardIn2: TQRLabel;
      qrlbl_CardIn1: TQRLabel;
      GroupFooterBand4: TQRBand;
      QRLabel41: TQRLabel;
      QRShape123: TQRShape;
      QRShape124: TQRShape;
      QRShape125: TQRShape;
      QRShape126: TQRShape;
      QRShape127: TQRShape;
      qrlbl_SuSu3: TQRLabel;
      QRShape128: TQRShape;
      qrlbl_SuSu: TQRLabel;
      QRShape129: TQRShape;
      qrlbl_SuSu2: TQRLabel;
      qrlbl_SuSu1: TQRLabel;
      QRLabel46: TQRLabel;
      QRShape131: TQRShape;
      QRShape132: TQRShape;
      QRShape133: TQRShape;
      QRShape134: TQRShape;
      QRShape135: TQRShape;
      qrlbl_totCard3: TQRLabel;
      QRShape136: TQRShape;
      qrlbl_totCard: TQRLabel;
      QRShape137: TQRShape;
      QRShape138: TQRShape;
      qrlbl_totCard2: TQRLabel;
      qrlbl_totCard1: TQRLabel;
      QRShape139: TQRShape;
      QRLabel51: TQRLabel;
      QRShape140: TQRShape;
      QRShape141: TQRShape;
      QRShape142: TQRShape;
      QRShape143: TQRShape;
      QRShape144: TQRShape;
      qrlbl_Real3: TQRLabel;
      QRShape145: TQRShape;
      qrlbl_Real: TQRLabel;
      QRShape146: TQRShape;
      qrlbl_Real2: TQRLabel;
      qrlbl_Real1: TQRLabel;
      GroupHeaderBand1: TQRBand;
      QRLabel56: TQRLabel;
      GroupHeaderBand2: TQRBand;
      QRLabel57: TQRLabel;
      GroupHeaderBand3: TQRBand;
      QRLabel58: TQRLabel;
      QRLabel17: TQRLabel;
      qrlbl_Hospi: TQRLabel;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel26: TQRLabel;
      QRLabel28: TQRLabel;
      QRLabel30: TQRLabel;
      QRLabel31: TQRLabel;
      QRLabel32: TQRLabel;
      QRLabel33: TQRLabel;
      QRLabel34: TQRLabel;
      QRLabel35: TQRLabel;
      QRLabel37: TQRLabel;
      QRLabel38: TQRLabel;
      QRLabel39: TQRLabel;
      QRLabel40: TQRLabel;
      QRLabel42: TQRLabel;
      QRLabel45: TQRLabel;
      QRShape90: TQRShape;
      QRShape91: TQRShape;
      QRShape51: TQRShape;
      qrlbl_totCurAmt: TQRLabel;
      QRShape52: TQRShape;
      QRShape53: TQRShape;
      QRShape54: TQRShape;
      QRShape55: TQRShape;
      QRShape56: TQRShape;
      QRShape57: TQRShape;
      QRShape58: TQRShape;
      QRLabel21: TQRLabel;
      qrlbl_CurAmt: TQRLabel;
      QRLabel24: TQRLabel;
      QRLabel43: TQRLabel;
      QRLabel44: TQRLabel;
      QRShape82: TQRShape;
      qrlbl_FisDte: TQRLabel;
      QRLabel25: TQRLabel;
      QRSysData2: TQRSysData;
      procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
      procedure QRDBText7Print(sender: TObject; var Value: string);
      procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure GroupFooterBand4AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure GroupFooterBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure GroupFooterBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure GroupFooterBand3BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure GroupFooterBand4BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure GroupFooterBand2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
   private
      fMoreData: Boolean;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC1140R: TGC1140R;

implementation
uses GCCommon;
{$R *.DFM}

procedure TGC1140R.QuickRep1NeedData(Sender: TObject;
   var MoreData: Boolean);
begin
   MoreData := fMoreData;

end;

procedure TGC1140R.QRDBText7Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', To_Number(Value));
end;

procedure TGC1140R.DetailBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   fMoreData := False;
end;

procedure TGC1140R.GroupFooterBand4AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   fMoreData := False;
end;

procedure TGC1140R.GroupFooterBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   (*의료수입합계표시*)
   with GC1140S do
   begin
      qrlbl_Amt1.Caption := sttxt_Amt1.Caption;
      qrlbl_Amt2.Caption := sttxt_Amt2.Caption;
      qrlbl_Amt.Caption := sttxt_Amt.Caption;
   end;
end;

procedure TGC1140R.GroupFooterBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   (*발생카드수입합계표시*)
   with GC1140S do
   begin
      qrlbl_Card1.Caption := sttxt_Card1.Caption;
      qrlbl_Card2.Caption := sttxt_Card2.Caption;
      qrlbl_Card.Caption := sttxt_Card.Caption;

      (*당일입금미수금표시*)
      qrlbl_Misu1.Caption := ed_Misu1.Text;
      qrlbl_Misu2.Caption := ed_Misu2.Text;
      qrlbl_Misu.Caption := ed_Misu.Text;

      (*당일발생보통예금표시*)
      qrlbl_totAmt1.Caption := sttxt_totAmt1.Caption;
      qrlbl_totAmt2.Caption := sttxt_totAmt2.Caption;
      qrlbl_totAmt.Caption := FormatFloat('#,##0', To_Number(sttxt_totAmt1.Caption) +
         To_Number(sttxt_totAmt2.Caption));
   end;
end;

procedure TGC1140R.GroupFooterBand3BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   (*당일입금카드합계*)
   with GC1140S do
   begin
      qrlbl_CardIn1.Caption := sttxt_CardIn1.Caption;
      qrlbl_CardIn2.Caption := sttxt_CardIn2.Caption;
      qrlbl_CardIn.Caption := sttxt_CardIn.Caption;
   end;
end;

procedure TGC1140R.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   qrlbl_hospi.Caption := GC1140S.dblcombx_hospi.Text;
   qrlbl_FisDte.Caption := DateToStr(GC1140S.dtp_FisDte.Date);
end;

procedure TGC1140R.GroupFooterBand4BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   with GC1140S do
   begin
      (*당일입금카드수수료합계*)
      qrlbl_SuSu1.Caption := sttxt_SuSu1.Caption;
      qrlbl_SuSu2.Caption := sttxt_SuSu2.Caption;
      qrlbl_SuSu.Caption := sttxt_SuSu.Caption;
      (*당일입금카드총계*)
      qrlbl_totCard1.Caption := sttxt_totCard1.Caption;
      qrlbl_totCard2.Caption := sttxt_totCard2.Caption;
      qrlbl_totCard.Caption := sttxt_totCard.Caption;
      (*실입금액*)
      qrlbl_Real1.Caption := FormatFloat('#,##0', To_Number(sttxt_totAmt1.Caption) +
         To_Number(sttxt_CardIn1.Caption));

      qrlbl_Real2.Caption := FormatFloat('#,##0', To_Number(sttxt_totAmt2.Caption) +
         To_Number(sttxt_CardIn2.Caption));

      qrlbl_Real.Caption := FormatFloat('#,##0', To_Number(qrlbl_Real1.Caption) +
         To_Number(qrlbl_Real2.Caption) +
         To_Number(qrlbl_Real3.Caption));
   end;
end;

procedure TGC1140R.GroupFooterBand2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   QuickRep1.NewPage;
end;

end.

