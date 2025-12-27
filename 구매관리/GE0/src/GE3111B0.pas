unit GE3111B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db,    
  ADODB;

type
  TGE3111R0 = class(TForm)
    CDSet1: TADOQuery;
    CDSet1CONT_NO: TStringField;
    CDSet1CNSLT_NO: TStringField;
    CDSet1CONT_DTE: TStringField;
    CDSet1CONT_EDTE: TStringField;
    CDSet1CONT_MONY: TFloatField;
    CDSet1ACCT_CD: TStringField;
    CDSet1QTY: TFloatField;
    CDSet1PRC: TFloatField;
    CDSet1MONY: TFloatField;
    CDSet1MTR_NM_KOR: TStringField;
    CDSet1SZ: TStringField;
    CDSet1UNT: TStringField;
    CDSet1VENDOR_NM: TStringField;
    CDSet1PRESI: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1PHONE1: TStringField;
    CDSet1MAKER_NM: TStringField;
    CDSet1CODNAME: TStringField;
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel9: TQRLabel;
    PageHeaderBand1: TQRBand;
    QRShape4: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel3: TQRLabel;
    QRShape8: TQRShape;
    QRLabel50: TQRLabel;
    QRShape82: TQRShape;
    QRLabel52: TQRLabel;
    QRLabel4: TQRLabel;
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
    QRDBT0: TQRDBText;
    QRDBT2: TQRDBText;
    QRDBT3: TQRDBText;
    QRDBT4: TQRDBText;
    QRDBT5: TQRDBText;
    QRDBT6: TQRDBText;
    QRDBT8: TQRDBText;
    QRDBT9: TQRDBText;
    QRDBT10: TQRDBText;
    QRDBT11: TQRDBText;
    QRLabel20: TQRLabel;
    QRL_AcptDte: TQRLabel;
    DetailBand1: TQRBand;
    QRShape11: TQRShape;
    QRShape27: TQRShape;
    QRShape24: TQRShape;
    QRShape14: TQRShape;
    QRShape10: TQRShape;
    QRShape3: TQRShape;
    QRShape26: TQRShape;
    QRDBT13: TQRDBText;
    QRDBT14: TQRDBText;
    QRDBT15: TQRDBText;
    QRDBT16: TQRDBText;
    QRDBT18: TQRDBText;
    QRDBT19: TQRDBText;
    QRDBT21: TQRDBText;
    QRShape13: TQRShape;
    QRDBT17: TQRDBText;
    QRSysData1: TQRSysData;
    TitleBand1: TQRBand;
    QRShape1: TQRShape;
    QRShape5: TQRShape;
    QRShape2: TQRShape;
    QRShape9: TQRShape;
    QRShape15: TQRShape;
    QRShape25: TQRShape;
    QRShape7: TQRShape;
    QRShape6: TQRShape;
    QRShape12: TQRShape;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel14: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel32: TQRLabel;
    QRLabel25: TQRLabel;
    QRShape28: TQRShape;
    QRLabel34: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel29: TQRLabel;
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure SummaryBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    cnt, page : integer;
    nTemp: Double;
    { Public declarations }
  end;

var
  GE3111R0: TGE3111R0;

implementation

uses DBT2;

{$R *.DFM}

procedure TGE3111R0.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
var i, j :integer;
begin

  if (not CDSet1.Eof) then  // 자료를 처리한다.
  begin

    QRSysData1.Enabled := True;
    QRDBT13.Enabled    := True;
    QRDBT14.Enabled    := True;
    QRDBT15.Enabled    := True;
    QRDBT16.Enabled    := True;
    QRDBT17.Enabled    := True;
    QRDBT18.Enabled    := True;
    QRDBT19.Enabled    := True;
    QRDBT21.Enabled    := True;
        if QRDBT21.Enabled then
            nTemp := nTemp + CDSet1.FieldByName('MONY').AsFloat;

    Inc(cnt);
    MoreData := True;       // 계속자료 처리의 의미
  end                       // 자료를 처리 end.
  else
  begin                     // 임의로 작성할 line
    if page = 1 then
    begin
      if Cnt < 17 then
      begin
        MoreData           := True;

        QRSysData1.Enabled := False;
        QRDBT13.Enabled    := False;
        QRDBT14.Enabled    := False;
        QRDBT15.Enabled    := False;
        QRDBT16.Enabled    := False;
        QRDBT17.Enabled    := False;
        QRDBT18.Enabled    := False;
        QRDBT19.Enabled    := False;
        QRDBT21.Enabled    := False;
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
      if Cnt < 22 then  //22
      begin
        MoreData           := True;

        QRSysData1.Enabled := False;
        QRDBT13.Enabled    := False;
        QRDBT14.Enabled    := False;
        QRDBT15.Enabled    := False;
        QRDBT16.Enabled    := False;
        QRDBT17.Enabled    := False;
        QRDBT18.Enabled    := False;
        QRDBT19.Enabled    := False;
        QRDBT21.Enabled    := False;
        if QRDBT21.Enabled then
            nTemp := nTemp + CDSet1.FieldByName('MONY').AsFloat;
        inc(Cnt);
      end // if 23 end
      else
      begin
        MoreData := False; // cdset자료 처리 후 임의 처리 후 끝냄.
        SummaryBand1.Enabled := True;
