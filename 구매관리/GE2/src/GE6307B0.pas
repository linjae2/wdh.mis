unit GE6307B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  QuickRpt, Qrctrls, ExtCtrls, Db,  Provider ;

type
  TGE6307R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    PageFooter: TQRBand;
    QRLabel20: TQRLabel;
    QRSubDetail1: TQRSubDetail;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRDBText15: TQRDBText;
    QRShape2: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText10: TQRDBText;
    QRBand1: TQRBand;
    QRLabel14: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand2: TQRBand;
    PLAN_SQTY: TQRLabel;
    OUT_SQTY: TQRLabel;
    BACK_SQTY: TQRLabel;
    GAR_SQTY: TQRLabel;
    LOSS_SQTY: TQRLabel;
    REAL_SQTY: TQRLabel;
    PLAN_T_QTY: TQRLabel;
    REAL_T_QTY: TQRLabel;
    LOSS_T_QTY: TQRLabel;
    GAR_T_QTY: TQRLabel;
    BACK_T_QTY: TQRLabel;
    OUT_T_QTY: TQRLabel;
    QRLabel15: TQRLabel;
    PLAN_S1QTY: TQRLabel;
    REAL_S1QTY: TQRLabel;
    LOSS_S1QTY: TQRLabel;
    GAR_S1QTY: TQRLabel;
    BACK_S1QTY: TQRLabel;
    OUT_S1QTY: TQRLabel;
    QRLabel18: TQRLabel;
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure QRSubDetail1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure PageFooterBeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    { Private declarations }
  public
    dPLAN_SQTY,  dREAL_SQTY,  dLOSS_SQTY,
    dGAR_SQTY,   dBACK_SQTY,  dOUT_SQTY  : Double;
    dPLAN_T_QTY, dREAL_T_QTY, dLOSS_T_QTY,
    dGAR_T_QTY,  dBACK_T_QTY, dOUT_T_QTY : Double;

    { Public declarations }
  end;

var
  GE6307R0: TGE6307R0;

implementation

uses
   GE6307T0;

{$R *.DFM}

procedure TGE6307R0.FormCreate(Sender: TObject);
begin
   dPLAN_SQTY  := 0;
   dREAL_SQTY  := 0;
   dLOSS_SQTY  := 0;
   dGAR_SQTY   := 0;
   dBACK_SQTY  := 0;
   dOUT_SQTY   := 0;

   dPLAN_T_QTY := 0;
   dREAL_T_QTY := 0;
   dLOSS_T_QTY := 0;
   dGAR_T_QTY  := 0;
   dBACK_T_QTY := 0;
   dOUT_T_QTY  := 0;
end;

procedure TGE6307R0.QRSubDetail1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   with GE6307S0.CDSet2 do
   begin
      dPLAN_SQTY  := dPLAN_SQTY  + FieldByName('AA_PlanStck').AsFloat;
      dREAL_SQTY  := dREAL_SQTY  + FieldByName('AA_RealProd').AsFloat;
      dLOSS_SQTY  := dLOSS_SQTY  + FieldByName('AA_LossStck').AsFloat;
      dGAR_SQTY   := dGAR_SQTY   + FieldByName('AA_GarStck').AsFloat;
      dBACK_SQTY  := dBACK_SQTY  + FieldByName('AA_BackStck').AsFloat;
      dOUT_SQTY   := dOUT_SQTY   + FieldByName('AA_OutQty').AsFloat;

      dPLAN_T_QTY := dPLAN_T_QTY + FieldByName('AA_PlanStck').AsFloat;
      dREAL_T_QTY := dREAL_T_QTY + FieldByName('AA_RealProd').AsFloat;
      dLOSS_T_QTY := dLOSS_T_QTY + FieldByName('AA_LossStck').AsFloat;
      dGAR_T_QTY  := dGAR_T_QTY  + FieldByName('AA_GarStck').AsFloat;
      dBACK_T_QTY := dBACK_T_QTY + FieldByName('AA_BackStck').AsFloat;
      dOUT_T_QTY  := dOUT_T_QTY  + FieldByName('AA_OutQty').AsFloat;
   end;
end;

procedure TGE6307R0.PageFooterBeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   PLAN_S1QTY.Caption  := formatcurr('#,##0', dPLAN_SQTY);
   REAL_S1QTY.Caption  := formatcurr('#,##0', dREAL_SQTY);
   LOSS_S1QTY.Caption  := formatcurr('#,##0', dLOSS_SQTY);
   GAR_S1QTY.Caption   := formatcurr('#,##0', dGAR_SQTY);
   BACK_S1QTY.Caption  := formatcurr('#,##0', dBACK_SQTY);
   OUT_S1QTY.Caption   := formatcurr('#,##0', dOUT_SQTY);

   dPLAN_SQTY  := 0;
   dREAL_SQTY  := 0;
   dLOSS_SQTY  := 0;
   dGAR_SQTY   := 0;
   dBACK_SQTY  := 0;
   dOUT_SQTY   := 0;
end;

procedure TGE6307R0.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   PageFooter.Enabled := False;

   PLAN_SQTY.Caption  := formatcurr('#,##0', dPLAN_SQTY);
   REAL_SQTY.Caption  := formatcurr('#,##0', dREAL_SQTY);
   LOSS_SQTY.Caption  := formatcurr('#,##0', dLOSS_SQTY);
   GAR_SQTY.Caption   := formatcurr('#,##0', dGAR_SQTY);
   BACK_SQTY.Caption  := formatcurr('#,##0', dBACK_SQTY);
   OUT_SQTY.Caption   := formatcurr('#,##0', dOUT_SQTY);

   PLAN_T_QTY.Caption := formatcurr('#,##0', dPLAN_T_QTY);
   REAL_T_QTY.Caption := formatcurr('#,##0', dREAL_T_QTY);
   LOSS_T_QTY.Caption := formatcurr('#,##0', dLOSS_T_QTY);
   GAR_T_QTY.Caption  := formatcurr('#,##0', dGAR_T_QTY);
   BACK_T_QTY.Caption := formatcurr('#,##0', dBACK_T_QTY);
   OUT_T_QTY.Caption  := formatcurr('#,##0', dOUT_T_QTY);

   dPLAN_SQTY  := 0;
   dREAL_SQTY  := 0;
   dLOSS_SQTY  := 0;
   dGAR_SQTY   := 0;
   dBACK_SQTY  := 0;
   dOUT_SQTY   := 0;

   dPLAN_T_QTY := 0;
   dREAL_T_QTY := 0;
   dLOSS_T_QTY := 0;
   dGAR_T_QTY  := 0;
   dBACK_T_QTY := 0;
   dOUT_T_QTY  := 0;
end;

procedure TGE6307R0.PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   if PageFooter.Enabled = False then PageFooter.Enabled := True;
end;

end.
