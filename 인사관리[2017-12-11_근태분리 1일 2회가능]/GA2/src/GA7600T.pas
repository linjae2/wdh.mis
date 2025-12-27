//------------------------------------------------------------------------------
// 프로그램명 : 수련증명서 인쇄(GA7600S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA7600T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, Db, DBClient, DBCtrls, Grids,
  DBGrids, ADODB, Excels;

type
  TGA7600S = class(TForm)
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    DSnm: TDataSource;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label16: TLabel;
    Label15: TLabel;
    Label18: TLabel;
    rg_1: TRadioGroup;
    rg_2: TRadioGroup;
    Ed_id: TEdit;
    Ed_nm: TEdit;
    MEd_ssn: TMaskEdit;
    bbt_find: TBitBtn;
    DTP1: TDateTimePicker;
    EditDeal: TEdit;
    EditUse: TEdit;
    Ed_no: TEdit;
    ed_ENM: TEdit;
    ed_EDEPT: TEdit;
    Panel5: TPanel;
    Panel3: TPanel;
    CDSet1: TADOQuery;
    CDSet1CERTI_NO: TStringField;
    CDSet1TRA_SBJT: TStringField;
    CDSet1TRA_FIELD: TStringField;
    CDSet1REGIT_NO: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1DOCT_NO: TStringField;
    CDSet1PRO_NO: TStringField;
    CDSet1GIV_DTE: TStringField;
    CDSet1TRA_SDTE: TStringField;
    CDSet1TRA_EDTE: TStringField;
    CDSet1Lu_TRA_SBJT: TStringField;
    CDSet1Lu_E_TRA_SBJT: TStringField;
    CDSet1TRA_CNT: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet2: TADOQuery;
    CDSet2Lu_DEPT_CD: TStringField;
    CDSet2Lu_JOBTYPE_CD: TStringField;
    CDSet2Lu_POSRK_CD: TStringField;
    CDSet2Lu_JOB_CD: TStringField;
    CDSet2ID: TStringField;
    CDSet2NM: TStringField;
    CDSet2ENG_NM: TStringField;
    CDSet2SSN: TStringField;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2JOB_CD: TStringField;
    CDSet2JIK_CD: TStringField;
    CDSet2DEPT_CD: TStringField;
    CDSetnm: TADOQuery;
    CDSetnmLu_JOBTYPE_ENM: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmLu_JOBTYPE_CD: TStringField;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmENG_NM: TStringField;
    CDSetnmHANMUN_NM: TStringField;
    CDSetnmSSN: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmPYSTEP: TStringField;
    CDSetnmJOB_CD: TStringField;
    CDSetnmIN_DTE: TStringField;
    CDSetnmPOSRK_DTE: TStringField;
    CDSetnmOFFI_SDTE: TStringField;
    CDSetnmOFFI_EDTE: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmSUSPN_FROM: TStringField;
    CDSetnmSUSPN_TO: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    Memo1: TMemo;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_printClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Ed_idEnter(Sender: TObject);
    procedure Ed_nmEnter(Sender: TObject);
    procedure MEd_ssnEnter(Sender: TObject);
    procedure DS1DataChange(Sender: TObject; Field: TField);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure rg_2Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btn_EXCELClick(Sender: TObject);
  private
    { Private declarations }
    procedure CDDataSet_CDSet1_Open_Procedure(m_CERTI_NO_FROM,m_CERTI_NO_TO,m_ID,m_SSN,m_YR,m_TRA_SBJT,m_NM : String);
  public
    { Public declarations }
  end;

var
  GA7600S: TGA7600S;

implementation

uses
    GA8481B,
    GA7490B,
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGA7600S.bbt_closeClick(Sender: TObject);
begin
     GA7600S.Close;
     GA7600S.Free;
end;

procedure TGA7600S.FormClose(Sender: TObject; var Action: TCloseAction);
var
 strm1,strm2 : TFileStream;
