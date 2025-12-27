unit GA1109B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, ADODB;

type
  TGA1109R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRShape1: TQRShape;
    QRSysData1: TQRSysData;
    QRLabel2: TQRLabel;
    QRShape14: TQRShape;
    qrID: TQRLabel;
    DetailBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRShape2: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape3: TQRShape;
    QRLabel10: TQRLabel;
    QRShape4: TQRShape;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRLabel15: TQRLabel;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    qrGivDte1: TQRLabel;
    qrAWARDNM1: TQRLabel;
    qrGIV_ORGNNM1: TQRLabel;
    qrRem1: TQRLabel;
    qrGivDte2: TQRLabel;
    qrAWARDNM2: TQRLabel;
    qrGIV_ORGNNM2: TQRLabel;
    qrRem2: TQRLabel;
    qrGivDte3: TQRLabel;
    qrAWARDNM3: TQRLabel;
    qrGIV_ORGNNM3: TQRLabel;
    qrRem3: TQRLabel;
    qrGivDte4: TQRLabel;
    qrAWARDNM4: TQRLabel;
    qrGIV_ORGNNM4: TQRLabel;
    qrRem4: TQRLabel;
    qrGivDte5: TQRLabel;
    qrAWARDNM5: TQRLabel;
    qrGIV_ORGNNM5: TQRLabel;
    qrRem5: TQRLabel;
    AdoQry: TADOQuery;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape28: TQRShape;
    QRShape5: TQRShape;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    qrDte: TQRLabel;
    qrClsNM: TQRLabel;
    qrJobType: TQRLabel;
    qrPosrknm: TQRLabel;
    qrBlnNm: TQRLabel;
    qrWkatNm: TQRLabel;
    qrCtnt: TQRLabel;
    QRShape33: TQRShape;
    QRShape34: TQRShape;
    QRShape35: TQRShape;
    ADOQuery1: TADOQuery;
    ADOQuery1DTE: TStringField;
    ADOQuery1EDTE: TStringField;
    ADOQuery1CLS_NM: TStringField;
    ADOQuery1JOBTYPE_NM: TStringField;
    ADOQuery1POSRK_NM: TStringField;
    ADOQuery1BLN_NM: TStringField;
    ADOQuery1WKAT_NM: TStringField;
    ADOQuery1CTNT: TStringField;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRShape36: TQRShape;
    QRLabel7: TQRLabel;
    QRShape37: TQRShape;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRShape38: TQRShape;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape41: TQRShape;
    QRShape42: TQRShape;
    QRShape43: TQRShape;
    qrDte1: TQRLabel;
    qrNM1: TQRLabel;
    qrGIV_NNM1: TQRLabel;
    qrDte2: TQRLabel;
    qrNM2: TQRLabel;
    qrGIV_NNM2: TQRLabel;
    qrDte3: TQRLabel;
    qrNM3: TQRLabel;
    qrGIV_NNM3: TQRLabel;
    qrDte4: TQRLabel;
    qrNM4: TQRLabel;
    qrGIV_NNM4: TQRLabel;
    qrDte5: TQRLabel;
    qrNM5: TQRLabel;
    qrGIV_NNM5: TQRLabel;
    QRShape45: TQRShape;
    QRShape46: TQRShape;
    QRShape47: TQRShape;
    QRShape48: TQRShape;
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
     nCount, nCnt: Integer;
     procedure InitControl;
     procedure Disp_GAAWARDT(ID: String);
     procedure Disp_GAPUNSHT(ID: String);
     procedure Disp_GAAPOINT(ID: String);
     procedure FillQrLabel(aName, aFillStr: String);
  public
    { Public declarations }
     procedure Disp_PersonalInfo(ID: String);
  end;

var
  GA1109R: TGA1109R;

implementation

uses GADMCOT;

{$R *.dfm}

function StrToDate(aDest: String): String;
begin
   Result := '';
   if Trim(aDest) = '' then exit;

   Result := Format('%4s-%2s-%2s', [Copy(aDest, 1, 4),
                                    Copy(aDest, 5, 2),
                                    Copy(aDest, 7, 2)]);

end;

procedure TGA1109R.InitControl;
var
  i: Integer;
begin
   for i:=0 to QRBand1.ControlCount-1 do
   begin
      if (QRBand1.Controls[i] is TQRLabel) and
         (AnsiCompareText((QRBand1.Controls[i] as TQRLabel).Hint, 'PINFO') = 0) then
         (QRBand1.Controls[i] as TQRLabel).Caption := '';
   end;

