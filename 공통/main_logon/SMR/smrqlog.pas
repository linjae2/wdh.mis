unit smrqlog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QuickRpt, QRCtrls, ExtCtrls, StdCtrls;

type
  TSMRQFLOG = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRSysData1: TQRSysData;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRBand4: TQRBand;
    QRSysData2: TQRSysData;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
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
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRShape3: TQRShape;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRShape4: TQRShape;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand2AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRBand3BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    LoginTime: String;
    Count: Integer;
    Index: Integer;
  public
  end;

var
  SMRQFLOG: TSMRQFLOG;

implementation

uses smrulog, DLLUnit;

{$R *.dfm}

procedure TSMRQFLOG.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRLabel23.Caption := FormatDateTime('yyyy/MM/dd', SMRFLOG.DateTimePickerFROM.Date)+
            ' ~ ' + FormatDateTime('yyyy/MM/dd', SMRFLOG.DateTimePickerTO.Date);
  Count := SMRFLOG.UltraGridLOG.RowCount -1;
  Index := 0;
end;

procedure TSMRQFLOG.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  MoreData := Index <= Count -1;
  if not MoreData then
    Screen.Cursor := crDefault;
end;

procedure TSMRQFLOG.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  with SMRFLOG.UltraGridLOG do begin
    QRLabel11.Caption := Cells[IDX_USERID, Index+1];
    QRLabel12.Caption := Cells[IDX_HNAME,  Index+1];
    QRLabel13.Caption := Cells[IDX_DEPT,   Index+1];
    QRLabel14.Caption := Cells[IDX_PGM,    Index+1];
    QRLabel15.Caption := Cells[IDX_PGMNM,  Index+1];
    QRLabel16.Caption := Cells[IDX_IP,     Index+1];
    QRLabel17.Caption := Cells[IDX_PCNAME, Index+1];
    QRLabel18.Caption := Cells[IDX_LOGIN,  Index+1];
    QRLabel19.Caption := Cells[IDX_LOGOUT, Index+1];
  end;
end;

procedure TSMRQFLOG.QRBand2AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  Inc(Index);
end;

procedure TSMRQFLOG.QRBand3BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRLabel21.Caption := FormatFloat('0 건', Count);
end;

procedure TSMRQFLOG.FormCreate(Sender: TObject);
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
end;

procedure TSMRQFLOG.FormDestroy(Sender: TObject);
begin
  LogoutWrite(Self.Name, LoginTime);

  SMRQFLOG := nil;
end;

end.
