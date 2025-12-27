//--------------------------------------------------------------------------------//
//  Form Id     : GE5202R0
//  Description : 재고 조정 리스트 출력
//  Remark      :
//  DATE        :
//  AUTHOR      :
//--------------------------------------------------------------------------------//
unit GE5207B1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
      Qrctrls, QuickRpt, ExtCtrls,  
  ADODB;

type
  TGE5207R1 = class(TForm)
    QuickRep1: TQuickRep;
    QRBand2: TQRBand;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel11: TQRLabel;
    QRSysData1: TQRSysData;
    QRShape11: TQRShape;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel12: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRShape12: TQRShape;
    QRBand3: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRBand4: TQRBand;
    QRGroup1: TQRGroup;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    CDSet_QtyMgt: TADOQuery;
    CDSet_QtyMgtASSET_CLS: TStringField;
    CDSet_QtyMgtMTR_CD: TStringField;
    CDSet_QtyMgtMTR_SUBCD: TStringField;
    CDSet_QtyMgtMTR_NM_ENG2: TStringField;
    CDSet_QtyMgtSZ: TStringField;
    CDSet_QtyMgtUNT: TStringField;
    CDSet_QtyMgtOutQty: TFloatField;
    CDSet_QtyMgtBACK_QTY: TFloatField;
    CDSet_QtyMgtEMG_BACK_QTY: TFloatField;
    CDSet_QtyMgtInQty: TFloatField;
    CDSet_QtyMgtN1: TFloatField;
    CDSet_QtyMgtNOR: TFloatField;
    CDSet_QtyMgtDAY: TFloatField;
    CDSet_QtyMgtEVE: TFloatField;
    CDSet_QtyMgtN2: TFloatField;
    CDSet_QtyMgtDamageQty: TFloatField;
    CDSet_QtyMgtRealStck: TFloatField;
    CDSet_QtyMgtDamageSumQty: TFloatField;
    CDSet_QtyMgtUSE_QTY: TFloatField;
    CDSet_QtyMgtBeforeStck: TFloatField;
    CDSet_QtyMgtCurrStck: TFloatField;
    CDSet_QtyMgtStck: TFloatField;
    CDSet_QtyMgtETC: TStringField;
    CDSet_QtyMgtMGT_DEPT: TStringField;
    CDSet_QtyMgtACCT_CD: TStringField;
    CDSet_QtyMgtT: TFloatField;
    CDSet_QtyMgtY: TFloatField;
    CDSet_QtyMgtD: TFloatField;
    CDSet_QtyMgtStateFlg: TStringField;
    CDSet_QtyMgtFlg: TStringField;
    CDSet_QtyMgtDRUG_MGT_CLS: TStringField;
    CDSet_QtyMgtDRUG_CLS: TStringField;
    procedure QRLabel36Print(sender: TObject; var Value: String);
    procedure QRLabel37Print(sender: TObject; var Value: String);
    procedure QRBand2AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QRLabel32Print(sender: TObject; var Value: String);
    procedure QRLabel33Print(sender: TObject; var Value: String);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE5207R1: TGE5207R1;

implementation

uses   GE5207T0;  //GE5202T1

{$R *.DFM}

procedure TGE5207R1.QRLabel36Print(sender: TObject; var Value: String);
begin
  Value := GE5207S0.stxDept.Caption;
end;

procedure TGE5207R1.QRLabel37Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE5207S0.dtp_TDte.Date);
end;

procedure TGE5207R1.QRBand2AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
    QRBand1.Enabled := True;            // (을) 다음장부터 찍힘...
end;

procedure TGE5207R1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGE5207R1.QRLabel32Print(sender: TObject; var Value: String);
begin
  Value := GE5207S0.stxDept.Caption;
end;

procedure TGE5207R1.QRLabel33Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE5207S0.dtp_TDte.Date);
end;

procedure TGE5207R1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRBand1.Enabled := False;

end;

end.
