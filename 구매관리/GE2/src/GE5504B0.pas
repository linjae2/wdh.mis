unit GE5504B0;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
     Db, QuickRpt, Qrctrls, ExtCtrls,
     ADODB;

type
     TGE5504R0 = class (TForm)
          CDSet_MtrQry: TADOQuery;
          CDS_5504: TADOQuery;
          CDSet_MtrQryASSET_CLS: TStringField;
          CDSet_MtrQryMTR_CD: TStringField;
          CDSet_MtrQryMTR_SUBCD: TStringField;
          CDSet_MtrQryB_M_STCK_QTY: TFloatField;
          CDSet_MtrQryAVE_PRC: TFloatField;
          CDSet_MtrQryMONY: TFloatField;
          CDSet_MtrQryMTR_NM_ENG2: TStringField;
          CDSet_MtrQryMTR_NM_KOR: TStringField;
          CDSet_MtrQrySZ: TStringField;
          CDSet_MtrQryACCT_CD: TStringField;
          CDSet_MtrQryUNT: TStringField;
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
          QRLb9: TQRLabel;
          QRLb10: TQRLabel;
          QRLabel12: TQRLabel;
          QRLabel13: TQRLabel;
          QRLabel5: TQRLabel;
          QRLabel21: TQRLabel;
          QRLabel9: TQRLabel;
          QRLabel15: TQRLabel;
          QRLabel10: TQRLabel;
          QRLabel6: TQRLabel;
          QRLabel11: TQRLabel;
          DetailBand1: TQRBand;
          QRDBT3: TQRDBText;
          QRDBT4: TQRDBText;
          QRDBT5: TQRDBText;
          QRDBT6: TQRDBText;
          QRDBT7: TQRDBText;
          QRDBT10: TQRDBText;
          QRDBT11: TQRDBText;
          QRDBT12: TQRDBText;
          SummaryBand1: TQRBand;
          QRLabel20: TQRLabel;
          QRGroup1: TQRGroup;
          QRLabel14: TQRLabel;
          QRDBText1: TQRDBText;
          QRBand1: TQRBand;
          QRLb1_1: TQRLabel;
          QRExpr6: TQRExpr;
          QRExpr2: TQRExpr;
          QRBand2: TQRBand;
          QRLabel16: TQRLabel;
          QRExpr1: TQRExpr;
          QRExpr3: TQRExpr;
          procedure FormCreate (Sender: TObject);
          procedure QRDBT4Print (sender: TObject; var Value: string);
          procedure FormClose (Sender: TObject; var Action: TCloseAction);
     private
          { Private declarations }
     public
          { Public declarations }
     end;

var
     GE5504R0: TGE5504R0;

implementation

uses
     DBT0, GE5504T0;

{$R *.DFM}

procedure TGE5504R0.FormCreate (Sender: TObject);
begin
     if GE5504S0.cboAcct.Text <> '' then
          QRGroup1.Height := 0
     else
          QRGroup1.Height := 24;
end;

procedure TGE5504R0.QRDBT4Print (sender: TObject; var Value: string);
begin
     if Value = '01' then
          Value := '';
end;

procedure TGE5504R0.FormClose (Sender: TObject; var Action: TCloseAction);
begin
     GE5504R0 := nil;
     Action := cafree;
end;

end.
