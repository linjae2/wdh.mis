unit GE3112B0;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    QuickRpt, Qrctrls, ExtCtrls, Db, ADODB;

type
    TGE3112R0 = class(TForm)
        CDSet1: TADOQuery;
        CDSet2: TADOQuery;
        CDSet2DEPT_NM2: TStringField;
        QuickRep: TQuickRep;
        PageHeaderBand1: TQRBand;
        QRLabel2: TQRLabel;
        QRShape16: TQRShape;
        QRShape17: TQRShape;
        QRShape18: TQRShape;
        QRShape19: TQRShape;
        QRShape20: TQRShape;
        QRShape21: TQRShape;
        QRShape22: TQRShape;
        QRShape23: TQRShape;
        QRShape8: TQRShape;
        QRLabel50: TQRLabel;
        QRLabel23: TQRLabel;
        QRLabel24: TQRLabel;
        QRLabel30: TQRLabel;
        QRLabel5: TQRLabel;
        QRLabel6: TQRLabel;
        QRLabel7: TQRLabel;
        QRLabel8: TQRLabel;
        QRLabel17: TQRLabel;
        QRLabel18: TQRLabel;
        QRLabel28: TQRLabel;
        QRLabel29: TQRLabel;
        QRLabel31: TQRLabel;
        QRLabel25: TQRLabel;
        QRDBT3: TQRDBText;
        QRDBT4: TQRDBText;
        QRDBT5: TQRDBText;
        QRDBT6: TQRDBText;
        QRDBT8: TQRDBText;
        QRDBT9: TQRDBText;
        QRDBT10: TQRDBText;
        QRDBT11: TQRDBText;
        QRShape4: TQRShape;
        QRLabel1: TQRLabel;
        QRShape82: TQRShape;
        QRLabel20: TQRLabel;
        QRL_AcptDte: TQRLabel;
        QRLabel38: TQRLabel;
        QRLabel41: TQRLabel;
        QRLabel3: TQRLabel;
        QRDBText3: TQRDBText;
        QRDBText5: TQRDBText;
        QRDBText7: TQRDBText;
        QRLabel19: TQRLabel;
        QRLabel22: TQRLabel;
        QRLabel43: TQRLabel;
        QRLabel44: TQRLabel;
        TitleBand1: TQRBand;
        QRShape25: TQRShape;
        QRShape2: TQRShape;
        QRShape7: TQRShape;
        QRShape6: TQRShape;
        QRShape15: TQRShape;
        QRShape12: TQRShape;
        QRShape1: TQRShape;
        QRShape5: TQRShape;
        QRLabel10: TQRLabel;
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
        QRShape26: TQRShape;
        QRDBT13: TQRDBText;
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
        QRDBText2: TQRDBText;
        QRLabel33: TQRLabel;
        QRSysData2: TQRSysData;
        QRBand1: TQRBand;
        QRLabel9: TQRLabel;
        QRLabel34: TQRLabel;
        QRSysData3: TQRSysData;
        QRShape28: TQRShape;
        QRLabel35: TQRLabel;
        QRShape29: TQRShape;
        QRLabel4: TQRLabel;
        QRLabel36: TQRLabel;
        QRLabel21: TQRLabel;
        procedure QuickRepNeedData(Sender: TObject; var MoreData: Boolean);
        procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
            BandPrinted: Boolean);
        procedure PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
            BandPrinted: Boolean);
        procedure QRBand1AfterPrint(Sender: TQRCustomBand;
            BandPrinted: Boolean);
        procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
            var PrintBand: Boolean);
        procedure SummaryBand1BeforePrint(Sender: TQRCustomBand;
            var PrintBand: Boolean);
        procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
            var PrintReport: Boolean);
    private
    { Private declarations }
    public
        cnt, page: integer;
        nTemp: Double;

    { Public declarations }
    end;

var
    GE3112R0: TGE3112R0;

implementation

uses DBT0;

{$R *.DFM}

procedure TGE3112R0.QRBand1AfterPrint(Sender: TQRCustomBand;
    BandPrinted: Boolean);
begin
    page := page + 1;
    Cnt := 0;
end;