begin
 // 프로그램 종료시 ListBox의 내용을 MyList.Dat에 저장한다
 strm1 := TFileStream.Create('MyList1.DAT', fmCreate);
 strm1.Free;
 strm2 := TFileStream.Create('MyList2.DAT', fmCreate);
 strm2.Free;

   GA7600S := nil;
   Action := caFree;
end;

procedure TGA7600S.bbt_printClick(Sender: TObject);
var
   Year, Month, Day: word;
   sDay, sBirth, sEBirth, sFromDate, sEFromDate,
   sToDate, sEToDate, sToDate_Plan, sSex :  String;
   sCaption :  String;
begin
   if CDSet1.IsEmpty then
   begin
      ShowMessage('인쇄할 내용이 없습니다.');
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

   Try
     Screen.Cursor := crHourGlass ;//모래시계시작

     // 발행일자를 얻는다.(년도,월, 일)
     DecodeDate(DTP1.Date, Year, Month, Day);
     // 발행일자 영문
     sDay := StrToMMMM(IntToStr(Month)) + '  ' + IntToStr(Day) + ', '
             + IntToStr(Year);
     //주민등록번호를 생년월일로 변환한다.(한글은 두자리 차지)
     sBirth := CDSet1.FieldByName('SSN').Value;
     Insert('19', sBirth, 0);
     Insert('년 ', sBirth, 5);
     Insert('월 ', sBirth, 10);
     Insert('일', sBirth,15);
     Delete(sBirth, 17, 7);
     //영문 생일로 변환한다.
     sEBirth := StrToMMMM(Copy(CDSet1.FieldByName('SSN').Value,3,2))
               + '  ' + Copy(CDSet1.FieldByName('SSN').Value,5,2)
               + ', ' + '19' + Copy(CDSet1.FieldByName('SSN').Value,1,2);

     //영문 성별 구분을 주민번호로 부터 변환한다.
     if Copy(CDSet1.FieldByName('SSN').Value,7,1) = '1' then
       sSex := 'Male'
     else
       sSex := 'Female';

     //수련시작일자를 얻는다.(한글은 두자리 차지)
     if Trim(CDSet1.FieldByName('TRA_SDTE').AsString) = '' then
     begin
       ShowMessage('수련일자를 확인하십시오. !');
       exit;
     end;

     sFromDate := CDSet1.FieldByName('TRA_SDTE').AsString;
     Insert('년 ', sFromDate, 5);
     Insert('월 ', sFromDate, 10);
     Insert('일 부터', sFromDate,15);
     //수련시작일자 (영문)
     sEFromDate := 'from '
                 + StrToMMMM(Copy(CDSet1.FieldByName('TRA_SDTE').AsString,5,2))
                 + ' ' + Copy(CDSet1.FieldByName('TRA_SDTE').AsString,7,2) + ', '
                 + Copy(CDSet1.FieldByName('TRA_SDTE').AsString,1,4)  ;

     if Trim(CDSet1.FieldByName('TRA_EDTE').AsString) = '' then
     begin
       ShowMessage('수련일자를 확인하십시오. !');
       exit;
     end;

     //수련종료일자를 얻는다.(한글은 두자리 차지)
     sToDate := CDSet1.FieldByName('TRA_EDTE').AsString;
     Insert('년 ', sToDate, 5);
     Insert('월 ', sToDate, 10);
     Insert('일 까지', sToDate,15);
     //수련예정일자를 얻는다.(한글은 두자리 차지)
     sToDate_Plan := CDSet1.FieldByName('TRA_EDTE').AsString;
     Insert('년 ', sToDate_Plan, 5);
     Insert('월 ', sToDate_Plan, 10);
     Insert('일 수료예정', sToDate_Plan,15);

     //수련종료일자 (영문)
     sEToDate :=  'to '
                 + StrToMMMM(Copy(CDSet1.FieldByName('TRA_EDTE').AsString,5,2))
                 + ' ' + Copy(CDSet1.FieldByName('TRA_EDTE').AsString,7,2) + ', '
                 + Copy(CDSet1.FieldByName('TRA_EDTE').AsString,1,4) ;

     // 인쇄물을 선택하여 인쇄
     case rg_1.ItemIndex of
     0 : // 한글증명서
        begin
           GA8481R := TGA8481R.create(Application);
           GA8481R.QuickRep1.PreviewInitialState := wsMaximized;
           //증명번호를 찍는다
           GA8481R.QRLabelNO.Caption :=  '제 ' + Ed_no.Text + ' 호';
           //증명서 제목을 찍는다
           if ( CDSet1.FieldByName('TRA_SBJT').Value = '2100' ) then
           begin
              GA8481R.QRLabelT.Caption :=  '경 력 증 명 서';
           end
           else if ( CDSet1.FieldByName('TRA_SBJT').Value = '9100' ) then
           begin
              GA8481R.QRLabelT.Caption :=  '실 습 증 명 서';
           end
           else if ( CDSet1.FieldByName('TRA_SBJT').Value = '9200' ) then
           begin
              GA8481R.QRLabelT.Caption :=  '수 습 증 명 서';
           end
           else if ( CDSet1.FieldByName('TRA_SBJT').Value = '9300' ) then
           begin
              GA8481R.QRLabelT.Caption :=  '위탁교육 확인서';
           end
            else
           begin
              GA8481R.QRLabelT.Caption :=  '수 련 증 명 서';
           end;
           //발행일자를 찍는다
           GA8481R.QRLabelYYYY.Caption :=  IntToStr(Year);
           GA8481R.QRLabelMM.Caption :=  IntToStr(Month);
           GA8481R.QRLabelDD.Caption :=  IntToStr(Day);
           //소속을 찍는다
           GA8481R.QRLabelDept.Caption := CDSet1.FieldByName('TRA_FIELD').AsString;
           //성명을 찍는다
           GA8481R.QRLabelNM.Caption :=  CDSet1.FieldByName('NM').AsString;
           //직종을 찍는다
           GA8481R.QRLabelJobtype.Caption :=  CDSet1.FieldByName('Lu_TRA_SBJT').AsString;
           //직급을 찍는다
           GA8481R.QRLabelPosrk.Caption := '';
           //취급자를 찍는다
           GA8481R.QRLabelDeal.Caption :=  EditDeal.Text;
           //용도를 찍는다
           GA8481R.QRLabelUse.Caption :=  EditUse.Text;
           //생년월일을 찍는다
           GA8481R.QRLabelSSN.Caption :=  sBirth;
           //재직기간을 찍는다
           GA8481R.QRLabelFrom.Caption :=  sFromDate;
           GA8481R.QRLabelTo.Caption :=  sToDate;
           //증명내용을 찍는다
           if ( CDSet1.FieldByName('TRA_SBJT').Value = '2100' ) then
           begin
              GA8481R.QRLabelKind.Caption :=  '위와 같이 재직하였음을 증명함.';
           end
           else if ( CDSet1.FieldByName('TRA_SBJT').Value = '9100' ) then
           begin
              GA8481R.QRLabelKind.Caption :=  '위와 같이 실습하였음을 증명함.';
           end
           else if ( CDSet1.FieldByName('TRA_SBJT').Value = '9200' ) then
           begin
              GA8481R.QRLabelKind.Caption :=  '위와 같이 수습하였음을 증명함.';
           end
           else if ( CDSet1.FieldByName('TRA_SBJT').Value = '9300' ) then
           begin
              GA8481R.QRLabelKind.Caption :=  '위와 같이 교육받았음을 증명함.';
           end
           else
           begin
              GA8481R.QRLabelKind.Caption :=  '위와 같이 수련하였음을 증명함.';
           end;

           //직종직급구분
           if ( CDSet1.FieldByName('TRA_SBJT').Value = '6100' )  then  //치과인턴
           begin
              //직종을 찍는다
              GA8481R.QRLabelJobtype.Caption :=  '전공의';
              //직급을 찍는다
              GA8481R.QRLabelPosrk.Caption := '치과인턴';
           end
           else if ( CDSet1.FieldByName('TRA_SBJT').Value = '6000' )  then  //인턴
           begin
              //직종을 찍는다
              GA8481R.QRLabelJobtype.Caption :=  '전공의';
              //직급을 찍는다
              GA8481R.QRLabelPosrk.Caption := '인턴';
           end
           else if ( CDSet1.FieldByName('TRA_SBJT').Value = '1000' ) or    //군위탁전공의레지던트
                   ( CDSet1.FieldByName('TRA_SBJT').Value = '2000' ) then  //레지던트
           begin
              //직종을 찍는다
              GA8481R.QRLabelJobtype.Caption :=  '전공의';
              //직급을 찍는다
              GA8481R.QRLabelPosrk.Caption := '레지던트';
           end
           else if ( CDSet1.FieldByName('TRA_SBJT').Value = '2100' ) then  //전임의사
           begin
              //직종을 찍는다
              GA8481R.QRLabelJobtype.Caption :=  '전임의사';
              //직급을 찍는다
              GA8481R.QRLabelPosrk.Caption := '';
           end
           else
           begin
              //직종을 찍는다
              GA8481R.QRLabelJobtype.Caption :=  CDSet1.FieldByName('Lu_TRA_SBJT').AsString;
              //직급을 찍는다
              GA8481R.QRLabelPosrk.Caption := '';
           end;

           //위탁교육자일때 교육내용을 찍는다
           if ( CDSet1.FieldByName('TRA_SBJT').Value = '9300' ) then
           begin
              GA8481R.QRLabelCNT.Enabled := True;
              //위탁교육자일때 직급자리에 교육내용을 찍는다
              GA8481R.QRLabelPosrk.Caption := CDSet1.FieldByName('TRA_CNT').AsString;
           end
            else
           begin
              GA8481R.QRLabelCNT.Enabled := False;
           end;

           //프리뷰 실행
           Screen.Cursor := crDefault;
           GA8481R.QuickRep1.Preview;
           GA8481R.Close;
        end;
     1 : // 영문증명서
        begin
           if ( ed_ENM.Text = '' )  then
           begin
              ShowMessage('영문명이 없습니다.');
              ed_ENM.SetFocus;
              Exit;
           end;

           if ( ed_EDEPT.Text = '' )  then
           begin
              ShowMessage('영문부서명이 없습니다.');
              ed_EDEPT.SetFocus;
              Exit;
           end;

           GA7490R := TGA7490R.create(Application);
           //증서번호를 찍는다.
           GA7490R.QRLabelCERTI_NO.Caption := '제 ' + Ed_no.Text + ' 호';
           //성명을 찍는다.
           GA7490R.QRLabelENGNM.Caption := ed_ENM.Text + ' (' +
                                           CDSet1.FieldByName('NM').Value + ')';
           //생일을 찍는다
           GA7490R.QRLabelSSN.Caption := sEBirth;
           //성별을 찍는다.
           GA7490R.QRLabelSEX.Caption := sSex;
           //발행일자를 찍는다
           GA7490R.QRLabelDAY.Caption := sDay;

           //직종구분
           if ( CDSet1.FieldByName('TRA_SBJT').Value = '6100' )  then  //치과인턴
           begin
              //치과 인턴 내용을 찍는다
              GA7490R.QRLabelT.Caption := 'CERTIFICATE OF INTERNSHIP TRAINING';

              sCaption := ' This is to certify that the above mentioned person has received '
                     + 'internship training at the Seoul National University Dental Hospital from '
                     + sEFromDate +' to '+ sEToDate + '.';
           end
           else if ( CDSet1.FieldByName('TRA_SBJT').Value = '6000' )  then  //인턴
           begin
              //내용을 찍는다
              GA7490R.QRLabelT.Caption := 'CERTIFICATE OF INTERNSHIP TRAINING';
              sCaption := ' This is to certify that the above mentioned person has received rotating '
                     + 'internship training at the Seoul National University Dental Hospital from '
                     + sEFromDate +' to '+ sEToDate + '.';
           end
           else if ( CDSet1.FieldByName('TRA_SBJT').Value = '1000' ) or    //군위탁전공의레지던트
                   ( CDSet1.FieldByName('TRA_SBJT').Value = '2000' ) then  //레지던트
           begin
              //내용을 찍는다
              GA7490R.QRLabelT.Caption := 'CERTIFICATE OF RESIDENCY TRAINING';
              sCaption := ' This is to certify that the above mentioned person has received residency '
                     + 'training in Department of ' + ed_EDEPT.Text
                     + ' at the Seoul National University Dental Hospital from '
                     + sEFromDate +' to '+ sEToDate + '.' ;
           end
           else if ( CDSet1.FieldByName('TRA_SBJT').Value = '2100' ) then  //전임의사
           begin
              //내용을 찍는다
              GA7490R.QRLabelT.Caption := 'CERTIFICATE OF CAREER';
              sCaption := ' This is to certify that the above mentioned person has served as a fellow '
                     + 'in Department of '+ ed_EDEPT.Text
                     + 'at the Seoul National University Dental Hospital '
                     + 'from '+ sEFromDate + ' to '+ sEToDate + '.';
           end
           else
           begin
              //내용을 찍는다
              GA7490R.QRLabelT.Caption := 'CERTIFICATE OF CAREER';
              sCaption := ' This is to certify that the above mentioned person has served as '
                     + StrToAorAN(CDSet1.FieldByName('Lu_E_TRA_SBJT').AsString)
                     + ' in Department of '+ ed_EDEPT.Text
                     + ' at the Seoul National University Dental Hospital '
                     + 'from '+ sEFromDate + ' to '+ sEToDate + '.';
           end;

            //레이블에 증면내용을 찍는다.
           GA7490R.QRLabel01.Caption := Memo1.Lines.Strings[0];
           GA7490R.QRLabel02.Caption := Memo1.Lines.Strings[1];
           GA7490R.QRLabel03.Caption := Memo1.Lines.Strings[2];
           GA7490R.QRLabel04.Caption := Memo1.Lines.Strings[3];
           //프리뷰 또는 인쇄 실행

           Screen.Cursor := crDefault;
           GA7490R.QuickRep1.Preview;
           GA7490R.Close;
        end;
     end;

   finally
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA7600S.bbt_findClick(Sender: TObject);
var
 sSSN,sID,sNM,sCERTI_NO_FROM,sCERTI_NO_TO,sTRA_SBJT,sYR : String;
