unit GB5150B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls;

type
  TGB5150R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRShape3: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape2: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    qrlblBizNM1: TQRLabel;
    qrlblAddr1: TQRLabel;
    qrlblPresNM1: TQRLabel;
    qrlblPresSSN1: TQRLabel;
    qrlblBizNo1: TQRLabel;
    qrlblTel1: TQRLabel;
    qrlblPayNM1: TQRLabel;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    qrlblStrAmt1: TQRLabel;
    QRLabel25: TQRLabel;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    qrlblINCM_NMA50_1: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    qrlblINCM_NMA60_1: TQRLabel;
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
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRShape27: TQRShape;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRShape28: TQRShape;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape33: TQRShape;
    QRLabel63: TQRLabel;
    QRLabel64: TQRLabel;
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel72: TQRLabel;
    QRLabel73: TQRLabel;
    QRLabel74: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel77: TQRLabel;
    QRLabel78: TQRLabel;
    QRLabel79: TQRLabel;
    QRLabel80: TQRLabel;
    QRLabel81: TQRLabel;
    QRLabel82: TQRLabel;
    QRLabel83: TQRLabel;
    QRLabel84: TQRLabel;
    QRLabel85: TQRLabel;
    QRLabel86: TQRLabel;
    QRShape34: TQRShape;
    QRLabel87: TQRLabel;
    qrlblDate1: TQRLabel;
    QRLabel89: TQRLabel;
    QRLabel90: TQRLabel;
    QRLabel91: TQRLabel;
    QRLabel92: TQRLabel;
    QRLabel93: TQRLabel;
    QRLabel94: TQRLabel;
    qrlblDate2: TQRLabel;
    QRLabel96: TQRLabel;
    QRShape35: TQRShape;
    QRLabel97: TQRLabel;
    QRShape36: TQRShape;
    QRShape37: TQRShape;
    QRShape38: TQRShape;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape41: TQRShape;
    QRShape42: TQRShape;
    QRShape43: TQRShape;
    QRShape44: TQRShape;
    QRShape45: TQRShape;
    QRShape46: TQRShape;
    QRShape47: TQRShape;
    QRShape48: TQRShape;
    QRShape49: TQRShape;
    QRShape50: TQRShape;
    QRShape51: TQRShape;
    QRShape52: TQRShape;
    QRShape53: TQRShape;
    QRLabel98: TQRLabel;
    QRLabel99: TQRLabel;
    QRLabel100: TQRLabel;
    QRLabel101: TQRLabel;
    QRLabel102: TQRLabel;
    QRLabel103: TQRLabel;
    QRLabel104: TQRLabel;
    QRLabel105: TQRLabel;
    QRLabel106: TQRLabel;
    qrlblBizNM2: TQRLabel;
    qrlblAddr2: TQRLabel;
    qrlblPresNM2: TQRLabel;
    qrlblPresSSN2: TQRLabel;
    qrlblBizNo2: TQRLabel;
    qrlblTel2: TQRLabel;
    qrlblPayNM2: TQRLabel;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRShape56: TQRShape;
    QRLabel114: TQRLabel;
    QRLabel115: TQRLabel;
    QRLabel116: TQRLabel;
    QRLabel117: TQRLabel;
    QRLabel118: TQRLabel;
    QRLabel119: TQRLabel;
    qrlblStrAmt2: TQRLabel;
    QRLabel121: TQRLabel;
    QRShape57: TQRShape;
    QRShape58: TQRShape;
    QRShape59: TQRShape;
    QRLabel122: TQRLabel;
    QRLabel123: TQRLabel;
    QRLabel124: TQRLabel;
    QRLabel125: TQRLabel;
    QRLabel126: TQRLabel;
    qrlblINCM_NMA50_2: TQRLabel;
    QRLabel128: TQRLabel;
    QRLabel129: TQRLabel;
    QRLabel130: TQRLabel;
    qrlblINCM_NMA60_2: TQRLabel;
    QRLabel132: TQRLabel;
    QRLabel133: TQRLabel;
    QRLabel134: TQRLabel;
    QRLabel135: TQRLabel;
    QRLabel136: TQRLabel;
    QRLabel137: TQRLabel;
    QRLabel138: TQRLabel;
    QRLabel139: TQRLabel;
    QRLabel140: TQRLabel;
    QRLabel141: TQRLabel;
    QRLabel142: TQRLabel;
    QRLabel143: TQRLabel;
    QRLabel144: TQRLabel;
    QRLabel145: TQRLabel;
    QRLabel146: TQRLabel;
    QRLabel147: TQRLabel;
    QRLabel148: TQRLabel;
    QRLabel149: TQRLabel;
    QRShape60: TQRShape;
    QRLabel150: TQRLabel;
    QRLabel151: TQRLabel;
    QRLabel152: TQRLabel;
    QRLabel153: TQRLabel;
    QRShape61: TQRShape;
    QRLabel154: TQRLabel;
    QRLabel155: TQRLabel;
    QRLabel156: TQRLabel;
    QRLabel157: TQRLabel;
    QRLabel158: TQRLabel;
    QRShape63: TQRShape;
    QRShape64: TQRShape;
    QRShape65: TQRShape;
    QRShape66: TQRShape;
    QRLabel159: TQRLabel;
    QRLabel160: TQRLabel;
    QRLabel161: TQRLabel;
    QRLabel162: TQRLabel;
    QRLabel163: TQRLabel;
    QRLabel168: TQRLabel;
    QRLabel169: TQRLabel;
    QRLabel170: TQRLabel;
    QRLabel171: TQRLabel;
    QRLabel172: TQRLabel;
    QRLabel173: TQRLabel;
    QRLabel174: TQRLabel;
    QRLabel175: TQRLabel;
    QRLabel176: TQRLabel;
    QRLabel177: TQRLabel;
    QRLabel178: TQRLabel;
    QRLabel179: TQRLabel;
    QRLabel180: TQRLabel;
    QRLabel181: TQRLabel;
    QRLabel182: TQRLabel;
    QRLabel183: TQRLabel;
    QRLabel189: TQRLabel;
    QRLabel190: TQRLabel;
    qrlblDate3: TQRLabel;
    QRShape68: TQRShape;
    QRLabel192: TQRLabel;
    QRShape69: TQRShape;
    QRShape70: TQRShape;
    QRShape71: TQRShape;
    QRShape72: TQRShape;
    QRShape73: TQRShape;
    QRShape74: TQRShape;
    QRShape75: TQRShape;
    QRShape76: TQRShape;
    QRShape77: TQRShape;
    QRShape78: TQRShape;
    QRShape79: TQRShape;
    QRShape80: TQRShape;
    QRShape81: TQRShape;
    QRShape82: TQRShape;
    QRShape83: TQRShape;
    QRShape84: TQRShape;
    QRShape85: TQRShape;
    QRLabel193: TQRLabel;
    QRLabel194: TQRLabel;
    QRLabel195: TQRLabel;
    QRLabel196: TQRLabel;
    QRLabel197: TQRLabel;
    QRLabel198: TQRLabel;
    qrlblBizNM3: TQRLabel;
    qrlblAddr3: TQRLabel;
    qrlblPresNM3: TQRLabel;
    qrlblPresSSN3: TQRLabel;
    qrlblBizNo3: TQRLabel;
    qrlblTel3: TQRLabel;
    qrlblPayNM3: TQRLabel;
    QRShape86: TQRShape;
    QRShape87: TQRShape;
    QRShape88: TQRShape;
    QRLabel206: TQRLabel;
    QRLabel207: TQRLabel;
    QRLabel208: TQRLabel;
    QRLabel209: TQRLabel;
    QRLabel210: TQRLabel;
    QRLabel211: TQRLabel;
    qrlblStrAmt3: TQRLabel;
    QRLabel213: TQRLabel;
    QRShape89: TQRShape;
    QRShape90: TQRShape;
    QRShape91: TQRShape;
    QRLabel214: TQRLabel;
    QRLabel215: TQRLabel;
    QRLabel216: TQRLabel;
    QRLabel217: TQRLabel;
    QRLabel218: TQRLabel;
    qrlblINCM_NMA50_3: TQRLabel;
    QRLabel220: TQRLabel;
    QRLabel221: TQRLabel;
    QRLabel222: TQRLabel;
    qrlblINCM_NMA60_3: TQRLabel;
    QRLabel224: TQRLabel;
    QRLabel225: TQRLabel;
    QRLabel226: TQRLabel;
    QRLabel227: TQRLabel;
    QRLabel228: TQRLabel;
    QRLabel229: TQRLabel;
    QRLabel230: TQRLabel;
    QRLabel231: TQRLabel;
    QRLabel232: TQRLabel;
    QRLabel233: TQRLabel;
    QRLabel234: TQRLabel;
    QRLabel235: TQRLabel;
    QRLabel236: TQRLabel;
    QRLabel237: TQRLabel;
    QRLabel238: TQRLabel;
    QRLabel239: TQRLabel;
    QRLabel240: TQRLabel;
    QRLabel241: TQRLabel;
    QRShape92: TQRShape;
    QRLabel242: TQRLabel;
    QRLabel243: TQRLabel;
    QRLabel244: TQRLabel;
    QRLabel245: TQRLabel;
    QRShape93: TQRShape;
    QRLabel246: TQRLabel;
    QRLabel247: TQRLabel;
    QRLabel248: TQRLabel;
    QRLabel249: TQRLabel;
    QRLabel250: TQRLabel;
    QRShape96: TQRShape;
    QRShape97: TQRShape;
    QRShape98: TQRShape;
    QRLabel251: TQRLabel;
    QRLabel252: TQRLabel;
    QRLabel253: TQRLabel;
    QRLabel254: TQRLabel;
    QRLabel255: TQRLabel;
    QRLabel260: TQRLabel;
    QRLabel261: TQRLabel;
    QRLabel262: TQRLabel;
    QRLabel263: TQRLabel;
    QRLabel264: TQRLabel;
    QRLabel265: TQRLabel;
    QRLabel266: TQRLabel;
    QRLabel267: TQRLabel;
    QRLabel268: TQRLabel;
    QRLabel269: TQRLabel;
    QRLabel270: TQRLabel;
    QRLabel271: TQRLabel;
    QRLabel272: TQRLabel;
    QRLabel273: TQRLabel;
    QRLabel283: TQRLabel;
    QRLabel284: TQRLabel;
    QRLabel285: TQRLabel;
    QRShape4: TQRShape;
    QRLabel184: TQRLabel;
    qrlblDate4: TQRLabel;
    QRLabel186: TQRLabel;
    QRLabel187: TQRLabel;
    QRLabel188: TQRLabel;
    QRShape94: TQRShape;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure SetBizNM(BizNM: String);
    procedure SetBizAddr(BizAddr: String);
    procedure SetPresNM(PresNM: String);
    procedure SetPSSN(PSSN: String);
    procedure SetBizNo(BizNo: String);
    procedure SetTelNo(TelNo: String);

  public
    { Public declarations }
     procedure ClearQrControl;
     procedure SetBizInfo(BizNM, BizAddr, PresNM, PSSN, BizNo, TelNo: String);
     procedure SetPayDate(Pay_YM: String);
     procedure SetDate(Date: String);
     procedure SetTaxValue(aHint, Value: String);

     procedure SetStrAmt(Value: Integer);

     function CNumToStr(aNum: Integer): String;
     function CNumToAStr(aNum: Char): String;
  end;

