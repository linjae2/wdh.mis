unit GB5205_2009B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, ADODB;

type
  TGB5205_2009R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand2: TQRBand;
    QRShape2: TQRShape;
    QRShape5: TQRShape;
    QRLabel11: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRShape7: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape19: TQRShape;
    QRShape26: TQRShape;
    QRShape20: TQRShape;
    QRShape27: TQRShape;
    QRShape28: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel19: TQRLabel;
    QRShape3: TQRShape;
    QRLabel6: TQRLabel;
    rpt_NM: TQRLabel;
    rpt_ID: TQRLabel;
    rpt_DEPT: TQRLabel;
    QRShape1: TQRShape;
    QRShape4: TQRShape;
    QRBand4: TQRBand;
    DetailBand1: TQRBand;
    GQRLabel51: TQRDBText;
    SSN: TQRDBText;
    QRShape6: TQRShape;
    QRShape8: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    CDSet2: TADOQuery;
    QRLabel14: TQRLabel;
    COMPID: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel49: TQRLabel;
    QRDBText1: TQRDBText;
    HAMT: TQRDBText;
    QRBand1: TQRBand;
    QRSysData2: TQRSysData;
    QRDBText2: TQRDBText;
    CDSet2COMPID: TStringField;
    CDSet2COMPNM: TStringField;
    CDSet2HAMT: TBCDField;
    CDSet2FAMILCLS: TStringField;
    CDSet2SSN: TStringField;
    CDSet2ADJMT_SEQ: TIntegerField;
    QRBand3: TQRBand;
    QRLabel37: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel61: TQRLabel;
    QRShape22: TQRShape;
    rpt_NM2: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel64: TQRLabel;
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel68: TQRLabel;
    QRLabel69: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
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
    QRShape23: TQRShape;
    QRLabel83: TQRLabel;
    QRLabel84: TQRLabel;
    QRLabel85: TQRLabel;
    QRLabel86: TQRLabel;
    QRLabel87: TQRLabel;
    QRLabel88: TQRLabel;
    QRLabel89: TQRLabel;
    QRLabel90: TQRLabel;
    QRLabel91: TQRLabel;
    QRExpr4: TQRExpr;
    QRLabel92: TQRLabel;
    QRLabel93: TQRLabel;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QR_page: TQRLabel;
    QRSysData3: TQRSysData;
    QRBand5: TQRBand;
    QRLabel1: TQRLabel;
    CDSet2SEQ: TIntegerField;
    CDSet2ADJMT: TStringField;
    CDSet2PROOF_CD: TStringField;
    CDSet2su: TFloatField;
    QRDBText3: TQRDBText;
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
  private
    { Private declarations }
        cnt,page: Integer;
  public
    { Public declarations }
  end;

var
  GB5205_2009R: TGB5205_2009R;

implementation

{$R *.dfm}

procedure TGB5205_2009R.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
var
   i, j: integer;
begin

   if (not CDSet2.Eof) then // 자료를 처리한다.
   begin

      COMPID.Enabled := True;
//      COMPNM.Enabled := True;
      HAMT.Enabled := True;
//      FAMILCLS.Enabled := True;
      SSN.Enabled := True;
      Inc(cnt);
      MoreData := True; // 계속자료 처리의 의미
   end // 자료를 처리 end.
   else
   begin // 임의로 작성할 line
      if page = 1 then
      begin
         if Cnt < 17 then
         begin
            MoreData := True;

            COMPID.Enabled := False;
//            COMPNM.Enabled := False;
            HAMT.Enabled := False;
//            FAMILCLS.Enabled := False;
            SSN.Enabled := False;
            inc(Cnt);
         end // if  end
         else
         begin
            MoreData := False; // cdset자료 처리 후 임의 처리 후 끝냄.
            QRBand4.Enabled := True;
         end;
      end
      else if page > 1 then
      begin
         if Cnt < 22 then //22
         begin
            MoreData := True;

            COMPID.Enabled := False;
//            COMPNM.Enabled := False;
            HAMT.Enabled := False;
//            FAMILCLS.Enabled := False;
            SSN.Enabled := False;
           inc(Cnt);
         end // if 23 end
         else
         begin
            MoreData := False; // cdset자료 처리 후 임의 처리 후 끝냄.
            QRBand4.Enabled := True;
         end;
      end;
   end; // 임의로 작성할 line end
end;

end.
