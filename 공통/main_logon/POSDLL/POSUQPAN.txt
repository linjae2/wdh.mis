unit POSUQPAN;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, ExtCtrls, StdCtrls;

type
  TPOSFQPAN = class(TForm)
    QuickRep1: TQuickRep;
    QRShape5: TQRShape;
    QRShape4: TQRShape;
    QRLabel1: TQRLabel;
    QRShape3: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape10: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRLabel39: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRShape7: TQRShape;
    QRRichText1: TQRRichText;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape11: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRLabel29: TQRLabel;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  POSFQPAN: TPOSFQPAN;

implementation

uses POSUPANS, poswms_c, ComFunc;

{$R *.DFM}

procedure TPOSFQPAN.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
var
  rows: integer;
  va_hname, va_deptname, va_hospname: Variant;
begin
  //POSFPANS.BitBtn3Click(Sender);//조회먼저
  rows := pos_dta_hname(g_Userid {POSFPANS.USERID}, va_hname, va_deptname, va_hospname);
  if rows <= 0 then begin
    MessageBox(Handle, PChar('사용자를 찾을 수 없습니다.'#13#13'전산실로 연락하십시요.'),
                       PChar('출력'), MB_OK+MB_ICONERROR);
    PrintReport := False;
    Exit;
  end;

  //화면에 보낸다.
  QRLabel39.Caption := POSFPANS.UltraGridNOTICE.Cells[0, POSFPANS.UltraGridNOTICE.Row];
  QRLabel42.Caption := POSFPANS.UltraGridNOTICE.Cells[2, POSFPANS.UltraGridNOTICE.Row];
  QRLabel45.Caption := FormatDateTime('yyyy/mm/dd hh:mm:ss', Now());
  QRLabel44.Caption := va_hname[0] + ' / ' + va_deptname[0];
  QRLabel2.Caption := POSFPANS.UltraGridNOTICE.Cells[1, POSFPANS.UltraGridNOTICE.Row];
  if POSFPANS.UltraGridNOTICE.Cells[6, POSFPANS.UltraGridNOTICE.Row] <> '' then
    QRLabel6.Caption := POSFPANS.LabelFILENAME_PAN.Caption
  else
    QRLabel6.Caption := '';
  QRRichText1.Lines.Clear;
  QRRichText1.Lines.Add(POSFPANS.Memo1.Text);
  QRLabel29.Caption := va_hospname[0];
end;

procedure TPOSFQPAN.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  POSFQPAN := nil;
end;

end.

