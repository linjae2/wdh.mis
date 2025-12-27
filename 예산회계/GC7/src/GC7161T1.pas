//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7420S1- 부서별고정자산명세출력)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7161T1;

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
   ADODB,
   StdCtrls;

type
   TGC7161S1 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand1 : TQRBand;
      QRLabel1 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRSysData2 : TQRSysData;
      QRBand2 : TQRBand;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRBand3 : TQRBand;
      QRBand4 : TQRBand;
      QRBand6 : TQRBand;
      QRLabel18 : TQRLabel;
      QRLabel19 : TQRLabel;
      QRLabel22 : TQRLabel;
      QRExpr1 : TQRExpr;
      QRExpr3 : TQRExpr;
      QRGroup1 : TQRGroup;
      QRGroup2 : TQRGroup;
      QRLabel17 : TQRLabel;
      QRDBText2 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRShape2 : TQRShape;
      QRLabel14 : TQRLabel;
      QRLabel11 : TQRLabel;
      CDSET1 : TADOQuery;
      QRLabel2 : TQRLabel;
      QRDBText3 : TQRDBText;
      QRLabel3 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRDBText4 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      CDSET1ACCT_CD : TStringField;
      CDSET1ACCT_NM : TStringField;
      CDSET1ACQ_DTE : TStringField;
      CDSET1MODEL_NM : TStringField;
      CDSET1CONT_NO : TStringField;
      CDSET1VENDOR_CD : TStringField;
      CDSET1VENDOR_NM : TStringField;
      CDSET1ACQ_QTY : TIntegerField;
      CDSET1ACQ_PRC : TBCDField;
      QRLabel9 : TQRLabel;
      CDSET1caMODEL_NM : TStringField;
      CDSET1MODEL_COUNT : TIntegerField;
      Label1 : TLabel;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure QRGroup1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRGroup2AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure CDSET1CalcFields(DataSet : TDataSet);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7161S1 : TGC7161S1;

implementation
uses GC7DMT,
   GCCommon;
{$R *.DFM}

procedure TGC7161S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree
end;

procedure TGC7161S1.QRGroup1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup1.ForceNewPage := False;
end;

procedure TGC7161S1.QRGroup2AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup1.ForceNewPage := True;
end;

procedure TGC7161S1.CDSET1CalcFields(DataSet : TDataSet);
begin
   //2004-07-30
   with DataSet do
   begin
      FieldByName('caMODEL_NM').AsString := FieldByName('MODEL_NM').AsString;
      if FieldByName('MODEL_COUNT').AsInteger > 1 then
      begin
         FieldByName('caMODEL_NM').AsString := FieldByName('caMODEL_NM').AsString + ' 외' +
            IntToStr(FieldByName('MODEL_COUNT').AsInteger - 1) + '건';
      end;

   end;
end;

end.
