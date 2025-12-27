unit GC5211T1;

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
   TGC5211S1 = class(TForm)
      QuickRep1: TQuickRep;
      PageFooterBand1: TQRBand;
      DetailBand1: TQRBand;
      PageHeaderBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRGroup1: TQRGroup;
      QRBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText8: TQRDBText;
      QRExpr4: TQRExpr;
      SummaryBand1: TQRBand;
      QRExpr9: TQRExpr;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRDBText11: TQRDBText;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText12: TQRDBText;
      CDSet1: TADOQuery;
      CDSet1TRANS_DTE: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1TO_COST_UNT: TStringField;
      CDSet1LuTO_COST_UNT: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet1TO_ACCT_CD: TStringField;
      CDSet1LuTO_ACCT: TStringField;
      CDSet1TRANS_MONY: TFloatField;
      CDSet1TRANS_RSN: TStringField;
      CDSet1LuBUD_CD: TStringField;
      CDSet1LuTO_BUD_CD: TStringField;
      CDSet1LuBUD_KBN: TStringField;
      CDSet1LuOld_BUD_KBN: TStringField;
      CDSet1LuTO_BUD_KBN: TStringField;
      CDSet1CaQUARTER: TStringField;
      CDSet1FIS_YR: TStringField;
      CDSet1FIS_MONTH: TStringField;
      CDSet1BUD_CD: TStringField;
      CDSet1BUD_SEQNO: TStringField;
      CDSet1TRANS_SEQNO: TStringField;
      CDSet1TO_BUD_CD: TStringField;
      CDSet1TO_BUD_SEQNO: TStringField;
      CDSet1OLD_COST_UNT: TStringField;
      CDSet1OLD_BUD_CD: TStringField;
      CDSet1OLD_ACCT_CD: TStringField;
      CDSet1OLD_BUD_SEQNO: TStringField;
      CDSet1OLD_TRANS_MONY: TFloatField;
      CDSet1HOSPI: TStringField;
      CDSet1LUHOSPI: TStringField;
      QRLabel8: TQRLabel;
      QRBand2: TQRBand;
      QRLabel3: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel22: TQRLabel;
      QRSysData3: TQRSysData;
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC5211S1: TGC5211S1;

implementation
uses GC7DMT;
{$R *.DFM}

procedure TGC5211S1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   QRGroup1.Height := 0;
end;

end.
