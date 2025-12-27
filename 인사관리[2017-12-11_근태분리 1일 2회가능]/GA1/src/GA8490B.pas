unit GA8490B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, ExtCtrls, jpeg;

type
  TGA8490R = class(TForm)
    QuickRep1: TQuickRep;
    Band1: TQRBand;
    QRLabel7: TQRLabel;
    Subject: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape1: TQRShape;
    QRLabelNM: TQRLabel;
    QRLabelBirth: TQRLabel;
    QRLabelDate: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabelEJoptype: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabelIndate: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRShape2: TQRShape;
    QRImage2: TQRImage;
    QRImage1: TQRImage;
    QRLabel12: TQRLabel;
    QRLabel18: TQRLabel;
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8490R: TGA8490R;

implementation

uses GA1900T, mUtils;

{$R *.DFM}

procedure TGA8490R.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  With GA1900S do
  begin
    if not CDSetReport.Eof then
    begin
      case rg_1.ItemIndex of
         3 :  // 영문재직증명서
            begin
              //발행일자를 찍는다
              QRLabelDate.Caption
              := StrToMMM(FormatDateTime('m',DTP1.Date))
               + FormatDateTime('. d,  yyyy',DTP1.Date);
              //영문명을 찍는다
              QRLabelNM.Caption :=  CDSetReport.FieldByName('ENG_NM').AsString;
              //생일을찍는다
                 //주민등록번호를 생년월일로 변환한다.
                 sBirth := CDSetReport.FieldByName('SSN').AsString;
                 Insert('19', sBirth, 0);
                 Delete(sBirth, 9, 7);
              QRLabelBirth.Caption
                :=   StrToMMM(FormatDateTime('m', StrToDate2(sBirth)))
                   + FormatDateTime('. d,  yyyy', StrToDate2(sBirth));
              //영문직종을 찍는다
              QRLabelEJoptype.Caption := StrToAorAN(CDSetReport.FieldByName('Lu_JOBTYPE_ENM').AsString);
              //입사일을 찍는다
              QRLabelIndate.Caption
             :=   StrToMMM(FormatDateTime('m',StrToDate2(CDSetReport.FieldByName('IN_DTE').AsString)))
                + FormatDateTime('. d,  yyyy',StrToDate2(CDSetReport.FieldByName('IN_DTE').AsString))
                + '.';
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

procedure TGA8490R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8490R := nil;
   Action := caFree;
end;

end.
