//--------------------------------------------------------------------------------//
//  Form Id     : GE4602R0
//  Description :
//  Remark      : 거래처별 물품입고명세
//  Table       : GEMDPIDT, GEMDPICT, GEMTCDIT, GEMANCOT
//
//  DATE        : 1999.07.19
//  수정이력    : 수정일자 :
//                수 정 자 :
//                수정내역 :
//--------------------------------------------------------------------------------//

unit GE4602B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4602R0 = class(TForm)
    DS_IN: TDataSource;
    CDSet_IN: TADOQuery;
    CDSet_INASSET_CLS: TStringField;
    CDSet_INMTR_CD: TStringField;
    CDSet_INMTR_SUBCD: TStringField;
    CDSet_INMTR_NM_KOR: TStringField;
    CDSet_INMTR_NM_ENG2: TStringField;
    CDSet_INSZ: TStringField;
    CDSet_INUNT: TStringField;
    CDSet_INPUTIN_DTE: TStringField;
    CDSet_INVENDOR_CD: TStringField;
    CDSet_INVENDOR_NM: TStringField;
    CDSet_INQTY: TBCDField;
    CDSet_INPRC: TBCDField;
    CDSet_INPUTIN_MONY: TBCDField;
    CDSet_INMAKER_CD: TStringField;
    CDSet_INMAKER_NM: TStringField;
    CDSet_INLuVendorNm: TStringField;
    CDSet_INCaMtrCd: TStringField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel5: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRBand1: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText11: TQRDBText;
    QRGroup1: TQRGroup;
    QRLabel6: TQRLabel;
    QRDBText10: TQRDBText;
    QRBand2: TQRBand;
    QRLabel19: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRBand3: TQRBand;
    QRLabel21: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    CDSet_INACCT_CD: TStringField;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    procedure QRLabel5Print(sender: TObject; var Value: String);
    procedure QRLabel9Print(sender: TObject; var Value: String);
    procedure QRLabel13Print(sender: TObject; var Value: String);
    procedure QRLabel17Print(sender: TObject; var Value: String);
    procedure QRLabel19Print(sender: TObject; var Value: String);
    procedure QRLabel21Print(sender: TObject; var Value: String);
    procedure QRDBText9Print(sender: TObject; var Value: String);
    procedure QRLabel29Print(sender: TObject; var Value: String);
    procedure QRLabel31Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4602R0: TGE4602R0;

implementation
uses GE4602T0, DBT1, DBT0;
{$R *.DFM}




procedure TGE4602R0.QRLabel5Print(sender: TObject; var Value: String);
begin
    Value := GE4602S0.combx_MgtDept.Text;
end;

procedure TGE4602R0.QRLabel9Print(sender: TObject; var Value: String);
begin
    Value := GE4602S0.stx_MgtDeptNm.Caption;
end;

procedure TGE4602R0.QRLabel13Print(sender: TObject; var Value: String);
begin
     Value := DateToStr(GE4602S0.DTP_F.Date);
end;

procedure TGE4602R0.QRLabel17Print(sender: TObject; var Value: String);
begin
    Value := DateToStr(GE4602S0.DTP_T.Date);
end;

procedure TGE4602R0.QRLabel19Print(sender: TObject; var Value: String);
begin
   if GE4602S0.combx_vendor_cd.Text <> '' then
     Value := GE4602S0.combx_vendor_cd.Text
   else
     Value := '전 체';
end;

procedure TGE4602R0.QRLabel21Print(sender: TObject; var Value: String);
begin
   if GE4602S0.combx_vendor_cd.Text <> '' then
     Value := GE4602S0.stx_vendornm.Caption
   else
     Value := '';
end;

procedure TGE4602R0.QRDBText9Print(sender: TObject; var Value: String);
begin
    IF VALUE = '01' THEN
    VALUE := '';
end;

procedure TGE4602R0.QRLabel29Print(sender: TObject; var Value: String);
begin
  with GE4602S0 do
  begin
    if Trim(Cbo_acct1.Text) <> '' then
       Value := Cbo_acct1.Text
    else
       Value := '';
  end;
end;

procedure TGE4602R0.QRLabel31Print(sender: TObject; var Value: String);
begin
  with GE4602S0 do
  begin
    if Trim(Cbo_acct2.Text) <> '' then
       Value := Cbo_acct2.Text
    else
       Value := '';
  end;
end;

end.
