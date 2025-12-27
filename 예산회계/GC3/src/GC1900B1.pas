unit GC1900B1;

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
   StdCtrls,
   QuickRpt,
   Db,
   DBClient,
   ExtCtrls,
   Mask,
   ADODB,
   MaskUtils;

type
   TGC1900R1 = class(TForm)
      CDSet_DATE: TADOQuery;
      CDSet1: TADOQuery;
      CDSet2: TADOQuery;
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      QRDBText11: TQRDBText;
      PageFooterBand1: TQRBand;
      QRExpr4: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr5: TQRExpr;
      QRExpr6: TQRExpr;
      QRLabel29: TQRLabel;
      QRSubDetail1: TQRSubDetail;
      qrdb_title: TQRDBText;
      QRDBText3: TQRDBText;
      qrdb_totsum: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      qrdb_slpno: TQRDBText;
      qrdb_vendor_nm: TQRDBText;
      GroupFooterBand1: TQRBand;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      QRLabel31: TQRLabel;
      QRLabel21: TQRLabel;
      QRExpr10: TQRExpr;
      QRExpr11: TQRExpr;
      GroupFooterBand2: TQRBand;
      QRExpr7: TQRExpr;
      QRExpr8: TQRExpr;
      QRLabel30: TQRLabel;
      QRLabel22: TQRLabel;
      QRExpr12: TQRExpr;
      QRExpr13: TQRExpr;
      QRSubDetail2: TQRSubDetail;
      QRDBText1: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText8: TQRDBText;
      PageHeader1: TQRBand;
      Label1: TLabel;
      QRLabel1: TQRLabel;
      QRShape1: TQRShape;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel11: TQRLabel;
      QRSysData2: TQRSysData;
      QRLabel17: TQRLabel;
      QRLabel18: TQRLabel;
      QRLabel19: TQRLabel;
      QRLabel20: TQRLabel;
      QRLabel24: TQRLabel;
      QRLabel26: TQRLabel;
      QRLabel27: TQRLabel;
      qrlbl_FIsDte: TQRLabel;
      PageHeader2: TQRChildBand;
      QRShape2: TQRShape;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel16: TQRLabel;
      QRSysData4: TQRSysData;
      QRLabel23: TQRLabel;
      QRLabel25: TQRLabel;
      qrlbl_page: TQRLabel;
      QRDBText9: TQRDBText;
      QRLabel7: TQRLabel;
      CDSet_DATEFIS_DTE: TStringField;
      CDSet2ACCT_CD: TStringField;
      CDSet2ACCT_NM: TStringField;
      CDSet2FIS_DTE: TStringField;
      CDSet2D_MONY: TBCDField;
      CDSet2C_MONY: TBCDField;
      qrlbl_hospi: TQRLabel;
      Label2: TLabel;
      QRLabel8: TQRLabel;
      Label3: TLabel;
      QRLabel12: TQRLabel;
      QRLabel45: TQRLabel;
      QRLabel15: TQRLabel;
      procedure FormShow(Sender: TObject);
      procedure GroupFooterBand2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure GroupFooterBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure QuickRep1StartPage(Sender: TCustomQuickRep);
      procedure QRSubDetail1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRLabel30Print(sender: TObject; var Value: string);
      procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRSubDetail1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRSubDetail2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRExpr5Print(sender: TObject; var Value: string);
      procedure QRExpr6Print(sender: TObject; var Value: string);
      procedure QRExpr1Print(sender: TObject; var Value: string);
      procedure QRExpr2Print(sender: TObject; var Value: string);
      procedure QuickRep1AfterPrint(Sender: TObject);
      procedure qrlbl_pagePrint(sender: TObject; var Value: string);
      procedure QRBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure PageHeader1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRDBText6Print(sender: TObject; var Value: string);
      procedure QRLabel12Print(sender: TObject; var Value: string);
   private
      { Private declarations }
      fPrevKey: string;
      fD_page, fC_page: Double;
      fD_date, fC_date: Double;
      fPageNo: Integer;
   public
      { Public declarations }
   end;

var
   GC1900R1: TGC1900R1;

implementation

uses GCCMNDMT;

{$R *.DFM}

procedure TGC1900R1.FormShow(Sender: TObject);
begin
   fPrevKey := '';
end;

procedure TGC1900R1.GroupFooterBand2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   PageFooterBand1.Enabled := False;

   if CDSet_Date.RecordCount = CDSet_Date.RecNo then
      Exit;

   PageHeader1.Height := 123;
   PageHeader2.Height := 0;

   fD_date := 0;
   fC_date := 0;
   fPageNo := 0;
   QuickRep1.NewPage;

end;

procedure TGC1900R1.GroupFooterBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   PageFooterBand1.Enabled := False;

   PageHeader1.Height := 0;
   PageHeader2.Height := 123;

   QuickRep1.Newpage;

   fD_date := 0;
   fC_date := 0;
end;

procedure TGC1900R1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   QRBand1.Height := 0;                           (*Detail(해당일자)Band 는 숨김*)
   PageHeader1.Height := 123;                     (*처음페이지는 분개장 부터 찍음*)
   PageHeader2.Height := 0;
   fPageNo := 0;

