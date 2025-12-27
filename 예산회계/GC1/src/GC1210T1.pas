unit GC1210T1;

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
   ExtCtrls,
   QuickRpt,
   Db,
   DBClient,
   Qrctrls,
   ADODB;

type
   TGC1210S1 = class(TForm)
      QuickRep1: TQuickRep;
      ColumnHeaderBand1: TQRBand;
      DetailBand1: TQRBand;
      TitleBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRLabel1: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      CDSet1: TADOQuery;
      CDSet1CaCHK_YN: TStringField;
      CDSet1LuHOSPI: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet1LuVENDOR_CD: TStringField;
      CDSet1PUTIN_NO: TStringField;
      CDSet1COMP_YN: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1SLP_CD: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1ROWNO: TIntegerField;
      CDSet1COST_UNT: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1VENDOR_CD: TStringField;
      CDSet1ID: TStringField;
      CDSet1MONY: TBCDField;
      CDSet1OG_SCHDTE: TStringField;
      CDSet1OG_DTE: TStringField;
      CDSet1CHECK_NO: TStringField;
      CDSet1DELAY_DAYS: TIntegerField;
      CDSet1DELAY_MONY: TBCDField;
      CDSet1TEXT: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1ORDER_NO: TIntegerField;
      CDSet1ORDER_DTE: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1FLAG: TStringField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC1210S1: TGC1210S1;

implementation

uses GC1210T,
   GCCMNDMT,
   mUtils;

{$R *.DFM}

procedure TGC1210S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

end.
