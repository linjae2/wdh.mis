unit GC7520T2;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   QRCtrls,
   QuickRpt,
   DB,
   ADODB,
   ExtCtrls;

type
   TGC7520S2 = class(TForm)
      QuickRep1 : TQuickRep;
      QRGroup1 : TQRGroup;
      DetailBand1 : TQRBand;
      SummaryBand1 : TQRBand;
      CDSet1 : TADOQuery;
      CDSet1ASSET_OPER_DEPT : TStringField;
      CDSet1DEPT_NM : TStringField;
      CDSet1ACCT_CD : TStringField;
      CDSet1CNT : TIntegerField;
      CDSet1ACQ_PRC : TBCDField;
      CDSet1DEAL_CNT : TIntegerField;
      CDSet1DEAL_ACQ_PRC : TBCDField;
      qrGroupFooter1 : TQRBand;
      QRLabel2 : TQRLabel;
      qrlbl_ASSET_CLS : TQRLabel;
      qrlbl_Title : TQRLabel;
      QRSysData1 : TQRSysData;
      CDSet1ACCT_NM : TStringField;
      qrTitle1 : TQRChildBand;
      QRLabel39 : TQRLabel;
      QRLabel40 : TQRLabel;
      QRLabel41 : TQRLabel;
      QRLabel42 : TQRLabel;
      QRLabel43 : TQRLabel;
      QRLabel44 : TQRLabel;
      QRLabel45 : TQRLabel;
      QRLabel46 : TQRLabel;
      QRLabel47 : TQRLabel;
      QRLabel48 : TQRLabel;
      QRLabel49 : TQRLabel;
      QRLabel50 : TQRLabel;
      QRLabel51 : TQRLabel;
      QRLabel52 : TQRLabel;
      QRLabel53 : TQRLabel;
      QRLabel54 : TQRLabel;
      QRLabel56 : TQRLabel;
      QRLabel57 : TQRLabel;
      QRLabel58 : TQRLabel;
      QRLabel59 : TQRLabel;
      QRLabel60 : TQRLabel;
      QRLabel61 : TQRLabel;
      QRLabel64 : TQRLabel;
      QRLabel65 : TQRLabel;
      QRLabel66 : TQRLabel;
      QRLabel67 : TQRLabel;
      QRShape72 : TQRShape;
      QRShape73 : TQRShape;
      QRShape74 : TQRShape;
      QRShape75 : TQRShape;
      QRShape76 : TQRShape;
      QRShape78 : TQRShape;
      QRShape79 : TQRShape;
      QRShape80 : TQRShape;
      QRShape81 : TQRShape;
      QRShape83 : TQRShape;
      QRShape84 : TQRShape;
      QRShape88 : TQRShape;
      QRShape89 : TQRShape;
      QRShape90 : TQRShape;
      QRShape92 : TQRShape;
      QRShape93 : TQRShape;
      QRShape1 : TQRShape;
      QRShape2 : TQRShape;
      QRShape3 : TQRShape;
      QRLabel3 : TQRLabel;
      QRShape4 : TQRShape;
      QRShape5 : TQRShape;
      QRShape6 : TQRShape;
      QRShape7 : TQRShape;
      QRShape8 : TQRShape;
      QRShape9 : TQRShape;
      QRShape10 : TQRShape;
      QRShape11 : TQRShape;
      QRShape12 : TQRShape;
      QRShape13 : TQRShape;
      QRShape14 : TQRShape;
      QRShape15 : TQRShape;
      QRShape16 : TQRShape;
      QRShape17 : TQRShape;
      QRShape18 : TQRShape;
      QRShape19 : TQRShape;
      QRShape20 : TQRShape;
      QRShape21 : TQRShape;
      QRShape22 : TQRShape;
      QRShape23 : TQRShape;
      QRShape24 : TQRShape;
      QRShape25 : TQRShape;
      QRShape26 : TQRShape;
      QRShape27 : TQRShape;
      QRShape28 : TQRShape;
      QRShape29 : TQRShape;
      QRShape30 : TQRShape;
      QRShape31 : TQRShape;
      QRShape32 : TQRShape;
      QRShape33 : TQRShape;
      QRShape34 : TQRShape;
      QRShape35 : TQRShape;
      QRShape36 : TQRShape;
      QRShape37 : TQRShape;
      QRShape38 : TQRShape;
      QRShape40 : TQRShape;
      QRShape41 : TQRShape;
      QRShape42 : TQRShape;
      QRShape43 : TQRShape;
      QRShape44 : TQRShape;
      QRShape45 : TQRShape;
      QRShape46 : TQRShape;
      QRShape47 : TQRShape;
      QRShape48 : TQRShape;
      QRShape49 : TQRShape;
      QRShape50 : TQRShape;
      QRShape51 : TQRShape;
      QRShape52 : TQRShape;
      QRShape53 : TQRShape;
      QRShape54 : TQRShape;
      QRShape55 : TQRShape;
      QRShape56 : TQRShape;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      CDSet1caRslt_CNT : TIntegerField;
      CDSet1caRslt_ACQ_PRC : TFloatField;
      qrexCont1 : TQRExpr;
      QRDBText36 : TQRDBText;
      QRDBText37 : TQRDBText;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRDBText40 : TQRDBText;
      QRDBText41 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRExpr18 : TQRExpr;
      QRExpr2 : TQRExpr;
      QRExpr1 : TQRExpr;
      QRExpr3 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRExpr5 : TQRExpr;
      QRExpr6 : TQRExpr;
      QRExpr7 : TQRExpr;
      QRExpr8 : TQRExpr;
      QRExpr9 : TQRExpr;
      QRExpr10 : TQRExpr;
      QRExpr11 : TQRExpr;
      QRLabel55 : TQRLabel;
      procedure CDSet1CalcFields(DataSet : TDataSet);
      procedure qrGroupFooter1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7520S2 : TGC7520S2;

implementation

uses GC7DMT;

{$R *.dfm}

procedure TGC7520S2.CDSet1CalcFields(DataSet : TDataSet);
begin
   with DataSet do
   begin
      FieldByName('caRslt_CNT').AsInteger := FieldByName('CNT').AsInteger -
         FieldByName('DEAL_CNT').AsInteger;

      FieldByName('caRslt_ACQ_PRC').AsFloat := FieldByName('ACQ_PRC').AsFloat -
         FieldByName('DEAL_ACQ_PRC').AsFloat;
   end;
end;

procedure TGC7520S2.qrGroupFooter1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   qrexCont1.Reset;
   if CDSet1.RecordCount <> QuickRep1.RecordNumber then
      QuickRep1.NewPage;
end;

end.
