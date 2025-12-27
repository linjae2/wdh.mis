//--------------------------------------------------------------------------------//
//  Form Id     : GE8302R0
//  Description : 공통 코드관리 약품 대장 출력
//  Remark      : 물품코드정보와 수가테이블 조인 <- 보험가 때문에
//  DATE        : 1999, 2, 26
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE8302B0;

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
   TGE8302R0 = class(TForm)
      DS_Drug: TDataSource;
      CDSet_Drug: TADOQuery;
      CDSet_DrugA_ASSET_CLS: TStringField;
      CDSet_DrugA_MTR_CD: TStringField;
      CDSet_DrugA_MTR_SUBCD: TStringField;
      CDSet_DrugA_ACCT_CD: TStringField;
      CDSet_DrugA_FRM_CLS: TStringField;
      CDSet_DrugA_VENDOR_CD: TStringField;
      CDSet_DrugA_MAKER_CD: TStringField;
      CDSet_DrugA_MTR_NM_KOR: TStringField;
      CDSet_DrugA_MTR_NM_ENG2: TStringField;
      CDSet_DrugA_SZ: TStringField;
      CDSet_DrugA_UNT: TStringField;
      CDSet_DrugA_LST_PRC: TFloatField;
      CDSet_DrugA_POSI_CD: TStringField;
      CDSet_DrugMtrCd: TStringField;
      CDSet_DrugCaAcct_cd: TStringField;
      CDSet_DrugB_INS_PRC: TFloatField;
      CDSet_DrugD_ACCT_NM: TStringField;
      CDSet_DrugC_VENDOR_NM: TStringField;
      CDSet_DrugE_MAKER_NM: TStringField;
      CDSet_DrugF_CODNAME: TStringField;
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData3: TQRSysData;
      QRShape1: TQRShape;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel24: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel23: TQRLabel;
      DetailBand1: TQRBand;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText11: TQRDBText;
      QRDBText12: TQRDBText;
      QRDBText13: TQRDBText;
      QRDBText14: TQRDBText;
      QRExpr1: TQRExpr;
      SummaryBand1: TQRBand;
      PageFooterBand1: TQRBand;
      QRLabel20: TQRLabel;
      QRGroup1: TQRGroup;
      QRDBText16: TQRDBText;
      QRDBText1: TQRDBText;
      QRLabel4: TQRLabel;
      QRBand1: TQRBand;
      QRGroup2: TQRGroup;
      QRLabel15: TQRLabel;
      QRDBText2: TQRDBText;
      QRDBText15: TQRDBText;
      QRBand2: TQRBand;
      procedure CDSet_DrugCalcFields(DataSet: TDataSet);
      procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRLabel19Print(sender: TObject; var Value: string);
      procedure PageFooterBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRLabel22Print(sender: TObject; var Value: string);
      procedure FormCreate(Sender: TObject);
      procedure QRDBText14Print(sender: TObject; var Value: string);
      procedure QRGroup1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRGroup2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
   private
      { Private declarations }
      bView: Boolean;
      nRecNum: Integer;
   public
      { Public declarations }
   end;

var
   GE8302R0: TGE8302R0;
   sAcct_cd: string;
implementation

uses GE8302T0,
   DBT1,
   DBT0;

{$R *.DFM}

procedure TGE8302R0.CDSet_DrugCalcFields(DataSet: TDataSet);
begin
   with DataSet do
   begin
      //대표값을 찾는 루틴.
      if (RecNo = 1) or (sAcct_cd <> FieldByName('A_ACCT_CD').Value) then
      begin
         sAcct_cd := FieldByName('A_ACCT_CD').AsString;
         FieldByName('CaAcct_Cd').Value := FieldByName('A_ACCT_CD').Value;
      end;
   end;
end;

procedure TGE8302R0.DetailBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   Inc(nRecNum);
end;

procedure TGE8302R0.QRLabel19Print(sender: TObject; var Value: string);
begin
   {   if QRSysData1.Caption <> '0' then
       Value := IntToStr(nRecNum)
     else Value := IntToStr(0); }
end;

procedure TGE8302R0.PageFooterBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   nRecNum := 0;
end;

procedure TGE8302R0.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   //   bView := (QuickRep1.RecordNumber = QuickRep1.RecordCount);
end;

procedure TGE8302R0.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   //   QRLabel17.Enabled := not(bView);
end;

procedure TGE8302R0.QRLabel22Print(sender: TObject; var Value: string);
begin
   Value := IntToStr(QuickRep1.RecordCount);
end;

procedure TGE8302R0.FormCreate(Sender: TObject);
begin
   nRecNum := 0;
   QRBand1.Height := 1;
   QRBand1.Height := 1;
end;

procedure TGE8302R0.QRDBText14Print(sender: TObject; var Value: string);
begin
   if Value = '01' then
      Value := '';
end;

procedure TGE8302R0.QRGroup1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   QRExpr1.Reset;
end;

procedure TGE8302R0.QRGroup2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   QRExpr1.Reset;
end;

end.
