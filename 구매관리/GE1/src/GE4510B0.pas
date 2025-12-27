unit GE4510B0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, ADODB;

type
  TGE4510R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    qrMgDept: TQRLabel;
    qrSearchDate: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel5: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape4: TQRShape;
    QRShape6: TQRShape;
    QRGroup1: TQRGroup;
    QRBand2: TQRBand;
    QRLabel26: TQRLabel;
    DetailBand1: TQRBand;
    QRBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRBand3: TQRBand;
    QRLabel24: TQRLabel;
    QRShape5: TQRShape;
    qrdbDate: TQRDBText;
    qrdbAcctCD: TQRDBText;
    qrdbMtrCd: TQRDBText;
    qrdbNo: TQRDBText;
    qrdbQty: TQRDBText;
    qrdbAmount: TQRDBText;
    qrdbUseDept: TQRDBText;
    QRLabel10: TQRLabel;
    qry1: TADOQuery;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRLabel12: TQRLabel;
    qrUseDept: TQRLabel;
    QRLabel13: TQRLabel;
    QRDBText1: TQRDBText;
    procedure QRGroup1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure SetSubTitle(mgDept, UseDept, SearchDate: String);
    function SetQuery(aQry: String): Boolean;
    procedure EnableItem(IsEnable: Boolean);
  end;

var
  GE4510R0: TGE4510R0;

implementation

{$R *.dfm}

uses DBT0;

procedure TGE4510R0.SetSubTitle(mgDept, UseDept, SearchDate: String);
begin
   qrMgDept.Caption  := mgDept;
   qrUseDept.Caption := UseDept;
   qrSearchDate.Caption := SearchDate;
end;

function TGE4510R0.SetQuery(aQry: String): Boolean;
begin
   Result := False;
   if qry1.Active then qry1.Close;
   qry1.SQL.Clear;
   qry1.SQL.Text := aQry;
   qry1.Open;
   if qry1.RecordCount > 0 then
      Result := True;
end;

procedure TGE4510R0.EnableItem(IsEnable: Boolean);
begin
   qrdbUseDept.Enabled := IsEnable;
end;


procedure TGE4510R0.QRGroup1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   EnableItem(True);
end;

procedure TGE4510R0.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   EnableItem(False);
end;

procedure TGE4510R0.PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   EnableItem(True);
end;

end.
