unit GC3420T1;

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
   ExtCtrls,
   QuickRpt,
   Qrctrls,
   Db,
   DBClient,
   ADODB;

type
   TGC3420S1 = class(TForm)
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      Qrl_LeaCls: TQRLabel;
      Qrl_BnkCd: TQRLabel;
      Qrl_Date: TQRLabel;
      QRBand2: TQRBand;
      QRBand3: TQRBand;
      QRBand4: TQRBand;
      QRShape1: TQRShape;
      QRLabel5: TQRLabel;
      QRShape2: TQRShape;
      QRLabel6: TQRLabel;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRShape11: TQRShape;
      QRShape12: TQRShape;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRDBText1: TQRDBText;
      QRShape13: TQRShape;
      QRDBText2: TQRDBText;
      QRShape14: TQRShape;
      QRDBText3: TQRDBText;
      QRShape15: TQRShape;
      QRDBText4: TQRDBText;
      QRShape16: TQRShape;
      QRDBText5: TQRDBText;
      QRShape17: TQRShape;
      QRDBText6: TQRDBText;
      QRShape18: TQRShape;
      QRDBText7: TQRDBText;
      QRShape19: TQRShape;
      QRDBText8: TQRDBText;
      QRLabel17: TQRLabel;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      QRExpr5: TQRExpr;
      QRExpr6: TQRExpr;
      QRShape27: TQRShape;
      QRLabel1: TQRLabel;
      Qrl_LedgerNo: TQRLabel;
      QRSysData1: TQRSysData;
      QRShape21: TQRShape;
      QRShape22: TQRShape;
      QRShape23: TQRShape;
      QRShape24: TQRShape;
      QRShape25: TQRShape;
      QRShape26: TQRShape;
      QRShape5: TQRShape;
      QRLabel2: TQRLabel;
      QRShape10: TQRShape;
      QRLabel3: TQRLabel;
      QRShape20: TQRShape;
      QRDBText9: TQRDBText;
      QRShape28: TQRShape;
      QRDBText10: TQRDBText;
      QRShape29: TQRShape;
      QRExpr7: TQRExpr;
      QRExpr8: TQRExpr;
      QRShape30: TQRShape;
      CDSet1: TADOQuery;
      CDSet1LEASE_MGTNO: TStringField;
      CDSet1RPY_CNT: TIntegerField;
      CDSet1PY_DTE: TStringField;
      CDSet1IJA_RAT: TBCDField;
      CDSet1CUR_CD: TStringField;
      CDSet1PRINCP: TBCDField;
      CDSet1F_PRINCP: TBCDField;
      CDSet1RPY_PRINCP: TBCDField;
      CDSet1RPY_F_PRINCP: TBCDField;
      CDSet1RPY_IJA: TBCDField;
      CDSet1RPY_F_IJA: TBCDField;
      CDSet1IJA: TBCDField;
      CDSet1F_IJA: TBCDField;
      CDSet1REMAINDER: TBCDField;
      CDSet1REGDTE: TStringField;
      CDSet1REG_USR: TStringField;
      CDSet1CaPY_DTE: TStringField;
      CDSet1CaRPY_CNT: TStringField;
      procedure QRBand4AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure CDSet1CalcFields(DataSet: TDataSet);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3420S1: TGC3420S1;

implementation

uses GCCommon;

{$R *.DFM}

procedure TGC3420S1.QRBand4AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   HideWait;
end;

procedure TGC3420S1.CDSet1CalcFields(DataSet: TDataSet);
begin
   // 1 => 제 1회
   CDSet1.FieldByName('CaRPY_CNT').AsString := '제 ' +
      Format('%2d', [CDSet1.FieldByName('RPY_CNT').AsInteger]) + '회';
   // 19961025 => 1999년 10월 25일
   CDSet1.FieldByName('CaPY_DTE').AsString :=
      Copy(CDSet1.FieldByName('PY_DTE').AsString, 1, 4) + '년 ' +
      Copy(CDSet1.FieldByName('PY_DTE').AsString, 5, 2) + '월 ' +
      Copy(CDSet1.FieldByName('PY_DTE').AsString, 7, 2) + '일';
end;

end.
