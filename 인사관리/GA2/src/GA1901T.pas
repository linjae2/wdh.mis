//------------------------------------------------------------------------------
// 프로그램명 : 교육연구부 증명서인쇄(GA1901S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA1901T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Inifiles,
   StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, Db, DBClient, DBCtrls, ADODB;

type
   TGA1901S = class(TForm)
      Panel2: TPanel;
      bbt_close: TBitBtn;
      rg_1: TRadioGroup;
      DS1: TDataSource;
      bbt_print: TBitBtn;
      bbt_preview: TBitBtn;
      Panel1: TPanel;
      StatusBar1: TStatusBar;
      Memo1: TMemo;
      GroupBox1: TGroupBox;
      Label4: TLabel;
      Label5: TLabel;
      Label6: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      Label15: TLabel;
      Label10: TLabel;
      Label17: TLabel;
      Label9: TLabel;
      Label18: TLabel;
      Label20: TLabel;
      dbed_EJobtype: TDBEdit;
      ed_EJobtype: TEdit;
      dbed_NM: TDBEdit;
      dbed_ENM: TDBEdit;
      dbed_SSN: TDBEdit;
      dbed_3: TDBEdit;
      dbed_From: TDBEdit;
      dbed_11: TDBEdit;
      dbed_To: TDBEdit;
      dbed_Jobtype: TDBEdit;
      dbed_Lu_DEPT_CD: TDBEdit;
      dbed_POSRK: TDBEdit;
      ed_ID: TEdit;
      ed_NM: TEdit;
      med_date: TMaskEdit;
      ed_EDEPT: TEdit;
      dbed_Eposrk: TDBEdit;
      ed_Jobtype: TEdit;
      ed_POSRK: TEdit;
      ed_Lu_DEPT_CD: TEdit;
      Panel3: TPanel;
      Label1: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Label16: TLabel;
      DTP1: TDateTimePicker;
      EditDeal: TEdit;
      EditUse: TEdit;
      Ed_no: TEdit;
      CDSet1: TADOQuery;
      CDSet1ID: TStringField;
      CDSet1NM: TStringField;
      CDSet1ENG_NM: TStringField;
      CDSet1HANMUN_NM: TStringField;
      CDSet1SSN: TStringField;
      CDSet1JOBTYPE_CD: TStringField;
      CDSet1POSRK_CD: TStringField;
      CDSet1IN_DTE: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1SUSPN_FROM: TStringField;
      CDSet1SUSPN_TO: TStringField;
      CDSet1RET_DTE: TStringField;
      CDSet1Lu_DEPT_CD: TStringField;
      CDSet1Lu_POSRK_CD: TStringField;
      CDSet1Lu_EPOSRK: TStringField;
      CDSet1Lu_JOBTYPE_ENM: TStringField;
      CDSet1Lu_JOBTYPE_CD: TStringField;
      btn_find: TButton;
      CDSet1DEPT_ENGNM: TStringField;
    Pn_4: TPanel;
    Label19: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    ed_1: TEdit;
    ed_2: TEdit;
    ed_3: TEdit;
    Edit_ADDR: TEdit;
    CDjuso: TADOQuery;
    CDjusoZIPNM: TStringField;
    CDjusoADDR: TStringField;
      procedure bbt_closeClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_printClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure rg_1Click(Sender: TObject);
      procedure ed_IDKeyPress(Sender: TObject; var Key: Char);
      procedure ed_NMKeyPress(Sender: TObject; var Key: Char);
      procedure btn_findClick(Sender: TObject);
   private
      { Private declarations }
      CurYear: string;
      GaIni: TIniFile;
   public
      { Public declarations }
   end;

var
   GA1901S: TGA1901S;

implementation

uses GA8481B, GA7490B, GADMCOT, mUtils, GA1001T, GA8500B;

{$R *.DFM}

procedure TGA1901S.bbt_closeClick(Sender: TObject);
begin
   GA1901S.Close;
   GA1901S.Free;
end;

procedure TGA1901S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA1901S := nil;
   Action := caFree;
end;

procedure TGA1901S.bbt_printClick(Sender: TObject);
var
   Year, Month, Day: word;
   sDay, sBirth, sEBirth, sSex, sFromDate, sEFromDate, sEToDate,
   sToDate, sCurDate, sPlanDate, sCaption: string;
   sString : String;
