unit GC3520T1;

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
   Db,
   DBClient,
   Qrctrls,
   ADODB;

type
   TGC3520S1 = class(TForm)
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      Qrl_BnkCd: TQRLabel;
      Qrl_Date: TQRLabel;
      Qrl_Title: TQRLabel;
      Qrl_LedgerNo: TQRLabel;
      Qrl_Hospi: TQRLabel;
      QRBand2: TQRBand;
      QRShape1: TQRShape;
      QRLabel5: TQRLabel;
      QRShape2: TQRShape;
      QRLabel6: TQRLabel;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      Qrl_Gubun: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRBand3: TQRBand;
      QRDBText1: TQRDBText;
      QRShape13: TQRShape;
      QRDBText2: TQRDBText;
      QRShape14: TQRShape;
      Qrdbt_1: TQRDBText;
      QRShape15: TQRShape;
      QRShape17: TQRShape;
      QRBand4: TQRBand;
      QRLabel17: TQRLabel;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRShape21: TQRShape;
      QRShape22: TQRShape;
      Qrdbt_2: TQRDBText;
      Qrdbt_3: TQRDBText;
      QRShape9: TQRShape;
      CDSet1: TADOQuery;
      CDSet1LEASE_MGTNO: TStringField;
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
      CDSet1RPY_CNT: TBCDField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure QRBand4AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure CDSet1CalcFields(DataSet: TDataSet);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3520S1: TGC3520S1;

implementation

uses GCCMNDMT,
   mUtils,
   GC3520T,
   GCCommon;

{$R *.DFM}

procedure TGC3520S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC3520S1.QRBand4AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   HideWait;
end;

procedure TGC3520S1.CDSet1CalcFields(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('RPY_CNT').AsFloat > 0 then
      CDSet1.FieldByName('CaRPY_CNT').AsString := '제 ' + Format('%2s', [FloatToStr(CDSet1.FieldByName('RPY_CNT').AsFloat)]) + ' 회'
   else
      CDSet1.FieldByName('CaRPY_CNT').AsString := '거치 ' + Format('%2s', [FloatToStr(CDSet1.FieldByName('RPY_CNT').AsFloat * (-1))]) + ' 회';

   // 19961025 => 1999년 10월 25일
   CDSet1.FieldByName('CaPY_DTE').AsString :=
      Copy(CDSet1.FieldByName('PY_DTE').AsString, 1, 4) + '년 ' +
      Copy(CDSet1.FieldByName('PY_DTE').AsString, 5, 2) + ' 월 ' +
      Copy(CDSet1.FieldByName('PY_DTE').AsString, 7, 2) + ' 일';
end;

end.
