unit GA1108B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, ADODB;

type
  TGA1108R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRSysData1: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    qimgPhoto: TQRImage;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape26: TQRShape;
    QRShape28: TQRShape;
    QRShape27: TQRShape;
    QRShape30: TQRShape;
    QRShape29: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape33: TQRShape;
    QRShape35: TQRShape;
    QRShape34: TQRShape;
    QRShape36: TQRShape;
    QRShape37: TQRShape;
    QRShape38: TQRShape;
    QRShape39: TQRShape;
    QRShape41: TQRShape;
    QRShape42: TQRShape;
    QRShape40: TQRShape;
    QRShape43: TQRShape;
    QRShape44: TQRShape;
    QRShape46: TQRShape;
    QRShape47: TQRShape;
    QRShape48: TQRShape;
    QRShape45: TQRShape;
    QRShape50: TQRShape;
    QRShape51: TQRShape;
    QRShape53: TQRShape;
    QRShape52: TQRShape;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRShape56: TQRShape;
    QRShape57: TQRShape;
    QRShape58: TQRShape;
    QRShape59: TQRShape;
    QRShape60: TQRShape;
    QRShape61: TQRShape;
    QRShape62: TQRShape;
    QRShape63: TQRShape;
    QRShape64: TQRShape;
    QRShape65: TQRShape;
    QRShape66: TQRShape;
    QRShape67: TQRShape;
    QRShape68: TQRShape;
    QRShape69: TQRShape;
    QRShape70: TQRShape;
    QRShape49: TQRShape;
    QRShape71: TQRShape;
    QRShape72: TQRShape;
    QRShape73: TQRShape;
    QRShape74: TQRShape;
    QRShape75: TQRShape;
    QRShape76: TQRShape;
    QRShape77: TQRShape;
    QRShape78: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRShape79: TQRShape;
    QRShape80: TQRShape;
    QRShape81: TQRShape;
    QRShape82: TQRShape;
    QRShape83: TQRShape;
    QRShape84: TQRShape;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRShape87: TQRShape;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRShape88: TQRShape;
    QRShape89: TQRShape;
    QRShape90: TQRShape;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRShape91: TQRShape;
    QRShape92: TQRShape;
    QRShape93: TQRShape;
    QRShape94: TQRShape;
    QRShape96: TQRShape;
    QRShape97: TQRShape;
    QRShape98: TQRShape;
    QRLabel46: TQRLabel;
    QRShape100: TQRShape;
    QRShape101: TQRShape;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRShape102: TQRShape;
    QRShape103: TQRShape;
    QRShape104: TQRShape;
    QRShape105: TQRShape;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel64: TQRLabel;
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRShape106: TQRShape;
    QRLabel68: TQRLabel;
    QRLabel69: TQRLabel;
    QRShape107: TQRShape;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel72: TQRLabel;
    QRLabel73: TQRLabel;
    QRLabel74: TQRLabel;
    QRLabel75: TQRLabel;
    QRShape108: TQRShape;
    QRLabel76: TQRLabel;
    QRShape109: TQRShape;
    QRShape110: TQRShape;
    QRShape111: TQRShape;
    QRLabel77: TQRLabel;
    QRLabel78: TQRLabel;
    QRLabel79: TQRLabel;
    QRLabel80: TQRLabel;
    QRLabel81: TQRLabel;
    QRLabel82: TQRLabel;
    QRLabel83: TQRLabel;
    QRLabel84: TQRLabel;
    QRShape113: TQRShape;
    QRShape114: TQRShape;
    QRLabel85: TQRLabel;
    QRLabel87: TQRLabel;
    QRLabel88: TQRLabel;
    QRLabel89: TQRLabel;
    QRLabel90: TQRLabel;
    QRLabel91: TQRLabel;
    QRLabel92: TQRLabel;
    QRLabel93: TQRLabel;
    QRShape115: TQRShape;
    QRLabel94: TQRLabel;
    QRLabel95: TQRLabel;
    QRLabel96: TQRLabel;
    QRShape116: TQRShape;
    QRLabel97: TQRLabel;
    QRLabel98: TQRLabel;
    QRLabel99: TQRLabel;
    QRLabel100: TQRLabel;
    QRLabel101: TQRLabel;
    QRShape117: TQRShape;
    QRShape119: TQRShape;
    QRShape120: TQRShape;
    QRShape121: TQRShape;
    QRLabel102: TQRLabel;
    QRLabel103: TQRLabel;
    QRLabel104: TQRLabel;
    QRLabel106: TQRLabel;
    QRLabel107: TQRLabel;
    QRLabel108: TQRLabel;
    qrID: TQRLabel;
    qrNMC: TQRLabel;
    qrDeptNM: TQRLabel;
    qrInDte: TQRLabel;
    qrSSN: TQRLabel;
    qrBirth: TQRLabel;
    qrHP: TQRLabel;
    qrNM: TQRLabel;
    qrNME: TQRLabel;
    qrPosrkNM: TQRLabel;
    qrRetDte: TQRLabel;
    qrRetMDte: TQRLabel;
    qrTel: TQRLabel;
    qrEmail: TQRLabel;
    qrAddr: TQRLabel;
    qrAddrB: TQRLabel;
    qrMilClsNM: TQRLabel;
    qrMilOjtNM: TQRLabel;
    qrRkNm: TQRLabel;
    qrMIlNo: TQRLabel;
    qrMilServeDte: TQRLabel;
    qrMilDisNM: TQRLabel;
    qrMilNoNM: TQRLabel;
    qrHght: TQRLabel;
    qrWeight: TQRLabel;
    qrBType: TQRLabel;
    qrHdcNm: TQRLabel;
    qrHdcl: TQRLabel;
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
    QRLabel150: TQRLabel;
    qrBhl: TQRLabel;
    qrBhNo: TQRLabel;
    qrBhOrg: TQRLabel;
    qrRlignm: TQRLabel;
    qrHobby: TQRLabel;
    QRLabel159: TQRLabel;
    QRLabel160: TQRLabel;
    QRLabel161: TQRLabel;
    QRLabel162: TQRLabel;
    QRLabel163: TQRLabel;
    QRLabel164: TQRLabel;
    QRLabel165: TQRLabel;
    QRLabel166: TQRLabel;
    QRLabel167: TQRLabel;
    QRLabel168: TQRLabel;
    qrAssurAmt: TQRLabel;
    qrInsurAmt: TQRLabel;
    qrInsurCo: TQRLabel;
    qrAssurDte: TQRLabel;
    qrInsurNo: TQRLabel;
    qrF1: TQRLabel;
    qrFNM1: TQRLabel;
    qrFSSN1: TQRLabel;
    qrFJob1: TQRLabel;
    qrFSch1: TQRLabel;
    qrF2: TQRLabel;
    qrFNM2: TQRLabel;
    qrFSSN2: TQRLabel;
    qrFJob2: TQRLabel;
    qrFSch2: TQRLabel;
    qrF3: TQRLabel;
    qrFNM3: TQRLabel;
    qrFSSN3: TQRLabel;
    qrFJob3: TQRLabel;
    qrFSch3: TQRLabel;
    qrF4: TQRLabel;
    qrFNM4: TQRLabel;
    qrFSSN4: TQRLabel;
    qrFJob4: TQRLabel;
    qrFSch4: TQRLabel;
    qrF5: TQRLabel;
    qrFNM5: TQRLabel;
    qrFSSN5: TQRLabel;
    qrFJob5: TQRLabel;
    qrFSch5: TQRLabel;
    qrWoDte1: TQRLabel;
    qrWoNM1: TQRLabel;
    qrWoJobNM1: TQRLabel;
    qrWoDte2: TQRLabel;
    qrWoNM2: TQRLabel;
    qrWoJobNM2: TQRLabel;
    qrWoDte3: TQRLabel;
    qrWoNM3: TQRLabel;
    qrWoJobNM3: TQRLabel;
    qrWoDte4: TQRLabel;
    qrWoNM4: TQRLabel;
    qrWoJobNM4: TQRLabel;
    qrWoDte5: TQRLabel;
    qrWoNM5: TQRLabel;
    qrWoJobNM5: TQRLabel;
    qrLicNM1: TQRLabel;
    qrLicDte1: TQRLabel;
    qrLicNo1: TQRLabel;
    qrLicOrg1: TQRLabel;
    qrLicNM2: TQRLabel;
    qrLicDte2: TQRLabel;
    qrLicNo2: TQRLabel;
    qrLicOrg2: TQRLabel;
    qrLicNM3: TQRLabel;
    qrLicDte3: TQRLabel;
    qrLicNo3: TQRLabel;
    qrLicOrg3: TQRLabel;
    qrLicNM4: TQRLabel;
    qrLicDte4: TQRLabel;
    qrLicNo4: TQRLabel;
    qrLicOrg4: TQRLabel;
    qrLicNM5: TQRLabel;
    qrLicDte5: TQRLabel;
    qrLicNo5: TQRLabel;
    qrLicOrg5: TQRLabel;
    qrSchType1: TQRLabel;
    qrSchNM1: TQRLabel;
    qrSchDte1: TQRLabel;
    qrMaj1: TQRLabel;
    qrsMaj1: TQRLabel;
    qrDayNgt1: TQRLabel;
    qrSchType2: TQRLabel;
    qrSchNM2: TQRLabel;
    qrSchDte2: TQRLabel;
    qrMaj2: TQRLabel;
    qrsMaj2: TQRLabel;
    qrDayNgt2: TQRLabel;
    qrSchType3: TQRLabel;
    qrSchNM3: TQRLabel;
    qrSchDte3: TQRLabel;
    qrMaj3: TQRLabel;
    qrsMaj3: TQRLabel;
    qrDayNgt3: TQRLabel;
    qrSchType4: TQRLabel;
    qrSchNM4: TQRLabel;
    qrSchDte4: TQRLabel;
    qrMaj4: TQRLabel;
    qrsMaj4: TQRLabel;
    qrDayNgt4: TQRLabel;
    qrSchType5: TQRLabel;
    qrSchNM5: TQRLabel;
    qrSchDte5: TQRLabel;
    qrMaj5: TQRLabel;
    qrsMaj5: TQRLabel;
    qrDayNgt5: TQRLabel;
    qrID1: TQRLabel;
    AdoQry: TADOQuery;
    QRShape85: TQRShape;
    QRLabel36: TQRLabel;
    QRShape99: TQRShape;
    AdoQryTmp: TADOQuery;
    QRShape86: TQRShape;
    QRShape95: TQRShape;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape112: TQRShape;
    QRShape118: TQRShape;
    QRShape122: TQRShape;
    QRShape123: TQRShape;
    QRShape124: TQRShape;
    QRShape125: TQRShape;
    QRShape126: TQRShape;
    QRShape127: TQRShape;
    QRShape128: TQRShape;
    QRShape129: TQRShape;
    QRShape130: TQRShape;
    QRShape131: TQRShape;
    QRShape132: TQRShape;
    QRShape133: TQRShape;
    QRShape134: TQRShape;
    QRShape135: TQRShape;
    QRShape136: TQRShape;
    QRShape137: TQRShape;
    QRShape139: TQRShape;
    QRShape146: TQRShape;
    QRShape147: TQRShape;
    QRShape149: TQRShape;
    QRShape150: TQRShape;
    QRShape151: TQRShape;
    QRShape152: TQRShape;
    QRShape153: TQRShape;
    QRShape154: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure InitControl;
    procedure Disp_GAINSAMT(ID: String);
    procedure Disp_GAPHOTO(ID: String);
    procedure Disp_GASCHOLT(ID: String);   // 학력
    procedure Disp_GAFAMLYT(ID: String);   // 가족
    procedure Disp_GAQULICT(ID: String);   // 자격및면허
    procedure Disp_GAWOIWKT(ID: String);   // 본원외 경력
    procedure Disp_GAINSURT(ID: String);   // 보증보험
    procedure Disp_GAMILSET(ID: String);
    function  CDToNM(CD, GUBN: String): String;
    function  DEPTCDToNM(CD: String): String;
    function  ZIPCDTOADDR(ZIPCD: String): String;
    procedure FillQrLabel(aName, aFillStr: String);
  public
    { Public declarations }
    procedure Disp_PersonalInfo(ID: String);
  end;

