unit GE4102B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  QuickRpt, ExtCtrls,  Db,     
    ADODB;

type
  TGE4102R0 = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    TitleBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRDBT1: TQRDBText;
    QRDBT2: TQRDBText;
    QRDBT3: TQRDBText;
    QRDBT4: TQRDBText;
    QRDBT5: TQRDBText;
    QRDBT6: TQRDBText;
    QRDBT7: TQRDBText;
    PageHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRShape2: TQRShape;
    QRShape5: TQRShape;
    QRShape7: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRShape25: TQRShape;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel46: TQRLabel;
    QRSysData6: TQRSysData;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRSysData7: TQRSysData;
    QRGroup1: TQRGroup;
    QRBand2: TQRBand;
    QRLabel4: TQRLabel;
    QRDBText5: TQRDBText;
    QRExpr1: TQRExpr;
    QRShape4: TQRShape;
    QRShape16: TQRShape;
    QRShape8: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape3: TQRShape;
    QRShape6: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape12: TQRShape;
    QRShape15: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    SummaryBand2: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText3: TQRDBText;
    CDSet_PrintAll: TADOQuery;
    CDSet_PrintAllDMD_CLS: TStringField;
    CDSet_PrintAllDEPT_CD: TStringField;
    CDSet_PrintAllYR: TStringField;
    CDSet_PrintAllSEQ: TIntegerField;
    CDSet_PrintAllDMD_NO: TStringField;
    CDSet_PrintAllLINE_NO: TIntegerField;
    CDSet_PrintAllDMD_QTY: TBCDField;
    CDSet_PrintAllRECE_DEPT_CD: TStringField;
    CDSet_PrintAllDMD_DTE: TStringField;
    CDSet_PrintAllTOUT_END_CD: TStringField;
    CDSet_PrintAllASSET_CLS: TStringField;
    CDSet_PrintAllMTR_CD: TStringField;
    CDSet_PrintAllMTR_SUBCD: TStringField;
    CDSet_PrintAllMTR_NM_KOR: TStringField;
    CDSet_PrintAllMTR_NM_ENG2: TStringField;
    CDSet_PrintAllSZ: TStringField;
    CDSet_PrintAllUNT: TStringField;
    CDSet_PrintAllLuReceNm: TStringField;
    CDSet_PrintAllLuDeptNm: TStringField;
    procedure PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure QRBand2AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRDBT2Print(sender: TObject; var Value: String);
  private
    { Private declarations }
    sTotPage : String;
    procedure EnableQuick(bTF : Boolean);
  public
    { Public declarations }
  end;

var
  GE4102R0: TGE4102R0;

implementation

uses
   DBT1, GE4102T0, GeFunc;

{$R *.DFM}

procedure TGE4102R0.FormCreate(Sender: TObject);
var
   i : Integer;
begin
//   newDataSet := TClientDataSet.Create(Self);

   QRGroup1.Height := 0;
   QRBand2.Height := 0;
   
{   sTotPage := IntToStr(QuickRep1.Printer.PageCount);
   if GE4102S0 <> nil then
   begin
     newDataSet := GE4102S0.CDSet_ReqSelect;
     QuickRep1.DataSet := newDataSet;
      for i := 0 to (GE4102S0.ComponentCount - 1) do
         if (GE4102S0.Components[i] is TQRDBText) then
            TQRDBText(GE4102S0.Components[i]).DataSet := newDataSet;

     QRGroup1.Expression := 'GE4102S0.CDSet_ReqSelect.SUB_DOC_NO';
   end
   else if GE4107S0 <> nil then
   begin
     newDataSet := GE4107S0.CDSet_ExtraOut;
      for i := 0 to (GE4107S0.ComponentCount - 1) do
         if (GE4107S0.Components[i] is TQRDBText) then
            TQRDBText(GE4107S0.Components[i]).DataSet := newDataSet;
     QuickRep1.DataSet := newDataSet;
     QRGroup1.Expression := 'GE4107S0.CDSet_ExtraOut.RECE_DEPT_CD';
   end;
  newDataSet := nil;
  newDataSet.Free;
}
end;

procedure TGE4102R0.EnableQuick(bTF : Boolean);
var
   i : Integer;
begin
{   for i := 0 to (ComponentCount - 1) do begin
      if (Components[i] is TQRLabel) then begin
         if (TQRLabel(Components[i]).Tag = 1) then TQRLabel(Components[i]).Enabled := bTF;
         if (TQRLabel(Components[i]).Tag = 2) then TQRLabel(Components[i]).Enabled := not(bTF);
      end else if (Components[i] is TQRDBText) then begin
         if (TQRDBText(Components[i]).Tag = 1) then TQRDBText(Components[i]).Enabled := bTF;
         if (TQRDBText(Components[i]).Tag = 2) then TQRDBText(Components[i]).Enabled := not(bTF);
      end else if (Components[i] is TQRShape) and (TQRShape(Components[i]).Tag = 1) then
         TQRShape(Components[i]).Enabled := bTF;
   end;
   }
end;

procedure TGE4102R0.PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
//   PageHeaderBand1.Height := 70;
//   EnableQuick(False);
end;

procedure TGE4102R0.QRBand2AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   PageHeaderBand1.Height := 150;
   EnableQuick(True);
   QRExpr1.Reset;
end;

procedure TGE4102R0.QRDBT2Print(sender: TObject; var Value: String);
begin
  if Value = '01' then
     Value := '';

end;

end.
