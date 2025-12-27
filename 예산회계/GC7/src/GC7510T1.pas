unit GC7510T1;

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
   QuickRpt,
   QRCtrls,
   ExtCtrls,
   DB,
   ADODB;

type
   TGC7510S1 = class(TForm)
      QuickRep1 : TQuickRep;
      PageHeaderBand1 : TQRBand;
      qrlbl_Title : TQRLabel;
      QRLabel2 : TQRLabel;
      qrDetail1 : TQRBand;
      CDSet1 : TADOQuery;
      CDSet1ASSET_OPER_DEPT : TStringField;
      CDSet1DEPT_NM : TStringField;
      CDSet1CNT_11325 : TIntegerField;
      CDSet1ACQ_PRC_11325 : TBCDField;
      CDSet1CNT_11341 : TIntegerField;
      CDSet1ACQ_PRC_11341 : TBCDField;
      CDSet1CNT_12322 : TIntegerField;
      CDSet1ACQ_PRC_12322 : TBCDField;
      CDSet1CNT_12330 : TIntegerField;
      CDSet1ACQ_PRC_12330 : TBCDField;
      CDSet1CNT_12340 : TIntegerField;
      CDSet1ACQ_PRC_12340 : TBCDField;
      CDSet1CNT_12350 : TIntegerField;
      CDSet1ACQ_PRC_12350 : TBCDField;
      CDSet1CNT_12380 : TIntegerField;
      CDSet1ACQ_PRC_12380 : TBCDField;
      CDSet1CNT_12390 : TIntegerField;
      CDSet1ACQ_PRC_12390 : TBCDField;
      CDSet1CNT_12410 : TIntegerField;
      CDSet1ACQ_PRC_12410 : TBCDField;
      CDSet1CNT_12370 : TIntegerField;
      CDSet1ACQ_PRC_12370 : TBCDField;
      CDSet1CNT_12360 : TIntegerField;
      CDSet1ACQ_PRC_12360 : TBCDField;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRDBText11 : TQRDBText;
      QRDBText12 : TQRDBText;
      QRDBText13 : TQRDBText;
      QRDBText14 : TQRDBText;
      QRDBText15 : TQRDBText;
      QRDBText16 : TQRDBText;
      QRDBText17 : TQRDBText;
      QRDBText18 : TQRDBText;
      QRDBText19 : TQRDBText;
      QRDBText20 : TQRDBText;
      QRExpr1 : TQRExpr;
      QRDBText21 : TQRDBText;
      QRDBText22 : TQRDBText;
      QRDBText23 : TQRDBText;
      QRDBText24 : TQRDBText;
      CDSet1caACQ_PRC_SUB1 : TFloatField;
      CDSet1caACQ_PRC_SUB2 : TFloatField;
      CDSet1caACQ_PRC_TOT : TFloatField;
      CDSet1caCNT_SUB1 : TIntegerField;
      CDSet1caCNT_SUB2 : TIntegerField;
      CDSet1caCNT_TOT : TIntegerField;
      qrSummary1 : TQRBand;
      QRExpr2 : TQRExpr;
      QRExpr3 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRExpr5 : TQRExpr;
      QRExpr6 : TQRExpr;
      QRExpr7 : TQRExpr;
      QRExpr8 : TQRExpr;
      QRExpr9 : TQRExpr;
      QRExpr10 : TQRExpr;
      QRExpr11 : TQRExpr;
      QRExpr12 : TQRExpr;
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
      QRShape39 : TQRShape;
      QRShape40 : TQRShape;
      QRShape41 : TQRShape;
      QRShape42 : TQRShape;
      QRShape43 : TQRShape;
      QRShape44 : TQRShape;
      QRShape45 : TQRShape;
      QRShape47 : TQRShape;
      QRShape49 : TQRShape;
      QRShape50 : TQRShape;
      QRShape51 : TQRShape;
      QRShape52 : TQRShape;
      QRShape53 : TQRShape;
      QRShape54 : TQRShape;
      QRShape55 : TQRShape;
      QRShape56 : TQRShape;
      QRShape57 : TQRShape;
      QRShape58 : TQRShape;
      QRShape59 : TQRShape;
      QRShape60 : TQRShape;
      QRShape61 : TQRShape;
      QRShape62 : TQRShape;
      QRShape63 : TQRShape;
      QRShape64 : TQRShape;
      QRShape65 : TQRShape;
      QRShape66 : TQRShape;
      QRShape67 : TQRShape;
      QRShape68 : TQRShape;
      QRShape69 : TQRShape;
      QRShape70 : TQRShape;
      QRLabel38 : TQRLabel;
      QRSysData1 : TQRSysData;
      qrTitle1 : TQRChildBand;
      qrTitle2 : TQRChildBand;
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
      QRLabel55 : TQRLabel;
      QRLabel56 : TQRLabel;
      QRLabel57 : TQRLabel;
      QRLabel58 : TQRLabel;
      QRLabel59 : TQRLabel;
      QRLabel60 : TQRLabel;
      QRLabel61 : TQRLabel;
      QRLabel62 : TQRLabel;
      QRLabel63 : TQRLabel;
      QRLabel64 : TQRLabel;
      QRLabel65 : TQRLabel;
      QRLabel66 : TQRLabel;
      QRLabel67 : TQRLabel;
      QRLabel68 : TQRLabel;
      QRLabel69 : TQRLabel;
      QRLabel70 : TQRLabel;
      QRShape72 : TQRShape;
      QRShape73 : TQRShape;
      QRShape74 : TQRShape;
      QRShape75 : TQRShape;
      QRShape76 : TQRShape;
      QRShape77 : TQRShape;
      QRShape78 : TQRShape;
      QRShape79 : TQRShape;
      QRShape80 : TQRShape;
      QRShape81 : TQRShape;
      QRShape82 : TQRShape;
      QRShape83 : TQRShape;
      QRShape84 : TQRShape;
      QRShape85 : TQRShape;
      QRShape86 : TQRShape;
      QRShape87 : TQRShape;
      QRShape88 : TQRShape;
      QRShape89 : TQRShape;
      QRShape90 : TQRShape;
      QRShape91 : TQRShape;
      QRShape92 : TQRShape;
      QRShape93 : TQRShape;
      QRLabel71 : TQRLabel;
      QRLabel72 : TQRLabel;
      QRLabel73 : TQRLabel;
      QRShape94 : TQRShape;
      QRLabel74 : TQRLabel;
      QRLabel75 : TQRLabel;
      QRLabel76 : TQRLabel;
      QRLabel77 : TQRLabel;
      QRLabel78 : TQRLabel;
      QRLabel79 : TQRLabel;
      QRLabel80 : TQRLabel;
      QRLabel81 : TQRLabel;
      QRLabel87 : TQRLabel;
      QRLabel88 : TQRLabel;
      QRLabel89 : TQRLabel;
      QRLabel90 : TQRLabel;
      QRLabel95 : TQRLabel;
      QRLabel96 : TQRLabel;
      QRShape71 : TQRShape;
      QRShape95 : TQRShape;
      QRShape96 : TQRShape;
      QRShape97 : TQRShape;
      QRShape98 : TQRShape;
      QRShape99 : TQRShape;
      QRShape100 : TQRShape;
      QRShape101 : TQRShape;
      QRShape102 : TQRShape;
      QRShape103 : TQRShape;
      QRShape104 : TQRShape;
      QRShape105 : TQRShape;
      QRShape106 : TQRShape;
      QRShape107 : TQRShape;
      QRShape108 : TQRShape;
      QRShape109 : TQRShape;
      QRShape110 : TQRShape;
      QRShape111 : TQRShape;
      QRShape112 : TQRShape;
      QRShape113 : TQRShape;
      QRShape114 : TQRShape;
      QRShape115 : TQRShape;
      QRShape116 : TQRShape;
      QRShape117 : TQRShape;
      QRShape118 : TQRShape;
      qrDetail2 : TQRChildBand;
      QRDBText36 : TQRDBText;
      QRDBText37 : TQRDBText;
      QRDBText38 : TQRDBText;
      QRDBText39 : TQRDBText;
      QRDBText40 : TQRDBText;
      QRDBText41 : TQRDBText;
      QRDBText42 : TQRDBText;
      QRDBText43 : TQRDBText;
      QRDBText44 : TQRDBText;
      QRDBText45 : TQRDBText;
      QRExpr13 : TQRExpr;
      QRShape119 : TQRShape;
      QRShape120 : TQRShape;
      QRShape121 : TQRShape;
      QRShape122 : TQRShape;
      QRShape123 : TQRShape;
      QRShape124 : TQRShape;
      QRShape125 : TQRShape;
      QRShape126 : TQRShape;
      QRShape127 : TQRShape;
      QRShape128 : TQRShape;
      QRShape129 : TQRShape;
      QRShape130 : TQRShape;
      QRShape131 : TQRShape;
      QRShape132 : TQRShape;
      QRShape133 : TQRShape;
      QRShape134 : TQRShape;
      QRShape135 : TQRShape;
      QRShape136 : TQRShape;
      QRShape137 : TQRShape;
      QRShape138 : TQRShape;
      QRShape139 : TQRShape;
      QRShape140 : TQRShape;
      QRShape141 : TQRShape;
      qrSummary2 : TQRChildBand;
      QRExpr14 : TQRExpr;
      QRExpr15 : TQRExpr;
      QRExpr16 : TQRExpr;
      QRExpr17 : TQRExpr;
      QRShape142 : TQRShape;
      QRShape143 : TQRShape;
      QRShape144 : TQRShape;
      QRShape145 : TQRShape;
      QRShape146 : TQRShape;
      QRShape147 : TQRShape;
      QRShape148 : TQRShape;
      QRShape149 : TQRShape;
      QRShape150 : TQRShape;
      QRShape151 : TQRShape;
      QRShape152 : TQRShape;
      QRShape153 : TQRShape;
      QRShape154 : TQRShape;
      QRShape155 : TQRShape;
      QRShape156 : TQRShape;
      QRShape157 : TQRShape;
      QRShape158 : TQRShape;
      QRShape159 : TQRShape;
      QRShape160 : TQRShape;
      QRShape161 : TQRShape;
      QRLabel83 : TQRLabel;
      QRShape162 : TQRShape;
      QRShape163 : TQRShape;
      QRExpr18 : TQRExpr;
      QRExpr19 : TQRExpr;
      QRExpr20 : TQRExpr;
      QRExpr21 : TQRExpr;
      QRExpr22 : TQRExpr;
      QRExpr23 : TQRExpr;
      QRExpr24 : TQRExpr;
      QRExpr25 : TQRExpr;
      QRExpr26 : TQRExpr;
      QRExpr27 : TQRExpr;
      QRExpr28 : TQRExpr;
      QRExpr29 : TQRExpr;
      QRExpr30 : TQRExpr;
      QRExpr31 : TQRExpr;
      QRExpr32 : TQRExpr;
      qrlbl_ASSET_CLS : TQRLabel;
      qrlbl_mgdept : TQRLabel;
      procedure CDSet1CalcFields(DataSet : TDataSet);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7510S1 : TGC7510S1;