var
  GB5150R: TGB5150R;

implementation

{$R *.dfm}


procedure TGB5150R.ClearQrControl;
var
  i: Integer;
begin
   for i:=0 to QrBand1.ControlCount-1 do
   begin
      if not (QrBand1.Controls[i] is TQRLabel) then
         Continue;

      if Trim(QrBand1.Controls[i].Hint) = '' then
         Continue;

      if Copy(Trim(QrBand1.Controls[i].Hint),1,1) <> 'A' then
         Continue;

      (QrBand1.Controls[i] as TQRLabel).Caption := '';
   end;
end;

procedure TGB5150R.SetBizNM(BizNM: String);
begin
   qrlblBizNM1.Caption := BizNM;
   qrlblBizNM2.Caption := BizNM;
   qrlblBizNM3.Caption := BizNM;
end;

procedure TGB5150R.SetBizAddr(BizAddr: String);
begin
   qrlblAddr1.Caption := BizAddr;
   qrlblAddr2.Caption := BizAddr;
   qrlblAddr3.Caption := BizAddr;
end;

procedure TGB5150R.SetPresNM(PresNM: String);
begin
   qrlblPresNM1.Caption := PresNM;
   qrlblPresNM2.Caption := PresNM;
   qrlblPresNM3.Caption := PresNM;