begin
  sSSN := '';
  sID := '';
  sNM := '';
  sCERTI_NO_FROM := '0';
  sCERTI_NO_TO := '99999999';
  sTRA_SBJT := '';
  sYR := '';
  ed_ENM.Text := '';
  ed_EDEPT.Text := '';
  Ed_no.Text := '';
  EditUse.Text := '';

  case rg_2.ItemIndex of
 //개인번호별
  0: begin
      if Ed_id.Text = '' then
      begin
         ShowMessage('개인번호를 입력하세요');
         Ed_id.SetFocus;
         Screen.Cursor := crDefault;
         Exit;
      end;
      sID := Trim(Ed_id.Text);
     end;
 //성명별
  1: begin
      if Ed_nm.Text = '' then
      begin
         ShowMessage('성명을 입력하세요');
         Ed_nm.SetFocus;
         Screen.Cursor := crDefault;
         Exit;
      end;
      sNM := Trim(Ed_nm.Text) + '%';
    end;
 //주민번호별
  2: begin
      if MEd_ssn.Text = '' then
      begin
         ShowMessage('주민등록번호를 입력하세요');
         MEd_ssn.SetFocus;
         Screen.Cursor := crDefault;
         Exit;
      end;
      sSSN := Trim(MEd_ssn.Text);
    end;
  end;

  CDDataSet_CDSet1_Open_Procedure(sCERTI_NO_FROM,sCERTI_NO_TO,sID,sSSN,'','',sNM);

  if CDSet1.IsEmpty then
  begin
    CDSet1.Active := False;
    ShowMessage('조건에 맞는 데이터가 없습니다.');
  end
  else
  begin
       //CDSet1.IndexFieldNames := 'CERTI_NO';
  end;
