unit GE5104B0;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
     QuickRpt, ExtCtrls, DB, ADODB;

type
     TGE5104R0 = class (TForm)
          QuickRep1: TQuickRep;
          DetailBand1: TQRBand;
          QRDBT1: TQRDBText;
          QRDBT2: TQRDBText;
          QRDBT3: TQRDBText;
          QRDBT4: TQRDBText;
          QRDBT5: TQRDBText;
          QRDBT7: TQRDBText;
          QRExpr1: TQRExpr;
          PageHeaderBand1: TQRBand;
          qrlblTitle: TQRLabel;
          QRLabel33: TQRLabel;
          QRShape2: TQRShape;
          QRShape5: TQRShape;
          QRShape7: TQRShape;
          QRShape9: TQRShape;
          QRShape10: TQRShape;
          QRShape11: TQRShape;
          QRLabel39: TQRLabel;
          QRLabel40: TQRLabel;
          QRLabel41: TQRLabel;
          QRShape25: TQRShape;
          QRLabel42: TQRLabel;
          QRLabel3: TQRLabel;
          QRLabel4: TQRLabel;
          QRLabel46: TQRLabel;
          QRSysData6: TQRSysData;
          QRLabel48: TQRLabel;
          QRLabel49: TQRLabel;
          QRSysData7: TQRSysData;
          QRLabel2: TQRLabel;
          QRBand2: TQRBand;
          QRShape17: TQRShape;
          QRShape16: TQRShape;
          QRShape12: TQRShape;
          QRLabel9: TQRLabel;
          QRLabel14: TQRLabel;
          QRLabel16: TQRLabel;
          QRShape18: TQRShape;
          QRSysData1: TQRSysData;
          ColumnHeaderBand1: TQRBand;
          QRLabel10: TQRLabel;
          QRLabel11: TQRLabel;
          QRLabel12: TQRLabel;
          QRLabel13: TQRLabel;
          QRLabel15: TQRLabel;
          QRLabel25: TQRLabel;
          QRLabel27: TQRLabel;
          CDSet1: TADOQuery;
          CDSet1TOUT_CLS: TStringField;
          CDSet1DEPT_CD: TStringField;
          CDSet1YR: TStringField;
          CDSet1SEQ: TIntegerField;
          CDSet1RECE_DEPT_CD: TStringField;
          CDSet1SUB_DOC_NO: TStringField;
          CDSet1TOUT_DTE: TStringField;
          CDSet1BACK_RSN: TStringField;
          CDSet1BACK_YN: TStringField;
          CDSet1MTR_CNT: TIntegerField;
          CDSet1LINE_NO: TIntegerField;
          CDSet1ASSET_CLS: TStringField;
          CDSet1MTR_CD: TStringField;
          CDSet1MTR_SUBCD: TStringField;
          CDSet1QTY: TBCDField;
          CDSet1MTR_NM_KOR: TStringField;
          CDSet1SZ: TStringField;
          CDSet1MGT_DEPT: TStringField;
          CDSet1UNT: TStringField;
          CDSet1AVE_PRC: TFloatField;
          CDSet1MONY: TFloatField;
          CDSet1StateFlg: TStringField;
          QRLabel1: TQRLabel;
          QRShape1: TQRShape;
          QRLabel5: TQRLabel;
          QRLabel18: TQRLabel;
          QRLabel6: TQRLabel;
     private
          { Private declarations }
     public
          { Public declarations }
     end;

var
     GE5104R0: TGE5104R0;

implementation

{$R *.DFM}

end.
