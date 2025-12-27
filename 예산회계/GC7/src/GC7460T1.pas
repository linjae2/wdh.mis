//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7460S1 - 당해년도 불용처분 내용년수별 집계명세출력)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7460T1;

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
   ADODB;

type
   TGC7460S1 = class(TForm)
      QuickRep1 : TQuickRep;
      PageHeaderBand1 : TQRBand;
      QRShape2 : TQRShape;
      QRShape1 : TQRShape;
      QRLabel1 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRLabel4 : TQRLabel;
      QRLabel2 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRSysData2 : TQRSysData;
      QRSysData3 : TQRSysData;
      QRLabel5 : TQRLabel;
      QRLabel21 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRLabel14 : TQRLabel;
      DetailBand1 : TQRBand;
      QRDBText4 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText13 : TQRDBText;
      QRDBText14 : TQRDBText;
      QRBand1 : TQRBand;
      QRLabel20 : TQRLabel;
      QRBand2 : TQRBand;
      QRLabel23 : TQRLabel;
      QRLabel17 : TQRLabel;
      QRExpr3 : TQRExpr;
      QRExpr6 : TQRExpr;
      QRExpr8 : TQRExpr;
      QRExpr10 : TQRExpr;
      QRExpr12 : TQRExpr;
      QRExpr14 : TQRExpr;
      QRBand3 : TQRBand;
      QRLabel26 : TQRLabel;
      QRLabel15 : TQRLabel;
      QRExpr2 : TQRExpr;
      QRExpr5 : TQRExpr;
      QRExpr7 : TQRExpr;
      QRExpr9 : TQRExpr;
      QRExpr11 : TQRExpr;
      QRExpr13 : TQRExpr;
      QRGroup1 : TQRGroup;
      QRDBText2 : TQRDBText;
      QRLabel11 : TQRLabel;
      QRDBText1 : TQRDBText;
      CDSET : TADOQuery;
      CDSETCa_Sumdprc : TFloatField;
      CDSETCa_remain : TFloatField;
      CDSETENDUYR : TIntegerField;
      CDSETACCT_CD : TStringField;
      CDSETACQ_PRC : TFloatField;
      CDSETPRE_DPRC_SUM : TFloatField;
      CDSETDSUM : TFloatField;
      CDSETACCT_NM : TStringField;
      CDSETcMGTNO : TIntegerField;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure CDSETCalcFields(DataSet : TDataSet);
      procedure QRLabel11Print(sender : TObject; var Value : string);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7460S1 : TGC7460S1;

implementation

uses GC7460T,
   GC7DMT;

{$R *.DFM}

procedure TGC7460S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7460S1.CDSETCalcFields(DataSet : TDataSet);
begin
   with DataSet do
   begin
      {기말상각비 }
      FieldByName('Ca_Sumdprc').Value := FieldByName('PRE_DPRC_SUM').Asfloat
         + FieldByName('DSUM').Asfloat;

      {미상각잔액}
      FieldByName('Ca_remain').Value := FieldByName('ACQ_PRC').Value
         - FieldByName('Ca_Sumdprc').Value;
   end;
end;

procedure TGC7460S1.QRLabel11Print(sender : TObject; var Value : string);
begin
   Value := GC7460S.ed_year.Text + '년';
end;

end.