implementation

uses GC7DMT;

{$R *.dfm}

procedure TGC7510S1.CDSet1CalcFields(DataSet : TDataSet);
begin
   with DataSet do
   begin
      FieldByName('caCNT_SUB1').AsInteger := FieldByName('CNT_12322').AsInteger +
         FieldByName('CNT_12330').AsInteger +
         FieldByName('CNT_12340').AsInteger +
         FieldByName('CNT_12350').AsInteger +
         FieldByName('CNT_12380').AsInteger +
         FieldByName('CNT_12390').AsInteger +
         FieldByName('CNT_12410').AsInteger +
         FieldByName('CNT_12370').AsInteger +
         FieldByName('CNT_12360').AsInteger;
      FieldByName('caCNT_SUB2').AsInteger := FieldByName('CNT_11325').AsInteger +
         FieldByName('CNT_11341').AsInteger;

      FieldByName('caCNT_TOT').AsInteger := FieldByName('caCNT_SUB1').AsInteger +
         FieldByName('caCNT_SUB2').AsInteger;

      FieldByName('caACQ_PRC_SUB1').AsFloat := FieldByName('ACQ_PRC_12322').AsFloat +
         FieldByName('ACQ_PRC_12330').AsFloat +
         FieldByName('ACQ_PRC_12340').AsFloat +
         FieldByName('ACQ_PRC_12350').AsFloat +
         FieldByName('ACQ_PRC_12380').AsFloat +
         FieldByName('ACQ_PRC_12390').AsFloat +
         FieldByName('ACQ_PRC_12410').AsFloat +
         FieldByName('ACQ_PRC_12370').AsFloat +
         FieldByName('ACQ_PRC_12360').AsFloat;
      FieldByName('caACQ_PRC_SUB2').AsFloat := FieldByName('ACQ_PRC_11325').AsFloat +
         FieldByName('ACQ_PRC_11341').AsFloat;

      FieldByName('caACQ_PRC_TOT').AsFloat := FieldByName('caACQ_PRC_SUB1').AsFloat +
         FieldByName('caACQ_PRC_SUB2').AsFloat;

   end;
end;

end.
