//--------------------------------------------------------------------------------//
//  Form Id     : GE2404R0
//  Description : 구매요구관리 자본적 지출 승인서 출력
//  Remark      : 고정자산만 해당.(고정자산의 구매요구서출력)
//  DATE        : 1999, 4, 7
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE2404B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
  Qrctrls,  quickrpt, ExtCtrls,  ADODB;

type
  TGE2404R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    DetailBand1: TQRBand;
    TitleBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRShape21: TQRShape;
    QRLabel29: TQRLabel;
    QRLabel31: TQRLabel;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel36: TQRLabel;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape33: TQRShape;
    QRShape34: TQRShape;
    QRShape35: TQRShape;
    QRShape36: TQRShape;
    QRShape37: TQRShape;
    QRShape38: TQRShape;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape41: TQRShape;
    QRShape146: TQRShape;
    QRShape147: TQRShape;
    QRShape148: TQRShape;
    QRShape149: TQRShape;
    QRShape150: TQRShape;
    QRShape151: TQRShape;
    QRShape152: TQRShape;
    QRShape153: TQRShape;
    QRShape154: TQRShape;
    QRShape155: TQRShape;
    QRShape156: TQRShape;
    QRShape157: TQRShape;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRShape158: TQRShape;
    QRShape159: TQRShape;
    QRLabel51: TQRLabel;
    QRShape160: TQRShape;
    QRShape161: TQRShape;
    QRShape162: TQRShape;
    QRShape163: TQRShape;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    DS_MgtDept: TDataSource;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText11: TQRDBText;
    QRLabel59: TQRLabel;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel30: TQRLabel;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRShape42: TQRShape;
    QRLabel60: TQRLabel;
    QRShape45: TQRShape;
    QRDBText10: TQRDBText;
    QRBand1: TQRBand;
    QRLabel20: TQRLabel;
    CDSet_MgtDept: TADOQuery;
    CDSet_MgtDeptLuDeptNm: TStringField;
    CDSet_MgtDeptMTR_NM: TStringField;
    CDSet_MgtDeptMTR_SZ: TStringField;
    CDSet_MgtDeptUNT: TStringField;
    CDSet_MgtDeptACCT_CD: TStringField;
    CDSet_MgtDeptREQ_QTY: TFloatField;
    CDSet_MgtDeptMONY1: TFloatField;
    CDSet_MgtDeptRECE_DEPT_CD: TStringField;
    CDSet_MgtDeptDTE: TStringField;
    CDSet_MgtDeptBUY_REQ_RSN: TStringField;
    CDSet_MgtDeptMTR_CNT: TIntegerField;
    CDSet_MgtDeptMAYB_PRC: TFloatField;
    CDSet_MgtDeptMONY: TFloatField;
    CDSet_MgtDeptAUTH_QTY: TFloatField;
    CDSet_MgtDeptTOT_MONY: TFloatField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QRLabel59Print(sender: TObject; var Value: String);
    procedure PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE2404R0: TGE2404R0;

implementation

uses DBT1, DBT0;

{$R *.DFM}

procedure TGE2404R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGE2404R0.QRLabel59Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(Date);
end;

procedure TGE2404R0.PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
//    PageHeaderBand1.Enabled := False;   // (갑)
    QRBand1.Enabled := True;            // (을) 다음장부터 찍힘...
end;

end.
    