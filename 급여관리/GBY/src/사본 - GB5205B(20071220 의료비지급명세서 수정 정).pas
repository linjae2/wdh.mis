unit GB5205B;

interface

uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, QuickRpt, QRCtrls, ExtCtrls, DB, ADODB;

type
   TGB5205R = class(TForm)
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      QRBand2: TQRBand;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel20: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel22: TQRLabel;
      QRLabel23: TQRLabel;
      QRLabel24: TQRLabel;
      QRLabel25: TQRLabel;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRShape7: TQRShape;
      QRShape10: TQRShape;
      QRShape11: TQRShape;
      QRBand4: TQRBand;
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
      QRShape17: TQRShape;
      QRLabel36: TQRLabel;
      QRShape20: TQRShape;
      QRShape21: TQRShape;
      QRLabel37: TQRLabel;
      QRLabel38: TQRLabel;
      QRShape23: TQRShape;
      QRShape24: TQRShape;
      QRShape25: TQRShape;
      rpt_NM: TQRLabel;
      rpt_SSN: TQRLabel;
      rpt_ADDR: TQRLabel;
      rpt_YEAR_DT: TQRLabel;
      rpt_NM2: TQRLabel;
      QRSysData1: TQRSysData;
      QRLabel39: TQRLabel;
      QRLabel40: TQRLabel;
      QRLabel41: TQRLabel;
      QRLabel45: TQRLabel;
      ChildBand1: TQRChildBand;
      QRSysData2: TQRSysData;
      QRShape1: TQRShape;
      QRLabel49: TQRLabel;
      QRLabel18: TQRLabel;
      QRLabel12: TQRLabel;
      DetailBand1: TQRBand;
      CDSet2: TADOQuery;
      SummaryBand1: TQRBand;
      QRLabel1: TQRLabel;
      COMPID: TQRDBText;
      COMPNM: TQRDBText;
      HAMT: TQRDBText;
      FAMILCLS: TQRDBText;
      GQRLabel51: TQRDBText;
      SSN: TQRDBText;
    QRShape6: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRExpr1: TQRExpr;
    QRDBText1: TQRDBText;
      procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
   private
      { Private declarations }
      cnt,page: Integer;
   public
      { Public declarations }
   end;

var
   GB5205R: TGB5205R;

implementation

{$R *.dfm}

uses GBDMT;

procedure TGB5205R.QuickRep1NeedData(Sender: TObject;
   var MoreData: Boolean);
var
   i, j: integer;
begin

   if (not CDSet2.Eof) then // 자료를 처리한다.
   begin
      QRSysData1.Enabled := True;
      COMPID.Enabled := True;
      COMPNM.Enabled := True;
      HAMT.Enabled := True;
      FAMILCLS.Enabled := True;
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

            QRSysData1.Enabled := False;
            COMPID.Enabled := False;
            COMPNM.Enabled := False;
            HAMT.Enabled := False;
            FAMILCLS.Enabled := False;
            SSN.Enabled := False;
            inc(Cnt);
         end // if  end
         else
         begin
            MoreData := False; // cdset자료 처리 후 임의 처리 후 끝냄.
            SummaryBand1.Enabled := True;
         end;
      end
      else if page > 1 then
      begin
         if Cnt < 22 then //22
         begin
            MoreData := True;

            QRSysData1.Enabled := False;
            QRSysData1.Enabled := False;
            COMPID.Enabled := False;
            COMPNM.Enabled := False;
            HAMT.Enabled := False;
            FAMILCLS.Enabled := False;
            SSN.Enabled := False;
            inc(Cnt);
         end // if 23 end
         else
         begin
            MoreData := False; // cdset자료 처리 후 임의 처리 후 끝냄.
            SummaryBand1.Enabled := True;
         end;
      end;
   end; // 임의로 작성할 line end

end;

procedure TGB5205R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   //cnt := 1;
end;

end.