end;

procedure TGB5150R.SetPSSN(PSSN: String);
var
  aTmp: String;
begin
   aTmp := Copy(PSSN,1,6) + '-' + Copy(PSSN,7,7);

   qrlblPresSSN1.Caption := aTmp;
   qrlblPresSSN2.Caption := aTmp;
   qrlblPresSSN3.Caption := aTmp;
end;

procedure TGB5150R.SetBizNo(BizNo: String);
var
  aTmp: String;
begin
   aTmp := Copy(BizNo,1,3) + '-' + Copy(BizNo,4,2) + '-' + Copy(BizNo,6,5);

   qrlblBizNo1.Caption := aTmp;
   qrlblBizNo2.Caption := aTmp;
   qrlblBizNo3.Caption := aTmp;
end;

procedure TGB5150R.SetTelNo(TelNo: String);
begin
   qrlblTel1.Caption := TelNo;
   qrlblTel2.Caption := TelNo;
   qrlblTel3.Caption := TelNo;
end;


procedure TGB5150R.SetBizInfo(BizNM, BizAddr, PresNM, PSSN, BizNo, TelNo: String);
begin
   SetBizNM(BizNM);
   SetBizAddr(BizAddr);
   SetPresNM(PresNM);
   SetPSSN(PSSN);
   SetBizNo(BizNo);
   SetTelNo(TelNo);