begin
   if dbed_NM.Text = '' then
   begin
      ShowMessage('성명이나 개인번호로 먼저 조회를 하십시오.');
      ed_NM.SetFocus;
      Exit;
   end;

   if Ed_no.Text = '' then
   begin
      ShowMessage('증명번호를 입력하십시요.');
      Ed_no.SetFocus;
      Exit;
   end;
   //메모초기화
   Memo1.Clear;

   // 발행일자를 얻는다.(년도,월, 일)
   DecodeDate(DTP1.Date, Year, Month, Day);
   // 발행일자 영문
   sDay := StrToMMMM(IntToStr(Month)) + '  ' + IntToStr(Day) + ', '
      + IntToStr(Year);
   //주민등록번호를 생년월일로 변환한다.(한글은 두자리 차지)
   sBirth := dbed_SSN.Text;
   if Trim(dbed_SSN.Text) <> '' then
   begin
      Insert('19', sBirth, 0);
      Insert('년 ', sBirth, 5);
      Insert('월 ', sBirth, 10);
      Insert('일', sBirth, 15);
   end;
   Delete(sBirth, 17, 7);
   //영문 생일로 변환한다.
   sEBirth := StrToMMMM(Copy(CDSet1.FieldByName('SSN').Value, 3, 2))
      + '  ' + Copy(CDSet1.FieldByName('SSN').Value, 5, 2)
      + ', ' + '19' + Copy(CDSet1.FieldByName('SSN').Value, 1, 2);
   //영문 성별 구분을 주민번호로 부터 변환한다.
   if Copy(CDSet1.FieldByName('SSN').Value, 7, 1) = '1' then
      sSex := 'Male'
   else
      sSex := 'Female';
   //수련시작일자 (영문)
   if Trim(CDSet1.FieldByName('IN_DTE').Text) <> '' then
   begin
      sEFromDate := StrToMMMM(Copy(CDSet1.FieldByName('IN_DTE').Value, 5, 2))
         + ' ' + Copy(CDSet1.FieldByName('IN_DTE').Value, 7, 2) + ', '
         + Copy(CDSet1.FieldByName('IN_DTE').Value, 1, 4);
   end;
   if Trim(CDSet1.FieldByName('RET_DTE').Text) <> '' then
   begin
      //수련종료일자 (영문)
      sEToDate := StrToMMMM(Copy(CDSet1.FieldByName('RET_DTE').Value, 5, 2))
         + ' ' + Copy(CDSet1.FieldByName('RET_DTE').Value, 7, 2) + ', '
         + Copy(CDSet1.FieldByName('RET_DTE').Value, 1, 4);
   end;

   //입사일자를 얻는다.(한글은 두자리 차지)
   if Trim(dbed_From.Text) <> '' then
   begin
      sFromDate := dbed_From.Text;
      Insert('년 ', sFromDate, 5);
      Insert('월 ', sFromDate, 10);
      Insert('일 부터', sFromDate, 15);
   end;
   //퇴직일자를 얻는다.(한글은 두자리 차지)
   if Trim(dbed_To.Text) <> '' then
   begin
      sToDate := dbed_To.Text;
      Insert('년 ', sToDate, 5);
      Insert('월 ', sToDate, 10);
      Insert('일 까지', sToDate, 15);
   end;
   //현재재직일자를 얻는다.(한글은 두자리 차지)
   sCurDate := DateToStr2(DTP1.Date);
   Insert('년 ', sCurDate, 5);
   Insert('월 ', sCurDate, 10);
   Insert('일 현재까지', sCurDate, 15);
   //수료예정일자를 얻는다.(한글은 두자리 차지)
   sPlanDate := med_date.Text;
   Insert('년 ', sPlanDate, 5);
   Insert('월 ', sPlanDate, 10);
   Insert('일 수료예정', sPlanDate, 15);

   // 인쇄물을 선택하여 인쇄
   case rg_1.ItemIndex of
      -1: //선택되지 않았을때
         begin
            ShowMessage('출력물을 선택하십시요.');
            Exit;
         end;
      0: // 재직증명서

         begin
            if (Trim(CDSet1.FieldByName('RET_DTE').AsString) <> '') then
            begin
               ShowMessage('퇴직자입니다.');
               Exit;
            end;
            if (Trim(CDSet1.FieldByName('SUSPN_FROM').Text) <> '') then
            begin
               ShowMessage('휴직자입니다.');
               Exit;
            end;

            Screen.Cursor := crHourGlass; //모래시계시작
            GA8481R := TGA8481R.create(Application);
            GA8481R.QuickRep1.PreviewInitialState := wsMaximized;
            Screen.Cursor := crDefault; //모래시계끝
            //증명번호를 찍는다
            GA8481R.QRLabelNO.Caption := '제 ' + Ed_no.Text + ' 호';
            //증명서 제목을 찍는다
            GA8481R.QRLabelT.Caption := '재 직 증 명 서';
            //발행일자를 찍는다
            GA8481R.QRLabelYYYY.Caption := IntToStr(Year);
            GA8481R.QRLabelMM.Caption := IntToStr(Month);
            GA8481R.QRLabelDD.Caption := IntToStr(Day);
            //소속을 찍는다
            GA8481R.QRLabelDept.Caption := ed_Lu_DEPT_CD.Text;
            //성명을 찍는다
            GA8481R.QRLabelNM.Caption := dbed_NM.Text;
            //직종을 찍는다
            GA8481R.QRLabelJobtype.Caption := ed_Jobtype.Text;
            //취급자를 찍는다
            GA8481R.QRLabelDeal.Caption := EditDeal.Text;
            //용도를 찍는다
            GA8481R.QRLabelUse.Caption := EditUse.Text;
            //직급을 찍는다
            GA8481R.QRLabelPosrk.Caption := ed_POSRK.Text;
            //생년월일을 찍는다
            GA8481R.QRLabelSSN.Caption := sBirth;
            //재직기간을 찍는다
            GA8481R.QRLabelFrom.Caption := sFromDate;
            GA8481R.QRLabelTo.Caption := sCurDate;
            //증명내용을 찍는다
            GA8481R.QRLabelKind.Caption := '위와 같이 재직 중임을 증명함.';
            //프리뷰 또는 인쇄 실행
            if (Sender as TBitBtn).Tag = 1 then
               GA8481R.QuickRep1.Print
            else if (Sender as TBitBtn).Tag = 2 then
               GA8481R.QuickRep1.Preview;
            //GA8481R.QuickRep1.preview;
            GA8481R.Close;
         end;
      1: // 수련증명서
         begin
            if (Trim(CDSet1.FieldByName('RET_DTE').AsString) = '') then
            begin
               ShowMessage('재직자입니다.');
               Exit;
            end;


            Screen.Cursor := crHourGlass; //모래시계시작
            GA8481R := TGA8481R.create(Application);
            GA8481R.QuickRep1.PreviewInitialState := wsMaximized;
            Screen.Cursor := crDefault; //모래시계끝
            //증명번호를 찍는다
            GA8481R.QRLabelNO.Caption := '제 ' + Ed_no.Text + ' 호';
            //증명서 제목을 찍는다
            if (CDSet1.FieldByName('JOBTYPE_CD').Value = '14') or
               (CDSet1.FieldByName('JOBTYPE_CD').Value = '91') or
               (CDSet1.FieldByName('JOBTYPE_CD').Value = '93') or
               (CDSet1.FieldByName('JOBTYPE_CD').Value = '97') then
            begin
               GA8481R.QRLabelT.Caption := '경 력 증 명 서';
            end
            else
            begin
               GA8481R.QRLabelT.Caption := '수 련 증 명 서';
            end;
            //발행일자를 찍는다
            GA8481R.QRLabelYYYY.Caption := IntToStr(Year);
            GA8481R.QRLabelMM.Caption := IntToStr(Month);
            GA8481R.QRLabelDD.Caption := IntToStr(Day);

            //소속을 찍는다 (2007-01-23 김숙영 선생님 요청 R9003, R0035 인원에 대해서는 강제적으로 보라매 소속으로 찍어달라.)
            if CDSet1.FieldByName('ID').Value = 'R9003' then
            begin
                GA8481R.QRLabelDept.Caption := '보라매병원 치과보철과';
            end
            else if CDSet1.FieldByName('ID').Value = 'R0035' then
            begin
                GA8481R.QRLabelDept.Caption := '보라매병원 치주과';
            end
            else
            begin
                GA8481R.QRLabelDept.Caption := ed_Lu_DEPT_CD.Text;
            end;
            //성명을 찍는다
            GA8481R.QRLabelNM.Caption := dbed_NM.Text;
            //직종을 찍는다
            GA8481R.QRLabelJobtype.Caption := ed_Jobtype.Text;
            //취급자를 찍는다
            GA8481R.QRLabelDeal.Caption := EditDeal.Text;
            //용도를 찍는다
            GA8481R.QRLabelUse.Caption := EditUse.Text;
            //직급을 찍는다
            GA8481R.QRLabelPosrk.Caption := ed_POSRK.Text;
            //생년월일을 찍는다
            GA8481R.QRLabelSSN.Caption := sBirth;
            //재직기간을 찍는다
            GA8481R.QRLabelFrom.Caption := sFromDate;
            GA8481R.QRLabelTo.Caption := sToDate;
            //증명내용을 찍는다
            if (CDSet1.FieldByName('JOBTYPE_CD').Value = '14') or
               (CDSet1.FieldByName('JOBTYPE_CD').Value = '91') or
               (CDSet1.FieldByName('JOBTYPE_CD').Value = '93') or
               (CDSet1.FieldByName('JOBTYPE_CD').Value = '97') then
            begin
               GA8481R.QRLabelKind.Caption := '위와 같이 재직하였음을 증명함.';
            end
            else
            begin
               GA8481R.QRLabelKind.Caption := '위와 같이 수련하였음을 증명함.';
            end;
            //프리뷰 또는 인쇄 실행
            if (Sender as TBitBtn).Tag = 1 then
               GA8481R.QuickRep1.Print
            else if (Sender as TBitBtn).Tag = 2 then
               GA8481R.QuickRep1.Preview;
            GA8481R.Close;
         end;
      2: // 수련예정증명서
         begin
            if (Trim(CDSet1.FieldByName('RET_DTE').AsString) <> '') then
            begin
               ShowMessage('퇴직자입니다.');
               Exit;
            end;
            if (Trim(CDSet1.FieldByName('SUSPN_FROM').AsString) <> '') then
            begin
               ShowMessage('휴직자입니다.');
               Exit;
            end;
            if (Trim(med_date.Text) = '') then
            begin
               ShowMessage('수료예정일을 입력하세요.');
               med_date.SetFocus;
               Exit;
            end;


            Screen.Cursor := crHourGlass; //모래시계시작
            GA8481R := TGA8481R.create(Application);
            GA8481R.QuickRep1.PreviewInitialState := wsMaximized;
            Screen.Cursor := crDefault; //모래시계끝
            //증명번호를 찍는다
            GA8481R.QRLabelNO.Caption := '제 ' + Ed_no.Text + ' 호';
            //증명서 제목을 찍는다
            GA8481R.QRLabelT.Caption := '수 련(예정) 증 명 서';
            //발행일자를 찍는다
            GA8481R.QRLabelYYYY.Caption := IntToStr(Year);
            GA8481R.QRLabelMM.Caption := IntToStr(Month);
            GA8481R.QRLabelDD.Caption := IntToStr(Day);
            //소속을 찍는다
            GA8481R.QRLabelDept.Caption := ed_Lu_DEPT_CD.Text;
            //성명을 찍는다
            GA8481R.QRLabelNM.Caption := dbed_NM.Text;
            //직종을 찍는다
            GA8481R.QRLabelJobtype.Caption := ed_Jobtype.Text;
            //취급자를 찍는다
            GA8481R.QRLabelDeal.Caption := EditDeal.Text;
            //용도를 찍는다
            GA8481R.QRLabelUse.Caption := EditUse.Text;
            //직급을 찍는다
            GA8481R.QRLabelPosrk.Caption := ed_POSRK.Text;
            //생년월일을 찍는다
            GA8481R.QRLabelSSN.Caption := sBirth;
            //재직기간을 찍는다
            GA8481R.QRLabelFrom.Caption := sFromDate;
            GA8481R.QRLabelTo.Caption := sPlanDate;
            //증명내용을 찍는다
            GA8481R.QRLabelKind.Caption := '위와 같이 수료예정임을 증명함.';
            //프리뷰 또는 인쇄 실행
            if (Sender as TBitBtn).Tag = 1 then
               GA8481R.QuickRep1.Print
            else if (Sender as TBitBtn).Tag = 2 then
               GA8481R.QuickRep1.Preview;
            GA8481R.Close;
         end;
      3: // 영문인턴재직증명서
         begin
            if (Trim(CDSet1.FieldByName('ENG_NM').AsString) = '') then
            begin
               ShowMessage('영문명이 없습니다.');
               dbed_ENM.SetFocus;
               Exit;
            end;
            if (Trim(CDSet1.FieldByName('RET_DTE').AsString) <> '') then
            begin
               ShowMessage('퇴직자입니다.');
               Exit;
            end;
            if (Trim(CDSet1.FieldByName('SUSPN_FROM').AsString) <> '') then
            begin
               ShowMessage('휴직자입니다.');
               Exit;
            end;


            Screen.Cursor := crHourGlass; //모래시계시작
            GA7490R := TGA7490R.create(Application);
            GA7490R.QuickRep1.PreviewInitialState := wsMaximized;
            Screen.Cursor := crDefault; //모래시계끝
            GA7490R.QRLabelT.Caption := 'CERTIFICATE OF EMPLOYMENT';
            //증서번호를 찍는다.
            GA7490R.QRLabelCERTI_NO.Caption := 'NO. ' + Ed_no.Text;
            //성명을 찍는다.
            GA7490R.QRLabelENGNM.Caption := dbed_ENM.Text + ' (' +
               CDSet1.FieldByName('NM').Value + ')';
            //생일을 찍는다
            GA7490R.QRLabelSSN.Caption := sEBirth;
            //성별을 찍는다.
            GA7490R.QRLabelSEX.Caption := sSex;
            //발행일자를 찍는다
            GA7490R.QRLabelDAY.Caption := sDay;
            //내용을 찍는다
            sCaption := ' This is to certify that the above mentioned person has been serving as an '
               + 'intern at the Seoul National University Dental Hospital since ' + sEFromDate
               + '.';
            //편집하기 위해 메모에 넣는다.
            Memo1.Lines.Strings[0] := sCaption;
            //레이블에 증면내용을 찍는다.
            GA7490R.QRLabel01.Caption := Memo1.Lines.Strings[0];
            GA7490R.QRLabel02.Caption := Memo1.Lines.Strings[1];
            GA7490R.QRLabel03.Caption := Memo1.Lines.Strings[2];
            GA7490R.QRLabel04.Caption := Memo1.Lines.Strings[3];
            //프리뷰 또는 인쇄 실행
            if (Sender as TBitBtn).Tag = 1 then
               GA7490R.QuickRep1.Print
            else if (Sender as TBitBtn).Tag = 2 then
               GA7490R.QuickRep1.Preview;
            GA7490R.Close;
         end;
      4: // 영문레지던트재직증명서
         begin
            if (Trim(CDSet1.FieldByName('ENG_NM').AsString) = '') then
            begin
               ShowMessage('영문명이 없습니다.');
               dbed_ENM.SetFocus;
               Exit;
            end;
            if (Trim(CDSet1.FieldByName('RET_DTE').AsString) <> '') then
            begin
               ShowMessage('퇴직자입니다.');
               Exit;
            end;
            if (Trim(CDSet1.FieldByName('SUSPN_FROM').AsString) <> '') then
            begin
               ShowMessage('휴직자입니다.');
               Exit;
            end;
            if (Trim(dbed_Eposrk.Text) = '') then
            begin
               ShowMessage('직급이 없습니다.');
               dbed_Eposrk.SetFocus;
               Exit;
            end;
            if (Trim(ed_EDEPT.Text) = '') then
            begin
               ShowMessage('영문부서명이 없습니다.');
               ed_EDEPT.SetFocus;
               Exit;
            end;


            Screen.Cursor := crHourGlass; //모래시계시작
            GA7490R := TGA7490R.create(Application);
            GA7490R.QuickRep1.PreviewInitialState := wsMaximized;
            Screen.Cursor := crDefault; //모래시계끝
            GA7490R.QRLabelT.Caption := 'CERTIFICATE OF EMPLOYMENT';
            //증서번호를 찍는다.
            GA7490R.QRLabelCERTI_NO.Caption := 'NO. ' + Ed_no.Text;
            //성명을 찍는다.
            GA7490R.QRLabelENGNM.Caption := dbed_ENM.Text + ' (' +
               CDSet1.FieldByName('NM').Value + ')';
            //생일을 찍는다
            GA7490R.QRLabelSSN.Caption := sEBirth;
            //성별을 찍는다.
            GA7490R.QRLabelSEX.Caption := sSex;
            //발행일자를 찍는다
            GA7490R.QRLabelDAY.Caption := sDay;
            //내용을 찍는다
            sCaption := ' This is to certify that the above mentioned person has been serving as a '
               + dbed_Eposrk.Text + ' in Department of ' + ed_EDEPT.Text
               + ' at the Seoul National University Dental Hospital since '
               + sEFromDate + '.';
            //편집하기 위해 메모에 넣는다.
            Memo1.Lines.Strings[0] := sCaption;
            //레이블에 증면내용을 찍는다.
            GA7490R.QRLabel01.Caption := Memo1.Lines.Strings[0];
            GA7490R.QRLabel02.Caption := Memo1.Lines.Strings[1];
            GA7490R.QRLabel03.Caption := Memo1.Lines.Strings[2];
            GA7490R.QRLabel04.Caption := Memo1.Lines.Strings[3];
            //프리뷰 또는 인쇄 실행
            if (Sender as TBitBtn).Tag = 1 then
               GA7490R.QuickRep1.Print
            else if (Sender as TBitBtn).Tag = 2 then
               GA7490R.QuickRep1.Preview;
            GA7490R.Close;
         end;
      5: // 영문전임의재직증명서
         begin
            if (Trim(CDSet1.FieldByName('ENG_NM').AsString) = '') then
            begin
               ShowMessage('영문명이 없습니다.');
               dbed_ENM.SetFocus;
               Exit;
            end;
            if (Trim(CDSet1.FieldByName('RET_DTE').AsString) <> '') then
            begin
               ShowMessage('퇴직자입니다.');
               Exit;
            end;
            if (Trim(CDSet1.FieldByName('SUSPN_FROM').AsString) <> '') then
            begin
               ShowMessage('휴직자입니다.');
               Exit;
            end;
            if (Trim(ed_EDEPT.Text) = '') then
            begin
               ShowMessage('영문부서명이 없습니다.');
               ed_EDEPT.SetFocus;
               Exit;
            end;


            Screen.Cursor := crHourGlass; //모래시계시작
            GA7490R := TGA7490R.create(Application);
            GA7490R.QuickRep1.PreviewInitialState := wsMaximized;
            Screen.Cursor := crDefault; //모래시계끝
            GA7490R.QRLabelT.Caption := 'CERTIFICATE OF EMPLOYMENT';
            //증서번호를 찍는다.
            GA7490R.QRLabelCERTI_NO.Caption := 'NO. ' + Ed_no.Text;
            //성명을 찍는다.
            GA7490R.QRLabelENGNM.Caption := dbed_ENM.Text + ' (' +
               CDSet1.FieldByName('NM').Value + ')';
            //생일을 찍는다
            GA7490R.QRLabelSSN.Caption := sEBirth;
            //성별을 찍는다.
            GA7490R.QRLabelSEX.Caption := sSex;
            //발행일자를 찍는다
            GA7490R.QRLabelDAY.Caption := sDay;
            //내용을 찍는다
            sCaption := ' This is to certify that the above mentioned person has been working as a fellow '
               + 'in Department of ' + ed_EDEPT.Text
               + ' at the Seoul National University Dental Hospital since '
               + sEFromDate + '.';
            //편집하기 위해 메모에 넣는다.
            Memo1.Lines.Strings[0] := sCaption;
            //레이블에 증면내용을 찍는다.
            GA7490R.QRLabel01.Caption := Memo1.Lines.Strings[0];
            GA7490R.QRLabel02.Caption := Memo1.Lines.Strings[1];
            GA7490R.QRLabel03.Caption := Memo1.Lines.Strings[2];
            GA7490R.QRLabel04.Caption := Memo1.Lines.Strings[3];
            //프리뷰 또는 인쇄 실행
            if (Sender as TBitBtn).Tag = 1 then
               GA7490R.QuickRep1.Print
            else if (Sender as TBitBtn).Tag = 2 then
               GA7490R.QuickRep1.Preview;
            GA7490R.Close;
         end;
      6: // 영문인턴 수련 증명서
         begin
            if (Trim(CDSet1.FieldByName('ENG_NM').AsString) = '') then
            begin
               ShowMessage('영문명이 없습니다.');
               dbed_ENM.SetFocus;
               Exit;
            end;
            if (Trim(CDSet1.FieldByName('RET_DTE').AsString) = '') then
            begin
               ShowMessage('재직자입니다.');
               Exit;
            end;
            Screen.Cursor := crHourGlass; //모래시계시작
            GA7490R := TGA7490R.create(Application);
            GA7490R.QuickRep1.PreviewInitialState := wsMaximized;


            Screen.Cursor := crDefault; //모래시계끝
            GA7490R.QRLabelT.Caption := 'CERTIFICATE OF INTERNSHIP TRAINING';
            //증서번호를 찍는다.
            GA7490R.QRLabelCERTI_NO.Caption := 'NO. ' + Ed_no.Text;
            //성명을 찍는다.
            GA7490R.QRLabelENGNM.Caption := dbed_ENM.Text + ' (' +
               CDSet1.FieldByName('NM').Value + ')';
            //생일을 찍는다
            GA7490R.QRLabelSSN.Caption := sEBirth;
            //성별을 찍는다.
            GA7490R.QRLabelSEX.Caption := sSex;
            //발행일자를 찍는다
            GA7490R.QRLabelDAY.Caption := sDay;
            //의과계 인턴, 치과 인턴구분
            if (Trim(CDSet1.FieldByName('JOBTYPE_CD').AsString) = '16') then
            begin
               //치과 인턴 내용을 찍는다
               sCaption := ' This is to certify that the above mentioned person has received '
                  + 'internship training at the Seoul National University Dental Hospital from '
                  + sEFromDate + ' to ' + sEToDate + '.';
            end
            else
            begin
               //내용을 찍는다
               sCaption := ' This is to certify that the above mentioned person has received rotating '
                  + 'internship training at the Seoul National University Dental Hospital from '
                  + sEFromDate + ' to ' + sEToDate + '.';
            end;
            //편집하기 위해 메모에 넣는다.
            Memo1.Lines.Strings[0] := sCaption;
            //레이블에 증면내용을 찍는다.
            GA7490R.QRLabel01.Caption := Memo1.Lines.Strings[0];
            GA7490R.QRLabel02.Caption := Memo1.Lines.Strings[1];
            GA7490R.QRLabel03.Caption := Memo1.Lines.Strings[2];
            GA7490R.QRLabel04.Caption := Memo1.Lines.Strings[3];
            //프리뷰 또는 인쇄 실행
            if (Sender as TBitBtn).Tag = 1 then
               GA7490R.QuickRep1.Print
            else if (Sender as TBitBtn).Tag = 2 then
               GA7490R.QuickRep1.Preview;
            GA7490R.Close;
         end;
      7: // 영문레지던트수련증명서
         begin
            if (Trim(CDSet1.FieldByName('ENG_NM').AsString) = '') then
            begin
               ShowMessage('영문명이 없습니다.');
               dbed_ENM.SetFocus;
               Exit;
            end;
            if (Trim(CDSet1.FieldByName('RET_DTE').AsString) = '') then
            begin
               ShowMessage('재직자입니다.');
               Exit;
            end;
            if (ed_EDEPT.Text = '') then
            begin
               ShowMessage('영문부서명이 없습니다.');
               ed_EDEPT.SetFocus;
               Exit;
            end;


            Screen.Cursor := crHourGlass; //모래시계시작
            GA7490R := TGA7490R.create(Application);
            GA7490R.QuickRep1.PreviewInitialState := wsMaximized;
            Screen.Cursor := crDefault; //모래시계끝
            GA7490R.QRLabelT.Caption := 'CERTIFICATE OF RESIDENCY TRAINING';
            //증서번호를 찍는다.
            GA7490R.QRLabelCERTI_NO.Caption := 'NO. ' + Ed_no.Text;
            //성명을 찍는다.
            GA7490R.QRLabelENGNM.Caption := dbed_ENM.Text + ' (' +
               CDSet1.FieldByName('NM').Value + ')';
            //생일을 찍는다
            GA7490R.QRLabelSSN.Caption := sEBirth;
            //성별을 찍는다.
            GA7490R.QRLabelSEX.Caption := sSex;
            //발행일자를 찍는다
            GA7490R.QRLabelDAY.Caption := sDay;
            //내용을 찍는다
            sCaption := ' This is to certify that the above mentioned person has received residency '
               + 'training in Department of ' + ed_EDEPT.Text
               + ' at the Seoul National University Dental Hospital from '
               + sEFromDate + ' to ' + sEToDate + '.';
            //편집하기 위해 메모에 넣는다.
            Memo1.Lines.Strings[0] := sCaption;
            //레이블에 증면내용을 찍는다.
            GA7490R.QRLabel01.Caption := Memo1.Lines.Strings[0];
            GA7490R.QRLabel02.Caption := Memo1.Lines.Strings[1];
            GA7490R.QRLabel03.Caption := Memo1.Lines.Strings[2];
            GA7490R.QRLabel04.Caption := Memo1.Lines.Strings[3];
            //프리뷰 또는 인쇄 실행
            if (Sender as TBitBtn).Tag = 1 then
               GA7490R.QuickRep1.Print
            else if (Sender as TBitBtn).Tag = 2 then
               GA7490R.QuickRep1.Preview;
            GA7490R.Close;
         end;
      8: // 영문전임의경력증명서
         begin
            if (Trim(CDSet1.FieldByName('ENG_NM').AsString) = '') then
            begin
               ShowMessage('영문명이 없습니다.');
               dbed_ENM.SetFocus;
               Exit;
            end;
            if (Trim(CDSet1.FieldByName('RET_DTE').AsString) = '') then
            begin
               ShowMessage('재직자입니다.');
               Exit;
            end;
            if (ed_EDEPT.Text = '') then
            begin
               ShowMessage('영문부서명이 없습니다.');
               ed_EDEPT.SetFocus;
               Exit;
            end;


            Screen.Cursor := crHourGlass; //모래시계시작
            GA7490R := TGA7490R.create(Application);
            GA7490R.QuickRep1.PreviewInitialState := wsMaximized;
            Screen.Cursor := crDefault; //모래시계끝
            GA7490R.QRLabelT.Caption := 'CERTIFICATE OF CAREER';
            //증서번호를 찍는다.
            GA7490R.QRLabelCERTI_NO.Caption := 'NO. ' + Ed_no.Text;
            //성명을 찍는다.
            GA7490R.QRLabelENGNM.Caption := dbed_ENM.Text + ' (' +
               CDSet1.FieldByName('NM').Value + ')';
            //생일을 찍는다
            GA7490R.QRLabelSSN.Caption := sEBirth;
            //성별을 찍는다.
            GA7490R.QRLabelSEX.Caption := sSex;
            //발행일자를 찍는다
            GA7490R.QRLabelDAY.Caption := sDay;
            //내용을 찍는다
            sCaption := ' This is to certify that the above mentioned person has served as a fellow '
               + 'in Department of ' + ed_EDEPT.Text
               + 'at the Seoul National University Dental Hospital '
               + 'from ' + sEFromDate + ' to ' + sEToDate + '.';
            //편집하기 위해 메모에 넣는다.
            Memo1.Lines.Strings[0] := sCaption;
            //레이블에 증면내용을 찍는다.
            GA7490R.QRLabel01.Caption := Memo1.Lines.Strings[0];
            GA7490R.QRLabel02.Caption := Memo1.Lines.Strings[1];
            GA7490R.QRLabel03.Caption := Memo1.Lines.Strings[2];
            GA7490R.QRLabel04.Caption := Memo1.Lines.Strings[3];
            //프리뷰 또는 인쇄 실행
            if (Sender as TBitBtn).Tag = 1 then
               GA7490R.QuickRep1.Print
            else if (Sender as TBitBtn).Tag = 2 then
               GA7490R.QuickRep1.Preview;
            GA7490R.Close;
         end;
      9: // 영문수련증명서(기타)
         begin
            if (Trim(CDSet1.FieldByName('ENG_NM').AsString) = '') then
            begin
               ShowMessage('영문명이 없습니다.');
               dbed_ENM.SetFocus;
               Exit;
            end;
            if (Trim(CDSet1.FieldByName('RET_DTE').AsString) = '') then
            begin
               ShowMessage('재직자입니다.');
               Exit;
            end;
            if (ed_EJobtype.Text = '') then
            begin
               ShowMessage('영문직종명이 없습니다.');
               ed_EJobtype.SetFocus;
               Exit;
            end;
            if (ed_EDEPT.Text = '') then
            begin
               ShowMessage('영문부서명이 없습니다.');
               ed_EDEPT.SetFocus;
               Exit;
            end;


            Screen.Cursor := crHourGlass; //모래시계시작
            GA7490R := TGA7490R.create(Application);
            GA7490R.QuickRep1.PreviewInitialState := wsMaximized;
            Screen.Cursor := crDefault; //모래시계끝
            GA7490R.QRLabelT.Caption := 'CERTIFICATE OF CAREER';
            //증서번호를 찍는다.
            GA7490R.QRLabelCERTI_NO.Caption := 'NO. ' + Ed_no.Text;
            //성명을 찍는다.
            GA7490R.QRLabelENGNM.Caption := dbed_ENM.Text + ' (' +
               CDSet1.FieldByName('NM').Value + ')';
            //생일을 찍는다
            GA7490R.QRLabelSSN.Caption := sEBirth;
            //성별을 찍는다.
            GA7490R.QRLabelSEX.Caption := sSex;
            //발행일자를 찍는다
            GA7490R.QRLabelDAY.Caption := sDay;
            //내용을 찍는다
            sCaption := ' This is to certify that the above mentioned person has served as '
               + StrToAorAN(ed_EJobtype.Text)
               + ' in Department of ' + ed_EDEPT.Text
               + ' at the Seoul National University Dental Hospital '
               + 'from ' + sEFromDate + ' to ' + sEToDate + '.';
            //편집하기 위해 메모에 넣는다.
            Memo1.Lines.Strings[0] := sCaption;
            //레이블에 증면내용을 찍는다.
            GA7490R.QRLabel01.Caption := Memo1.Lines.Strings[0];
            GA7490R.QRLabel02.Caption := Memo1.Lines.Strings[1];
            GA7490R.QRLabel03.Caption := Memo1.Lines.Strings[2];
            GA7490R.QRLabel04.Caption := Memo1.Lines.Strings[3];
            //프리뷰 또는 인쇄 실행
            if (Sender as TBitBtn).Tag = 1 then
               GA7490R.QuickRep1.Print
            else if (Sender as TBitBtn).Tag = 2 then
               GA7490R.QuickRep1.Preview;
            GA7490R.Close;
         end;
      10: // 영문재직증명서(기타)
         begin
            if (Trim(CDSet1.FieldByName('ENG_NM').AsString) = '') then
            begin
               ShowMessage('영문명이 없습니다.');
               dbed_ENM.SetFocus;
               Exit;
            end;
            if (Trim(CDSet1.FieldByName('RET_DTE').AsString) <> '') then
            begin
               ShowMessage('퇴직자입니다.');
               Exit;
            end;
            if (Trim(CDSet1.FieldByName('SUSPN_FROM').AsString) <> '') then
            begin
               ShowMessage('휴직자입니다.');
               Exit;
            end;
            if (ed_EJobtype.Text = '') then
            begin
               ShowMessage('영문직종명이 없습니다.');
               ed_EJobtype.SetFocus;
               Exit;
            end;
            if (ed_EDEPT.Text = '') then
            begin
               ShowMessage('영문부서명이 없습니다.');
               ed_EDEPT.SetFocus;
               Exit;
            end;


            Screen.Cursor := crHourGlass; //모래시계시작
            GA7490R := TGA7490R.create(Application);
            GA7490R.QuickRep1.PreviewInitialState := wsMaximized;
            Screen.Cursor := crDefault; //모래시계끝
            GA7490R.QRLabelT.Caption := 'CERTIFICATE OF EMPLOYMENT';
            //증서번호를 찍는다.
            GA7490R.QRLabelCERTI_NO.Caption := 'NO. ' + Ed_no.Text;
            //성명을 찍는다.
            GA7490R.QRLabelENGNM.Caption := dbed_ENM.Text + ' (' +
               CDSet1.FieldByName('NM').Value + ')';
            //생일을 찍는다
            GA7490R.QRLabelSSN.Caption := sEBirth;
            //성별을 찍는다.
            GA7490R.QRLabelSEX.Caption := sSex;
            //발행일자를 찍는다
            GA7490R.QRLabelDAY.Caption := sDay;
            //내용을 찍는다
            sCaption := ' This is to certify that the above mentioned person has been serving as '
               + StrToAorAN(ed_EJobtype.Text)
               + ' in Department of ' + ed_EDEPT.Text
               + ' at the Seoul National University Dental Hospital since '
               + sEFromDate + '.';
            //편집하기 위해 메모에 넣는다.
            Memo1.Lines.Strings[0] := sCaption;
            //레이블에 증면내용을 찍는다.
            GA7490R.QRLabel01.Caption := Memo1.Lines.Strings[0];
            GA7490R.QRLabel02.Caption := Memo1.Lines.Strings[1];
            GA7490R.QRLabel03.Caption := Memo1.Lines.Strings[2];
            GA7490R.QRLabel04.Caption := Memo1.Lines.Strings[3];
            //프리뷰 또는 인쇄 실행
            if (Sender as TBitBtn).Tag = 1 then
               GA7490R.QuickRep1.Print
            else if (Sender as TBitBtn).Tag = 2 then
               GA7490R.QuickRep1.Preview;
            GA7490R.Close;
         end;

     11: // 군전공의 국외여행 추천서
         begin
            Pn_4.Visible :=true ;
            Screen.Cursor := crHourGlass; //모래시계시작
            GA8500R := TGA8500R.create(Application);
            GA8500R.QuickRep1.PreviewInitialState := wsMaximized;
            Screen.Cursor := crDefault; //모래시계끝
            //증명번호를 찍는다
            GA8500R.QRLabelNO.Caption := '제 ' + Ed_no.Text + ' 호';
            GA8500R.QRLabelT.Caption := '군 전공의 국외여행 추천서';
            //발행일자를 찍는다

            GA8500R.QRLabelYYYY.Caption := IntToStr(Year);
            GA8500R.QRLabelMM.Caption := IntToStr(Month);
            GA8500R.QRLabelDD.Caption := IntToStr(Day);

            //성명을 찍는다
            GA8500R.QRLabelNM.Caption := dbed_NM.Text;
            //직종을 찍는다
 //           GA8500R.QRLabelJobtype.Caption := ed_Jobtype.Text;
            //취급자를 찍는다
            GA8500R.QRLabelDeal.Caption := EditDeal.Text;
            //직급을 찍는다
            GA8500R.QRLabelJobtype.Caption := ed_POSRK.Text;
            //주민번호을 찍는다
            GA8500R.QRLabelSSN.Caption := copy(dbed_SSN.Text,1,6) +'-'+copy(dbed_SSN.Text,7,7);

            GA1901S.CDjuso.SQL.Clear;

            sString := ' SELECT  b.ZIPNM,(''''+a.ADDR) ADDR        '
                      +' FROM  GAINSAMT a,GAZIPNOT b               '
                      +' WHERE a.ADDR_ZIP *=b.ZIPCODE              '
                      +' AND   a.ID =  ' + '''' + Trim(ed_ID.text) + ''' ';

            GA1901S.CDjuso.SQL.Text := sString;
            GA1901S.CDjuso.Open;

             Screen.Cursor := crDefault;

            Edit_ADDR.Text := GA1901S.CDjuso.FieldByName('ZIPNM').AsString + GA1901S.CDjuso.FieldByName('ADDR').AsString ;
            GA8500R.QRLabelDept.Caption := Edit_ADDR.Text;

            GA8500R.QR_1.Caption  := ed_1.text;
            GA8500R.QR_2.Caption  := ed_2.text;
            GA8500R.QR_3.Caption  := ed_3.text;
             //프리뷰 또는 인쇄 실행
            if (Sender as TBitBtn).Tag = 1 then
               GA8500R.QuickRep1.Print
            else if (Sender as TBitBtn).Tag = 2 then
               GA8500R.QuickRep1.Preview;
            GA8500R.Close;
         end;

   end;
   try
      GaIni := TIniFile.Create('..\cfg\GA.INI');

      if not GaIni.SectionExists('PRINTNUMBER') then
      begin
         GaIni.WriteString('PRINTNUMBER', 'PRINT', Ed_no.Text);
      end
      else
      begin
         GaIni.WriteString('PRINTNUMBER', 'PRINT', Ed_no.Text);
      end;
   finally
      GaIni.Free;
   end;