end;

procedure TGA7600S.FormShow(Sender: TObject);
var
 strm1,strm2 : TFileStream;
begin

   ed_id.SetFocus ;
   // 현재날짜로 세팅
   GADMCOS.CDSet_Sysdate.Active := False;
   GADMCOS.CDSet_Sysdate.Active := True;
   DTP1.Date :=  StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
   GADMCOS.CDSet_Sysdate.Active := False;
end;

procedure TGA7600S.Ed_idEnter(Sender: TObject);
begin
   rg_2.ItemIndex := 0;
end;

procedure TGA7600S.Ed_nmEnter(Sender: TObject);
begin
   rg_2.ItemIndex := 1;
end;

procedure TGA7600S.MEd_ssnEnter(Sender: TObject);
begin
   rg_2.ItemIndex := 2;
end;

procedure TGA7600S.DS1DataChange(Sender: TObject; Field: TField);
begin
  //선택된 레코드가 있는지를 체크
{  if (CDSet1.Active = True) and (CDSet1.RecordCount > 0 ) then
  begin
    if CDSet1.FieldByName('TRA_SBJT').AsString = '인턴' then
    begin
      rg_1.Controls[2].Enabled := True;
      rg_1.Controls[3].Enabled := True;
      rg_1.Controls[0].Enabled := False;
      rg_1.Controls[1].Enabled := False;
      rg_1.Controls[4].Enabled := False;
      rg_1.Controls[5].Enabled := False;
      rg_1.ItemIndex := 2;
    end
    else begin
      //레지던트와 전임의를 수련분야 필드 값의 유무에 의해 구분
      if CDSet1.FieldByName('TRA_FIELD').AsString = '' then
      //수련분야가 없으면 레지던트임.
      begin
        rg_1.Controls[4].Enabled := True;
        rg_1.Controls[5].Enabled := True;
        rg_1.Controls[0].Enabled := False;
        rg_1.Controls[1].Enabled := False;
        rg_1.Controls[2].Enabled := False;
        rg_1.Controls[3].Enabled := False;
        rg_1.ItemIndex := 4;
      end
      //수련분야가 있으면 전임의
      else begin
        rg_1.Controls[0].Enabled := True;
        rg_1.Controls[1].Enabled := True;
        rg_1.Controls[2].Enabled := False;
        rg_1.Controls[3].Enabled := False;
        rg_1.Controls[4].Enabled := False;
        rg_1.Controls[5].Enabled := False;
        rg_1.ItemIndex := 0;
      end;
    end;
    //개인번호가 존재하면 영문이름과 직종을 읽어온다.
    if CDSet1.FieldByName('ID').AsString <> '' then
    begin
      try
        CDSet2.Active := False;
        EP2.SelectRPC.Params.ParamByName('iID').Value :=
           CDSet1.FieldByName('ID').Value;
        CDSet2.Active := True;
        if CDSet2.RecordCount <> 1 then
        begin
          ShowMessage('인사마스터에 개인번호가 존재하지 않음' + #13
                      + '인사 담당자에게 문의하십시요');
          CDSet2.Active := False;
        end
        else begin
          Ed_eng_nm.Text := CDSet2.FieldByName('ENG_NM').Value;
          if Ed_eng_nm.Text = '' then
            Ed_eng_nm.Enabled := True
          else
            Ed_eng_nm.Enabled := False;

          Ed_job_type.Text := CDSet2.FieldByName('Lu_JOBTYPE_CD').AsString;
          if Ed_job_type.Text = '' then
            Ed_job_type.Enabled := True
          else
            Ed_job_type.Enabled := False;
        end;
      except
        ShowMessage('인사정보를 읽기 오류발생 System담당자에게 문의하세요!');
      end;
    end
    else begin
      Ed_eng_nm.Enabled := True;
      Ed_eng_nm.Text := '';
      Ed_job_type.Enabled := True;
      Ed_job_type.Text := '';
    end;
  end;
}
end;

