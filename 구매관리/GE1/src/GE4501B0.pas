//--------------------------------------------------------------------------------//
//  Form Id     : GE4501R0
//  Description : 재고 결산관리 계정별 물품입출고현황출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 7, 2
//  AUTHOR      : 박 선 미
//--------------------------------------------------------------------------------//
unit GE4501B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE4501R0 = class(TForm)
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel6: TQRLabel;
    QRDBText8: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText9: TQRDBText;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel16: TQRLabel;
    QRLabel19: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr7: TQRExpr;
    QRLabel18: TQRLabel;
    PageFooterBand1: TQRBand;
    QRLabel5: TQRLabel;
    QRGroup1: TQRGroup;
    groupfooter: TQRBand;
    CDSet_InOut: TADOQuery;
    CDSet_InOutACCT_CD: TStringField;
    CDSet_InOutACCT_NM: TStringField;
    CDSet_InOutbasic_mony: TBCDField;
    CDSet_InOutPUTIN_SUM_MONY: TBCDField;
    CDSet_InOutBACK_POUT_SUM_MONY: TBCDField;
    CDSet_InOutEnd_mony: TBCDField;
    DS_InOut: TDataSource;
    QRBand2: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText10: TQRDBText;
    QRSysData1: TQRSysData;
    QRExpr8: TQRExpr;
    QRLabel10: TQRLabel;
    QRShape3: TQRShape;
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRLabel19Print(sender: TObject; var Value: String);
    procedure FormCreate(Sender: TObject);
    procedure PageFooterBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel21Print(sender: TObject; var Value: String);
    procedure CDSet_InOutCalcFields(DataSet: TDataSet);
    procedure QRLabel11Print(sender: TObject; var Value: String);
    procedure QRLabel12Print(sender: TObject; var Value: String);
    procedure QRLabel13Print(sender: TObject; var Value: String);

  private
    { Private declarations }
     bView : Boolean;
     nRecNum : Integer;
  public
    { Public declarations }
  end;

var

  GE4501R0: TGE4501R0;
  sAcct_cd : String;
implementation

uses GE4501T0, DBT1, DBT9, DBT0;

{$R *.DFM}

procedure TGE4501R0.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  inc(nRecNum);
end;

procedure TGE4501R0.QRLabel19Print(sender: Tobject; var Value: String);
begin
   if QRSysData1.Caption <> '0' then
    Value := IntToStr(nRecNum)
   else Value := IntToStr(0);
end;


procedure TGE4501R0.FormCreate(Sender: TObject);
begin
   nRecNum := 0;
end;


procedure TGE4501R0.PageFooterBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   nRecNum := 0;
end;


procedure TGE4501R0.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   bView := (QuickRep1.RecordNumber = QuickRep1.RecordCount);
    if (CDSet_InOut.FieldByName('BACK_POUT_SUM_MONY').AsInteger = 0) then
    begin
        QRShape3.Top := 26;
        QRBand2.Height := 30;
    end else
    begin
        QRShape3.Top := 44;
        QRBand2.Height := 48;
    end
end;



procedure TGE4501R0.QRLabel21Print(sender: TObject; var Value: String);
begin
   Value := IntToStr(QuickRep1.RecordCount);
end;


procedure TGE4501R0.CDSet_InOutCalcFields(DataSet: TDataSet);
var CaSum : Real;
begin
  With DataSet do
  begin
  end;
end;



procedure TGE4501R0.QRLabel11Print(sender: TObject; var Value: String);
begin
  Value := Copy(DateToStr(GE4501S0.dtp_Dte.Date),1,7);//sped_Yr.Text+ '-'+ FormatFloat('00',GE4501S0.sped_Mon.Value);
//  Value := GE4501S0.sped_Yr.Text+ '-'+ FormatFloat('00',GE4501S0.sped_Mon.Value);
end;


procedure TGE4501R0.QRLabel12Print(sender: TObject; var Value: String);
begin
    Value := GE4501S0.combx_MgtDept.text;
end;



procedure TGE4501R0.QRLabel13Print(sender: TObject; var Value: String);
begin
    Value := GE4501S0.stx_MgtDeptNm.Caption;
end;

end.
