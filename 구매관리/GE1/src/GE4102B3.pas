unit GE4102B3;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QuickRpt, ExtCtrls, QRCtrls, DB, ADODB;

type
  TGE4102R3 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    DetailBand1: TQRBand;
    SummaryBand1: TQRBand;
    PageFooterBand1: TQRBand;
    CDSet_OUT: TADOQuery;
    CDSet_OUTASSET_CLS: TStringField;
    CDSet_OUTMTR_CD: TStringField;
    CDSet_OUTMTR_SUBCD: TStringField;
    CDSet_OUTMTR_NM_KOR: TStringField;
    CDSet_OUTDEPT_CD: TStringField;
    CDSet_OUTDEPT_NM: TStringField;
    CDSet_OUTDMD_QTY: TBCDField;
    CDSet_OUTOUT_QTY: TBCDField;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData3: TQRSysData;
    QRSysData2: TQRSysData;
    QRLabel7: TQRLabel;
    qrlblDEPT_CD: TQRLabel;
    qrlblTOUT_DTE: TQRLabel;
    GE4102R3: TQRLabel;
    ColumnHeaderBand1: TQRBand;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    CDSet_OUTTOT_DMD_QTY: TBCDField;
    CDSet_OUTTOT_OUT_QTY: TBCDField;
    CDSet_OUTB_M_STCK_QTY: TBCDField;
    qrLINE: TQRShape;
    qrlblCNT: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText7: TQRDBText;
    QRSysData1: TQRSysData;
    QRLabel4: TQRLabel;
    QRLabel16: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel17: TQRLabel;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
    gsOLD_MTR_CD : String;
    giCnt : Integer;
  public
    { Public declarations }
  end;

var
  GE4102R3: TGE4102R3;

implementation

uses DBT0;

{$R *.dfm}

procedure TGE4102R3.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
   gsOLD_MTR_CD := '';
   giCnt := 0;
end;

procedure TGE4102R3.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
   liInx : Integer;
   lsNEW_MTR_CD : String;
begin

   lsNEW_MTR_CD := CDSet_OUT.FieldByName('ASSET_CLS').AsString +'-'
                +  CDSet_OUT.FieldByName('MTR_CD').AsString    +'-'
                +  CDSet_OUT.FieldByName('MTR_SUBCD').AsString  ;
   DetailBand1.Frame.DrawTop       := False;
    
   if (gsOLD_MTR_CD <> lsNEW_MTR_CD) then
   begin
      DetailBand1.Frame.DrawTop    := True;
       
      Inc(giCnt);
      qrlblCNT.Caption := IntToStr(giCnt);
   end;



   for liInx := 0 to ComponentCount - 1 do
   begin

     try

        if Components[liInx].GetParentComponent <> DetailBand1 then Continue;
        TQRPrintable(Components[liInx]).Enabled := True;

        if (gsOLD_MTR_CD <> lsNEW_MTR_CD) then Continue;
        if (TQRPrintable(Components[liInx]).Tag = 0) then Continue;

        TQRPrintable(Components[liInx]).Enabled := False;

      except
         Showmessage(IntToStr(liInx)+ TObject(Components[liInx]).ClassName);
      end;
   end;

   if (gsOLD_MTR_CD <> lsNEW_MTR_CD) then
   begin
      gsOLD_MTR_CD :=  lsNEW_MTR_CD;
      qrLINE.Enabled := False;
   end
   else
      qrLINE.Enabled := True;


end;

end.
