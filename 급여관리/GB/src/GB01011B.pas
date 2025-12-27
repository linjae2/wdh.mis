unit GB01011B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls;

type
  TGB01011R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRShape1: TQRShape;
    QRShape4: TQRShape;
    QRLabel1: TQRLabel;
    qrlblName: TQRLabel;
    qrlblSSN: TQRLabel;
    qrlblWorkDay: TQRLabel;
    qrlblDept: TQRLabel;
    qrlblSalAmt: TQRLabel;
    QRLabel26: TQRLabel;
    qrlblSalAmtY4: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    qrlblSalAmtM4: TQRLabel;
    QRLabel41: TQRLabel;
    QRRichText1: TQRRichText;
    qrlblPreName: TQRLabel;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape6: TQRShape;
    QRShape5: TQRShape;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    qrlblSalAmtY: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel15: TQRLabel;
    qrlblSalAmtM: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    qrlblSalAmtM1: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel39: TQRLabel;
    qrlblSalAmtY1: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel14: TQRLabel;
    qrlblSalAmtY2: TQRLabel;
    qrlblSalAmtY3: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel29: TQRLabel;
    qrlblSalAmtM3: TQRLabel;
    qrlblSalAmtM2: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel34: TQRLabel;
    qrlblWorking: TQRLabel;
    qrlblDate: TQRLabel;
    qrlblPreNm1: TQRLabel;
    QRLabel62: TQRLabel;
    qrlblName1: TQRLabel;
    QRLabel60: TQRLabel;
    qrlblBizNm: TQRLabel;
    QRLabel65: TQRLabel;
    QRImage2: TQRImage;
    QRRichText2: TQRRichText;
    QRChildBand1: TQRChildBand;
    QRChildBand2: TQRChildBand;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
    function CNumToStr(aNum: Integer): String;
    function CNumToAStr(aNum: Char): String;

  public
    { Public declarations }
    procedure DispEmpInfo(BizNm, PreNm, EmpNM, EmpSSN, Dept, JobType, InDate, NYr: String);
    procedure DispSalInfo(Yr: String; TSal, TSal01, BSal, SSal, SSal1, SSal2, TMSal, BMSal, SMSal, SMSal1, SMSal2: Integer);
  end;

var
  GB01011R: TGB01011R;

implementation

uses mUtils, GB0101T;

{$R *.dfm}


procedure TGB01011R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGB01011R.DispEmpInfo(BizNm, PreNm, EmpNM, EmpSSN, Dept, JobType, InDate, NYr: String);
begin
   //qrlblPreName.Caption := BizNm + '     ' + PreNm;
   qrlblPreName.Caption := PreNm;
   qrlblName.Caption    := EmpNm;
   qrlblSSN.Caption     := EmpSSN;


   if Copy(Trim(InDate),1,4) = NYr then
   begin
      qrlblWorkDay.Caption := InsertComma1(Trim(InDate)) + '. - ' + InsertComma1(Trim(NYr) + '1231') + '.';
      qrlblWorking.Caption := InsertComma1(Trim(InDate)) + '. - ';
   end else
   begin
      qrlblWorkDay.Caption := InsertComma1(Trim(NYr) + '0101') + '. - ' + InsertComma1(Trim(NYr) + '1231') + '.';
      qrlblWorking.Caption := InsertComma1(Trim(NYr) + '0101') + '. - ';
   end;

   //QRLabel42.Caption := '[별첨] ' + NYr + '년도 개인별 연간 총소득내역';
   //
   //
   //
   if GB0101S.CheckBoxFIX.Checked then begin
      qrlblWorkDay.Caption := FormatDateTime('yyyy.mm.dd', GB0101S.DateTimePicker1.Date) + ' - ' +
                              FormatDateTime('yyyy.mm.dd', GB0101S.DateTimePicker2.Date);
      qrlblWorking.Caption := FormatDateTime('yyyy.mm.dd', GB0101S.DateTimePicker1.Date) + ' - ';
   end;

   qrlblWorkDay.Caption := qrlblWorkDay.Caption + ' 까지로 한다.';
   qrlblWorking.Caption := qrlblWorking.Caption + ' 정년 까지로 한다.';

   qrlblDept.Caption    := Dept + ' / ' + JobType;

   //qrlblBizNm.Caption   := BizNm;
   qrlblPreNm1.Caption  := PreNm;
   qrlblName1.Caption   := EmpNm;