procedure TGE3112R0.QuickRepNeedData(Sender: TObject;
    var MoreData: Boolean);
var
    i, j: integer;
begin
    if (not CDSet1.Eof) then // 자료를 처리한다.
    begin
        QRSysData1.Enabled := True;
        QRDBT13.Enabled := True;
        QRDBT14.Enabled := True;
        QRDBT15.Enabled := True;
        QRDBT16.Enabled := True;
        QRDBT17.Enabled := True;
        QRDBT18.Enabled := True;
        QRDBT19.Enabled := True;
        QRDBT21.Enabled := True;
        if QRDBT21.Enabled then
            nTemp := nTemp + CDSet1.FieldByName('MONY').AsFloat;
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
                QRDBT13.Enabled := False;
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
            end // if  end
            else
            begin
                MoreData := False; // cdset자료 처리 후 임의 처리 후 끝냄.
                SummaryBand1.Enabled := True;
//        cnt := CDSet1.RecordCount;
            end;
        end
        else if page > 1 then
        begin
            if Cnt < 22 then //22
            begin
                MoreData := True;

                QRSysData1.Enabled := False;
                QRDBT13.Enabled := False;
                QRDBT14.Enabled := False;
                QRDBT15.Enabled := False;
                QRDBT16.Enabled := False;
                QRDBT17.Enabled := False;
                QRDBT18.Enabled := False;
                QRDBT19.Enabled := False;
                QRDBT21.Enabled := False;
                inc(Cnt);
                if QRDBT21.Enabled then
                    nTemp := nTemp + CDSet1.FieldByName('MONY').AsFloat;
            end // if 23 end
            else
            begin
                MoreData := False; // cdset자료 처리 후 임의 처리 후 끝냄.
                SummaryBand1.Enabled := True;
//        cnt := CDSet1.RecordCount;
            end;
        end;
    end; // 임의로 작성할 line end
end;

procedure TGE3112R0.DetailBand1AfterPrint(Sender: TQRCustomBand;
    BandPrinted: Boolean);
begin
//  QRDBT13.Enabled := False
    CDSet1.Next;
end;

procedure TGE3112R0.PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
    BandPrinted: Boolean);
begin
    if page > 1 then
        QRBand1.Enabled := True;

    page := 1;
    Cnt := 0;
end;

procedure TGE3112R0.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
    var PrintBand: Boolean);
begin
 //  2003.06.03
 //  if CDSet1.FieldByName('ASSET_CLS').AsString = '2' then begin
 //     QRDBText7.Enabled := TRUE;
 //     QRDBT7.Enabled := FALSE;
 //     end
 //  else begin

    if Trim(CDSet1.FieldByName('CODNAME').AsString) = '품목별단가입찰' then
        QRLabel1.Caption := '단가 계약 통지서'
    else
        QRLabel1.Caption := '계약 통지서';

    if CDSet1.FieldByName('DEPT_CD').AsString = '24AO' then
    begin
        QRLabel43.Caption := '소장';
        QRLabel36.Caption := '임상의학연구소장';
    end
    else begin
        QRLabel43.Caption := '과장';
        QRLabel36.Caption := CDSet1.FieldByName('DEPT_NM1').AsString;
    end;
    QRLabel20.Enabled := False;
    QRL_AcptDte.Enabled := False;
 //  end;

    QRLabel4.Left := QRDBT6.Width + QRDBT6.Left + 1;
end;

procedure TGE3112R0.SummaryBand1BeforePrint(Sender: TQRCustomBand;
    var PrintBand: Boolean);
begin
    QRDBText2.Enabled := False;
    QRLabel21.Caption := FormatFloat('##,###0', nTemp);
    nTemp := 0;
end;

procedure TGE3112R0.QuickRepBeforePrint(Sender: TCustomQuickRep;
    var PrintReport: Boolean);
begin
   //2005-01-03 preview화면에서 인쇄버튼 눌렀을때 인쇄안되던 문제 해결
   // cdset를 초기화 함.
    CDSet1.First;
    QRBand1.Enabled := False;
    cnt := 0;
    page := 1;
    nTemp := 0;
end;

end.