var
  GA1108R: TGA1108R;

implementation

{$R *.dfm}

uses GADMCOT;

{ TGA1108R }

function StrToDate(aDest: String): String;
begin
   Result := '';
   if Trim(aDest) = '' then exit;

   Result := Format('%4s-%2s-%2s', [Copy(aDest, 1, 4),
                                    Copy(aDest, 5, 2),
                                    Copy(aDest, 7, 2)]);
end;

function InsertStr(aDest, IncludeStr: String; aIdx: Integer): String;
begin
   if ((Trim(aDest) = '') or (Length(Trim(aDest)) < aIdx)) then exit;
   Result := Copy(aDest, 1, aIdx-1) + IncludeStr + Copy(aDest, aIdx, Length(aDest)-(aIdx-1));
end;

function  TGA1108R.CDToNM(CD, GUBN: String): String;
begin
   Result := '';
   if Trim(CD) = '' then exit;

   with AdoQryTmp do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT CODNAME                    ');
      SQL.Add('   FROM CCCODEST                   ');
      SQL.Add('  WHERE CODEGUBN = ''' + GUBN + '''');
      SQL.Add('    AND CCD = ''' + CD + '''       ');
      Open;

      if RecordCount <= 0 then exit;
      Result := FieldByName('CODNAME').AsString;

   end;
end;

function  TGA1108R.DEPTCDToNM(CD: String): String;
begin
   Result := '';
   if Trim(CD) = '' then exit;

   with AdoQryTmp do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT DEPT_NM                 ');
      SQL.Add('   FROM CCDEPART                ');
      SQL.Add('  WHERE DEPT_CD = ''' + CD + '''');

      Open;

      if RecordCount <= 0 then exit;
      Result := FieldByName('DEPT_NM').AsString;
   end;
end;

function  TGA1108R.ZIPCDTOADDR(ZIPCD: String): String;
begin
   Result := '';
   if Trim(ZIPCD) = '' then exit;

   with AdoQryTmp do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT ZIPNM                      ');
      SQL.Add('   FROM GAZIPNOT                   ');
      SQL.Add('  WHERE ZIPCODE = ''' + ZIPCD + '''');

      Open;

      if RecordCount <= 0 then exit;
      Result := FieldByName('ZIPNM').AsString;
   end;

end;

procedure TGA1108R.FillQrLabel(aName, aFillStr: String);
var
  aTmp: TComponent;
begin
   aTmp := FindComponent(aName);
   if ((aTmp = nil) or not(aTmp is TQRLabel)) then exit;

   (aTmp as TQRLabel).Caption := aFillStr;
end;

procedure TGA1108R.Disp_PersonalInfo(ID: String);
begin
   InitControl;
   qrID1.Caption := ID;
   Disp_GAINSAMT(ID);
   Disp_GAPHOTO(ID);
   Disp_GASCHOLT(ID);
   Disp_GAFAMLYT(ID);
   Disp_GAQULICT(ID);
   Disp_GAWOIWKT(ID);
   Disp_GAINSURT(ID);
   Disp_GAMILSET(ID);
end;

procedure TGA1108R.Disp_GAINSAMT(ID: String);
begin
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add( ' SELECT ID,                     ' );
      SQL.Add( '        NM,                     ' );
      SQL.Add( '        ENG_NM,                 ' );
      SQL.Add( '        HANMUN_NM,              ' );
      SQL.Add( '        SSN,                    ' );
      SQL.Add( '        BRTH,                   ' );
      SQL.Add( '        BRTH_CLS,               ' );
      SQL.Add( '        JOBTYPE_CD,             ' );
      SQL.Add( '        POSRK_CD,               ' );
      SQL.Add( '        JOB_CD,                 ' );
      SQL.Add( '        BOHUN_CD,               ' );
      SQL.Add( '        BOHUN_NO,               ' );
      SQL.Add( '        BOHUN_ORG,              ' );
      SQL.Add( '        HDC_CD,                 ' );
      SQL.Add( '        HDC_TYPE,               ' );
      SQL.Add( '        IN_DTE,                 ' );
      SQL.Add( '        RET_DTE,                ' );
      SQL.Add( '        RLIGN_NM,               ' );
      SQL.Add( '        HOBBY_CD,               ' );
      SQL.Add( '        HOBBY,                  ' );
      SQL.Add( '        HGHT,                   ' );
      SQL.Add( '        BWT,                    ' );
      SQL.Add( '        ABO,                    ' );
      SQL.Add( '        ADDR,                   ' );
      SQL.Add( '        ADDR_ZIP,               ' );
      SQL.Add( '        HOUSE_TEL,              ' );
      SQL.Add( '        HPHONE_NO,              ' );
      SQL.Add( '        ADDR2,                  ' );
      SQL.Add( '        EMAIL_ADDR,             ' );
      SQL.Add( '        DEPT_CD                 ' );
      SQL.Add( '   FROM GAINSAMT                ' );
      SQL.Add( '  WHERE ID = ''' + ID + '''     ' );
      Open;

      if RecordCount <= 0 then exit;

      qrID.Caption      := FieldByName('ID').AsString;
      qrNM.Caption      := FieldByName('NM').AsString;
      qrNMC.Caption     := FieldByName('HANMUN_NM').AsString;
      qrNME.Caption     := FieldByName('ENG_NM').AsString;
      qrDeptNM.Caption  := DEPTCDToNM(FieldByName('DEPT_CD').AsString);
      qrPosrkNM.Caption := CDToNM(FieldByName('POSRK_CD').AsString, '007');
      qrInDte.Caption   := StrToDate(FieldByName('IN_DTE').AsString);
      qrRetDte.Caption  := StrToDate(FieldByName('RET_DTE').AsString);
      qrSSN.Caption     := InsertStr(FieldByName('SSN').AsString, '-', 7);
//      qrRetMDte.Caption := FieldByName('').AsString;
      qrBirth.Caption   := Format('%s (%s)', [StrToDate(FieldByName('BRTH').AsString),
                                              FieldByName('BRTH_CLS').AsString]);
      qrTel.Caption     := FieldByName('HOUSE_TEL').AsString;
      qrHP.Caption      := FieldByName('HPHONE_NO').AsString;
      qrEmail.Caption   := FieldByName('EMAIL_ADDR').AsString;
      qrAddr.Caption    := Format('%s %s (%s)', [ ZIPCDTOADDR(Trim(FieldByName('ADDR_ZIP').AsString)),
                                                  FieldByName('ADDR').AsString,
                                                  InsertStr(FieldByName('ADDR_ZIP').AsString, '-', 4) ]);
      qrAddrB.Caption   := FieldByName('ADDR2').AsString;
      qrHght.Caption    := Format('%s cm', [FieldByName('HGHT').AsString]);
      qrWeight.Caption  := Format('%s kg', [FieldByName('BWT').AsString]);
      qrBType.Caption   := Format('%s 형', [FieldByName('ABO').AsString]);
      qrHdcNM.Caption   := CDTONM(FieldByName('HDC_CD').AsString, '043');
      qrHdcl.Caption    := CDToNM(FieldByName('HDC_TYPE').AsString, '045');                      
      qrBhl.Caption     := CDToNM(FieldByName('BOHUN_CD').AsString, '042');
      qrBhNo.Caption    := FieldByName('BOHUN_NO').AsString;                      
      qrBhOrg.Caption   := FieldByName('BOHUN_ORG').AsString;
      qrRlignm.Caption  := CDToNM(FieldByName('RLIGN_NM').AsString, '027');
      qrHobby.Caption   := CDToNM(FieldByName('HOBBY_CD').AsString, '028') + '' +
                           FieldByName('HOBBY').AsString
   end;
end;

procedure TGA1108R.Disp_GAPHOTO(ID: String);
begin
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT PHOTO               ');
      SQL.Add('   FROM GAPHOTOT            ');
      SQL.Add('  WHERE ID = ''' + ID + ''' ');

      Open;
      if RecordCount <= 0 then exit;

      qimgPhoto.Picture.Assign(FieldByName('PHOTO'));
   end;
end;

procedure TGA1108R.Disp_GASCHOLT(ID: String);   // 학력
var
  i, MaxRow: Integer;
begin
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT B.CODNAME     SCHOLAR_CLS_NM,   ');
      SQL.Add('        SCHOOL_NM_CD,                   ');
      SQL.Add('        SCHOLAR_SDTE,                   ');
      SQL.Add('        SCHOLAR_EDTE,                   ');
      SQL.Add('        C.CODNAME     MAJNM,            ');
      SQL.Add('        D.CODNAME     SUBJECTNM,        ');
      SQL.Add('        DAY_NHT_CD,                     ');
      SQL.Add('        SCHOLAR_CLS_CD                  ');
      SQL.Add('  FROM GASCHOLT,                        ');
      SQL.Add('       CCCODEST B,                      ');
      SQL.Add('       CCCODEST C,                      ');
      SQL.Add('       CCCODEST D                       ');
      SQL.Add(' WHERE ID = ''' + ID + '''              ');
      SQL.Add('   AND SCHOLAR_CLS_CD = B.CCD           ');
      SQL.Add('   AND B.CODEGUBN = ''021''             ');
      SQL.Add('   AND SUBJECT_CD *= C.CCD              ');
      SQL.Add('   AND C.CODEGUBN = ''023''             ');
      SQL.Add('            AND MAJ2_CD    *= D.CCD     ');
      SQL.Add('            AND D.CODEGUBN = ''023''    ');
      SQL.Add('          ORDER BY SCHOLAR_CLS_CD DESC  ');

      Open;
      if RecordCount <= 0 then exit;

      MaxRow := 5;
      if RecordCount < MaxRow then
         MaxRow := RecordCount;

      First;

      for i:=1 to MaxRow do
      begin
         FillQrLabel('qrSchType' + IntToStr(i), FieldByName('SCHOLAR_CLS_NM').AsString);
         FillQrLabel('qrSchNM'   + IntToStr(i), FieldByName('SCHOOL_NM_CD').AsString);
         FillQrLabel('qrSchDte'  + IntToStr(i), Format('%s ~ %s', [ StrToDate(FieldByName('SCHOLAR_SDTE').AsString),
                                                                  StrToDate(FieldByName('SCHOLAR_EDTE').AsString) ] ));
         FillQrLabel('qrMaj'     + IntToStr(i), FieldByName('MAJNM').AsString);
         FillQrLabel('qrsMaj'    + IntToStr(i), FieldByName('SUBJECTNM').AsString);
         FillQrLabel('qrDayNgt'  + IntToStr(i), FieldByName('DAY_NHT_CD').AsString);

         Next;
      end;

   end;
end;

procedure TGA1108R.Disp_GAFAMLYT(ID: String);   // 가족
var
  i, MaxRow: Integer;
begin
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add('   SELECT ID,                                      ');
      SQL.Add('          FAMLY_NM,                                ');
      SQL.Add('          SSN,                                     ');
      SQL.Add('          C.CODNAME    FNM,                        ');
      SQL.Add('          JOB,                                     ');
      SQL.Add('          B.CODNAME    SCHNM,                      ');
      SQL.Add('          FAMLY_CD,                                ');
      SQL.Add('          SCHOLAR_CD,                              ');
      SQL.Add('          C.SORT                                   ');
      SQL.Add('     FROM GAFAMLYT ,CCCODEST  B, CCCODEST C        ');
      SQL.Add('    WHERE ID =''' + ID + '''                       ');
      SQL.Add('      AND SCHOLAR_CD *=B.CCD                       ');
      SQL.Add('      AND B.CODEGUBN  = ''021''                    ');
      SQL.Add('      AND FAMLY_CD   *= C.CCD                      ');
      SQL.Add('      AND C.CODEGUBN  = ''012''                    ');
      SQL.Add('   ORDER BY  C.SORT,  FAMLY_CD, SSN                ');

      Open;
      if RecordCount <= 0 then exit;

      MaxRow := 5;
      if RecordCount < MaxRow then
         MaxRow := RecordCount;

      First;

      for i:=1 to MaxRow do
      begin
         FillQrLabel('qrF'    + IntToStr(i), FieldByName('FNM').AsString);
         FillQrLabel('qrFNM'  + IntToStr(i), FieldByName('FAMLY_NM').AsString);
         FillQrLabel('qrFSSN' + IntToStr(i), InsertStr(FieldByName('SSN').AsString, '-', 7));
         FillQrLabel('qrFJob' + IntToStr(i), FieldByName('JOB').AsString);
         FillQrLabel('qrFSch' + IntToStr(i), FieldByName('SCHNM').AsString);

         Next;
      end;

   end;
end;

procedure TGA1108R.Disp_GAQULICT(ID: String);   // 자격및면허
var
  i, MaxRow: Integer;
begin
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT ID,                                ');
      SQL.Add('       C.CODNAME LICNM,                    ');
      SQL.Add('       LIC_ACQ_DTE,                        ');
      SQL.Add('       LIC_NO,                             ');
      SQL.Add('       ORGN_NM,                            ');
      SQL.Add('       LIC_CD                              ');
      SQL.Add(' FROM GAQULICT A  ,CCCODEST  C             ');
      SQL.Add(' where ID =''' + ID + '''                  ');
      SQL.Add(' AND    LIC_CD *=C.CCD                     ');
      SQL.Add(' AND   C.CODEGUBN = ''024''                ');
      SQL.Add(' order by  A.LIC_ACQ_DTE DESC              ');

      Open;
      if RecordCount <= 0 then exit;

      MaxRow := 5;
      if RecordCount < MaxRow then
         MaxRow := RecordCount;

      First;

      for i:=1 to MaxRow do
      begin
         FillQrLabel('qrLicNM'  + IntToStr(i), FieldByName('LICNM').AsString);
         FillQrLabel('qrLicDte' + IntToStr(i), StrToDate(FieldByName('LIC_ACQ_DTE').AsString));
         FillQrLabel('qrLicNo'  + IntToStr(i), FieldByName('LIC_NO').AsString);
         FillQrLabel('qrLicOrg' + IntToStr(i), FieldByName('ORGN_NM').AsString);

         Next;
      end;
   end;
end;

procedure TGA1108R.Disp_GAWOIWKT(ID: String);   // 본원외 경력
var
  i, MaxRow: Integer;
begin
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT ID,                               ');
      SQL.Add('        CRR_SDTE,                         ');
      SQL.Add('        CRR_EDTE,                         ');
      SQL.Add('        WKAT_NM,                          ');
      SQL.Add('        JOB,                              ');
      SQL.Add('        CONV_RAT,                         ');
      SQL.Add('        SEQ                               ');
      SQL.Add(' FROM GAWOIWKT                            ');
      SQL.Add(' where ID =''' + ID  + '''                ');
      SQL.Add(' order by  CRR_SDTE DESC                  ');

      Open;
      if RecordCount <= 0 then exit;

      MaxRow := 5;
      if RecordCount < MaxRow then
         MaxRow := RecordCount;

      First;

      for i:=1 to MaxRow do
      begin
         FillQrLabel('qrWoDte'   + IntToStr(i), Format('%s ~ %s', [ StrToDate(FieldByName('CRR_SDTE').AsString),
                                                                  StrToDate(FieldByName('CRR_EDTE').AsString) ] ));
         FillQrLabel('qrWoNM'    + IntToStr(i), FieldByName('WKAT_NM').AsString);
         FillQrLabel('qrWoJobNM' + IntToStr(i), FieldByName('JOB').AsString);

         Next;
      end;
   end;
end;

procedure TGA1108R.Disp_GAINSURT(ID: String);   // 보증보험
begin
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT ID,                               ');
      SQL.Add('        INSURNO,                          ');
      SQL.Add('        AU_STM,                           ');
      SQL.Add('        AU_ETM,                           ');
      SQL.Add('        INSURAMT,                         ');
      SQL.Add('        ASSURAMT,                         ');
      SQL.Add('        INSURCO                           ');
      SQL.Add(' FROM GAINSURT                            ');
      SQL.Add(' where ID =''' + ID  + '''                ');
      SQL.Add(' order by  AU_ETM, AU_STM DESC            ');
      Open;

      qrAssurAmt.Caption     :=  FormatFloat('#,##0', FieldByName('ASSURAMT').AsFloat);
      qrInsurAmt.Caption     :=  FormatFloat('#,##0', FieldByName('INSURAMT').AsFloat);
      qrInsurCo.Caption      :=  FieldByName('INSURCO').AsString;
      qrAssurDte.Caption     :=  Format('%s ~ %s', [ StrToDate(FieldByName('AU_STM').AsString),
                                                   StrToDate(FieldByName('AU_ETM').AsString)]);

      qrInsurNo.Caption      :=  FieldByName('INSURNO').AsString;
   end;
end;

procedure TGA1108R.Disp_GAMILSET(ID: String);
begin
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT ID,                                ');
      SQL.Add('        MILSERVE_SDTE,                     ');
      SQL.Add('        MILSERVE_EDTE,                     ');
      SQL.Add('        MIL_CLS_CD,                        ');
      SQL.Add('        MIL_OJT_CD,                        ');
      SQL.Add('        RK_CD,                             ');
      SQL.Add('        MIL_NO,                            ');
      SQL.Add('        MILDIS_CLS_CD,                     ');
      SQL.Add('        MIL_NO_CD                          ');
      SQL.Add('   FROM GAMILSET                           ');
      SQL.Add('  WHERE ID = ''' + ID +  '''               ');

      Open;

      qrMilClsNM.Caption     := CDTONM(FieldByName('MIL_CLS_CD').AsString, '013');
      qrMilOjtNM.Caption     := CDTONM(FieldByName('MIL_OJT_CD').AsString, '014');
      qrRkNm.Caption         := CDTONM(FieldByName('RK_CD').AsString, '015');;
      qrMilNo.Caption        := FieldByName('MIL_NO').AsString;
      qrMilServeDte.Caption  := Format('%s~%s', [ StrToDate(FieldByName('MILSERVE_SDTE').AsString),
                                                  StrToDate(FieldByName('MILSERVE_EDTE').AsString)]);
      qrMilDisNM.Caption     := CDTONM(FieldByName('MILDIS_CLS_CD').AsString, '016');
      qrMilNoNM.Caption      := CDTONM(FieldByName('MIL_NO_CD').AsString, '018');;
   end;

end;

procedure TGA1108R.InitControl;
var
  i: Integer;
begin
   qimgPhoto.Picture := nil;
   for i:=0 to QrBand1.ControlCount-1 do
   begin
      if (QrBand1.Controls[i] is TQRLabel) and
         (AnsiCompareText((QrBand1.Controls[i] as TQRLabel).Hint, 'PINFO') = 0) then
         (QrBand1.Controls[i] as TQRLabel).Caption := '';
   end;

end;

procedure TGA1108R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

end.
