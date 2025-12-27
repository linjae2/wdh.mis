//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7303S1 -월말 불용처분감가상각충당명세출력 )
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7303T1;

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
   QuickRpt,
   Qrctrls,
   ExtCtrls,
   ADODB;

type
   TGC7303S1 = class(TForm)
      QuickRep1 : TQuickRep;
      PageHeaderBand1 : TQRBand;
      QRShape2 : TQRShape;
      QRShape1 : TQRShape;
      QRLabel3 : TQRLabel;
      QRLabel4 : TQRLabel;
      QRLabel2 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRSysData2 : TQRSysData;
      QRSysData3 : TQRSysData;
      QRLabel5 : TQRLabel;
      QRLabel21 : TQRLabel;
      QRLabel18 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRLabel16 : TQRLabel;
      DetailBand1 : TQRBand;
      QRDBText4 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRDBText12 : TQRDBText;
      QRDBText1 : TQRDBText;
      QRDBText13 : TQRDBText;
      QRDBText14 : TQRDBText;
      QRBand1 : TQRBand;
      QRLabel20 : TQRLabel;
      QRBand2 : TQRBand;
      QRLabel23 : TQRLabel;
      QRLabel17 : TQRLabel;
      QRExpr3 : TQRExpr;
      QRBand3 : TQRBand;
      QRLabel26 : TQRLabel;
      QRLabel15 : TQRLabel;
      QRExpr2 : TQRExpr;
      QRGroup1 : TQRGroup;
      QRLabel13 : TQRLabel;
      QRLabel22 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRLabel14 : TQRLabel;
      QRExpr1 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRExpr7 : TQRExpr;
      QRExpr8 : TQRExpr;
      QRExpr9 : TQRExpr;
      QRExpr10 : TQRExpr;
      QRExpr11 : TQRExpr;
      QRExpr12 : TQRExpr;
      QRExpr13 : TQRExpr;
      QRExpr14 : TQRExpr;
      QRLabel25 : TQRLabel;
      QRDBText2 : TQRDBText;
      QRLabel27 : TQRLabel;
      QRDBText3 : TQRDBText;
      QRGroup2 : TQRGroup;
      QRBand4 : TQRBand;
      QRDBText5 : TQRDBText;
      QRExpr15 : TQRExpr;
      QRDBText11 : TQRDBText;
      QRLabel1 : TQRLabel;
      QRLabel28 : TQRLabel;
      QRExpr16 : TQRExpr;
      QRExpr17 : TQRExpr;
      QRExpr18 : TQRExpr;
      QRExpr19 : TQRExpr;
      QRExpr20 : TQRExpr;
      QRLabel29 : TQRLabel;
      QRLabel30 : TQRLabel;
      QRLabel31 : TQRLabel;
      QRLabel32 : TQRLabel;
      QRLabel33 : TQRLabel;
      QRLabel19 : TQRLabel;
      QRLabel24 : TQRLabel;
      QRLabel34 : TQRLabel;
      CDSET1 : TADOQuery;
      CDSET1canowdprc : TFloatField;
      CDSET1caprofit : TFloatField;
      CDSET1A_MGTNO : TStringField;
      CDSET1A_MODEL_NM : TStringField;
      CDSET1A_DEAL_DTE : TStringField;
      CDSET1A_DEAL_MONY : TFloatField;
      CDSET1A_ACQ_PRC : TFloatField;
      CDSET1C_PRE_DPRC_SUM : TFloatField;
      CDSET1A_DEAL_CTNT_CD : TStringField;
      CDSET1D_CODNAME : TStringField;
      CDSET1B_ACCT_CD : TStringField;
      CDSET1E_ACCT_NM : TStringField;
      CDSET1DSUM : TFloatField;
      CDSET1pchk : TStringField;
      CDSET1A_SEQNO : TIntegerField;
      procedure CDSET1CalcFields(DataSet : TDataSet);
      procedure QRLabel11Print(sender : TObject; var Value : string);
      procedure QRLabel16Print(sender : TObject; var Value : string);
      procedure QRBand4BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure QRBand3BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);

      procedure QRBand2BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure QRBand4AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRBand3AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QuickRep1BeforePrint(Sender : TCustomQuickRep;
         var PrintReport : Boolean);
      procedure QRLabel19Print(sender : TObject; var Value : string);
      procedure DetailBand1BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7303S1 : TGC7303S1;
   pchkgae, acctgae, sumgae : double;
implementation

uses GC7303T,
   GC7DMT;

{$R *.DFM}

procedure TGC7303S1.CDSET1CalcFields(DataSet : TDataSet);
begin
   with DataSet do
   begin
      //기말상각비
      FieldByName('Canowdprc').Value := FieldByName('C_PRE_DPRC_SUM').Asfloat
         + FieldByName('DSUM').Asfloat;

      //처분손익 = (처분금액 - 잔존가액(미상각비)
                    // 미상각비 = 취득금액 - 기말상각비
      FieldByName('Caprofit').Value := FieldByName('A_DEAL_MONY').Asfloat
         - (FieldByName('A_ACQ_PRC').Asfloat - FieldByName('Canowdprc').Asfloat);
   end;
end;

procedure TGC7303S1.QRLabel11Print(sender : TObject; var Value : string);
begin
   Value := GC7303S.DBLCBoxCUFA.Text;
end;

procedure TGC7303S1.QRLabel16Print(sender : TObject; var Value : string);
begin
   Value := Copy(DateToStr(GC7303S.dtp_f.date), 1, 7);
end;

procedure TGC7303S1.QRBand4BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   QRLabel30.Caption := FormatFloat('#,##0', pchkgae);
end;

procedure TGC7303S1.QRBand3BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   QRLabel31.Caption := FormatFloat('#,##0', acctgae);
end;

procedure TGC7303S1.QRBand2BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   QRLabel32.Caption := FormatFloat('#,##0', sumgae);
end;

procedure TGC7303S1.QRBand4AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   pchkgae := 0;
end;

procedure TGC7303S1.QRBand3AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   acctgae := 0;
end;

procedure TGC7303S1.QuickRep1BeforePrint(Sender : TCustomQuickRep;
   var PrintReport : Boolean);
begin
   pchkgae := 0;
   acctgae := 0;
   sumgae := 0;
end;

procedure TGC7303S1.QRLabel19Print(sender : TObject; var Value : string);
begin
   Value := Copy(DateToStr(GC7303S.dtp_t.date), 1, 7);
end;

procedure TGC7303S1.DetailBand1BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   if CDSet1.FieldByName('A_SEQNO').Value <> 1 then
      QRLabel34.Caption := '(' + CDSet1.FieldByName('A_SEQNO').AsString + ')'
   else
      //  begin
      QRLabel34.Caption := '';

   pchkgae := pchkgae + 1;
   acctgae := acctgae + 1;
   sumgae := sumgae + 1;
   //  end;
end;

end.
