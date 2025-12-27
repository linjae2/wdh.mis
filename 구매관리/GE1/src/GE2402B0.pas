//--------------------------------------------------------------------------------//
//  Form Id     : GE2401R0
//  Description : 단가계약 구매 요구관리 구매요구서 출력(약제부이외 부서  papersize = A4)
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 24
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE2402B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  quickrpt, ExtCtrls;

type
  TGE2402R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    DetailBand1: TQRBand;
    TitleBand1: TQRBand;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel22: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel23: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    SummaryBand1: TQRBand;
    QRDBText9: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRLabel7: TQRLabel;
    QRExpr4: TQRExpr;
    QRGroup2: TQRGroup;
    QRBand2: TQRBand;
    QRLabel11: TQRLabel;
    QRGroup3: TQRGroup;
    QRBand3: TQRBand;
    QRLabel12: TQRLabel;
    QRDBText10: TQRDBText;
    QRLabel31: TQRLabel;
    QRDBText11: TQRDBText;
    QRExpr5: TQRExpr;
    QRLabel30: TQRLabel;
    QRExpr1: TQRExpr;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRBand4: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel29: TQRLabel;
    QRSysData3: TQRSysData;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRLabel15: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRShape4: TQRShape;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRLabel32: TQRLabel;
    QRLabel36: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel4: TQRLabel;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData4: TQRSysData;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRGroup1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRBand4AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
    bView : Boolean;
  public
    { Public declarations }
  end;

var
  GE2402R0: TGE2402R0;

implementation

uses
    DBT1;

{$R *.DFM}

procedure TGE2402R0.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   with DM1 do begin
      QRLabel6.Caption  := '요구번호: ' + CDSet_2402.FieldByName('A_BUY_CLS').AsString + '-'
                                        + CDSet_2402.FieldByName('A_DEPT_CD').AsString + '-'
                                        + CDSet_2402.FieldByName('A_YR').AsString + '-'
                                        + CDSet_2402.FieldByName('A_SEQ').AsString;
      QRLabel45.Caption  := '요구번호: ' + CDSet_2402.FieldByName('A_BUY_CLS').AsString + '-'
                                        + CDSet_2402.FieldByName('A_DEPT_CD').AsString + '-'
                                        + CDSet_2402.FieldByName('A_YR').AsString + '-'
                                        + CDSet_2402.FieldByName('A_SEQ').AsString;
      QRLabel24.Caption  := '계정과목: ' + CDSet_2402.FieldByName('C_ACCT_CD').AsString;
      QRLabel46.Caption  := '계정과목: ' + CDSet_2402.FieldByName('C_ACCT_CD').AsString;
      QRLabel8.Caption  := '구매이유: ' + CDSet_2402.FieldByName('A_BUY_REQ_RSN').AsString;
      QRLabel10.Caption := '발    신: ' + CDSet_2402.FieldByName('D_DEPT_NM').AsString;
      QRLabel9.Caption  := '요구일자: ' + CDSet_2402.FieldByName('A_DTE').AsString;
      QRLabel25.Caption := '보험구분: ' + CDSet_2402.FieldByName('CaInsClsNm').AsString;
      QRLabel47.Caption := '보험구분: ' + CDSet_2402.FieldByName('CaInsClsNm').AsString;
      QRLabel29.Caption := '취득구분: ' + CDSet_2402.FieldByName('CaInpListCdNm').AsString;
      QRLabel48.Caption := '취득구분: ' + CDSet_2402.FieldByName('CaInpListCdNm').AsString;
   end; { with end }
end;

procedure TGE2402R0.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   with DM1 do
   begin
     QRLabel23.Enabled := False;
     QRLabel26.Enabled := False;
     QRLabel27.Enabled := False;
     QRLabel28.Enabled := False;
     case CDSet_2402_1.RecordCount of
      1 : begin
            QRLabel23.Enabled := True;
            QRLabel23.Caption := CDSet_2402_1.FieldByName('B_MAKER_NM').AsString;
          end;
      2 : begin
            QRLabel23.Enabled := True;
            QRLabel23.Caption := CDSet_2402_1.FieldByName('B_MAKER_NM').AsString;
            CDSet_2402_1.Next;
            QRLabel26.Enabled := True;
            QRLabel26.Caption := CDSet_2402_1.FieldByName('B_MAKER_NM').AsString;
          end;
      3 : begin
            QRLabel23.Enabled := True;
            QRLabel23.Caption := CDSet_2402_1.FieldByName('B_MAKER_NM').AsString;
            CDSet_2402_1.Next;
            QRLabel26.Enabled := True;
            QRLabel26.Caption := CDSet_2402_1.FieldByName('B_MAKER_NM').AsString;
            CDSet_2402_1.Next;
            QRLabel27.Enabled := True;
            QRLabel27.Caption := CDSet_2402_1.FieldByName('B_MAKER_NM').AsString;
          end;
      4 : begin
            QRLabel23.Enabled := True;
            QRLabel23.Caption := CDSet_2402_1.FieldByName('B_MAKER_NM').AsString;
            CDSet_2402_1.Next;
            QRLabel26.Enabled := True;
            QRLabel26.Caption := CDSet_2402_1.FieldByName('B_MAKER_NM').AsString;
            CDSet_2402_1.Next;
            QRLabel27.Enabled := True;
            QRLabel27.Caption := CDSet_2402_1.FieldByName('B_MAKER_NM').AsString;
            CDSet_2402_1.Next;
            QRLabel28.Enabled := True;
            QRLabel28.Caption := CDSet_2402_1.FieldByName('B_MAKER_NM').AsString;
          end;
     end;
   end;
end;

procedure TGE2402R0.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   bView := (QuickRep1.RecordNumber <> QuickRep1.RecordCount);
end;

procedure TGE2402R0.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
//   QRLabel15.Enabled := bView;
   QRExpr2.Enabled   := bView;
//   QRExpr9.Enabled   := bView;
end;

procedure TGE2402R0.QRGroup1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  QRExpr2.Reset;
end;

procedure TGE2402R0.QRBand4AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
    PageHeaderBand1.Enabled := True;            // (을) 다음장부터 찍힘...
end;

procedure TGE2402R0.FormCreate(Sender: TObject);
begin
   QuickRep1.Prepare;
   PageHeaderBand1.Enabled := False;
end;

procedure TGE2402R0.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
   PageHeaderBand1.Enabled := False;
end;

end.
