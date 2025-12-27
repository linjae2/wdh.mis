//--------------------------------------------------------------------------------//
//  Form Id     : GE2202R0
//  Description : 정기발주 납품지시 LIST 출력
//  Remark      : 단가계약이 'Y' 인 물품을 거래처별로 SEQ 생성 , 예상지시수량: 적정재고량*1.5
//  DATE        : 1999, 4, 7
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE2202B0;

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
   QuickRpt,
   Qrctrls,
   ExtCtrls,
   Db,
   ADODB;

type
   TGE2202R0 = class(TForm)
      DS_SendListD: TDataSource;
      QuickRep1: TQuickRep;
      QRBand3: TQRBand;
      QRBand1: TQRBand;
      QRBand2: TQRBand;
      QRDBText4: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText11: TQRDBText;
      QRDBText12: TQRDBText;
      QRDBText3: TQRDBText;
      QRGroup1: TQRGroup;
      QRGroup2: TQRGroup;
      PageHeaderBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel21: TQRLabel;
      QRDBText1: TQRDBText;
      QRShape1: TQRShape;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel18: TQRLabel;
      QRLabel19: TQRLabel;
      QRDBText2: TQRDBText;
      QRDBText16: TQRDBText;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData3: TQRSysData;
      QRLabel45: TQRLabel;
      QRExpr1: TQRExpr;
      QRDBText5: TQRDBText;
      QRDBText13: TQRDBText;
      QRDBText14: TQRDBText;
      QRDBText15: TQRDBText;
      CDSet_SendListD: TADOQuery;
      CDSet_SendListDLuVendorNm: TStringField;
      CDSet_SendListDCONTSENDNO: TStringField;
      CDSet_SendListDA_CONT_MONY: TBCDField;
      CDSet_SendListDB_ASSET_CLS: TStringField;
      CDSet_SendListDB_MTR_CD: TStringField;
      CDSet_SendListDB_ACCT_CD: TStringField;
      CDSet_SendListDA_VENDOR_CD: TStringField;
      CDSet_SendListDA_CONT_DTE: TStringField;
      CDSet_SendListDA_CONT_EDTE: TStringField;
      CDSet_SendListDB_MTR_SUBCD: TStringField;
      CDSet_SendListDC_MTR_NM_KOR: TStringField;
      CDSet_SendListDC_SZ: TStringField;
      CDSet_SendListDC_UNT: TStringField;
      CDSet_SendListDC_CASE_UNT: TStringField;
      CDSet_SendListDC_CONV_QTY: TBCDField;
      CDSet_SendListDB_CONT_POINT_QTY: TBCDField;
      CDSet_SendListDD_CURR_STCK_QTY: TBCDField;
      CDSet_SendListDD_MON_AVR_USE: TBCDField;
      CDSet_SendListDB_PRC: TBCDField;
      CDSet_SendListDB_MONY: TBCDField;
      CDSet_SendListDB_MAKER_CD: TStringField;
      procedure QRBand3AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRExpr1Print(sender: TObject; var Value: string);
      procedure FormCreate(Sender: TObject);
      procedure QRSysData3Print(sender: TObject; var Value: string);
      procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
      procedure QRBand2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRDBText5Print(sender: TObject; var Value: string);
      procedure QRDBText7Print(sender: TObject; var Value: string);
   private
      { Private declarations }
      // 페이지 총 수를 받아 놓을 변수를 만든다.
      nTotPage: string;
   public
      { Public declarations }
   end;

var
   GE2202R0: TGE2202R0;

implementation

uses GE2202T0,
   DBT0;

{$R *.DFM}

procedure TGE2202R0.QRBand3AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   QRExpr1.Reset;                                 // count reset
   if not (CDSet_SendListD.EOF) then
      QuickRep1.NewPage;
end;

procedure TGE2202R0.QRExpr1Print(sender: TObject; var Value: string);
begin
   QRExpr1.Reset;
end;

procedure TGE2202R0.FormCreate(Sender: TObject);
begin
   QRGroup1.Height := 1;
   QRGroup2.Height := 1;
   QRBand1.Height := 1;
   QRBand3.Height := 1;
   QuickRep1.Prepare;
   nTotPage := IntToStr(QuickRep1.Printer.PageCount);

end;

procedure TGE2202R0.QRSysData3Print(sender: TObject; var Value: string);
begin
   //   Value := Value + '/' + nTotPage;
end;

procedure TGE2202R0.QuickRep1NeedData(Sender: TObject;
   var MoreData: Boolean);
begin
   MoreData := not (CDSet_SendListD.EOF);
end;

procedure TGE2202R0.QRBand2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   // detail band....
   CDSet_SendListD.Next;
end;

procedure TGE2202R0.QRDBText5Print(sender: TObject; var Value: string);
begin
   if Value = '01' then
      Value := '';

end;

procedure TGE2202R0.QRDBText7Print(sender: TObject; var Value: string);
begin
   if CDSet_SendListD.FieldByName('C_CONV_QTY').AsFloat >= 2 then
      Value := CDSet_SendListD.FieldByName('C_CASE_UNT').AsString
   else
      Value := CDSet_SendListD.FieldByName('C_UNT').AsString

end;

end.