end;

procedure TGC1900R1.QuickRep1StartPage(Sender: TCustomQuickRep);
begin
   qrdb_vendor_nm.Enabled := True;
   qrdb_title.Enabled := True;
   qrdb_totsum.Enabled := True;
   PageFooterBand1.Enabled := True;
   (*page소계 초기화*)
   fD_page := 0;
   fC_page := 0;

end;

procedure TGC1900R1.QRSubDetail1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   bEnabled: Boolean;
   curKey: string;
begin
   curKey := CDSet1.FieldByName('fis_dte').AsString +
      CDSet1.FieldByName('vendor_nm').AsString +
      CDSet1.FieldByName('title').AsString +
      CDSet1.FieldByName('tot_sum').AsString;

   (*거래처+적요+전표번호+총액 동일하면 출력하지 않음*)
   bEnabled := (fPrevKey <> curKey);

   qrdb_vendor_nm.Enabled := bEnabled;
   qrdb_title.Enabled := bEnabled;
   qrdb_totsum.Enabled := bEnabled;
   QRSubDetail1.Frame.DrawTop := bEnabled;
   if bEnabled then
      fPrevKey := curKey;

end;

procedure TGC1900R1.QRLabel30Print(sender: TObject; var Value: string);
begin
   Value := CDSet1.FieldByName('fis_dte').AsString;
end;

procedure TGC1900R1.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   QRExpr3.Enabled := (PageHeader2.Height = 0);
   QRExpr4.Enabled := (PageHeader2.Height = 0);
   QREXpr5.Enabled := not (PageHeader2.Height = 0);
   QREXpr6.Enabled := not (PageHeader2.Height = 0);

end;

procedure TGC1900R1.QRSubDetail1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   fD_page := fD_page + CDSet1.FieldByname('d_mony').AsFloat;
   fC_page := fC_page + CDSet1.FieldByName('c_mony').AsFloat;
   fD_date := fD_date + CDSet1.FieldByname('d_mony').AsFloat;
   fC_date := fC_date + CDSet1.FieldByName('c_mony').AsFloat;
end;

procedure TGC1900R1.QRSubDetail2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   fD_page := fD_page + CDSet2.FieldByname('d_mony').AsFloat;
   fC_page := fC_page + CDSet2.FieldByName('c_mony').AsFloat;
   fD_date := fD_date + CDSet2.FieldByname('d_mony').AsFloat;
   fC_date := fC_date + CDSet2.FieldByName('c_mony').AsFloat;
end;

procedure TGC1900R1.QRExpr5Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fD_page);
end;

procedure TGC1900R1.QRExpr6Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fC_page);
end;

procedure TGC1900R1.QRExpr1Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fD_date);
end;

procedure TGC1900R1.QRExpr2Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fC_date);
end;

procedure TGC1900R1.QuickRep1AfterPrint(Sender: TObject);
begin
   //  CDSet1.Close;
   //  CDSet2.Close;
   Application.ProcessMessages;
end;

procedure TGC1900R1.qrlbl_pagePrint(sender: TObject; var Value: string);
begin
   fPageNo := fPageNO + 1;
   Value := IntToStr(fPageNo);
end;

procedure TGC1900R1.QRBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   (* 분개장 일자 filter *)
   CDSet1.Filtered := False;
   CDSet1.Filter := '';
   CDSet1.Filtered := True;

   CDSet1.Filtered := False;
   CDSet1.Filter := 'fis_dte = ''' + CDSet_DATE.FieldByName('fis_dte').AsString + '''';
   CDSet1.Filtered := True;
   (* 계정집계표 filter *)
   CDSet2.Filtered := False;
   CDSet2.Filter := '';
   CDSet2.Filtered := True;

   CDSet2.Filtered := False;
   CDSet2.Filter := 'fis_dte = ''' + CDSet_DATE.FieldByName('fis_dte').AsString + '''';
   CDSet2.Filtered := True;

   fD_date := 0;
   fC_date := 0;
end;

procedure TGC1900R1.PageHeader1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   tmpCDSet: TADOQuery;
begin
   qrlbl_FisDte.Caption := CDSet_Date.FieldByName('fis_dte').DisplayText;

   tmpCDSet := TADOQuery.Create(Application);
   tmpCDSet.Clone(CDSet_Date);
   tmpCDSet.RecNo := CDSet_Date.RecNo;
   tmpCDSet.FieldByName('fis_dte').EditMask := '####-##-##;0;';

   if QuickRep1.PageNumber > 1 then
   begin
      tmpCDSet.Next;
      qrlbl_FisDte.Caption := tmpCDSet.FieldByName('fis_dte').DisplayText;
   end;

   tmpCDSet := nil;
end;

procedure TGC1900R1.QRDBText6Print(sender: TObject; var Value: string);
begin
   if Value = '0' then
      Value := '';
end;

procedure TGC1900R1.QRLabel12Print(sender: TObject; var Value: string);
begin
   Value := qrlbl_hospi.Caption;
end;

end.