end;

procedure TGB01011R.DispSalInfo(Yr: String; TSal, TSal01, BSal, SSal, SSal1, SSal2, TMSal, BMSal, SMSal, SMSal1, SMSal2: Integer);
begin

  QRLabel10.Caption      := Yr + '년 연봉';
 // QRLabel64.Caption      := IntToStr(StrToIntDef(Trim(Yr), 0) - 1) + '년  연  봉';;

   qrlblSalAmt.Caption   := FormatFloat('#,##0', TSal) + '(' + CNumToStr(TSal)  + '원 정)';
   qrlblSalAmtY.Caption  := FormatFloat('#,##0', TSal);
   qrlblSalAmtY1.Caption := FormatFloat('#,##0', BSal);
   qrlblSalAmtY2.Caption := FormatFloat('#,##0', SSal);
   qrlblSalAmtY3.Caption := FormatFloat('#,##0', SSal1);
   qrlblSalAmtY4.Caption := FormatFloat('#,##0', SSal2);
   qrlblSalAmtM.Caption  := FormatFloat('#,##0', TMSal);
   qrlblSalAmtM1.Caption := FormatFloat('#,##0', BMSal);
   qrlblSalAmtM2.Caption := FormatFloat('#,##0', SMSal);
   qrlblSalAmtM3.Caption := FormatFloat('#,##0', SMSal1);
   qrlblSalAmtM4.Caption := FormatFloat('#,##0', SMSal2);

   if (TSal01 = 0) then begin
   //  QRLabel53.Caption     := '-';
   //  QRLabel61.caption     := '-';
   end else
   begin
 //    QRLabel53.Caption     := FormatFloat('#,##0', TSal01);
//     QRLabel61.caption     := FormatFloat('##0.0', (TSal - TSal01) / TSal01 * 100);
   end;
end;


function TGB01011R.CNumToAStr(aNum: Char): String;
begin
   Result := '';

   case aNum of
//     '0': Result := '영';
     '1': Result := '일';
     '2': Result := '이';
     '3': Result := '삼';
     '4': Result := '사';
     '5': Result := '오';
     '6': Result := '육';
     '7': Result := '칠';
     '8': Result := '팔';
     '9': Result := '구';
   end;
end;

function TGB01011R.CNumToStr(aNum: Integer): String;
const                        // 0    1    2     3    4    5    6   7     8    9   10   11
  M: array[0..11] of String = ('천','백','십','억','천','백','십','만','천','백','십','');
  MLEN = 12;
var
  S: array[0..11] of Char;

  i: Integer;
begin
   Result := '';
   StrECopy(S, PChar(Format('%11s', [Trim(IntToStr(aNum))])));

   for i:=0 to Length(S)-1 do
   begin
      if (Trim(S[i]) <> '') and (Trim(S[i]) <> '0') then
      begin
         Result := Result + CNumToAStr(S[i]) + M[i+1];
      end;

      if (Length(Trim(IntToStr(aNum))) > 9) and
         (i = 2)                            and
         (Trim(S[i]) = '0') then
         Result := Result + M[3];

      if (Length(Trim(IntToStr(aNum))) > 5) and
         (i = 6)                            and
         (Trim(S[i]) = '0')                 then
      begin
         if (Length(Trim(IntToStr(aNum))) >= 9) and
            (StrToIntDef(Trim(Copy(S,4,MLEN)),0) = 0) then
           Continue
         else
            Result := Result + M[7];
      end;
   end;



end;

procedure TGB01011R.FormCreate(Sender: TObject);
begin
  //QRRichText1.Lines.LoadFromFile('..\media\연봉계약.rtf');
end;

procedure TGB01011R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRImage2.Enabled :=true;

  QRBand1.Height := 1200;
  QRRichText1.Height := 1000;
    QRRichText2.Height := 700; //2025.03.31 크기조절
  QRChildBand1.Height := 800; // 직인 라인 2025.03.31 크기조절
 // QRChildBand1.Height := 700;
end;

end.
