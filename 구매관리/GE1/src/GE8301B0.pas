//--------------------------------------------------------------------------------//
//  Form Id     : GE8301R0
//  Description : 공통 코드관리 물품  대장 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 24
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE8301B0;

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
   ExtCtrls,
   Db,
   ADODB;

type
   TGE8301R0 = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData3: TQRSysData;
      DetailBand1: TQRBand;
      TitleBand1: TQRBand;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel19: TQRLabel;
      QRLabel23: TQRLabel;
      QRLabel24: TQRLabel;
      QRDBText1: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText11: TQRDBText;
      QRDBText12: TQRDBText;
      QRDBText13: TQRDBText;
      QRDBText14: TQRDBText;
      QRDBText15: TQRDBText;
      QRSysData1: TQRSysData;
      DS_Mtr: TDataSource;
      QRLabel25: TQRLabel;
      QRBand1: TQRBand;
      QRLabel15: TQRLabel;
      QRSysData4: TQRSysData;
      QRExpr2: TQRExpr;
      QRBand2: TQRBand;
      QRLabel20: TQRLabel;
      QRDBText3: TQRDBText;
      QRLabel26: TQRLabel;
      QRLabel27: TQRLabel;
      QRLabel28: TQRLabel;
      ADOQuery1: TADOQuery;
      ADOQuery1MtrCd: TStringField;
      ADOQuery1A_ASSET_CLS: TStringField;
      ADOQuery1A_MTR_CD: TStringField;
      ADOQuery1A_MTR_SUBCD: TStringField;
      QRDBText2: TQRDBText;
      QRDBText4: TQRDBText;
      ADOQuery1A_MGT_DEPT: TStringField;
      ADOQuery1A_ACCT_CD: TStringField;
      ADOQuery1A_MTR_FRCT_CLS: TStringField;
      ADOQuery1A_VENDOR_CD: TStringField;
      ADOQuery1A_MAKER_CD: TStringField;
      ADOQuery1A_MTR_NM_KOR: TStringField;
      ADOQuery1A_MTR_NM_ENG2: TStringField;
      ADOQuery1A_SZ: TStringField;
      ADOQuery1A_UNT: TStringField;
      ADOQuery1A_CONV_QTY: TFloatField;
      ADOQuery1A_LST_PRC: TFloatField;
      ADOQuery1A_EQUIP_MGTNO: TStringField;
      ADOQuery1A_POSI_CD: TStringField;
      ADOQuery1B_PROT_STCK: TFloatField;
      ADOQuery1B_SOME_STCK: TFloatField;
      ADOQuery1D_VENDOR_NM: TStringField;
      ADOQuery1C_MAKER_NM: TStringField;
      ADOQuery1AVG_USE: TFloatField;
    ADOQuery1FEECD: TStringField;
      procedure CDSet_Mtr1CalcFields(DataSet: TDataSet);
      procedure QRLabel25Print(sender: TObject; var Value: string);
      procedure QRDBText18Print(sender: TObject; var Value: string);
      procedure QRLabel26Print(sender: TObject; var Value: string);
      procedure QRLabel28Print(sender: TObject; var Value: string);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE8301R0: TGE8301R0;

implementation

uses GE8301T0,
   DBT1,
   DBT0;
//GE8301T0, DBT1, DBT9, DBT0;

{$R *.DFM}

procedure TGE8301R0.CDSet_Mtr1CalcFields(DataSet: TDataSet);
begin
   with ADOQuery1 do
      begin
         FieldByName('MtrCd').Value := FieldByName('ASSET_CLS').Value
            + ' ' + FieldByName('MTR_CD').Value
            + ' ' + FieldByName('MTR_SUBCD').Value;
      end;
end;

procedure TGE8301R0.QRLabel25Print(sender: TObject; var Value: string);
begin
   VALUE := GE8301S0.stx_MgtDeptNm.Caption;
end;

procedure TGE8301R0.QRDBText18Print(sender: TObject; var Value: string);
begin
   if VALUE = '01' then
      VALUE := '';
end;

procedure TGE8301R0.QRLabel26Print(sender: TObject; var Value: string);
begin
   value := GE8301S0.combx_AcctCd_F.TEXT;
end;

procedure TGE8301R0.QRLabel28Print(sender: TObject; var Value: string);
begin
   value := GE8301S0.combx_AcctCd_T.TEXT;
end;

end.
