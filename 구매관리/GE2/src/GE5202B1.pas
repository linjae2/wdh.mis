//--------------------------------------------------------------------------------//
//  Form Id     : GE5202R0
//  Description : 재고 조정 리스트 출력
//  Remark      :
//  DATE        :
//  AUTHOR      :
//--------------------------------------------------------------------------------//
unit GE5202B1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
      Qrctrls, QuickRpt, ExtCtrls,  
    ADODB;

type
  TGE5202R1 = class(TForm)
    CDSet3: TADOQuery;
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
    QRLabel16: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel3: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    procedure QRLabel3Print(sender: TObject; var Value: String);
    procedure QRLabel6Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE5202R1: TGE5202R1;
// geu_sel_GEUSDSTT_04
implementation

uses
   DBT3, GE5202T0, DBT0;
   
{$R *.DFM}

procedure TGE5202R1.QRLabel3Print(sender: TObject; var Value: String);
begin
  Value := GE5202S0.dblupItem.Text;
end;

procedure TGE5202R1.QRLabel6Print(sender: TObject; var Value: String);
begin
  Value := GE5202S0.edtDept.Text + ' '+ GE5202S0.stxOut.Caption ;
end;

end.
