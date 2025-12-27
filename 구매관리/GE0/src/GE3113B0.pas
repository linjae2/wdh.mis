unit GE3113B0;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    QuickRpt, Qrctrls, ExtCtrls, Db, ADODB;

type
    TGE3113R0 = class(TForm)
        CDSet1: TADOQuery;
        QuickRep: TQuickRep;
        PageHeaderBand1: TQRBand;
        QRLabel2: TQRLabel;
        QRShape4: TQRShape;
        QRLabel1: TQRLabel;
        QRShape82: TQRShape;
        QRLabel4: TQRLabel;
        QRDBT0: TQRDBText;
        QRLabel3: TQRLabel;
        QRSysData2: TQRSysData;
        TitleBand1: TQRBand;
        QRShape25: TQRShape;
        QRShape7: TQRShape;
        QRShape6: TQRShape;
        QRShape15: TQRShape;
        QRShape12: TQRShape;
        QRShape1: TQRShape;
        QRShape5: TQRShape;
        QRShape9: TQRShape;
        QRLabel11: TQRLabel;
        QRLabel12: TQRLabel;
        QRLabel13: TQRLabel;
        QRLabel15: TQRLabel;
        QRLabel16: TQRLabel;
        QRLabel26: TQRLabel;
        QRLabel27: TQRLabel;
        QRLabel14: TQRLabel;
        DetailBand1: TQRBand;
        QRShape24: TQRShape;
        QRShape14: TQRShape;
        QRShape11: TQRShape;
        QRShape10: TQRShape;
        QRShape3: TQRShape;
        QRDBT14: TQRDBText;
        QRDBT16: TQRDBText;
        QRDBT18: TQRDBText;
        QRDBT19: TQRDBText;
        QRDBT21: TQRDBText;
        QRShape13: TQRShape;
        QRDBT17: TQRDBText;
        QRSysData1: TQRSysData;
        QRShape27: TQRShape;
        QRDBT15: TQRDBText;
        SummaryBand1: TQRBand;
        QRLabel32: TQRLabel;
        QRDBText1: TQRDBText;
        PRC_SUM: TQRLabel;
        QRBand1: TQRBand;
        QRLabel9: TQRLabel;
        QRLabel5: TQRLabel;
        QRSysData3: TQRSysData;
        QRLabel6: TQRLabel;
        QRDBText2: TQRDBText;
        QRShape2: TQRShape;
        QRLabel7: TQRLabel;
        QRShape8: TQRShape;
        QRLabel8: TQRLabel;
        procedure QuickRepNeedData(Sender: TObject; var MoreData: Boolean);
        procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
            BandPrinted: Boolean);
        procedure PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
            BandPrinted: Boolean);
        procedure QRBand1AfterPrint(Sender: TQRCustomBand;
            BandPrinted: Boolean);
        procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
            var PrintReport: Boolean);
        procedure SummaryBand1BeforePrint(Sender: TQRCustomBand;
            var PrintBand: Boolean);
    private
    { Private declarations }
    public
        cnt, page: integer;
        nTemp: Double;

    { Public declarations }
    end;

var
    GE3113R0: TGE3113R0;

implementation

uses DBT0;

{$R *.DFM}

procedure TGE3113R0.QRBand1AfterPrint(Sender: TQRCustomBand;
    BandPrinted: Boolean);
begin
    page := page + 1;
    Cnt := 0;
end;

procedure TGE3113R0.QuickRepNeedData(Sender: TObject;
    var MoreData: Boolean);
var i, j: integer;
begin
    if (not CDSet1.Eof) then begin // 자료를 처리한다.
        inc(Cnt);
        if QRDBT21.Enabled then
            nTemp := nTemp + CDSet1.FieldByName('MONY').AsFloat;

        MoreData := True; // 계속자료 처리의 의미
    end // 자료를 처리 end.
    else begin // 임의로 작성할 line
        if page = 1 then begin
            if Cnt < 22 then begin
                MoreData := True;

                QRSysData1.Enabled := False;
                QRDBT14.Enabled := False;
                QRDBT15.Enabled := False;
                QRDBT16.Enabled := False;
                QRDBT17.Enabled := False;
                QRDBT18.Enabled := False;
                QRDBT19.Enabled := False;
                QRDBT21.Enabled := False;
                if QRDBT21.Enabled then
                    nTemp := nTemp + CDSet1.FieldByName('MONY').AsFloat;

                inc(Cnt);
            end // if 22 end
            else begin
                MoreData := False; // cdset자료 처리 후 임의 처리 후 끝냄.
                SummaryBand1.Enabled := True;
            end;
        end
        else if page > 1 then begin
            if Cnt < 22 then begin
                MoreData := True;

                QRSysData1.Enabled := False;
                QRDBT14.Enabled := False;
                QRDBT15.Enabled := False;
                QRDBT16.Enabled := False;
                QRDBT17.Enabled := False;
                QRDBT18.Enabled := False;
                QRDBT19.Enabled := False;
                QRDBT21.Enabled := False;
                if QRDBT21.Enabled then
                    nTemp := nTemp + CDSet1.FieldByName('MONY').AsFloat;

                inc(Cnt);
            end // if 23 end
            else begin
        // cdset자료 처리 후 임의 처리 후 끝냄.
                MoreData := False;
                SummaryBand1.Enabled := True;
            end;
        end;
    end; // 임의로 작성할 line end
end;

procedure TGE3113R0.DetailBand1AfterPrint(Sender: TQRCustomBand;
    BandPrinted: Boolean);
begin
    CDSet1.Next;
end;

procedure TGE3113R0.PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
    BandPrinted: Boolean);
begin
    QRBand1.Enabled := True;

    page := 1;
    Cnt := 0;
end;

procedure TGE3113R0.QuickRepBeforePrint(Sender: TCustomQuickRep;
    var PrintReport: Boolean);
begin
    nTemp := 0;
end;

procedure TGE3113R0.SummaryBand1BeforePrint(Sender: TQRCustomBand;
    var PrintBand: Boolean);
begin
    QRLabel8.Caption := FormatFloat('##,###0', nTemp);
    nTemp := 0;
end;

end.

