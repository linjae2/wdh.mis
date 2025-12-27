unit GA8491B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, ExtCtrls, jpeg;

type
  TGA8491R = class(TForm)
    QuickRep1: TQuickRep;
    Band1: TQRBand;
    Subject: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabelDate: TQRLabel;
    QRLabelNM: TQRLabel;
    QRLabelBirth: TQRLabel;
    QRLabelEJoptype: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabelTerm: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRImage2: TQRImage;
    QRLabel3: TQRLabel;
    QRLabel12: TQRLabel;
    QRImage1: TQRImage;
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8491R: TGA8491R;

implementation

uses GA1900T, mUtils;

{$R *.DFM}

procedure TGA8491R.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  With GA1900S do
  begin
    if not CDSetReport.Eof then
    begin
      case rg_1.ItemIndex of
         4 :  // 영문경력증명서
            begin
              //발행일자를 찍는다
              QRLabelDate.Caption
                :=  StrToMMM(FormatDateTime('m',DTP1.Date))
                   + FormatDateTime('. d.  yyyy.',DTP1.Date);
              //영문명을 찍는다
              QRLabelNM.Caption := CDSetReport.FieldByName('ENG_NM').AsString;
              //생일을찍는다
                 //주민등록번호를 생년월일로 변환한다.
                 sBirth := CDSetReport.FieldByName('SSN').AsString;
                 Insert('19', sBirth, 0);
                 Delete(sBirth, 9, 7);
              QRLabelBirth.Caption
                :=  StrToMMM(FormatDateTime('m',StrToDate2(sBirth)))
                    + FormatDateTime('. d.  yyyy.',StrToDate2(sBirth));
              //영문직종을 찍는다
              QRLabelEJoptype.Caption := StrToAorAN(CDSetReport.FieldByName('Lu_JOBTYPE_ENM').AsString);
              //재직기간을 찍는다
              QRLabelTerm.Caption
                := StrToMMM(FormatDateTime('m',StrToDate2(CDSetReport.FieldByName('IN_DTE').AsString)))
                   + FormatDateTime('.d, yyyy',StrToDate2(CDSetReport.FieldByName('IN_DTE').AsString))
                   + '  to  '
                   + StrToMMM(FormatDateTime('m',StrToDate2(CDSetReport.FieldByName('RET_DTE').AsString)))
                   + FormatDateTime('.d, yyyy',StrToDate2(CDSetReport.FieldByName('RET_DTE').AsString))
                   +'.';
            end;
      end;
      CDSetReport.Next;
      MoreData := True;
    end
    else
    begin
      MoreData := False;
    end;
  end;
end;

procedure TGA8491R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8491R := nil;
   Action := caFree;
end;

end.
