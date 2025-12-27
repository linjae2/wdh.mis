unit GC7110T1;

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
   DBClient;

type
   TGC7110S1 = class(TForm)
      QuickRep1 : TQuickRep;
      TitleBand1 : TQRBand;
      DetailBand1 : TQRBand;
      QRLabel1 : TQRLabel;
      QRShape1 : TQRShape;
      QRShape2 : TQRShape;
      QRShape3 : TQRShape;
      QRShape4 : TQRShape;
      QRShape5 : TQRShape;
      QRShape6 : TQRShape;
      QRShape7 : TQRShape;
      QRShape8 : TQRShape;
      QRShape9 : TQRShape;
      QRShape10 : TQRShape;
      QRShape11 : TQRShape;
      QRLabel2 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel11 : TQRLabel;
      ColumnHeaderBand1 : TQRBand;
      QRLabel15 : TQRLabel;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRDBText12 : TQRDBText;
      QRDBText14 : TQRDBText;
      QRShape12 : TQRShape;
      QRLabel12 : TQRLabel;
      QRLabel13 : TQRLabel;
      QRShape13 : TQRShape;
      QRShape14 : TQRShape;
      QRLabel14 : TQRLabel;
      QRLabel18 : TQRLabel;
      QRShape16 : TQRShape;
      QRLabel17 : TQRLabel;
      QRShape15 : TQRShape;
      QRLabel19 : TQRLabel;
      QRShape17 : TQRShape;
      QRLabel20 : TQRLabel;
      QRShape18 : TQRShape;
      QRLabel21 : TQRLabel;
      QRShape20 : TQRShape;
      QRShape19 : TQRShape;
      QRLabel22 : TQRLabel;
      QRShape21 : TQRShape;
      QRLabel23 : TQRLabel;
      QRShape22 : TQRShape;
      QRLabel24 : TQRLabel;
      QRShape23 : TQRShape;
      QRLabel25 : TQRLabel;
      QRShape25 : TQRShape;
      QRLabel27 : TQRLabel;
      QRLabel26 : TQRLabel;
      QRShape26 : TQRShape;
      QRShape27 : TQRShape;
      QRLabel16 : TQRLabel;
      QRShape24 : TQRShape;
      QRDBText7 : TQRDBText;
      QRBand1 : TQRBand;
      QRLabel28 : TQRLabel;
      QRShape41 : TQRShape;
      QRShape42 : TQRShape;
      QRShape43 : TQRShape;
      QRShape44 : TQRShape;
      QRShape45 : TQRShape;
      QRShape46 : TQRShape;
      QRShape47 : TQRShape;
      QRShape48 : TQRShape;
      QRShape49 : TQRShape;
      QRShape50 : TQRShape;
      QRShape51 : TQRShape;
      QRLabel29 : TQRLabel;
      QRLabel32 : TQRLabel;
      QRLabel33 : TQRLabel;
      QRLabel34 : TQRLabel;
      QRLabel35 : TQRLabel;
      QRLabel36 : TQRLabel;
      QRShape52 : TQRShape;
      QRShape53 : TQRShape;
      QRLabel37 : TQRLabel;
      QRShape54 : TQRShape;
      QRLabel38 : TQRLabel;
      CDSet1 : TClientDataSet;
      CDSet1MGTNO : TStringField;
      CDSet1SEQNO : TIntegerField;
      CDSet1ACCT_CD : TStringField;
      CDSet1MODEL_NM : TStringField;
      CDSet1SZ : TStringField;
      CDSet1ACQ_DTE : TStringField;
      CDSet1ACQ_PRC : TFloatField;
      CDSet1ASSET_OPER_DEPT : TStringField;
      CDSet1DEAL_YN1 : TStringField;
      CDSet1DEAL_YN2 : TStringField;
      CDSet1PRE_DPRC_SUM : TFloatField;
      CDSet1DPRC01 : TFloatField;
      CDSet1DPRC02 : TFloatField;
      CDSet1DPRC03 : TFloatField;
      CDSet1DPRC04 : TFloatField;
      CDSet1DPRC05 : TFloatField;
      CDSet1DPRC06 : TFloatField;
      CDSet1DPRC07 : TFloatField;
      CDSet1DPRC08 : TFloatField;
      CDSet1DPRC09 : TFloatField;
      CDSet1DPRC10 : TFloatField;
      CDSet1DPRC11 : TFloatField;
      CDSet1DPRC12 : TFloatField;
      CDSet1ca_remain : TFloatField;
      CDSet1ASSET_USE_DEPT : TStringField;
      CDSet1REMAIN : TFloatField;
      CDSet1UNT : TStringField;
      CDSet1SSUM : TFloatField;
      CDSet1ca_ssum : TFloatField;
      CDSet1BENEFIT : TFloatField;
      CDSet1DEAL_MONY : TFloatField;
      CDSet1ca_benefit : TFloatField;
      CDSet1QTY : TStringField;
      CDSet1ACCT_NM : TStringField;
      QRLabel30 : TQRLabel;
      QRLabel31 : TQRLabel;
      QRLabel39 : TQRLabel;
      QRGroup1 : TQRGroup;
      QRBand2 : TQRBand;
      QRDBText11 : TQRDBText;
      QRExpr1 : TQRExpr;
      QRExpr2 : TQRExpr;
      QRExpr3 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRExpr5 : TQRExpr;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure QRLabel30Print(sender : TObject; var Value : string);
      procedure QRLabel31Print(sender : TObject; var Value : string);
      procedure QRBand1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7110S1 : TGC7110S1;

implementation

uses GC7110TM,
   GC7110TO,
   GC7110TR;

{$R *.DFM}

procedure TGC7110S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TGC7110S1.QRLabel30Print(sender : TObject; var Value : string);
begin
   Value := DateToStr(Date);
end;

procedure TGC7110S1.QRLabel31Print(sender : TObject; var Value : string);
begin
   Value := GC7110SR.st_mgtdeptnm.Caption;
end;

procedure TGC7110S1.QRBand1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRBand1.Height := 0;

end;

end.
