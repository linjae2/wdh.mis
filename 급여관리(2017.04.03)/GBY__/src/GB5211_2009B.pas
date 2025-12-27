unit GB5211_2009B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls;

type
  TGB5211_2009R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    QRLabel1: TQRLabel;
    QRShape1: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRLabel5: TQRLabel;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRLabel42: TQRLabel;
    QRShape31: TQRShape;
    QRShape21: TQRShape;
    QRLabel23: TQRLabel;
    QRShape10: TQRShape;
    QRShape34: TQRShape;
    QRLabel11: TQRLabel;
    QRLabel61: TQRLabel;
    QRLabel38: TQRLabel;
    QRShape37: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabelnm: TQRLabel;
    QRLabeljuso: TQRLabel;
    QRLabelsayu: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabeisjumin: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabelbis: TQRLabel;
    QRLabel62: TQRLabel;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape11: TQRShape;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel29: TQRLabel;
    rpt_NM2: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRShape12: TQRShape;
    QRLabelcls: TQRLabel;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRLabejumin: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    rpt_NM: TQRLabel;
    QRLabel56: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
  private
    { Private declarations }
       uPage,
    uRow_Start,
    uRow: LongInt;
    up_Nm: string;
  public
    { Public declarations }
  procedure Set_Option(const p_Nm: string; FRow: LongInt);

  end;

var
  GB5211_2009R: TGB5211_2009R;

implementation

uses GB5450T;

{$R *.dfm}

procedure TGB5211_2009R.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
Action := caFree;
end;

procedure TGB5211_2009R.FormDestroy(Sender: TObject);
begin
 GB5211_2009R:= Nil;
end;


procedure TGB5211_2009R.Set_Option(const p_Nm: string; FRow: LongInt);
begin
  up_Nm := p_Nm;
  uRow_Start := FRow;
end;
procedure TGB5211_2009R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  uPage := 0;
  uRow := uRow_Start;
end;

procedure TGB5211_2009R.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
begin


  MoreData := (uRow < GB5450S.StringGrid22.RowCount) and
              (up_Nm = GB5450S.StringGrid22.Cells[2, uRow]);

  QRLabelnm.Caption     :=GB5450S.StringGrid22.Cells[1,uRow]; //  일시 성명
  QRLabeljuso.Caption   :=GB5450S.StringGrid22.Cells[4,uRow]; // 일시 주소
  QRLabelsayu.Caption   :=GB5450S.StringGrid22.Cells[5,uRow]; //  사유
  QRLabeisjumin.Caption :=GB5450S.StringGrid22.Cells[2,uRow]; //  일시주민
  QRLabelbis.Caption    :=GB5450S.StringGrid22.Cells[7,uRow];  //  사업자등록번호
  QRLabelcls.Caption    :=GB5450S.StringGrid22.Cells[3,uRow]; //  관계


  Inc(uRow);

end;

end.
