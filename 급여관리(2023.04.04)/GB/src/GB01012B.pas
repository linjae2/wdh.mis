unit GB01012B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, GIFImage;

type
  TGB01012R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    qrlblTitle: TQRLabel;
    QRLabel2: TQRLabel;
    qrlblDeptName: TQRLabel;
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
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRShape1: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRLabel24: TQRLabel;
    qrlblSqlB: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    qrlblSqlS: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    qrlblSalAmt: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRShape33: TQRShape;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    qrlblTotAMt: TQRLabel;
    qrlblInsurRate: TQRLabel;
    qrlblSelect1: TQRLabel;
    qrlblSelect2: TQRLabel;
    qrlblSelect3: TQRLabel;
    qrlblSelect4: TQRLabel;
    QRLabel63: TQRLabel;
    qrlblSelect5: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel68: TQRLabel;
    QRLabel69: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    QRImage1: TQRImage;
    QRShape34: TQRShape;
    QRLabel1: TQRLabel;
    qrlblSqlS1: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel3: TQRLabel;
    QRShape35: TQRShape;
    QRLabel28: TQRLabel;
    qrlblBnsAmt: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRShape36: TQRShape;
    QRShape17: TQRShape;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel64: TQRLabel;
    QRLabel65: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
     procedure DispSalInfo(Yr, Dept, Name: String;
                           SalB, SalS, SalS1, SalS2, Sel1, Sel2, Sel3, Sel4, Sel5: Integer;
                           InsurRate: Double); // 선택적복리후생비, 명절휴가비, 여름휴가비
  end;

var
  GB01012R: TGB01012R;

implementation

uses Math;

{$R *.dfm}

function GetData(Val: Integer): Integer;
begin
   Result := Val;
   if Val < 0 then
      Result := 0;
end;

function GetDataToStr(Val, oVal: Integer): String;
begin
   Result := '연간 약 ○○만원';

   if oVal < 0 then
      exit;

   Result := Format('연간 약 %d 만원', [Val]);
end;

procedure TGB01012R.DispSalInfo(Yr, Dept, Name: String;
                                SalB, SalS, SalS1, SalS2, Sel1, Sel2, Sel3, Sel4, Sel5: Integer;
                                InsurRate: Double); // 선택적복리후생비, 명절휴가비, 여름휴가비, 교육훈련비, 기타 복리후생비
var
  tmpAmt,
  AmtLen,
  sAmt,
  eAmt: Integer;
begin
   qrlblTitle.Caption    := Format('%s년도 개인별 연간 총소득 내역', [Yr]);
   qrlblDeptName.Caption := Format('%s / %s', [Dept, Name]);
   qrlblSqlB.Caption     := FormatFloat('#,##0', SalB);        // 기본연봉
   qrlblSqlS.Caption     := FormatFloat('#,##0', SalS);        // 장애인진료수당
   qrlblSqlS1.Caption    := FormatFloat('#,##0', SalS1);       // 직책수당
   qrlblSalAmt.Caption   := FormatFloat('#,##0', SalB + SalS + SalS1 + SalS2); // 기본연봉 + 장애인진료수당 + 직제수당 + 상여수당
   qrlblBnsAmt.Caption   := FormatFloat('#,##0', SalS2);       // 상여수당
//   qrlblSelect1.Caption  := Format('연간 약 %d 만원', [Trunc(Sel1/10000)]);   // 선택적복리후생비
//   qrlblSelect2.Caption  := Format('연간 약 %d 만원', [Trunc(Sel2*2/10000)]); // 명절효도비
//   qrlblSelect3.Caption  := Format('연간 약 %d 만원', [Trunc(Sel3/10000)]);   // 여름휴가비

//   if Sel4 <= -1 then
//      qrlblSelect4.Caption  := '연간 약 ○○만원'
//   else
//      qrlblSelect4.Caption  := Format('연간 약 %d 만원', [Trunc(Sel4/10000)]); // 교육훈련비

//   if Sel5 <= -1 then
//      qrlblSelect5.Caption  := '연간 약 ○○만원'               // 기타복리후생비
//   else
//      qrlblSelect5.Caption  := Format('연간 약 %d 만원', [Trunc(Sel5/10000)]); // 교육훈련비

   qrlblInsurRate.Caption := Format('연봉의 약 %f %%', [InsurRate]);

   //-----------------------------------------------------------------------------------
   //선택적 복리 후생비는 00으로 나가게 하기 위해서 remark...2010/04/21 by Randy
   //-----------------------------------------------------------------------------------   
   //qrlblSelect1.Caption   := GetDataToStr(Trunc(Sel1/10000),   Sel1);   // 선택적복리후생비
   qrlblSelect2.Caption   := GetDataToStr(Trunc(Sel2*2/10000), Sel2);   // 명절효도비
   qrlblSelect3.Caption   := GetDataToStr(Trunc(Sel3/10000),   Sel3);   // 여름휴가비
   qrlblSelect4.Caption   := GetDataToStr(Trunc(Sel4/10000),   Sel4);   // 교육훈련비
   qrlblSelect5.Caption   := GetDataToStr(Trunc(Sel5/10000),   Sel5);   // 기타복리후생비

   tmpAmt := Trunc((SalB+SalS) * InsurRate * 0.01) +
              GetData(Sel1) +
             (GetData(Sel2) * 2) +
              GetData(Sel3) +
              GetData(Sel4) +
              GetData(Sel5);

   AmtLen := Length(IntToStr(tmpAmt))-1;

   sAmt := Trunc(tmpAmt  * Power(10, -AmtLen))    * Trunc(Power(10, AmtLen));
   eAmt := (Trunc(tmpAmt * Power(10, -AmtLen))+1) * Trunc(Power(10, AmtLen));

//   qrlblTotAMt.Caption := '약 ' + FormatFloat('#,##0', Trunc(sAmt / 10000)) + '~'
//                                + FormatFloat('#,##0', Trunc(eAmt / 10000)) + '만원';

   qrlblTotAMt.Caption := '연간 약 ○○○만원'

end;

procedure TGB01012R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

end.