end;
procedure TGA1109R.Disp_PersonalInfo(ID: String);
begin
   InitControl;
   qrID.Caption := ID;
   Disp_GAAWARDT(ID);
   Disp_GAPUNSHT(ID);
   Disp_GAAPOINT(ID);
end;

procedure TGA1109R.Disp_GAAWARDT(ID: String);
var
  i, MaxRow: Integer;
begin
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add('  SELECT                          ');
      SQL.Add('         A.ID,                    ');
      SQL.Add('         A.GIV_DTE,               ');
      SQL.Add('         A.AWARD_CD,              ');
      SQL.Add('         B.CODNAME  AWARD_NM,     ');
      SQL.Add('         A.GIV_ORGN_CD,           ');
      SQL.Add('         C.CODNAME GIV_ORGN_NM,   ');
      SQL.Add('         A.REM                    ');
      SQL.Add('    FROM GAAWARDT A,              ');
      SQL.Add('         CCCODEST B,              ');
      SQL.Add('         CCCODEST C               ');
      SQL.Add('   WHERE A.ID = ''' + ID + '''    ');
      SQL.Add('     AND B.CODEGUBN = ''044''     ');
      SQL.Add('     AND C.CODEGUBN = ''032''     ');
      SQL.Add('     AND A.AWARD_CD    *= B.CCD   ');
      SQL.Add('     AND A.GIV_ORGN_CD *= C.CCD   ');
      SQL.Add(' ORDER BY A.GIV_DTE DESC          ');

      Open;
      if RecordCount <= 0 then exit;

      MaxRow := 5;
      if RecordCount < MaxRow then
         MaxRow := RecordCount;

      First;

      for i:=1 to MaxRow do
      begin
         FillQrLabel('qrGivDte'     + IntToStr(i), StrToDate(FieldByName('GIV_DTE').AsString));
         FillQrLabel('qrAWARDNM'    + IntToStr(i), FieldByName('AWARD_NM').AsString);
         FillQrLabel('qrGIV_ORGNNM' + IntToStr(i), FieldByName('GIV_ORGN_NM').AsString);
         FillQrLabel('qrRem'        + IntToStr(i), FieldByName('REM').AsString);

         Next;
      end;
   end;
end;

procedure TGA1109R.Disp_GAPUNSHT(ID: String);
var
  i, MaxRow: Integer;
  per: String;
begin
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add('  SELECT                          ');
      SQL.Add('         A.ID,                    ');
      SQL.Add('         Convert(DateTime, A.DTE) DTE,               ');
      SQL.Add('         Convert(DateTime, rTrim(A.EDTE)) EDTE,              ');
      SQL.Add('         B.CODNAME  AWARD_NM,     ');
      SQL.Add('         A.CTNT                    ');
      SQL.Add('    FROM GAPUNSHT A,              ');
      SQL.Add('         CCCODEST B               ');
      SQL.Add('   WHERE A.ID = ''' + ID + '''    ');
      SQL.Add('     AND B.CODEGUBN = ''033''     ');
      SQL.Add('     AND A.CD          *= B.CCD   ');
      SQL.Add(' ORDER BY A.DTE DESC          ');

      Open;
      if RecordCount <= 0 then exit;

      MaxRow := 5;
      if RecordCount < MaxRow then
         MaxRow := RecordCount;

      First;

      for i:=1 to MaxRow do
      begin
        per := FormatDateTime('YYYY-MM-DD', FieldByName('DTE').AsDateTime);
        if (FieldByName('EDTE').AsDateTime > 0) then per := per + ' ~ ' + FormatDateTime('YYYY-MM-DD', FieldByName('EDTE').AsDateTime);
         FillQrLabel('qrDte'     + IntToStr(i), per);
         FillQrLabel('qrNM'      + IntToStr(i), FieldByName('AWARD_NM').AsString);
         FillQrLabel('qrGIV_NNM' + IntToStr(i), FieldByName('CTNT').AsString);
         Next;
      end;
   end;
end;

procedure TGA1109R.Disp_GAAPOINT(ID: String);
begin
   with ADOQuery1 do
   begin
      Close;
      SQL.Clear;
      SQL.Add('   SELECT                                        ');
      SQL.Add('          a.DTE,                                 ');
      SQL.Add('          a.EDTE,                                ');
      SQL.Add('          b.CLS_NM,                              ');
      SQL.Add('          c.JOBTYPE_NM,                          ');
      SQL.Add('          d.POSRK_NM,                            ');
      SQL.Add('          f.BLN_NM,                              ');
      SQL.Add('          g.WKAT_NM,                             ');
      SQL.Add('          a.CTNT                                 ');
      SQL.Add('     FROM GAAPOINT a,                            ');
      SQL.Add('         (SELECT CCD, CODNAME CLS_NM             ');
      SQL.Add('            FROM CCCODEST                        ');
      SQL.Add('           WHERE CODEGUBN = ''010''              ');
      SQL.Add('             AND YN  = ''Y'') b,                 ');
      SQL.Add('         (SELECT CCD, CODNAME JOBTYPE_NM         ');
      SQL.Add('            FROM CCCODEST                        ');
      SQL.Add('           WHERE CODEGUBN = ''005''              ');
      SQL.Add('             AND YN = ''Y'') c,                  ');
      SQL.Add('         (SELECT CCD, CODNAME POSRK_NM           ');
      SQL.Add('            FROM CCCODEST                        ');
      SQL.Add('           WHERE CODEGUBN = ''007''              ');
      SQL.Add('             AND YN  = ''Y'') d,                 ');
      SQL.Add('         (SELECT DEPT_CD CCD, DEPT_NM  BLN_NM    ');
      SQL.Add('            FROM CCDEPART                        ');
      SQL.Add('           WHERE GA_YN IS NOT NULL) f,           ');
      SQL.Add('         (SELECT DEPT_CD CCD, DEPT_NM WKAT_NM    ');
      SQL.Add('            FROM CCDEPART                        ');
      SQL.Add('           WHERE GA_YN IS NOT NULL) g,           ');
      SQL.Add('           GAINSAMT i                            ');
      SQL.Add('     WHERE i.ID = ''' + ID + '''                 ');
      SQL.Add('       AND i.ID = a.ID                           ');
      SQL.Add('       AND a.CLS_CD     *= b.CCD                 ');
      SQL.Add('       AND a.JOBTYPE_CD *= c.CCD                 ');
      SQL.Add('       AND a.POSRK_CD   *= d.CCD                 ');
      SQL.Add('       AND a.BLN_CD     *= f.CCD                 ');
      SQL.Add('       AND a.WKAT_CD    *= g.CCD                 ');
      SQL.Add('     ORDER BY a.DTE, a.SEQ                       ');

      Open;

{
      nCount := 1;
      nCnt := AdoQry.RecordCount;
      AdoQry.First;
}
   end;
end;

procedure TGA1109R.FillQrLabel(aName, aFillStr: String);
var
  aTmp: TComponent;
begin
   aTmp := FindComponent(aName);
   if ((aTmp = nil) or not(aTmp is TQRLabel)) then exit;

   (aTmp as TQRLabel).Caption := aFillStr;
end;

procedure TGA1109R.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
begin
{
   if (nCnt >= nCount) then
   begin
      qrDte.Caption     := Format('%s - %s', [StrToDate(adoQry.FieldByName('DTE').AsString),
                                              StrToDate(adoQry.FieldByName('EDTE').AsString)]);
      qrClsNM.Caption   := adoQry.FieldByName('CLS_NM').AsString;
      qrJobType.Caption := adoQry.FieldByName('JOBTYPE_NM').AsString;
      qrPosrknm.Caption := adoQry.FieldByName('POSRK_NM').AsString;
      qrBlnNm.Caption   := adoQry.FieldByName('BLN_NM').AsString;
      qrWkatNm.Caption  := adoQry.FieldByName('WKAT_NM').AsString;
      qrCtnt.Caption    := adoQry.FieldByName('CTNT').AsString;

      inc(nCount);
      adoQry.Next;

      MoreData := True;
   end
   else
   begin
      if (nCount < 32) then
      begin
         qrDte.Caption      := '';
         qrClsNM.Caption    := '';
         qrJobType.Caption  := '';
         qrPosrknm.Caption  := '';
         qrBlnNm.Caption    := '';
         qrWkatNm.Caption   := '';
         qrCtnt.Caption     := '';

         inc(nCount);
         MoreData := True;
      end
      else
      begin
         MoreData := False;
      end;
   end;
   QRShape35.Enabled := nCount = 32;
}
end;

procedure TGA1109R.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
//   QRShape35.Enabled := ADOQuery1.RecNo = 32;
   qrDte.Caption := Format('%s - %s', [StrToDate(ADOQuery1.FieldByName('DTE').AsString),
                                       StrToDate(ADOQuery1.FieldByName('EDTE').AsString)]);

end;

procedure TGA1109R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;


end.
