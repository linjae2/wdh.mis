//--------------------------------------------------------------------------------//
//  Form Id     : GE5403R0
//  Description : 기간별 사용현황 출력
//  Remark      :
//  DATE        :
//  AUTHOR      :
//--------------------------------------------------------------------------------//
unit ge5403B0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Db,
   Qrctrls,
   QuickRpt,
   ExtCtrls,
   ADODB;

type
   TGE5403R0 = class(TForm)
      CDSet_Use: TADOQuery;
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      QRShape1: TQRShape;
      QRLabel1: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData3: TQRSysData;
      QRLabel12: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      DetailBand1: TQRBand;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText1: TQRDBText;
      QRDBText7: TQRDBText;
      QRGroup1: TQRGroup;
      QRBand1: TQRBand;
      procedure QRLabel6Print(sender: TObject; var Value: string);
      procedure QRLabel10Print(sender: TObject; var Value: string);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE5403R0: TGE5403R0;

implementation

uses
   //   GE5202T0, GE5202T1, DBT0, GE5403T0;
   DBT0,
   GE5403T0;

{$R *.DFM}

procedure TGE5403R0.QRLabel6Print(sender: TObject; var Value: string);
begin
   Value := GE5403S0.edtDept.Text + '   ' + GE5403S0.stxOut.Caption;
end;

procedure TGE5403R0.QRLabel10Print(sender: TObject; var Value: string);
begin
   Value := DateToStr(GE5403S0.dtpDateF.Date) + ' ~ ' + DateToStr(GE5403S0.dtpDateT.Date);
end;

end.