end;

procedure TGB5150R.SetPayDate(Pay_YM: String);
var
  tmpStr: String;
begin
   tmpStr := Copy(Pay_YM,1,4) + ' 년 ' + Copy(Pay_YM,5,2) + '월분(지급 ' + Copy(Pay_YM,5,2) + '월 25일)';

   qrlblPayNM1.Caption := tmpStr;
   qrlblPayNM2.Caption := tmpStr;
   qrlblPayNM3.Caption := tmpStr;

end;

procedure TGB5150R.SetDate(Date: String);
var
  tmpStr: String;
begin
   tmpStr := Copy(Date,1,4) + ' 년   ' + Copy(Date,5,2) + '월   10일';

   qrlblDate1.Caption := tmpStr;
   qrlblDate2.Caption := tmpStr;
   qrlblDate3.Caption := tmpStr;
   qrlblDate4.Caption := tmpStr;
end;

procedure TGB5150R.SetTaxValue(aHint, Value: String);
var
  i: Integer;
begin
   for i:=0 to QrBand1.ControlCount-1 do
   begin
      if not (QrBand1.Controls[i] is TQRLabel) then
         Continue;

      if Trim(QrBand1.Controls[i].Hint) = '' then
         Continue;

      if Copy(Trim(QrBand1.Controls[i].Hint),1,1) <> 'A' then
         Continue;

      if AnsiCompareText(Trim(QrBand1.Controls[i].Hint), Trim(aHint)) = 0 then
         (QrBand1.Controls[i] as TQRLabel).Caption := Value;
   end;

end;

procedure TGB5150R.SetStrAmt(Value: Integer);
var
  tmpsAmt: String;
begin
   tmpsAmt := CNumToStr(Value);

   qrlblStrAmt1.Caption := tmpsAmt;
   qrlblStrAmt2.Caption := tmpsAmt;
   qrlblStrAmt3.Caption := tmpsAmt;
end;

function TGB5150R.CNumToAStr(aNum: Char): String;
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

function TGB5150R.CNumToStr(aNum: Integer): String;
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



procedure TGB5150R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

end.


