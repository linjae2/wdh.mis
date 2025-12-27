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
      QRLabel11: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel20: TQRLabel;
      QRLabel22: TQRLabel;
      QRLabel23: TQRLabel;
      QRLabel24: TQRLabel;
      QRLabel25: TQRLabel;
      QRShape2: TQRShape;
      QRShape5: TQRShape;
      QRShape7: TQRShape;
      QRBand4: TQRBand;
      QRLabel26: TQRLabel;
      QRLabel27: TQRLabel;
      QRLabel28: TQRLabel;
      QRLabel29: TQRLabel;
      QRLabel30: TQRLabel;
      QRLabel31: TQRLabel;
      QRLabel32: TQRLabel;
      QRShape17: TQRShape;
      rpt_NM2: TQRLabel;
      QRSysData1: TQRSysData;
      ChildBand1: TQRChildBand;
      QRSysData2: TQRSysData;
      QRLabel49: TQRLabel;
      QRLabel18: TQRLabel;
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
    QRShape26: TQRShape;
    QRShape22: TQRShape;
    QRLabel3: TQRLabel;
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
    QRLabel4: TQRLabel;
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

