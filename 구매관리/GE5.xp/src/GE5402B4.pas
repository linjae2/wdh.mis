unit GE5402B4;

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
   QuickRpt,
   ExtCtrls,
   Qrctrls,
   Db,
   ADODB;

type
   TGE5402R4 = class(TForm)
      CDS: TADOQuery;
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel24: TQRLabel;
      QRSysData1: TQRSysData;
      QRLabel22: TQRLabel;
      QRSysData2: TQRSysData;
      QRLabel23: TQRLabel;
      QRLabel2: TQRLabel;
      DetailBand1: TQRBand;
      QRDBText6: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText1: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText14: TQRDBText;
      QRDBText15: TQRDBText;
      QRDBText16: TQRDBText;
      PageFooterBand1: TQRBand;
      QRLabel20: TQRLabel;
      QRGroup1: TQRGroup;
      QRGroup2: TQRGroup;
      QRGroup3: TQRGroup;
      QRLabel29: TQRLabel;
      QRLabel26: TQRLabel;
      QRLabel28: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      QRBand1: TQRBand;
      QRBand2: TQRBand;
      QRBand3: TQRBand;
      QRB_CH: TQRBand;
      QRLabel9: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel18: TQRLabel;
      QRLabel19: TQRLabel;
      QRLabel21: TQRLabel;
      QRDBText11: TQRDBText;
      QRLabel25: TQRLabel;
      QRDBText12: TQRDBText;
      QRLabel27: TQRLabel;
      QRDBText13: TQRDBText;
      QRLabel30: TQRLabel;
      QRLabel31: TQRLabel;
      QRLabel32: TQRLabel;
      procedure QRGroup3AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE5402R4: TGE5402R4;

implementation

uses
   GE5402T1;

{$R *.DFM}

procedure TGE5402R4.QRGroup3AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   QRB_CH.Enabled := True;
end;

procedure TGE5402R4.QRBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   QRB_CH.Enabled := False;
end;

end.
