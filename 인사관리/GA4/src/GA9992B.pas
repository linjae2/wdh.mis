unit GA9992B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, GA9991T, DB, ADODB, StdCtrls,
  Buttons, AdvCombo, ColCombo, DBCtrls,
  ComCtrls, Grids, DBGrids, ComObj;
  
var
  Idx : integer;

type
  TGA9992R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel11: TQRLabel;
    QRlbl_date_from: TQRLabel;
    QRLabel15: TQRLabel;
    QRlbl_date_to: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabelDate: TQRLabel;
    QRLabel17: TQRLabel;
    QRSysData3: TQRSysData;
    DetailBand1: TQRBand;
    QRShape2: TQRShape;
    QRShape4: TQRShape;
    QRShape6: TQRShape;
    QRShape8: TQRShape;
    QRShape10: TQRShape;
    QRShape12: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    ColumnHeaderBand2: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRShape1: TQRShape;
    QRShape3: TQRShape;
    QRShape5: TQRShape;
    QRShape7: TQRShape;
    QRShape9: TQRShape;
    QRShape11: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape16: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9992R: TGA9992R;

implementation

{$R *.dfm}

procedure TGA9992R.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
begin
    If Idx < GA9991S.DBGrid1.SelectedRows.Count then
    begin
        MoreData := True;
        GA9991S.CDSet1.GotoBookmark(Tbookmark(pointer(GA9991S.dbGrid1.SelectedRows.Items[Idx])));
        QRLabel20.Caption := GA9991S.CDSet1.FieldByName('Lu_DEPT_CD').AsString;
        QRLabel21.Caption := GA9991S.CDSet1.FieldByName('Lu_JOBTYPE_CD').AsString;
        QRLabel22.Caption := GA9991S.CDSet1.FieldByName('Lu_POSRK_CD').AsString;
        QRLabel19.Caption := GA9991S.CDSet1.FieldByName('ID').AsString;
        QRLabel23.Caption := GA9991S.CDSet1.FieldByName('NM').AsString;
        QRLabel24.Caption := GA9991S.CDSet1.FieldByName('SDTE').AsString;
        QRLabel25.Caption := GA9991S.CDSet1.FieldByName('EDTE').AsString;
        QRLabel26.Caption := GA9991S.CDSet1.FieldByName('Lu_CLS_CD').AsString;
        QRLabel27.Caption := GA9991S.CDSet1.FieldByName('Lu_RSN_CD').AsString;
        QRLabel28.Caption := GA9991S.CDSet1.FieldByName('REM').AsString;
        Inc(Idx);
    end;
end;

procedure TGA9992R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
    Idx :=0;
end;

end.