end;

procedure TGA1901S.FormShow(Sender: TObject);
var
   i: Integer;
   Number_String, Number_String2: string;
begin
   try
      // 현재날짜로 세팅
      GADMCOS.CDSet_Sysdate.Active := False;
      GADMCOS.CDSet_Sysdate.Active := True;
      DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      CurYear := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString;
      GADMCOS.CDSet_Sysdate.Active := False;

      GaIni := TIniFile.Create('..\cfg\GA.INI');

      if not GaIni.SectionExists('PRINTNUMBER') then
      begin
         GaIni.WriteString('PRINTNUMBER', 'PRINT', '');
      end
      else
      begin

         Number_String := GaIni.ReadString('PRINTNUMBER', 'PRINT', '');
         if Trim(Number_String) <> '' then
         begin
            i := StrToInt(Copy(Number_String, 4, 4)) + 1;
            Number_String2 := Replace(Format('%4s', [IntToStr(i)]), ' ', '0');

            if Copy(CurYear, 3, 2) = Copy(Number_String, 1, 2) then
               Ed_no.Text := Copy(Number_String, 1, 2) + '-' + Number_String2
            else
               Ed_no.Text := Copy(CurYear, 3, 2) + '-0001';
         end
         else
         begin
            Ed_no.Text := Copy(CurYear, 3, 2) + '-0001';
         end;
      end;
   finally
      GAINI.Free;
   end;
