unit GB2810B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db;

type
  TGB2810R = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    QRBand2: TQRBand;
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
    QRShape16: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape33: TQRShape;
    QRShape34: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRShape35: TQRShape;
    QRShape36: TQRShape;
    QRShape37: TQRShape;
    QRLabel27: TQRLabel;
    qrlb_Object: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    qrlb_Nm2: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel64: TQRLabel;
    LBPYM1: TQRLabel;
    LBPYMT1: TQRLabel;
    LBPYMTX1: TQRLabel;
    LBPYDT1: TQRLabel;
    LBPYM2: TQRLabel;
    LBPYMT2: TQRLabel;
    LBPYMTX2: TQRLabel;
    LBPYDT2: TQRLabel;
    LBPYM3: TQRLabel;
    LBPYMT3: TQRLabel;
    LBPYMTX3: TQRLabel;
    LBPYDT3: TQRLabel;
    LBPYM4: TQRLabel;
    LBPYMT4: TQRLabel;
    LBPYMTX4: TQRLabel;
    LBPYDT4: TQRLabel;
    LBPYM5: TQRLabel;
    LBPYMT5: TQRLabel;
    LBPYMTX5: TQRLabel;
    LBPYDT5: TQRLabel;
    LBPYM6: TQRLabel;
    LBPYMT6: TQRLabel;
    LBPYMTX6: TQRLabel;
    LBPYDT6: TQRLabel;
    LBPYM7: TQRLabel;
    LBPYMT7: TQRLabel;
    LBPYMTX7: TQRLabel;
    LBPYDT7: TQRLabel;
    LBPYM13: TQRLabel;
    LBPYMT13: TQRLabel;
    LBPYMTX13: TQRLabel;
    LBPYDT13: TQRLabel;
    LBPYM14: TQRLabel;
    LBPYMT14: TQRLabel;
    LBPYMTX14: TQRLabel;
    LBPYDT14: TQRLabel;
    LBPYM15: TQRLabel;
    LBPYMT15: TQRLabel;
    LBPYMTX15: TQRLabel;
    LBPYDT15: TQRLabel;
    LBPYM16: TQRLabel;
    LBPYMT16: TQRLabel;
    LBPYMTX16: TQRLabel;
    LBPYDT16: TQRLabel;
    LBPYM17: TQRLabel;
    LBPYMT17: TQRLabel;
    LBPYMTX17: TQRLabel;
    LBPYDT17: TQRLabel;
    LBPYM18: TQRLabel;
    LBPYMT18: TQRLabel;
    LBPYMTX18: TQRLabel;
    LBPYDT18: TQRLabel;
    QRLabel116: TQRLabel;
    QRLabel117: TQRLabel;
    qrlb_Nm1: TQRLabel;
    qrlb_Ssn: TQRLabel;
    qrlb_Address: TQRLabel;
    QRLabel68: TQRLabel;
    QRLabel69: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    qrlb_Number: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel17: TQRLabel;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    LBPYM19: TQRLabel;
    LBPYMT19: TQRLabel;
    LBPYMTX19: TQRLabel;
    LBPYDT19: TQRLabel;
    QRShape38: TQRShape;
    QRShape39: TQRShape;
    LBPYM8: TQRLabel;
    LBPYMT8: TQRLabel;
    LBPYMTX8: TQRLabel;
    LBPYDT8: TQRLabel;
    LBPYM20: TQRLabel;
    LBPYMT20: TQRLabel;
    LBPYMTX20: TQRLabel;
    LBPYDT20: TQRLabel;
    QRShape40: TQRShape;
    LBPYM9: TQRLabel;
    LBPYMT9: TQRLabel;
    LBPYMTX9: TQRLabel;
    LBPYDT9: TQRLabel;
    LBPYM21: TQRLabel;
    LBPYMT21: TQRLabel;
    LBPYMTX21: TQRLabel;
    LBPYDT21: TQRLabel;
    QRShape41: TQRShape;
    LBPYM10: TQRLabel;
    LBPYMT10: TQRLabel;
    LBPYMTX10: TQRLabel;
    LBPYDT10: TQRLabel;
    LBPYM22: TQRLabel;
    LBPYMT22: TQRLabel;
    LBPYMTX22: TQRLabel;
    LBPYDT22: TQRLabel;
    QRShape42: TQRShape;
    LBPYM11: TQRLabel;
    LBPYMT11: TQRLabel;
    LBPYMTX11: TQRLabel;
    LBPYDT11: TQRLabel;
    LBPYM23: TQRLabel;
    LBPYMT23: TQRLabel;
    LBPYMTX23: TQRLabel;
    LBPYDT23: TQRLabel;
    QRShape43: TQRShape;
    LBPYM12: TQRLabel;
    LBPYMT12: TQRLabel;
    LBPYMTX12: TQRLabel;
    LBPYDT12: TQRLabel;
    LBPYM24: TQRLabel;
    LBPYMT24: TQRLabel;
    LBPYMTX24: TQRLabel;
    LBPYDT24: TQRLabel;
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    nYear, nMon : Integer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB2810R: TGB2810R;

implementation

uses GBDMT, GB2810T;

{$R *.DFM}

procedure TGB2810R.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  i : Integer;
  sNm : String;
  s_Recno : String;
  cTmp : TQRLabel;
begin
  with GB2810R do
  begin
    {detailband의 값을 0으로 초기화 해야 레코드건수에 따라
     summaryband의 위치가 바뀌지 않는다.}
    DetailBand1.Height := 0 ;

    {summaryband에 있는 qrlb의 Caption을 null값이 아닌 space로
     해야지 data가 없을때 화면에 안 나타난다.
     null로 해버리면 'qrlb_XX_X'식으로 나타나니까 주의!}
    for i:=0 to ComponentCount -1 do
    begin
      if Components[i] is TQRLabel Then
      begin
        s_Recno := IntToStr(QuickRep1.RecordNumber);
        if Length(s_Recno) = 1 then {한자리 수이면}
          s_Recno := '0'+s_Recno;

        if Copy(Components[i].Name,1,7) =
            'qrlb_' + s_Recno Then
        begin
          cTmp := (Components[i] as TQRLabel);
          sNm := Copy(cTmp.Name,9,1);
          case StrToInt(sNm) of
            1 : cTmp.Caption := GB2810S.CDSet1PY_DT.AsString;
            2 : cTmp.Caption := GB2810S.CDSet1PAY.DisplayText;
            3 : cTmp.Caption := GB2810S.CDSet1TAX.DisplayText;
            4 : cTmp.Caption := GB2810S.CDSet1NAP_DT.AsString;
          end;
        end;
      end;
    end;
  end;
end;

procedure TGB2810R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