procedure TGA7600S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
  Abort;
end;

procedure TGA7600S.rg_2Click(Sender: TObject);
begin
   case rg_2.ItemIndex of
     0: Ed_id.SetFocus;
     1: Ed_nm.SetFocus;
     2: MEd_ssn.SetFocus;
   end;
end;


procedure TGA7600S.CDDataSet_CDSet1_Open_Procedure(m_CERTI_NO_FROM,m_CERTI_NO_TO,m_ID,m_SSN,m_YR,m_TRA_SBJT,m_NM : String);
begin
  //------------------------------------------------------------------------------+
  //	RPC Name	: gaa_sel_GAFINSHT01					|
  //	Description	: 수료대장테이블을 조회한다.				|
  //	Relational Table: GAFINSHT						|
  //------------------------------------------------------------------------------+
  Try
    Screen.Cursor := crHourGlass;

    With CDSet1 do
    begin
      Sql.Clear;
      Sql.Add('  SELECT * FROM GAFINSHT    ');
      Sql.Add('  WHERE  1   =   1          ');
      if Trim(m_CERTI_NO_FROM) <> '' then
      Sql.Add('     AND	(CERTI_NO 	>= ISNULL(' + '''' + m_CERTI_NO_FROM + ''', CERTI_NO))  ');
      if Trim(m_CERTI_NO_TO) <> '' then
      Sql.Add('     AND	(CERTI_NO 	<= ISNULL(' + '''' + m_CERTI_NO_TO + ''', CERTI_NO))    ');
      if Trim(m_ID) <> '' then
      Sql.Add('     AND	(ISNULL(ID,''NIL'') = ISNULL(' + '''' + m_ID + ''', ISNULL(ID,''NIL''))) ');
      if Trim(m_SSN) <> '' then
      Sql.Add('     AND	(ISNULL(SSN,''NIL'') = ISNULL(' + '''' + m_SSN + ''', ISNULL(SSN,''NIL'')))  ');
      if Trim(m_YR) <> '' then
      Sql.Add('     AND	(ISNULL(SUBSTRING(GIV_DTE,1,4),''NIL'') = ISNULL(' + '''' + m_YR + ''', ISNULL(SUBSTRING(GIV_DTE,1,4),''NIL'')))  ');
      if Trim(m_TRA_SBJT) <> '' then
      Sql.Add('     AND	(ISNULL(TRA_SBJT,''NIL'') = ISNULL(' + '''' + m_TRA_SBJT + ''',ISNULL(TRA_SBJT,''NIL'')))   ');
      if Trim(m_NM) <> '' then
      Sql.Add('     AND	(ISNULL(NM,''NIL'') 		Like ISNULL(' + '''' + m_NM + ''',ISNULL(NM,''NIL'')))        ');

      Open;
    end;
  Finally
       Screen.Cursor := crDefault;
  End;