end;

procedure TGA1901S.rg_1Click(Sender: TObject);
begin
   //우선 열고 지운다.
   Ed_no.Clear;
   ed_EDEPT.Clear;
   ed_EJobtype.Clear;
   med_date.Clear;
   ed_Jobtype.Clear;
   ed_POSRK.Clear;
   ed_Lu_DEPT_CD.Clear;
   ed_ID.SetFocus;

   case rg_1.ItemIndex of
      11 :
           Pn_4.Visible := True
    else
           Pn_4.Visible := false ;
   end;

end;

procedure TGA1901S.ed_IDKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Trim(ed_ID.Text) = '' then
      begin
         ShowMessage('개인번호를 입력후 Enter 키를 누르세요');
         ed_ID.SetFocus;
         exit;
      end
      else
         begin
         ed_1.text :='';
         ed_2.text :='';
         ed_3.text :='';
         btn_findClick(Sender);
         end;
   end;
end;

procedure TGA1901S.ed_NMKeyPress(Sender: TObject; var Key: Char);
var
   sString: string;
begin
   if (Key = #13) then
   begin
      if (Length(Trim(ed_NM.Text)) = 0) then
      begin
         ShowMessage('성명을 입력한 후 Enter 키를 누르십시오.');
         ed_NM.SetFocus;
         exit;
      end;

      try
         Screen.Cursor := crHourGlass;

         //----------------------------------------------------------------------
         // Description	: 직원뷰를 조회한다
         // Relational Table: GAINSAMV
         //----------------------------------------------------------------------
         GA1001S := TGA1001S.Create(Self);
         GA1001S.CDSetnm.Close;
         GA1001S.CDSetnm.SQL.Clear;
         sString := ' SELECT A.ID, A.NM, A.SSN, A.JOBTYPE_CD, A.POSRK_CD, A.DEPT_CD, A.RET_DTE '
            + ' FROM GAINSAMT A, GBSALBCT B '
            + ' WHERE A.NM LIKE ''%' + Trim(ed_NM.Text) + '%'' '
            + '   AND A.ID *= B.ID  '
            + '   AND B.JOBTYPE1_CD = ''2'' ';
         //                 +' AND JOBTYPE_CD = ''16'' '
                          //+' AND POSRK_CD IN (''15'', ''22'', ''23'', ''24'', ''25'')';

         GA1001S.CDSetnm.SQL.Text := sString;
         GA1001S.CDSetnm.Open;

         if GA1001S.CDSetnm.IsEmpty then
         begin
            ShowMessage('동일명이 없습니다 !');
            GA1001S.Free;
            Exit;
         end;

         //동명이인이 없을경우 조회한다
         if (GA1001S.CDSetnm.RecordCount = 1) then
         begin
            ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
            ed_NM.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
            GA1001S.Free;
            btn_findClick(Sender);
            Exit;
         end;
         //동명이인이 있을 경우 화면을 띄운다
         if GA1001S.ShowModal = mrOk then
         begin
            ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
            ed_NM.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
            GA1001S.Free;
            btn_findClick(Sender);
            Exit;
         end;

      finally
         Screen.Cursor := crDefault;
      end;
   end;
end;

procedure TGA1901S.btn_findClick(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      ed_Jobtype.Text := '';
      ed_POSRK.Text := '';
      ed_EJobtype.Text := '';
      ed_Lu_DEPT_CD.Text := '';

      if rg_1.ItemIndex < 0 then
      begin
         ShowMessage('출력물을 선택하십시요.');
         Exit;
      end;

      with CDSet1 do
      begin
         Sql.Clear;
         Sql.Add('  SELECT A.*,B.DEPT_ENGNM FROM ( ');
         Sql.Add('  SELECT ID, NM, SSN, JOBTYPE_CD,	POSRK_CD,	DEPT_CD, RET_DTE, ');
         Sql.Add('          SUSPN_FROM, SUSPN_TO, IN_DTE, ENG_NM, HANMUN_NM ');
         Sql.Add('   FROM GAINSAMT ');
         Sql.Add('   WHERE ID LIKE ''' + Trim(ed_ID.Text) + '%'' ');
         Sql.Add('   UNION ');
         Sql.Add('   SELECT ID, NM, SSN, JOBTYPE_CD,	 '''' POSRK_CD,  DEPT_CD, RET_DTE, ');
         Sql.Add('     '''' SUSPN_FROM, '''' SUSPN_TO, IN_DTE,  ENG_NM, HANMUN_NM  ');
         Sql.Add('   FROM GAINSABT ');
         Sql.Add('   WHERE ID LIKE ''' + Trim(ed_ID.Text) + '%'' ) A, CCDEPART B ');
         Sql.Add('   WHERE A.DEPT_CD *= B.DEPT_CD ');
         Open;
      end;

      if (CDSet1.RecordCount < 1) then
      begin
         ShowMessage('해당개인번호를 가진 직원이 없습니다.');
         Exit;
      end;

      ed_EDEPT.Text := CDSet1.FieldByName('DEPT_ENGNM').AsString;

      if CDSet1.FieldByName('JOBTYPE_CD').AsString <> '' then
      begin
         if (CDSet1.FieldByName('JOBTYPE_CD').AsString <> '14') and
            (CDSet1.FieldByName('JOBTYPE_CD').AsString <> '15') and
            (CDSet1.FieldByName('JOBTYPE_CD').AsString <> '16') and
            (CDSet1.FieldByName('JOBTYPE_CD').AsString <> '80') and
            (CDSet1.FieldByName('JOBTYPE_CD').AsString <> '91') and
            (CDSet1.FieldByName('JOBTYPE_CD').AsString <> '92') and
            (CDSet1.FieldByName('JOBTYPE_CD').AsString <> '95') and
            (CDSet1.FieldByName('JOBTYPE_CD').AsString <> '96') and
            (CDSet1.FieldByName('JOBTYPE_CD').AsString <> '97') and
            (CDSet1.FieldByName('JOBTYPE_CD').AsString <> 'Z01') and
            (CDSet1.FieldByName('JOBTYPE_CD').AsString <> 'Z03') and
            (CDSet1.FieldByName('JOBTYPE_CD').AsString <> 'Z04') then
            //if (s_INSA_CLS = '1') and
            // (Not (CDSet1.FieldByName('JOBTYPE_CD').AsInteger in [14,15,16,80,91,92,95,96,97])) then
         begin
            //CDSet1.Active:= False;
            //EP1.SelectRPC.Params.ParamByName('iID').Value := '';
            //CDSet1.Active := True;
            //ShowMessage('사용권한이 없습니다 !');
            //Exit;
         end;
      end;

      case rg_1.ItemIndex of
         0: // 재직증명서
            begin
               if (Trim(CDSet1.FieldByName('RET_DTE').Text) <> '') then
               begin
                  ShowMessage('퇴직자입니다.');
                  //우선 열고 지운다.
                  Exit;
               end;
               if (Trim(CDSet1.FieldByName('SUSPN_FROM').Text) <> '') then
               begin
                  ShowMessage('휴직자입니다.');
                  //우선 열고 지운다.
                  Exit;
               end;
            end;
         1: // 퇴직증명서
            begin
               if (Trim(CDSet1.FieldByName('RET_DTE').Text) = '') then
               begin
                  ShowMessage('재직자입니다.');
                  //우선 열고 지운다.
                  Exit;
               end;
            end;
         2: // 수료예정증명서
            begin
               if (Trim(CDSet1.FieldByName('RET_DTE').Text) <> '') then
               begin
                  ShowMessage('퇴직자입니다.');
                  //우선 열고 지운다.
                  Exit;
               end;
               if (Trim(CDSet1.FieldByName('SUSPN_FROM').Text) <> '') then
               begin
                  ShowMessage('휴직자입니다.');
                  //우선 열고 지운다.
                  Exit;
               end;
            end;
         3: // 영문인턴재직증명서
            begin
               begin
                  if (Trim(CDSet1.FieldByName('ENG_NM').Text) = '') then
                  begin
                     ShowMessage('영문명이 없습니다.');
                     Exit;
                  end;
                  if (Trim(CDSet1.FieldByName('RET_DTE').Text) <> '') then
                  begin
                     ShowMessage('퇴직자입니다.');
                     Exit;
                  end;
                  if (Trim(CDSet1.FieldByName('SUSPN_FROM').Text) <> '') then
                  begin
                     ShowMessage('휴직자입니다.');
                     Exit;
                  end;
               end;
            end;
         4: // 영문레지던트재직증명서
            begin
               if (Trim(CDSet1.FieldByName('ENG_NM').Text) = '') then
               begin
                  ShowMessage('영문명이 없습니다.');
                  Exit;
               end;
               if (Trim(CDSet1.FieldByName('RET_DTE').Text) <> '') then
               begin
                  ShowMessage('퇴직자입니다.');
                  Exit;
               end;
               if (Trim(CDSet1.FieldByName('SUSPN_FROM').Text) <> '') then
               begin
                  ShowMessage('휴직자입니다.');
                  Exit;
               end;
            end;
         5: // 영문전임의재직증명서
            begin
               if (Trim(CDSet1.FieldByName('ENG_NM').Text) = '') then
               begin
                  ShowMessage('영문명이 없습니다.');
                  Exit;
               end;
               if (Trim(CDSet1.FieldByName('RET_DTE').Text) <> '') then
               begin
                  ShowMessage('퇴직자입니다.');
                  Exit;
               end;
               if (Trim(CDSet1.FieldByName('SUSPN_FROM').Text) <> '') then
               begin
                  ShowMessage('휴직자입니다.');
                  Exit;
               end;
            end;
         6: // 영문인턴수련증명서
            begin
               begin
                  if (Trim(CDSet1.FieldByName('ENG_NM').Text) = '') then
                  begin
                     ShowMessage('영문명이 없습니다.');
                     Exit;
                  end;
                  if (Trim(CDSet1.FieldByName('RET_DTE').Text) = '') then
                  begin
                     ShowMessage('재직자입니다.');
                     Exit;
                  end;
               end;
            end;
         7: // 영문레지던트수련증명서
            begin
               if (Trim(CDSet1.FieldByName('ENG_NM').Text) = '') then
               begin
                  ShowMessage('영문명이 없습니다.');
                  Exit;
               end;
               if (Trim(CDSet1.FieldByName('RET_DTE').Text) = '') then
               begin
                  ShowMessage('재직자입니다.');
                  Exit;
               end;
            end;
         8: // 영문전임의경력증명서
            begin
               if (Trim(CDSet1.FieldByName('ENG_NM').Text) = '') then
               begin
                  ShowMessage('영문명이 없습니다.');
                  Exit;
               end;
               if (Trim(CDSet1.FieldByName('RET_DTE').Text) = '') then
               begin
                  ShowMessage('재직자입니다.');
                  Exit;
               end;
            end;
         9: // 영문수련증명서 (기타)
            begin
               if (Trim(CDSet1.FieldByName('ENG_NM').Text) = '') then
               begin
                  ShowMessage('영문명이 없습니다.');
                  Exit;
               end;
               if (Trim(CDSet1.FieldByName('RET_DTE').Text) = '') then
               begin
                  ShowMessage('재직자입니다.');
                  Exit;
               end;
               if (Trim(ed_EJobtype.Text) = '') then
               begin
                  ShowMessage('영문 직종명이 없습니다.');
                  Exit;
               end;
               if (Trim(ed_EDEPT.Text) = '') then
               begin
                  ShowMessage('영문 부서명이 없습니다.');
                  Exit;
               end;
            end;
         10: // 영문재직증명서(기타)
            begin
               if (Trim(CDSet1.FieldByName('ENG_NM').Text) = '') then
               begin
                  ShowMessage('영문명이 없습니다.');
                  Exit;
               end;
               if (Trim(CDSet1.FieldByName('RET_DTE').Text) <> '') then
               begin
                  ShowMessage('퇴직자입니다.');
                  Exit;
               end;
               if (Trim(CDSet1.FieldByName('SUSPN_FROM').Text) <> '') then
               begin
                  ShowMessage('휴직자입니다.');
                  Exit;
               end;
               if (Trim(ed_EJobtype.Text) = '') then
               begin
                  ShowMessage('영문 직종명이 없습니다.');
                  Exit;
               end;
               if (Trim(ed_EDEPT.Text) = '') then
               begin
                  ShowMessage('영문 부서명이 없습니다.');
                  Exit;
               end;
            end;
      end;

      if Trim(CDSet1.FieldByName('JOBTYPE_CD').AsString) <> '' then
      begin
         //if (CDSet1.FieldByName('JOBTYPE_CD').AsInteger in [14,91,97]) then
         if (CDSet1.FieldByName('JOBTYPE_CD').AsString = '14') or
            (CDSet1.FieldByName('JOBTYPE_CD').AsString = '91') or
            (CDSet1.FieldByName('JOBTYPE_CD').AsString = '93') or
            (CDSet1.FieldByName('JOBTYPE_CD').AsString = '97') then
         begin
            ed_Jobtype.Text := '전임의사';
            ed_POSRK.Text := dbed_POSRK.Text;
            ed_EJobtype.Text := dbed_EJobtype.Text;
            ed_Lu_DEPT_CD.Text := dbed_Lu_DEPT_CD.Text;
         end
         else if (CDSet1.FieldByName('JOBTYPE_CD').AsString = 'Z03') then
         begin
            ed_Jobtype.Text := '임상실습생';
            ed_POSRK.Text := dbed_POSRK.Text;
            ed_EJobtype.Text := dbed_EJobtype.Text;
            ed_Lu_DEPT_CD.Text := dbed_Lu_DEPT_CD.Text;
         end
         else
         begin
            ed_Jobtype.Text := '전공의';
            ed_POSRK.Text := dbed_POSRK.Text;
            ed_EJobtype.Text := dbed_EJobtype.Text;
            ed_Lu_DEPT_CD.Text := dbed_Lu_DEPT_CD.Text;
         end;
      end;
   finally
      Screen.Cursor := crDefault;
   end;
end;

end.