//        cnt := CDSet1.RecordCount;
      end;
    end;
  end;  // 임의로 작성할 line end


{
//  MoreData := not(CDSet1.Eof);

  if (Not CDSet1.Eof) then // 자료를 처리한다.
     begin
        inc(Cnt);

        if (Cnt > 18) and (page = 1) then
           begin
              page := 2;
              Cnt  := 1;
           end;

        if (Cnt > 23) and (page = 2) then
           begin
              Cnt  := 1;
              page := page + 1;
           end;

        if (Cnt > 23) and (page = 3) then
           begin
              Cnt  := 1;
              page := page + 1;
           end;

        if (Cnt > 23) and (page = 4) then
           begin
              Cnt  := 1;
              page := page + 1;
           end;

        if (Cnt > 23) and (page >= 5) then
           begin
              Cnt  := 1;
              page := page + 1;
           end;

        MoreData := True; // 계속자료 처리의 의미
//        CDSet1.Next;
     end // 자료를 처리 end.
  else
     begin    // 임의로 작성할 line
       if page = 1 then
          begin
             if Cnt < 16 then
                begin
                   MoreData := True;
                   QRSysData1.Enabled := False;
                   QRDBT13.Enabled    := False;
                   QRDBT14.Enabled    := False;
                   QRDBT15.Enabled    := False;
                   QRDBT16.Enabled    := False;
                   QRDBT17.Enabled    := False;
                   QRDBT18.Enabled    := False;
                   QRDBT19.Enabled    := False;
                   QRDBT21.Enabled    := False;

                   inc(Cnt);
                end // if 17 end
             else
                begin  // cdset자료 처리 후 임의 처리 후 끝냄.
                   MoreData             := False;
                   SummaryBand1.Enabled := True;
                end;
          end
       else
       if page > 1 then
          begin
             if Cnt < 22 then
                begin
                   MoreData           := True;
                   QRSysData1.Enabled := False;
                   QRDBT13.Enabled    := False;
                   QRDBT14.Enabled    := False;
                   QRDBT15.Enabled    := False;
                   QRDBT16.Enabled    := False;
                   QRDBT17.Enabled    := False;
                   QRDBT18.Enabled    := False;
                   QRDBT19.Enabled    := False;
                   QRDBT21.Enabled    := False;

                   inc(Cnt);
                end // if 23 end
             else
                begin  // cdset자료 처리 후 임의 처리 후 끝냄.
                   MoreData             := False;
                   SummaryBand1.Enabled := True;
                end;
          end;
     end; // 임의로 작성할 line end

     }
end;

procedure TGE3111R0.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
//   QRDBT13.Enabled := False;
   CDSet1.Next;
end;

procedure TGE3111R0.QRBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   QRBand1.Enabled := True;
end;

procedure TGE3111R0.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
   //2005-01-03 preview화면에서 인쇄버튼 눌렀을때 인쇄안되던 문제 해결
   // cdset를 초기화 함.
   CDSet1.First;
   QRBand1.Enabled := False;
   cnt  := 0;
   page := 1;
   nTemp := 0;
end;

procedure TGE3111R0.PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  if page > 1 then
    QRBand1.Enabled := True;

  page := 1;
  Cnt  := 0;
end;

procedure TGE3111R0.SummaryBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
    QRLabel29.Caption := FormatFloat('##,###0', nTemp);
    nTemp := 0;
end;

end.

