unit GA8480B;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
     QuickRpt, Qrctrls, ExtCtrls, Db, Variants, jpeg;

type
     TGA8480R = class(TForm)
          QuickRep1: TQuickRep;
          PageHeaderBand1: TQRBand;
          QRLabel4: TQRLabel;
          QRLabel2: TQRLabel;
          QRLabel5: TQRLabel;
          QRLabel6: TQRLabel;
          QRLabel7: TQRLabel;
          QRLabel8: TQRLabel;
          QRLabelFrom: TQRLabel;
          QRLabelTo: TQRLabel;
          QRLabelKind: TQRLabel;
          QRLabel12: TQRLabel;
          QRLabel13: TQRLabel;
          QRLabel14: TQRLabel;
          QRLabel15: TQRLabel;
          QRLabelT: TQRLabel;
          QRLabelYYYY: TQRLabel;
          QRLabelMM: TQRLabel;
          QRLabelDD: TQRLabel;
          QRLabelNM: TQRLabel;
          QRLabelJobtype: TQRLabel;
          QRLabelDeal: TQRLabel;
          QRLabelSSN: TQRLabel;
          QRLabelUse: TQRLabel;
          QRImage2: TQRImage;
          DS1: TDataSource;
          QRLabel1: TQRLabel;
          QRLabel3: TQRLabel;
          QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabelDept: TQRLabel;
          procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
          procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
     private
          { Private declarations }
     public
          { Public declarations }
     end;

var
     GA8480R: TGA8480R;

implementation

uses
     GA1900T,
     mUtils
     ;

{$R *.DFM}

procedure TGA8480R.QuickRep1NeedData(Sender: TObject;
     var MoreData: Boolean);
var
     i: integer;
     s: integer;
     F1_String: string;
