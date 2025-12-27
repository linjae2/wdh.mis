unit GC3170B3;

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
   TGC3170R3 = class(TForm)
      QuickRep1: TQuickRep;
      ColumnHeaderBand1: TQRBand;
      QRShape1: TQRShape;
      qrlabel: TQRLabel;
      qrme_term: TQRMemo;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      DetailBand1: TQRBand;
      QRBand5: TQRBand;
      QRLabel10: TQRLabel;
      QRDBText4: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRExpr4: TQRExpr;
      QRLabel14: TQRLabel;
      PageFooterBand1: TQRBand;
      QRGroup2: TQRGroup;
      QRBand2: TQRBand;
      qrex_gr2Tot: TQRExpr;
      qrex_group2: TQRExpr;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      QRLabel5: TQRLabel;
      QRExpr5: TQRExpr;
      qrex_gr2cnt: TQRExpr;
      QRLabel16: TQRLabel;
      QRLabel18: TQRLabel;
      QRLabel19: TQRLabel;
      qrlbl_fisdte: TQRLabel;
      QRLabel1: TQRLabel;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRShape10: TQRShape;
      QRShape5: TQRShape;
      QRShape11: TQRShape;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      QRShape15: TQRShape;
      QRShape17: TQRShape;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRShape16: TQRShape;
      QRShape18: TQRShape;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRShape19: TQRShape;
      QRShape20: TQRShape;
      CDSet1: TADOQuery;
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
      procedure QRDBText1Print(sender: TObject; var Value: string);
   private
      fbnk_cnt, fsvg_cnt: Integer;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3170R3: TGC3170R3;

implementation

uses GCCommon;

{$R *.DFM}

procedure TGC3170R3.QRDBText13Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0.00', To_Number(Value));
end;

procedure TGC3170R3.qrex_gr1ContPrint(sender: TObject; var Value: string);
begin
   Value := '\' + FormatFloat('#,##0', To_Number(Value));
end;

procedure TGC3170R3.QRBand3BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   {if  (QRGroup3.Expression = QRGroup2.Expression) or (fsvg_cnt = 1)  then
   begin
     PrintBand := False;
     grex_gr3Cont.Reset;
     qrex_gr3cnt.Reset;
     grex_gr3Tot.Reset;
   end;

   fsvg_cnt := 0;}
end;

procedure TGC3170R3.QRBand4BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   {if  (QRGroup4.Expression = QRGroup2.Expression) or (fsvg_cnt = 1)  then
   begin
     PrintBand := False;
     qrex_gr4Cont.Reset;
     qrex_gr4cnt.Reset;
     grex_gr4Tot.Reset;
   end;
   fbnk_cnt := 0;
   qrex_detailcnt.Reset;}
end;

procedure TGC3170R3.FormCreate(Sender: TObject);
begin
   //QRGroup1.Height := 0;
   QRGroup2.Height := 0;
   //QRGroup3.Height := 0;
   //QRGroup4.Height := 0;
   PageFooterBand1.Height := 1;
end;

procedure TGC3170R3.QRDBText15Print(sender: TObject; var Value: string);
begin
   Value := Value + '  계';
end;

procedure TGC3170R3.qrex_group2Print(sender: TObject; var Value: string);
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

procedure TGC3170R3.QRDBText3Print(sender: TObject; var Value: string);
begin
   fbnk_cnt := fbnk_cnt + 1;
end;

procedure TGC3170R3.QRDBText4Print(sender: TObject; var Value: string);
begin
   fsvg_cnt := fsvg_cnt + 1;
end;

procedure TGC3170R3.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
var
   Li_Idx: Integer;
   sExpression: string;
begin
   sExpression := UpperCase(QRGroup2.Expression);
   for Li_Idx := 0 to GC3170R3.ComponentCount - 1 do
   begin
      if TQRDBText(GC3170R3.Components[Li_Idx]).Parent = DetailBand1 then
         TQRDBText(GC3170R3.Components[Li_Idx]).Font.Style := [];
   end;

end;

procedure TGC3170R3.QRDBText1Print(sender: TObject; var Value: string);
begin
   if Value = '    -  -  ' then
      Value := '';
end;

end.
