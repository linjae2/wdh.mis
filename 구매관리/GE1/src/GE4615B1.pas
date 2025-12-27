//--------------------------------------------------------------------------------//
//  Form Id     : GE4615R1
//  Description : 재고 결산관리 미단가 계약 물품 명세(원무과, 의공실)
//  Remark      : 특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 2006-04-18
//  AUTHOR      :
//--------------------------------------------------------------------------------//
unit GE4615B1;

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
   Qrctrls,
   QuickRpt,
   ExtCtrls;

type
   TGE4615R1 = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      QRShape1: TQRShape;
      QRLabel1: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData3: TQRSysData;
      QRLabel12: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel13: TQRLabel;
      DetailBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      SummaryBand1: TQRBand;
      QRLabel20: TQRLabel;
      PageFooterBand1: TQRBand;
    QRLabel17: TQRLabel;
    QRDBText9: TQRDBText;
      procedure QRLabel6Print(sender: TObject; var Value: string);
      procedure QRLabel13Print(sender: TObject; var Value: string);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE4615R1: TGE4615R1;

implementation

uses GE4615T0;

{$R *.dfm}

procedure TGE4615R1.QRLabel6Print(sender: TObject; var Value: string);
begin
   Value := GE4615S0.Combx_MgtDept.Text;
end;

procedure TGE4615R1.QRLabel13Print(sender: TObject; var Value: string);
begin
   Value := DateToStr(GE4615S0.DTP.Date);
end;

end.