begin
     with GA1900S do
     begin
          MoreData := False;

          while not CDSetReport.Eof do
          begin
               QRLabelFrom.Caption := '';
               QRLabelTo.Caption := '';
               QRLabel3.Caption := '';
               QRLabel9.Caption := '';
               sFromDate := '';
               sToDate := '';

               // 발행일자를 얻는다.(년도,월, 일)
               DecodeDate(DTP1.Date, Year, Month, Day);
               //주민등록번호를 생년월일로 변환한다.(한글은 두자리 차지)
               ///*sBirth := dbed_SSN.Text;
               if (CDSetReport.FieldByName('SSN').Value <> NULL) then
               begin
                    sBirth := CDSetReport.FieldByName('SSN').Value;
                    if copy(sBirth, 0, 2) >= '50' then
                      Insert('19', sBirth, 0)   // 2023.12.19. 2000년생 강지혜 선생님 입사로 인해 생일 표시 변경
                    else
                      Insert('20', sBirth, 0);
                    Insert('년 ', sBirth, 5);
                    Insert('월 ', sBirth, 10);
                    Insert('일', sBirth, 15);
                    Delete(sBirth, 17, 7);
               end;

               //입사일자를 얻는다.(한글은 두자리 차지)
               ///*sFromDate := dbed_From.Text;
               if ((CheckBox2.Checked = False) and
                    (CheckBox3.Checked = False) and
                    (CheckBox4.Checked = False) and
                    (CheckBox5.Checked = False)) then
               begin
                    if (CDSetReport.FieldByName('IN_DTE').Value <> NULL) then
                    begin
                         sFromDate := CDSetReport.FieldByName('IN_DTE').Value;
                         Insert('년 ', sFromDate, 5);
                         Insert('월 ', sFromDate, 10);
                         Insert('일 부터', sFromDate, 15);
                    end;

                    //퇴직일자를 얻는다.(한글은 두자리 차지)
                    ///*sToDate := dbed_To.Text;
                    if (CDSetReport.FieldByName('RET_DTE').Value <> NULL) then
                    begin
                         sToDate := CDSetReport.FieldByName('RET_DTE').Value;
                         Insert('년 ', sToDate, 5);
                         Insert('월 ', sToDate, 10);
                         Insert('일 까지', sToDate, 15);
                    end;
               end
               else
               begin
                    QRLabelFrom.Caption := '';
                    QRLabelTo.Caption := '';
                    QRLabel3.Caption := '';
                    QRLabel9.Caption := '';
                    sFromDate := '';
                    sToDate := '';

                    //if CheckBox2.Checked = False then QRLabelFrom.Caption := '';
                    //if CheckBox3.Checked = False then QRLabelTo.Caption := '';
                    //if CheckBox4.Checked = False then QRLabel3.Caption := '';
                    //if CheckBox5.Checked = False then QRLabel9.Caption := '';

                    if CheckBox2.Checked = True then
                    begin
                         sFromDate := DateToStr2(In_Dte1.Date);
                         Insert('년 ', sFromDate, 5);
                         Insert('월 ', sFromDate, 10);
                         Insert('일 부터 ', sFromDate, 15);

                         F1_String := DateToStr2(Ret_Dte1.Date);
                         Insert('년 ', F1_String, 5);
                         Insert('월 ', F1_String, 10);
                         Insert('일 까지', F1_String, 15);
                         sFromDate := sFromDate + F1_String;
                    end;
                    if CheckBox3.Checked = True then
                    begin
                         sToDate := DateToStr2(In_Dte2.Date);

                         Insert('년 ', sToDate, 5);
                         Insert('월 ', sToDate, 10);
                         Insert('일 부터 ', sToDate, 15);

                         F1_String := DateToStr2(Ret_Dte2.Date);
                         Insert('년 ', F1_String, 5);
                         Insert('월 ', F1_String, 10);
                         Insert('일 까지', F1_String, 15);
                         sToDate := sToDate + F1_String;
                    end;
               end;

               //현재일자를 얻는다.(한글은 두자리 차지)
               if (DateToStr2(DTP1.Date) = '') then
               begin
                    sCurDate := DateToStr2(DTP1.Date);
                    Insert('년 ', sCurDate, 5);
                    Insert('월 ', sCurDate, 10);
                    Insert('일 현재까지', sCurDate, 15);
               end;

               case rg_1.ItemIndex of
                    0: // 재직증명서
                         begin
                              QRLabelT.Caption := '재 직 증 명 서';
                              //발행일자를 찍는다
                              QRLabelYYYY.Caption := IntToStr(Year);
                              QRLabelMM.Caption := IntToStr(Month);
                              QRLabelDD.Caption := IntToStr(Day);
                              //성명,직종,취급자,용도를 찍는다
                              if CDSetReport.FieldByName('NM').Value <> NULL then
                                   QRLabelNM.Caption := CDSetReport.FieldByName('NM').Value;
                              if CDSetReport.FieldByName('Lu_JOBTYPE_CD').Value <> NULL then
                                   QRLabelJobtype.Caption := CDSetReport.FieldByName('Lu_JOBTYPE_CD').Value;
                              if CDSetReport.FieldByName('Lu_DEPT_CD').Value <> NULL then
                                   QRLabelDept.Caption := CDSetReport.FieldByName('Lu_DEPT_CD').Value;
                              QRLabelDeal.Caption := EditDeal.Text;
                              QRLabelUse.Caption := EditUse.Text;
                              //생년월일을 찍는다
                              QRLabelSSN.Caption := sBirth;
                              //재직기간을 찍는다
                              QRLabelFrom.Caption := sFromDate;
                              QRLabelTo.Caption := sCurDate;
                              //증명내용을 찍는다

                              QRLabelKind.Caption := '위와 같이 재직 중임을 증명함.';
                         end;
                    1: // 퇴직증명서
                         begin
                              QRLabelT.Caption := '퇴 직 증 명 서';
                              //발행일자를 찍는다
                              QRLabelYYYY.Caption := IntToStr(Year);
                              QRLabelMM.Caption := IntToStr(Month);
                              QRLabelDD.Caption := IntToStr(Day);
                              //성명,직종,취급자,용도를 찍는다
                              if CDSetReport.FieldByName('NM').AsString <> NULL then
                                   QRLabelNM.Caption := CDSetReport.FieldByName('NM').AsString;
                              if CDSetReport.FieldByName('Lu_JOBTYPE_CD').AsString <> NULL then
                                   QRLabelJobtype.Caption := CDSetReport.FieldByName('Lu_JOBTYPE_CD').AsString;
                              if CDSetReport.FieldByName('Lu_DEPT_CD').Value <> NULL then
                                   QRLabelDept.Caption := CDSetReport.FieldByName('Lu_DEPT_CD').Value;

                              QRLabelDeal.Caption := EditDeal.Text;
                              QRLabelUse.Caption := EditUse.Text;
                              //생년월일을 찍는다
                              QRLabelSSN.Caption := sBirth;
                              //재직기간을 찍는다
                              QRLabelFrom.Caption := sFromDate;
                              QRLabelTo.Caption := sToDate;
                              //증명내용을 찍는다
                              QRLabelKind.Caption := '위와 같이 재직하였음을 증명함.';
                              //프리뷰실행
                         end;
                    2: // 경력증명서
                         begin
                              QRLabelT.Caption := '경 력 증 명 서';
                              //발행일자를 찍는다
                              QRLabelYYYY.Caption := IntToStr(Year);
                              QRLabelMM.Caption := IntToStr(Month);
                              QRLabelDD.Caption := IntToStr(Day);
                              //성명,직종,취급자,용도를 찍는다
                              if CDSetReport.FieldByName('NM').AsString <> NULL then
                                   QRLabelNM.Caption := CDSetReport.FieldByName('NM').AsString;
                              if CDSetReport.FieldByName('Lu_JOBTYPE_CD').AsString <> NULL then
                                   QRLabelJobtype.Caption := CDSetReport.FieldByName('Lu_JOBTYPE_CD').AsString;
                              if CDSetReport.FieldByName('Lu_DEPT_CD').Value <> NULL then
                                   QRLabelDept.Caption := CDSetReport.FieldByName('Lu_DEPT_CD').Value;

                              QRLabelDeal.Caption := EditDeal.Text;
                              QRLabelUse.Caption := EditUse.Text;
                              //생년월일을 찍는다
                              QRLabelSSN.Caption := sBirth;
                              //재직기간을 찍는다
                              QRLabelFrom.Caption := sFromDate;

                              if (GA1900S.CDSet1.FieldByName('RET_DTE').Value = '') then
                              begin
                                   QRLabelTo.Caption := sCurDate;
                                   QRLabelKind.Caption := '위와 같이 재직 중임을 증명함.';
                              end
                              else
                              begin
                                   QRLabelTo.Caption := sToDate;
                                   QRLabelKind.Caption := '위와 같이 재직하였음을 증명함.';
                              end;

                         end;
               end;
               CDSetReport.Next;
               MoreData := True;
          end;
          //    else
          //    begin
          //      MoreData := False;
          //    end;
     end;
end;

procedure TGA8480R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     GA8480R := nil;
     Action := caFree;
end;

procedure TGA8480R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
       GA1900S.CDSetReport.First;
     //  QRImage2.Enabled :=true;

end;


end.

