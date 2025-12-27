
unit GC1230T4;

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
   Db,
   DBClient,
   ExtCtrls,
   QuickRpt,
   Qrctrls,
   ADODB;

type
   TGC1230S4 = class(TForm)
      QuickRep1: TQuickRep;
      QRPageFooterBand: TQRBand;
      PageHeaderBand1: TQRBand;
      QRDetailBand: TQRBand;
      CDSet1: TADOQuery;
      CDSet1SHEET_NO: TStringField;
      CDSet1CHECK_NO: TStringField;
      CDSet1OG_DTE: TStringField;
      CDSet1OG_SCHDTE: TStringField;
      CDSet1VENDOR: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1PRESI: TStringField;
      CDSet1ACCNO: TStringField;
      CDSet1ORDER_DTE: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1D_MONY: TBCDField;
      CDSet1DELAY_MONY: TBCDField;
      CDSet1MONY: TBCDField;
      CDSet1TITLE: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1DET_REQ_NO: TStringField;
      CDSet1DELAY_DAYS: TIntegerField;
      CDSet1ACCNO_YN: TStringField;
      CDSet1COMMISSION: TBCDField;
      CDSet1SLP_CD: TStringField;
      QRSysData2: TQRSysData;
      QRGroupHeaderBand1: TQRGroup;
      QRLabel10: TQRLabel;
      QRSysData1: TQRSysData;
      QRLabel1: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel19: TQRLabel;
      QRDBVendor: TQRDBText;
      QRDBText1: TQRDBText;
      QRQRGroupHeaderBand2: TQRGroup;
      QRShape1: TQRShape;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel16: TQRLabel;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRShape10: TQRShape;
      QRDBText4: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText3: TQRDBText;
      QRGroupFooterBand: TQRBand;
      QRBand1: TQRBand;
      QRlbl_Amount: TQRLabel;
      QRShape11: TQRShape;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      QRShape15: TQRShape;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      qrlbl_LoginUser: TQRLabel;
      QRDBText5: TQRDBText;
      QRLabel5: TQRLabel;
      CDSet1EZTRAN: TStringField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormDestroy(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure QRDetailBandBeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRGroupHeaderBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRGroupFooterBandAfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRPageFooterBandBeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
   private
      { Private declarations }
      GroupAmounts: TStringList;
      GroupAmount: Double;
      GroupCount: integer;
   public
      { Public declarations }
      isPrepare: Boolean;

   end;

var
   GC1230S4: TGC1230S4;

implementation

uses GC1230T,
   GCCMNDMT,
   GCCommon;

{$R *.DFM}

procedure TGC1230S4.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   try
      GroupAmounts.Clear;
      GroupAmounts.Free;
   except
   end;
   Action := caFree;
end;

procedure TGC1230S4.FormDestroy(Sender: TObject);
begin
   GC1230S4 := nil;
end;

// 변수초기화

procedure TGC1230S4.FormCreate(Sender: TObject);
begin
   GroupCount := 0;
   GroupAmounts := TStringList.Create;
end;

// 금액 집계

procedure TGC1230S4.QRDetailBandBeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   GroupAmount := GroupAmount + self.QuickRep1.DataSet.FieldByName('MONY').AsFloat;
end;

procedure TGC1230S4.QRGroupHeaderBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   Amount: Double;
begin
   // 그룹합계저장
   if not isPrepare then
   begin
      // 그룹합계 조회및 출력
      // 1,000 + '원 (\' + 1,000 + '원)'
      if tryStrToFloat(GroupAmounts.Strings[GroupCount], Amount) then
         QRlbl_Amount.Caption := FormatFloat('#,##0원', Amount) + FormatFloat('(\#,##0원)', Amount);
   end;

end;

procedure TGC1230S4.QRGroupFooterBandAfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   if isPrepare then
   begin
      GroupAmounts.Add(FormatFloat('0', GroupAmount));

      GroupAmount := 0;
   end;
   // 그룹인덱스 증가
   inc(GroupCount);
end;

procedure TGC1230S4.QRBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   GroupCount := 0;
   HideWait;
end;

procedure TGC1230S4.QRPageFooterBandBeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   qrlbl_LoginUser.Caption := s_UserID + '  ( ' + s_UserNM + ' )';
end;

end.
