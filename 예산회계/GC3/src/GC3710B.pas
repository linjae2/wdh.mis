unit GC3710B;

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
   Db,
   DBClient,
   StdCtrls,
   Mask,
   MaskUtils,
   ADODB;

type
   TGC3710R = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      SummaryBand1: TQRBand;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      PageFooterBand1: TQRBand;
      QRLabel8: TQRLabel;
      QRBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText11: TQRDBText;
      QRDBText12: TQRDBText;
      QRExpr1: TQRExpr;
      QRLabel17: TQRLabel;
      QRExpr2: TQRExpr;
      QRExpr4: TQRExpr;
      QRLabel3: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRShape1: TQRShape;
      QRLabel21: TQRLabel;
      qrme_term: TQRMemo;
      qrlabel: TQRLabel;
      QRShape2: TQRShape;
      QRExpr5: TQRExpr;
      QRDBText13: TQRDBText;
      QRExpr3: TQRExpr;
      QRLabel1: TQRLabel;
      CDSet1: TADOQuery;
      CDSet1FIS_DTE: TStringField;
      CDSet1FUNDS_KND_CD: TStringField;
      CDSet1FUNDS_KND_NM: TStringField;
      CDSet1SVG_CD: TStringField;
      CDSet1SVG_NM: TStringField;
      CDSet1BNK_CD: TStringField;
      CDSet1BNK_NM: TStringField;
      CDSet1ACCNO: TStringField;
      CDSet1FROM_DTE: TStringField;
      CDSet1TO_DTE: TStringField;
      CDSet1TERM: TStringField;
      CDSet1BUNMO: TStringField;
      CDSet1YR_RAT: TBCDField;
      CDSet1TOT_ACCAMT: TBCDField;
      CDSet1PRE_TOTMISU: TBCDField;
      CDSet1CURR_MISU: TBCDField;
      CDSet1CURR_TOTMISU: TBCDField;
      CDSet1CURR_CALC_AMT: TBCDField;
      CDSet1SLPNO_1: TStringField;
      CDSet1SEQNO: TStringField;
      QRLabel16: TQRLabel;
      procedure QRDBText6Print(sender: TObject; var Value: string);
      procedure FormCreate(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3710R: TGC3710R;

implementation

uses GCCMNDMT,
   mUtils;

{$R *.DFM}

procedure TGC3710R.QRDBText6Print(sender: TObject; var Value: string);
begin
   Value := FormatMaskText('####-##-##;0;', Value);
end;

procedure TGC3710R.FormCreate(Sender: TObject);
begin
   PageFooterBand1.Height := 1;
end;

end.
