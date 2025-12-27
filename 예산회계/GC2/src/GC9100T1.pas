unit GC9100T1;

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
   QuickRpt,
   Qrctrls,
   ExtCtrls,
   Db,
   ADODB;

type
   TGC9100S1 = class(TForm)
      QuickRep1: TQuickRep;
      PageFooterBand1: TQRBand;
      DetailBand1: TQRBand;
      PageHeaderBand1: TQRBand;
      QRLabel2: TQRLabel;
      QRShape1: TQRShape;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRSysData2: TQRSysData;
      QRLabel13: TQRLabel;
      FROM_DTE: TQRLabel;
      QRDBText5: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText11: TQRDBText;
      QRBand1: TQRBand;
      QRLabel11: TQRLabel;
      QRExpr1: TQRExpr;
      TO_DTE: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel14: TQRLabel;
      QRL5: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRGroup1: TQRGroup;
      QRBand2: TQRBand;
      QRExpr2: TQRExpr;
      QRLabel6: TQRLabel;
      QRLabel17: TQRLabel;
      QRDBText6: TQRDBText;
      QRLabel18: TQRLabel;
      QRD9: TQRDBText;
      QRL19: TQRLabel;
      QRLabel1: TQRLabel;
      CDSet1: TADOQuery;
      CDSet1DEPT_CD: TStringField;
      CDSet1DEPT_NM: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1D_MONY: TBCDField;
      CDSet1COST_UNT: TStringField;
      CDSet1COST_NM: TStringField;
      CDSet1TITLE: TStringField;
      CDSet1VENDOR: TStringField;
      CDSet1LuHOSPI: TStringField;
      CDSet1LuDEPT_NM: TStringField;
      CDSet1LuVENDOR_NM: TStringField;
      CDSet1CaVENDOR_NM: TStringField;
      CDSet1BIL_CD: TStringField;
      procedure CDSet1CalcFields(DataSet: TDataSet);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC9100S1: TGC9100S1;

implementation

uses GC9100T,
   GC9200T;

{$R *.DFM}

procedure TGC9100S1.CDSet1CalcFields(DataSet: TDataSet);
begin
   // 상대처표시 1: 거래처, 2: 부서, 3:기타, 4: 개인
   if DataSet.FieldByName('BIL_CD').AsString = '1' then
      DataSet.FieldByName('CaVENDOR_NM').AsString := DataSet.FieldByName('LuVENDOR_NM').AsString
   else
      if DataSet.FieldByName('BIL_CD').AsString = '2' then
      DataSet.FieldByName('CaVENDOR_NM').AsString := DataSet.FieldByName('LuDEPT_NM').AsString
   else
      DataSet.FieldByName('CaVENDOR_NM').AsString := DataSet.FieldByName('VENDOR').AsString;
end;

end.