end;


procedure TGA7600S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F12) then
  begin
       if Memo1.Visible = True then Memo1.Visible := False
       else Memo1.Visible := True;
  end;
end;

procedure TGA7600S.btn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then
    exit;

  AdvExcel1.Connect;
  if not AdvExcel1.Connected  then
  begin
    MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
    Exit;
  end;

  try
    Screen.Cursor := crHourGlass;
//    pl_Wait2.Visible := True;
//    Label17.Caption := '자료변환 중 입니다 !';
    Application.ProcessMessages;

    AdvExcel1.StartTable;

    with CDSet1 do
    begin
      First;
      DisableControls;
      iRow := 1;
      Cnt := 1;

      for iCol := 0 to FieldCount-1 do
      begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
        if (Fields[iCol].tag = 1) or (Fields[iCol].tag = 2) then
        begin
        // Title
          AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
          Inc(Cnt);
        end;
      end;
      iRow := 2;

      First ;
      while not EOF do
      begin
        Cnt := 1;
        for iCol := 0 to FieldCount-1 do
        begin
          if (Fields[iCol].tag <> 1) and (Fields[iCol].tag <> 2) then
          begin
            Continue;
          end;

          if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
          else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
          else
            AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);

          Inc(Cnt);
        end;
        Next;
        iRow := iRow + 1;  //다음 row로 이동
      end;
    end;

  finally
//    pl_Wait2.Visible := False;
    CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;



end.
