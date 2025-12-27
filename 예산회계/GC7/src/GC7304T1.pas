//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7304S1 - 당해년도 불용처분감가상각명세)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
unit GC7304T1;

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
   QuickRpt,
   Qrctrls,
   ExtCtrls,
   Db,
   ADODB;

type
   TGC7304S1 = class(TForm)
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
      QRLabel13 : TQRLabel;
      QRLabel22 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRLabel14 : TQRLabel;
      QRLabel27 : TQRLabel;
      QRLabel29 : TQRLabel;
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
      QRDBText15 : TQRDBText;
      QRBand2 : TQRBand;
      QRLabel23 : TQRLabel;
      QRLabel17 : TQRLabel;
      QRExpr3 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRExpr8 : TQRExpr;
      QRExpr10 : TQRExpr;
      QRExpr12 : TQRExpr;
      QRExpr14 : TQRExpr;
      QRLabel32 : TQRLabel;
      QRBand3 : TQRBand;
      QRLabel26 : TQRLabel;
      QRLabel15 : TQRLabel;
      QRExpr2 : TQRExpr;
      QRExpr1 : TQRExpr;
      QRExpr7 : TQRExpr;
      QRExpr9 : TQRExpr;
      QRExpr11 : TQRExpr;
      QRExpr13 : TQRExpr;
      QRLabel31 : TQRLabel;
      QRGroup1 : TQRGroup;
      QRGroup2 : TQRGroup;
      QRDBText5 : TQRDBText;
      QRBand4 : TQRBand;
      QRExpr15 : TQRExpr;
      QRDBText11 : TQRDBText;
      QRLabel1 : TQRLabel;
      QRLabel28 : TQRLabel;
      QRExpr16 : TQRExpr;
      QRExpr17 : TQRExpr;
      QRExpr18 : TQRExpr;
      QRExpr19 : TQRExpr;
      QRExpr20 : TQRExpr;
      QRLabel30 : TQRLabel;
      QRLabel33 : TQRLabel;
      QRLabel25 : TQRLabel;
      QRDBText2 : TQRDBText;
      QRDBText3 : TQRDBText;
      CDSet1 : TADOQuery;
      CDSet1B_ACCT_CD : TStringField;
      CDSet1E_ACCT_NM : TStringField;
      CDSet1pchk : TStringField;
      CDSet1A_MGTNO : TStringField;
      CDSet1A_SEQNO : TIntegerField;
      CDSet1A_MODEL_NM : TStringField;
      CDSet1A_DEAL_DTE : TStringField;
      CDSet1A_DEAL_MONY : TFloatField;
      CDSet1A_ACQ_PRC : TFloatField;
      CDSet1C_PRE_DPRC_SUM : TFloatField;
      CDSet1DSUM : TFloatField;
      CDSet1canowdprc : TFloatField;
      CDSet1caprofit : TFloatField;
      CDSet1D_CODNAME : TStringField;
      CDSet1A_DEAL_CTNT_CD : TStringField;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure QRLabel11Print(sender : TObject; var Value : string);
      procedure QRLabel16Print(sender : TObject; var Value : string);
      procedure CDSET1CalcFields(DataSet : TDataSet);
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
      procedure DetailBand1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QuickRep1BeforePrint(Sender : TCustomQuickRep;
         var PrintReport : Boolean);
      procedure QRLabel27Print(sender : TObject; var Value : string);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7304S1 : TGC7304S1;
   pchkgae, acctgae, sumgae : double;
implementation

uses GC7304T;

{$R *.DFM}

procedure TGC7304S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7304S1 := nil;
end;

procedure TGC7304S1.QRLabel11Print(sender : TObject; var Value : string);
begin
   if Length(GC7304S.ed_dept.Text) = 0 then
      Value := '전 체'
   else
      Value := GC7304S.DBLCBoxCUFA.Text;
end;

procedure TGC7304S1.QRLabel16Print(sender : TObject; var Value : string);
begin
   Value := GC7304S.ed_year.Text;
end;

procedure TGC7304S1.CDSET1CalcFields(DataSet : TDataSet);
begin
   with DataSet do
   begin
      //기말상각비
      FieldByName('Canowdprc').Value := FieldByName('C_PRE_DPRC_SUM').AsFloat
         + FieldByName('DSUM').AsFloat;

      //처분손익 = (처분금액 - 잔존가액(미상각비)
                    // 미상각비 = 취득금액 - 기말상각비
      FieldByName('Caprofit').Value := FieldByName('A_DEAL_MONY').AsFloat
         - (FieldByName('A_ACQ_PRC').AsFloat - FieldByName('Canowdprc').AsFloat);
   end;
end;

procedure TGC7304S1.QRBand4BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   QRLabel30.Caption := FormatFloat('#,##0', pchkgae);
end;

procedure TGC7304S1.QRBand3BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   QRLabel31.Caption := FormatFloat('#,##0', acctgae);
end;

procedure TGC7304S1.QRBand2BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   QRLabel32.Caption := FormatFloat('#,##0', sumgae);
end;

procedure TGC7304S1.QRBand4AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   pchkgae := 0;
end;

procedure TGC7304S1.QRBand3AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   acctgae := 0;
end;

procedure TGC7304S1.DetailBand1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   if GC7304S.CDSet1.FieldByName('A_SEQNO').AsInteger = 1 then
   begin
      pchkgae := pchkgae + 1;
      acctgae := acctgae + 1;
      sumgae := sumgae + 1;
   end;
end;

procedure TGC7304S1.QuickRep1BeforePrint(Sender : TCustomQuickRep;
   var PrintReport : Boolean);
begin
   pchkgae := 0;
   acctgae := 0;
   sumgae := 0;
end;

procedure TGC7304S1.QRLabel27Print(sender : TObject; var Value : string);
begin
   Value := GC7304S.ed_year.Text + '년도 불용처분감가상각명세';
end;

end.
