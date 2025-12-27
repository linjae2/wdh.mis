unit GC1221T2;

interface

uses
  Windows,  Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  ExtCtrls, QuickRpt, Qrctrls,  Db, DBClient, ADODB;

type
  TGC1221S2 = class(TForm)
    QuickRep1: TQuickRep;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape5: TQRShape;
    QRDBText6: TQRDBText;
    ColumnHeaderBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRDBText8: TQRDBText;
    ChildBand1: TQRChildBand;
    QRLabel8: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRLabel4: TQRLabel;
    qrl_OgDte: TQRLabel;
    QRBand3: TQRBand;
    QRLabel2: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr4: TQRExpr;
    ChildBand2: TQRChildBand;
    QRLabel7: TQRLabel;
    qrl_MCount: TQRLabel;
    qrl_MMony: TQRLabel;
    ChildBand3: TQRChildBand;
    qrl_Total: TQRLabel;
    qrl_YCount: TQRLabel;
    qrl_YMony: TQRLabel;
    QRBand4: TQRBand;
    PAGE: TQRLabel;
    QRBand5: TQRBand;
    CDSet1: TADOQuery;
    CDSet1CHECK_NO: TStringField;
    CDSet1EXCG_DTE: TStringField;
    CDSet1COMP_YN: TStringField;
    CDSet1OG_DTE: TStringField;
    CDSet1VENDOR_NM: TStringField;
    CDSet1MONY: TBCDField;
    CDSet1TEXT: TStringField;
    CDSet1CNT: TIntegerField;
    CDSet2: TADOQuery;
    CDSet2MONY: TBCDField;
    CDSet2CNT: TIntegerField;
    procedure QRBand4BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand3BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRDBText8Print(sender: TObject; var Value: String);
    procedure ChildBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure ChildBand3BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRBand5AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC1221S2: TGC1221S2;

implementation

uses GC1221T, mUtils, GCCommon;

{$R *.DFM}

procedure TGC1221S2.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  ChildBand3.Height := 0;
end;

// 페이지출력
procedure TGC1221S2.QRBand4BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

// 월계총계금액
procedure TGC1221S2.QRBand3BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
end;

// 지출일자
procedure TGC1221S2.QRDBText8Print(sender: TObject; var Value: String);
begin
  Qrl_OgDte.Caption := Copy(Value,1,4) + Copy(Value, 6, 2) + Copy(Value, 9, 2);
end;

// 월계금액계산
procedure TGC1221S2.ChildBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  sFrom, sTo  : String;
begin
  qrl_MCount.Caption := '';
  qrl_MMony.Caption  := '';

  //수표번호의 입력값을 체크
  if GC1221S.Edit1.Text = '' then sFrom := '0' else sFrom := GC1221S.Edit1.Text;
  if GC1221S.Edit2.Text = '' then sTo   := 'z' else sTo   := GC1221S.Edit2.Text;

  //쿼리의 조회조건을 세팅한다.
  with CDSet2 do begin
    DisableControls;
    Close;
    Parameters.ParamByName('iOG_DTE1').Value   := Copy(Qrl_OgDte.Caption,1,6) + '01';
    Parameters.ParamByName('iOG_DTE2').Value   := Qrl_OgDte.Caption ;
    Parameters.ParamByName('iFIS_DTE1').Value  := Copy(Qrl_OgDte.Caption,1,6) + '01';
    Parameters.ParamByName('iFIS_DTE2').Value  := Qrl_OgDte.Caption ;
    Parameters.ParamByName('iCHECK_NO1').Value := sFrom;
    Parameters.ParamByName('iCHECK_NO2').Value := sTo;
    Parameters.ParamByName('iCHECK_NO3').Value := sFrom;
    Parameters.ParamByName('iCHECK_NO4').Value := sTo;
    Open;
    EnableControls;
  end;

  // 월계 총건수와 총금액을 Display한다.
  qrl_MCount.Caption := InsertComma(IntToStr(CDSet2.FieldByName('CNT').AsInteger));
  qrl_MMony.Caption  := Format('%m', [CDSet2.FieldByName('MONY').AsFloat]);
end;

// 년계금액계산
procedure TGC1221S2.ChildBand3BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  sFrom, sTo   : String;
  wSDTE, wEDTE : String;
begin
  // 해당월의 마지막 일자인 경우 년계총계금액을 구한다.
  ChildBand3.Height := 0;

  qrl_YCount.Caption := '';
  qrl_YMony.Caption  := '';

  //수표번호의 입력값을 체크
  if GC1221S.Edit1.Text = '' then sFrom := '0' else sFrom := GC1221S.Edit1.Text;
  if GC1221S.Edit2.Text = '' then sTo   := 'z' else sTo   := GC1221S.Edit2.Text;

  wSDTE := Copy(Qrl_OgDte.Caption,1,6) + '01';
  wEDTE := GetLastDate(StrToDate2(wSDTE));

  // 해당년도의 1월1일부터 해당월의 말일자까지의 합계를 구한다.
  if (wEDTE = Qrl_OgDte.Caption) then begin
    ChildBand3.Height := 22;

    //쿼리의 조회조건을 세팅한다.
    with CDSet2 do begin
      DisableControls;
      Close;
      Parameters.ParamByName('iOG_DTE1').Value   := Copy(Qrl_OgDte.Caption,1,4) + '0101';
      Parameters.ParamByName('iOG_DTE2').Value   := Qrl_OgDte.Caption ;
      Parameters.ParamByName('iFIS_DTE1').Value  := Copy(Qrl_OgDte.Caption,1,4) + '0101';
      Parameters.ParamByName('iFIS_DTE2').Value  := Qrl_OgDte.Caption ;
      Parameters.ParamByName('iCHECK_NO1').Value := sFrom;
      Parameters.ParamByName('iCHECK_NO2').Value := sTo;
      Parameters.ParamByName('iCHECK_NO3').Value := sFrom;
      Parameters.ParamByName('iCHECK_NO4').Value := sTo;
      Open;
      EnableControls;
    end;

    // 년계 총건수와 총금액을 Display한다.
    qrl_YCount.Caption := InsertComma(IntToStr(CDSet2.FieldByName('CNT').AsInteger));
    qrl_YMony.Caption  := Format('%m', [CDSet2.FieldByName('MONY').AsFloat]);
  end;
end;

procedure TGC1221S2.QRBand5AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  HideWait;
end;

end.
