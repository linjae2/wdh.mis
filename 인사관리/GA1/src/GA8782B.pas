unit GA8782B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, ExtCtrls, Db, QuickRpt, ADODB;

type
  TGA8782R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel_SubJect: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel18: TQRLabel;
    QRLabel2: TQRLabel;
    QRLbl_from_date: TQRLabel;
    QRLbl_to_date: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabelDate: TQRLabel;
    ColumnHeaderBand1: TQRBand;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape17: TQRShape;
    QRLabel11: TQRLabel;
    QRLabel14: TQRLabel;
    QRShape19: TQRShape;
    QRShape16: TQRShape;
    QRShape21: TQRShape;
    QRLabel1: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape15: TQRShape;
    QRShape18: TQRShape;
    QRDBText9: TQRDBText;
    QRShape20: TQRShape;
    QRDBText10: TQRDBText;
    QRShape22: TQRShape;
    QRDBText11: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand2: TQRBand;
    QRDBText12: TQRDBText;
    CDSet1: TADOQuery;
    CDSet1NM: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1IN_DTE: TStringField;
    CDSet1BRTH: TStringField;
    CDSet1INTEL: TStringField;
    CDSet1Lu_JOB_CD: TStringField;
    CDSet1JOB_CD: TStringField;
    CDSet1BRTH_CLS: TStringField;
    CDSet1ID: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1Ca_BrthDate: TStringField;
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    gb_Index : Integer;
    gb_DeptCD : String;

    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8782R: TGA8782R;

implementation

uses GA1400T;

{$R *.DFM}

procedure TGA8782R.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 // PrintBand := False;
end;

procedure TGA8782R.CDSet1CalcFields(DataSet: TDataSet);
var
  sBirth : String;
begin
   if DataSet.FieldByName('BRTH_CLS').AsString = 'À½' then
   begin
      sBirth :=  GA1400S.sSYS_Y + copy(DataSet.FieldByName('BRTH').AsString,5,4);
      sBirth :=  Copy(GA1400S.Lunar2Solar(sBirth,0),5,4);
      Insert('-', sBirth, 3);
      DataSet.FieldByName('Ca_BrthDate').Value := sBirth ;
      DataSet.FieldByName('Ca_Brth_Cls').AsString := 'À½';
   end
   else
   begin
      sBirth :=  copy(DataSet.FieldByName('BRTH').AsString,5,4);
      Insert('-', sBirth, 3);
      DataSet.FieldByName('Ca_BrthDate').Value := sBirth ;
      DataSet.FieldByName('Ca_Brth_Cls').AsString := '';
   end;

end;

procedure TGA8782R.FormCreate(Sender: TObject);
begin
  gb_DeptCD := '';
  gb_Index := -1;
end;

procedure TGA8782R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8782R := nil;
   Action := caFree;
end;

end.
