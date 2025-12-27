unit GA9200B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, ExtCtrls;

type
  TGA9200R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand2: TQRBand;
    QRShape2: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRBand3: TQRBand;
    QRShape7: TQRShape;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRShape16: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape27: TQRShape;
    QRLabel26: TQRLabel;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRShape33: TQRShape;
    QRShape34: TQRShape;
    QRShape35: TQRShape;
    QRShape12: TQRShape;
    QRShape3: TQRShape;
    QRShape18: TQRShape;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRShape9: TQRShape;
    QRShape8: TQRShape;
    QRShape28: TQRShape;
    QRLabel25: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRShape15: TQRShape;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRShape17: TQRShape;
    QRShape21: TQRShape;
    QRBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRBand4: TQRBand;
    QRLabel24: TQRLabel;
    QRLbl_1: TQRLabel;
    QRLbl_2: TQRLabel;
    QRLbl_3: TQRLabel;
    QRLbl_4: TQRLabel;
    QRLbl_5: TQRLabel;
    QRLbl_6: TQRLabel;
    QRLbl_7: TQRLabel;
    QRLbl_8: TQRLabel;
    QRLbl_9: TQRLabel;
    QRLbl_10: TQRLabel;
    QRLbl_11: TQRLabel;
    QRLbl_12: TQRLabel;
    QRLbl_13: TQRLabel;
    QRLbl_14: TQRLabel;
    QRLbl_Cnt1: TQRLabel;
    QRLbl_Cnt2: TQRLabel;
    QRLbl_Cnt3: TQRLabel;
    QRLbl_Cnt4: TQRLabel;
    QRLbl_Cnt5: TQRLabel;
    QRLbl_Cnt6: TQRLabel;
    QRLbl_Cnt7: TQRLabel;
    QRLbl_Cnt8: TQRLabel;
    QRLbl_Cnt9: TQRLabel;
    QRLbl_Cnt10: TQRLabel;
    QRLbl_Cnt11: TQRLabel;
    QRLbl_Cnt12: TQRLabel;
    QRLbl_Cnt13: TQRLabel;
    QRLbl_Cnt14: TQRLabel;
    QRLabel37: TQRLabel;
    QRLbl_15: TQRLabel;
    QRLbl_16: TQRLabel;
    QRLbl_17: TQRLabel;
    QRLbl_18: TQRLabel;
    QRLbl_19: TQRLabel;
    QRLbl_20: TQRLabel;
    QRLbl_21: TQRLabel;
    QRLbl_Cnt15: TQRLabel;
    QRLbl_Cnt16: TQRLabel;
    QRLbl_Cnt17: TQRLabel;
    QRLbl_Cnt18: TQRLabel;
    QRLbl_Cnt19: TQRLabel;
    QRLbl_Cnt20: TQRLabel;
    QRLbl_Cnt21: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel45: TQRLabel;
    QRLbl_SUK: TQRLabel;
    QRLbl_IL: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabelDate: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    gb_nCnt : Integer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9200R: TGA9200R;

implementation

uses
    GA9200T
    ;
    
{$R *.DFM}

procedure TGA9200R.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  With GA9200S.sg_List do
  begin
    if GA9200S.gb_nCount > gb_nCnt then
    begin
      QRLabel12.Caption := Trim(Cells[0,gb_nCnt]);// 일
      QRLabel13.Caption := Trim(Cells[1,gb_nCnt]);// 요일

      // 병실
      QRLabel14.Caption := Trim(Cells[2,gb_nCnt]);
      QRLabel16.Caption := Trim(Cells[3,gb_nCnt]);

      QRLabel15.Caption := Trim(Cells[4,gb_nCnt]);
      QRLabel17.Caption := Trim(Cells[5,gb_nCnt]);

      QRLabel20.Caption := Trim(Cells[6,gb_nCnt]);
      QRLabel22.Caption := Trim(Cells[7,gb_nCnt]);

      QRLabel21.Caption := Trim(Cells[8,gb_nCnt]);
      QRLabel23.Caption := Trim(Cells[9,gb_nCnt]);

      // 응급실
      QRLabel41.Caption := Trim(Cells[10,gb_nCnt]);
      QRLabel42.Caption := Trim(Cells[11,gb_nCnt]);

      // 비고
      QRLabel35.Caption := Cells[12,gb_nCnt];

      QRLabel18.Caption := Trim(Cells[0,GA9200S.gb_nCount+gb_nCnt]);// 일
      QRLabel19.Caption := Trim(Cells[1,GA9200S.gb_nCount+gb_nCnt]);// 요일

      // 병실
      QRLabel27.Caption := Trim(Cells[2,GA9200S.gb_nCount+gb_nCnt]);
      QRLabel29.Caption := Trim(Cells[3,GA9200S.gb_nCount+gb_nCnt]);

      QRLabel28.Caption := Trim(Cells[4,GA9200S.gb_nCount+gb_nCnt]);
      QRLabel30.Caption := Trim(Cells[5,GA9200S.gb_nCount+gb_nCnt]);

      QRLabel31.Caption := Trim(Cells[6,GA9200S.gb_nCount+gb_nCnt]);
      QRLabel32.Caption := Trim(Cells[7,GA9200S.gb_nCount+gb_nCnt]);

      QRLabel34.Caption := Trim(Cells[8,GA9200S.gb_nCount+gb_nCnt]);
      QRLabel33.Caption := Trim(Cells[9,GA9200S.gb_nCount+gb_nCnt]);

      // 응급실
      QRLabel43.Caption := Trim(Cells[10,GA9200S.gb_nCount+gb_nCnt]);
      QRLabel44.Caption := Trim(Cells[11,GA9200S.gb_nCount+gb_nCnt]);

      // 비고
      QRLabel36.Caption := Cells[12,GA9200S.gb_nCount+gb_nCnt];

      Inc(gb_nCnt);
      MoreData := True;
    end
    else
    begin
      MoreData := False;
    end;
  end;  
end;

procedure TGA9200R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRLabel2.Caption := '( '+GA9200S.cb_deptcd.Text+' )';
  QRLabel3.Caption := GA9200S.se_Year.Text + '년 ' + GA9200S.se_Month.Text + '월';
  gb_nCnt := 0;
end;

end.
