unit GC5330T2;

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
   Qrctrls,
   QuickRpt,
   ExtCtrls,
   Db,
   ADODB;

type
   TGC5330S2 = class(TForm)
      CDSet1: TADOQuery;
      QuickRep1: TQuickRep;
      TBand1: TQRBand;
      QRSysData2: TQRSysData;
      QRLabel2: TQRLabel;
      qrlbl_term: TQRLabel;
      SBand1: TQRBand;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      QRLabel15: TQRLabel;
      DBand1: TQRBand;
      CHBand1: TQRBand;
      QRLabel3: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel5: TQRLabel;
      PageFooterBand1: TQRBand;
      QRSysData1: TQRSysData;
      QRLabel6: TQRLabel;
      QRGroup1: TQRGroup;
      QRBand1: TQRBand;
      QRExpr7: TQRExpr;
      QRExpr8: TQRExpr;
      QRDBText4: TQRDBText;
      QRLabel14: TQRLabel;
      QRGroup2: TQRGroup;
      QRBand2: TQRBand;
      QRExpr5: TQRExpr;
      QRExpr6: TQRExpr;
      QRDBText3: TQRDBText;
      QRLabel18: TQRLabel;
      QRGroup3: TQRGroup;
      QRBand3: TQRBand;
      QRShape10: TQRShape;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      qrdb_ModelNm: TQRDBText;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      CDSet1MGTNO: TStringField;
      CDSet1ACQ_DTE: TStringField;
      CDSet1ASSET_OPER_DEPT: TStringField;
      CDSet1ASSET_OPER_NM: TStringField;
      CDSet1ASSET_USE_DEPT: TStringField;
      CDSet1ASSET_USE_NM: TStringField;
      CDSet1MODEL_NM: TStringField;
      CDSet1SZ: TStringField;
      CDSet1UNT: TStringField;
      CDSet1ACQ_PRC: TBCDField;
      CDSet1ASSET_ACQ_CD: TStringField;
      CDSet1ASSET_ACQ_NM: TStringField;
      CDSet1ASSET_FRCT_CD: TStringField;
      CDSet1ASSET_FRCT_NM: TStringField;
      CDSet1FIS_YR: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1REASON: TStringField;
      CDSet1PURPOSE: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1BUD_AGRE_NO: TStringField;
      CDSet1BUD_DTE: TStringField;
      CDSet1CONT_CD: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1MAKER_NM: TStringField;
      CDSet1StringField: TStringField;
      CDSet1StringField2: TStringField;
      QRShape2: TQRShape;
      QRShape4: TQRShape;
      QRShape1: TQRShape;
      QRShape3: TQRShape;
      QRShape5: TQRShape;
      QRSysData3: TQRSysData;
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure QRExpr4Print(sender: TObject; var Value: string);
      procedure FormShow(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC5330S2: TGC5330S2;

implementation

uses GC7DMT;

{$R *.DFM}

procedure TGC5330S2.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   QRGroup1.Height := 0;
   QRGroup2.Height := 0;
   QRGroup3.Height := 0;
   DBand1.Height := 0;
end;

procedure TGC5330S2.QRExpr4Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', TQRExpr(Sender).Value.dblResult);
end;

procedure TGC5330S2.FormShow(Sender: TObject);
begin
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet01);
   GC7DMS.pc_CDSet_pro('117', GC7DMS.CDSet12);    // 예산구분

end;

end.
