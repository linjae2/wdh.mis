unit GC3220B;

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
   StdCtrls,
   ExtCtrls,
   GC3220T;

type
   TGC3220R = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      qrlbl_title: TQRLabel;
      qrme_term: TQRMemo;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRLabel3: TQRLabel;
      QRLabel1: TQRLabel;
      QRLabel8: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData1: TQRSysData;
      QRLabel4: TQRLabel;
      DetailBand1: TQRBand;
      QRLabel7: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel18: TQRLabel;
      QRLabel19: TQRLabel;
      QRLabel22: TQRLabel;
      QRLabel23: TQRLabel;
      QRLabel24: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel25: TQRLabel;
      QRLabel26: TQRLabel;
      QRLabel27: TQRLabel;
      QRLabel28: TQRLabel;
      QRLabel29: TQRLabel;
      QRLabel30: TQRLabel;
      QRLabel31: TQRLabel;
      QRLabel32: TQRLabel;
      QRLabel6: TQRLabel;
      QRShape10: TQRShape;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      qrlbl_svg_mony1: TQRLabel;
      qrlbl_svg_mony2: TQRLabel;
      qrlbl_svg_mony3: TQRLabel;
      qrlbl_svg_mony4: TQRLabel;
      qrlbl_svg_mony5: TQRLabel;
      qrlbl_svg_mony6: TQRLabel;
      qrlbl_svg_tot: TQRLabel;
      qrlbl_cash_in1: TQRLabel;
      qrlbl_cash_in2: TQRLabel;
      qrlbl_cash_in3: TQRLabel;
      qrlbl_cash_in4: TQRLabel;
      qrlbl_cash_tot: TQRLabel;
      qrlbl_schd_mony4: TQRLabel;
      qrlbl_schd_mony5: TQRLabel;
      qrlbl_schd_tot: TQRLabel;
      qrlbl_plan1: TQRLabel;
      qrlbl_plan2: TQRLabel;
      qrlbl_plan3: TQRLabel;
      qrlbl_plan4: TQRLabel;
      qrlbl_plan_tot: TQRLabel;
      QRShape15: TQRShape;
      QRShape16: TQRShape;
      QRShape17: TQRShape;
      QRShape19: TQRShape;
      QRShape20: TQRShape;
      QRShape21: TQRShape;
      QRShape22: TQRShape;
      QRShape23: TQRShape;
      QRShape24: TQRShape;
      QRShape25: TQRShape;
      QRShape26: TQRShape;
      QRShape27: TQRShape;
      qrlbl_rslt_tot: TQRLabel;
      QRShape28: TQRShape;
      QRLabel33: TQRLabel;
      QRLabel34: TQRLabel;
      QRShape1: TQRShape;
      QRShape29: TQRShape;
      qrlbl_schd_mony3: TQRLabel;
      qrlbl_schd_mony2: TQRLabel;
      QRLabel37: TQRLabel;
      QRShape30: TQRShape;
      qrlbl_schd_mony1: TQRLabel;
      QRShape31: TQRShape;
      QRShape32: TQRShape;
      QRLabel35: TQRLabel;
      QRLabel13: TQRLabel;
      QRShape11: TQRShape;
      qrlbl_plan5: TQRLabel;
      QRShape18: TQRShape;
      QRShape6: TQRShape;
      procedure qrlbl_svg_mony1Print(sender: TObject; var Value: string);
      procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3220R: TGC3220R;

implementation

uses GCCommon;

{$R *.DFM}

procedure TGC3220R.qrlbl_svg_mony1Print(sender: TObject;
   var Value: string);
begin
   //   Value := '£Ü' + FormatFloat('#,##0', To_Number(Value));
end;

procedure TGC3220R.QuickRep1NeedData(Sender: TObject;
   var MoreData: Boolean);
begin
   with GC3220S do
   begin
      qrlbl_svg_mony1.Caption := FormatFloat('#,##0', CDSet1.FieldByName('SVG_MONY1').AsFloat);
      qrlbl_svg_mony2.Caption := FormatFloat('#,##0', CDSet1.FieldByName('SVG_MONY2').AsFloat);
      qrlbl_svg_mony3.Caption := FormatFloat('#,##0', CDSet1.FieldByName('SVG_MONY3').AsFloat);
      qrlbl_svg_mony4.Caption := FormatFloat('#,##0', CDSet1.FieldByName('SVG_MONY4').AsFloat);
      qrlbl_svg_mony5.Caption := FormatFloat('#,##0', CDSet1.FieldByName('SVG_MONY5').AsFloat);
      qrlbl_svg_mony6.Caption := FormatFloat('#,##0', CDSet1.FieldByName('SVG_MONY6').AsFloat);
      qrlbl_svg_tot.Caption := FormatFloat('#,##0', CDSet1.FieldByName('SVG_TOT').AsFloat);

      qrlbl_cash_in1.Caption := FormatFloat('#,##0', CDSet1.FieldByName('CASH_IN1').AsFloat);
      qrlbl_cash_in2.Caption := FormatFloat('#,##0', CDSet1.FieldByName('CASH_IN2').AsFloat);
      qrlbl_cash_in3.Caption := FormatFloat('#,##0', CDSet1.FieldByName('CASH_IN3').AsFloat);
      qrlbl_cash_in4.Caption := FormatFloat('#,##0', CDSet1.FieldByName('CASH_IN4').AsFloat);
      qrlbl_cash_tot.Caption := FormatFloat('#,##0', CDSet1.FieldByName('cash_tot').AsFloat);

      qrlbl_schd_mony1.Caption := FormatFloat('#,##0', CDSet1.FieldByName('OG_SCHD_MONY1').AsFloat);
      qrlbl_schd_mony2.Caption := FormatFloat('#,##0', CDSet1.FieldByName('OG_SCHD_MONY2').AsFloat);
      qrlbl_schd_mony3.Caption := FormatFloat('#,##0', CDSet1.FieldByName('OG_SCHD_MONY3').AsFloat);
      qrlbl_schd_mony4.Caption := FormatFloat('#,##0', CDSet1.FieldByName('OG_SCHD_MONY4').AsFloat);
      qrlbl_schd_mony5.Caption := FormatFloat('#,##0', CDSet1.FieldByName('OG_SCHD_MONY5').AsFloat);

      qrlbl_schd_tot.Caption := FormatFloat('#,##0', CDSet1.FieldByName('schd_tot').AsFloat);
      qrlbl_rslt_tot.Caption := FormatFloat('#,##0', CDSet1.FieldByName('rslt_tot').AsFloat);

      qrlbl_plan1.Caption := FormatFloat('#,##0', CDSet1.FieldByName('SVG_PLAN1').AsFloat);
      qrlbl_plan2.Caption := FormatFloat('#,##0', CDSet1.FieldByName('SVG_PLAN2').AsFloat);
      qrlbl_plan3.Caption := FormatFloat('#,##0', CDSet1.FieldByName('SVG_PLAN3').AsFloat);
      qrlbl_plan4.Caption := FormatFloat('#,##0', CDSet1.FieldByName('SVG_PLAN4').AsFloat);
      qrlbl_plan5.Caption := FormatFloat('#,##0', CDSet1.FieldByName('SVG_PLAN5').AsFloat);
      qrlbl_plan_tot.Caption := FormatFloat('#,##0', CDSet1.FieldByName('plan_tot').AsFloat);
   end;
end;

end.
