unit GC3170B2;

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
   DBClient,
   ADODB;

type
   TGC3170R2 = class(TForm)
      CDSet1: TADOQuery;
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      qrlabel: TQRLabel;
      qrme_term: TQRMemo;
      qrlbl_title: TQRLabel;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      QRLabel5: TQRLabel;
      QRLabel19: TQRLabel;
      qrlbl_fisdte: TQRLabel;
      QRShape1: TQRShape;
      qrlbl_field1_title: TQRLabel;
      qrlbl_field2_title: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel6: TQRLabel;
      DetailBand1: TQRBand;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText9: TQRDBText;
      SummaryBand1: TQRBand;
      QRExpr5: TQRExpr;
      QRExpr7: TQRExpr;
      QRLabel1: TQRLabel;
      qrex_field1_cnt: TQRExpr;
      QRLabel8: TQRLabel;
      QRLabel11: TQRLabel;
      QRGroup1: TQRGroup;
      QRBand1: TQRBand;
      QRExpr2: TQRExpr;
      QRExpr1: TQRExpr;
      qrex_field2_cnt: TQRExpr;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel10: TQRLabel;
      QRGroup2: TQRGroup;
      QRBand2: TQRBand;
      qrex_field2: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      qrex_field1: TQRExpr;
      QRLabel7: TQRLabel;
      PageFooterBand1: TQRBand;
      CDSet1ACCNO: TStringField;
      CDSet1FUNDS_KND_CD: TStringField;
      CDSet1FUNDS_KND_NM: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1SVG_CD: TStringField;
      CDSet1SVG_NM: TStringField;
      CDSet1BNK_CD: TStringField;
      CDSet1BNK_NM: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1CONT_DTE: TStringField;
      CDSet1EDTE: TStringField;
      CDSet1CLOSE_DTE: TStringField;
      CDSet1YR_RAT: TBCDField;
      CDSet1IJA_CLS_CD: TStringField;
      CDSet1IJA_CLS_NM: TStringField;
      CDSet1CONT_MONY: TBCDField;
      CDSet1TOT_AMT: TBCDField;
      CDSet1COMMENTS: TStringField;
      CDSet1ACC_DTE: TIntegerField;
      QRLabel4: TQRLabel;
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure QRExpr7Print(sender: TObject; var Value: string);
      procedure SummaryBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure qrex_field1Print(sender: TObject; var Value: string);
      procedure qrex_field2Print(sender: TObject; var Value: string);
      procedure qrex_field2_cntPrint(sender: TObject; var Value: string);
      procedure qrex_field1_cntPrint(sender: TObject; var Value: string);
   private
      f_oldValue: string;
      f_field1_cnt, f_field2_cnt: Integer;
   public
      { Public declarations }
   end;

var
   GC3170R2: TGC3170R2;

implementation

uses GCCMNDMT,
   GCCommon;

{$R *.DFM}

procedure TGC3170R2.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   DetailBand1.Height := 0;
   QRGroup1.Height := 0;
   QRGroup2.Height := 0;
   f_oldValue := '';
end;

procedure TGC3170R2.QRExpr7Print(sender: TObject; var Value: string);
begin
   Value := '\' + Value;
end;

procedure TGC3170R2.SummaryBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   if qrex_field1.Expression = 'CDSet1.svg_nm' then
   begin
      //CDSet1.IndexFieldNames := 'bnk_nm;svg_nm';
      QRGroup1.Expression := 'CDSet1.BNK_NM';
      QRGroup2.Expression := 'CDSet1.SVG_NM';
      qrex_field1.Expression := QRGroup1.Expression;
      qrex_field2.Expression := QRGroup2.Expression;
      QuickRep1.NewPage;
   end
   else
   begin
      //CDSet1.IndexFieldNames := 'svg_nm;bnk_nm';
      QRGroup1.Expression := 'CDSet1.SVG_NM';
      QRGroup2.Expression := 'CDSet1.BNK_NM';
      qrex_field1.Expression := QRGroup1.Expression;
      qrex_field2.Expression := QRGroup2.Expression;
   end;
end;

procedure TGC3170R2.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   f_oldValue := '';
   if qrex_field1.Expression = 'CDSet1.bnk_nm' then
   begin
      qrlbl_field1_title.Caption := '예치기관';
      qrlbl_field2_title.Caption := '예금종목';
      qrlbl_title.Caption := '예치기관';
   end
   else
   begin
      qrlbl_field1_title.Caption := '예금종목';
      qrlbl_field2_title.Caption := '예치기관';
      qrlbl_title.Caption := '예금종목';
   end;
end;

procedure TGC3170R2.qrex_field1Print(sender: TObject; var Value: string);
begin
   (* 중복된 내용은 출력하지 않음 *)
   if (f_oldValue <> Value) then
      f_oldValue := Value
   else
      Value := '';

   f_field1_cnt := f_field1_cnt + 1;
end;

procedure TGC3170R2.qrex_field2Print(sender: TObject; var Value: string);
begin
   f_field2_cnt := f_field2_cnt + 1;
end;

procedure TGC3170R2.qrex_field2_cntPrint(sender: TObject; var Value: string);
begin
   Value := Format('%d', [f_field2_cnt]);
   f_field2_cnt := 0;
end;

procedure TGC3170R2.qrex_field1_cntPrint(sender: TObject; var Value: string);
begin
   Value := Format('%d', [f_field1_cnt]);
end;

end.
