unit GC3170B;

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
   quickrpt,
   Db,
   DBClient,
   ExtCtrls,
   mask,
   MaskUtils,
   ADODB;

type
   TGC3170R = class(TForm)
      QuickRep1: TQuickRep;
      ColumnHeaderBand1: TQRBand;
      QRShape1: TQRShape;
      qrlabel: TQRLabel;
      qrme_term: TQRMemo;
      qrlbl_pre: TQRLabel;
      QRLabel6: TQRLabel;
      qrlbl_curr: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel1: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel9: TQRLabel;
      DetailBand1: TQRBand;
      QRBand5: TQRBand;
      QRBand1: TQRBand;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRShape2: TQRShape;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      qrdb_CloseDte: TQRDBText;
      qrdb_EDte: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      qrdb_ContDte: TQRDBText;
      QRDBText13: TQRDBText;
      QRGroup1: TQRGroup;
      qrex_gr1Cont: TQRExpr;
      qrex_gr1Tot: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      QRLabel14: TQRLabel;
      PageFooterBand1: TQRBand;
      qrlbl_title: TQRLabel;
      QRGroup2: TQRGroup;
      QRBand2: TQRBand;
      grex_gr2Cont: TQRExpr;
      qrex_gr2Tot: TQRExpr;
      qrex_group2: TQRExpr;
      QRGroup3: TQRGroup;
      QRBand3: TQRBand;
      grex_gr3Cont: TQRExpr;
      grex_gr3Tot: TQRExpr;
      QRGroup4: TQRGroup;
      QRBand4: TQRBand;
      qrex_gr4Cont: TQRExpr;
      grex_gr4Tot: TQRExpr;
      QRDBText11: TQRDBText;
      QRDBText14: TQRDBText;
      QRDBText15: TQRDBText;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      QRLabel5: TQRLabel;
      QRExpr5: TQRExpr;
      qrex_gr4cnt: TQRExpr;
      qrex_gr2cnt: TQRExpr;
      qrex_gr1cnt: TQRExpr;
      qrex_detailcnt: TQRExpr;
      QRLabel13: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel18: TQRLabel;
      qrex_gr3cnt: TQRExpr;
      QRLabel19: TQRLabel;
      qrlbl_fisdte: TQRLabel;
      QRLabel20: TQRLabel;
      QRLabel21: TQRLabel;
      QRDBText16: TQRDBText;
      QRDBText17: TQRDBText;
      CDSet1: TADOQuery;
      StringField1: TStringField;
      StringField2: TStringField;
      StringField3: TStringField;
      StringField4: TStringField;
      StringField5: TStringField;
      StringField6: TStringField;
      StringField7: TStringField;
      StringField8: TStringField;
      StringField9: TStringField;
      CDSet1SEQNO: TStringField;
      StringField10: TStringField;
      StringField11: TStringField;
      StringField12: TStringField;
      BCDField1: TBCDField;
      StringField13: TStringField;
      StringField14: TStringField;
      BCDField2: TBCDField;
      BCDField3: TBCDField;
      CDSet1COMMENTS: TStringField;
      CDSet1ACC_DTE: TIntegerField;
      QRLabel23: TQRLabel;
      procedure QRDBText13Print(sender: TObject; var Value: string);
      procedure qrex_gr1ContPrint(sender: TObject; var Value: string);
      procedure QRBand3BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRBand4BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure FormCreate(Sender: TObject);
      procedure QRDBText15Print(sender: TObject; var Value: string);
      procedure qrex_group2Print(sender: TObject; var Value: string);
      procedure QRDBText3Print(sender: TObject; var Value: string);
      procedure QRDBText4Print(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure qrdb_ContDtePrint(sender: TObject; var Value: string);
   private
      fbnk_cnt, fsvg_cnt: Integer;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3170R: TGC3170R;

implementation

uses GCCommon;

{$R *.DFM}

procedure TGC3170R.QRDBText13Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0.00', To_Number(Value));
end;

procedure TGC3170R.qrex_gr1ContPrint(sender: TObject; var Value: string);
begin
   Value := '\' + FormatFloat('#,##0', To_Number(Value));
end;

procedure TGC3170R.QRBand3BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   if (QRGroup3.Expression = QRGroup2.Expression) or (fsvg_cnt = 1) then
   begin
      PrintBand := False;
      grex_gr3Cont.Reset;
      qrex_gr3cnt.Reset;
      grex_gr3Tot.Reset;
   end;

   fsvg_cnt := 0;
end;

procedure TGC3170R.QRBand4BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   if (QRGroup4.Expression = QRGroup2.Expression) or (fsvg_cnt = 1) then
   begin
      PrintBand := False;
      qrex_gr4Cont.Reset;
      qrex_gr4cnt.Reset;
      grex_gr4Tot.Reset;
   end;
   fbnk_cnt := 0;
   qrex_detailcnt.Reset;
end;

procedure TGC3170R.FormCreate(Sender: TObject);
begin
   QRGroup1.Height := 0;
   QRGroup2.Height := 0;
   QRGroup3.Height := 0;
   QRGroup4.Height := 0;
   PageFooterBand1.Height := 1;
end;

procedure TGC3170R.QRDBText15Print(sender: TObject; var Value: string);
begin
   Value := Value + '  계';
end;

procedure TGC3170R.qrex_group2Print(sender: TObject; var Value: string);
begin
   (* Group2에 대한 정렬기준에 따른 필드값을 찍어줘야 함...
      단 날짜 필드일경우는 포맷을 설정합니다.. *)
   if (QRGroup2.Expression = 'CDSet1.edte') or
      (QRGroup2.Expression = 'CDSet1.close_dte') or
      (QRGroup2.Expression = 'CDSet1.cont_dte') then
      if Value <> '' then
         Value := FormatMaskText('####-##-##;0;', Value);
   Value := Value + ' 계';
end;

procedure TGC3170R.QRDBText3Print(sender: TObject; var Value: string);
begin
   fbnk_cnt := fbnk_cnt + 1;
end;

procedure TGC3170R.QRDBText4Print(sender: TObject; var Value: string);
begin
   fsvg_cnt := fsvg_cnt + 1;
end;

procedure TGC3170R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
var
   Li_Idx: Integer;
   sExpression: string;
begin
   sExpression := UpperCase(QRGroup2.Expression);
   for Li_Idx := 0 to GC3170R.ComponentCount - 1 do
   begin
      if TQRDBText(GC3170R.Components[Li_Idx]).Parent = DetailBand1 then
         TQRDBText(GC3170R.Components[Li_Idx]).Font.Style := [];
   end;
   if sExpression = 'CDSET1.CONT_DTE' then
      qrdb_ContDte.Font.Style := [fsBold]
   else
      if sExpression = 'CDSET1.EDTE' then
      qrdb_EDte.Font.Style := [fsBold]
   else
      if sExpression = 'CDSET1.CLOSE_DTE' then
      qrdb_CloseDte.Font.Style := [fsBold];

end;

procedure TGC3170R.qrdb_ContDtePrint(sender: TObject; var Value: string);
begin
   if Value = '    -  -  ' then
      Value := '';
end;

end.
