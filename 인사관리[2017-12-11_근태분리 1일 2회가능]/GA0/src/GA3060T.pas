//------------------------------------------------------------------------------
// 프로그램명 : 호봉산정(GA3060S)
// 서버명     :
// 개발일자   : 2004.05.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA3060T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, Grids, DBGrids, Buttons, ExtCtrls, Spin, ComCtrls,
  DBGridEH, Db, DBCtrls, ADODB;

type
  TGA3060S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    bbt_print: TBitBtn;
    GroupBox3: TGroupBox;
    Label10: TLabel;
    Label11: TLabel;
    Label13: TLabel;
    DTP3: TDateTimePicker;
    DTP4: TDateTimePicker;
    GroupBox4: TGroupBox;
    Label15: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Edit9: TEdit;
    Edit10: TEdit;
    Label24: TLabel;
    bbt_clear: TBitBtn;
    MkEd1: TMaskEdit;
    MkEd2: TMaskEdit;
    MkEd3: TMaskEdit;
    MkEd4: TMaskEdit;
    Panel12: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    GroupBox2: TGroupBox;
    Label12: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    eDTP5_1: TDateTimePicker;
    eDTP4_1: TDateTimePicker;
    eDTP3_1: TDateTimePicker;
    eDTP2_1: TDateTimePicker;
    eDTP1_1: TDateTimePicker;
    eDTP1: TDateTimePicker;
    med_DTE1: TMaskEdit;
    med_DTE1_1: TMaskEdit;
    Edit11: TEdit;
    Edit12: TEdit;
    ed1: TEdit;
    eDTP2: TDateTimePicker;
    med_DTE2: TMaskEdit;
    med_DTE2_1: TMaskEdit;
    Edit14: TEdit;
    Edit15: TEdit;
    ed2: TEdit;
    eDTP3: TDateTimePicker;
    med_DTE3: TMaskEdit;
    med_DTE3_1: TMaskEdit;
    Edit17: TEdit;
    Edit18: TEdit;
    ed3: TEdit;
    eDTP4: TDateTimePicker;
    med_DTE4: TMaskEdit;
    med_DTE4_1: TMaskEdit;
    Edit20: TEdit;
    Edit21: TEdit;
    ed4: TEdit;
    eDTP5: TDateTimePicker;
    med_DTE5: TMaskEdit;
    med_DTE5_1: TMaskEdit;
    Edit23: TEdit;
    Edit24: TEdit;
    ed5: TEdit;
    med_DTE1_1_1: TMaskEdit;
    med_DTE2_1_1: TMaskEdit;
    med_DTE4_1_1: TMaskEdit;
    med_DTE5_1_1: TMaskEdit;
    med_DTE3_1_1: TMaskEdit;
    med_DTE1_1_1_1: TMaskEdit;
    med_DTE3_1_1_1: TMaskEdit;
    med_DTE4_1_1_1: TMaskEdit;
    med_DTE5_1_1_1: TMaskEdit;
    Panel5: TPanel;
    med_DTE2_1_1_1: TMaskEdit;
    GroupBox5: TGroupBox;
    Bevel2: TBevel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label40: TLabel;
    DTP10: TDateTimePicker;
    ed_1: TEdit;
    ed_3: TEdit;
    ed_6: TEdit;
    ed_2: TMaskEdit;
    ed_4: TMaskEdit;
    ed_5: TMaskEdit;
    ed_8: TMaskEdit;
    RG_1: TRadioButton;
    RG_2: TRadioButton;
    ed_7: TMaskEdit;
    Label41: TLabel;
    ed_NM2: TEdit;
    ed_School: TEdit;
    ed_NM1: TEdit;
    ed_JOBTYPE: TEdit;
    ed_POSRK: TEdit;
    ed_DEPT: TEdit;
    DTP_Brth: TDateTimePicker;
    me_BRTH: TMaskEdit;
    bbt_save: TBitBtn;
    bbt_delete: TBitBtn;
    CDSet1: TADOQuery;
    Label14: TLabel;
    MkEd5: TMaskEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure bbt_clearClick(Sender: TObject);
    procedure eDTP1Change(Sender: TObject);
    procedure eDTP1_1Change(Sender: TObject);
    procedure ed1Exit(Sender: TObject);
    procedure med_DTE1Change(Sender: TObject);
    procedure med_DTE1_1Change(Sender: TObject);
    procedure med_DTE1Exit(Sender: TObject);
    procedure med_DTE1_1Exit(Sender: TObject);
    procedure DTP2Enter(Sender: TObject);
    procedure DTP3Enter(Sender: TObject);
    procedure DTP4Enter(Sender: TObject);
    procedure DTP1CloseUp(Sender: TObject);
    procedure DTP2CloseUp(Sender: TObject);
    procedure DTP3CloseUp(Sender: TObject);
    procedure DTP4CloseUp(Sender: TObject);
    procedure Edit9Change(Sender: TObject);
    procedure ed_1Change(Sender: TObject);
    procedure ed_4Change(Sender: TObject);
    procedure ed_2Change(Sender: TObject);
    procedure ed_5Change(Sender: TObject);
    procedure ed_3Change(Sender: TObject);
    procedure ed_8Change(Sender: TObject);
    procedure ed_8Exit(Sender: TObject);
    procedure DTP10Change(Sender: TObject);
    procedure DTP_BrthChange(Sender: TObject);
    procedure eDTP1Enter(Sender: TObject);
    procedure MkEd1Exit(Sender: TObject);
    procedure MkEd2Exit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure MkEd3Exit(Sender: TObject);
    procedure MkEd4Exit(Sender: TObject);
  private
    { Private declarations }
    procedure School_Term(nTag: Integer);
    procedure total_Exp;
    procedure Perform1;
    procedure Clear_Edit_Box;
    procedure Open_CDSet1_Procedure(SEQ : String);
    procedure DisPlay_Open_Data_Procedure;
    Function  Max_Seq_Return  : String;
    Function F_Inseert_Data( SEQ            ,
                             NAME           ,
                             JOBTYPE_NM     ,
                             DEPT_NM        ,
                             POSRK_NM       ,
                             BIRTH_DAT      ,
                             UNI_SDAT       ,
                             UNI_EDAT       ,
                             UNI_SCHOOL     ,
                             UNI_CNT        ,
                             UNI_TEXT       ,
                             ARM_SDAT       ,
                             ARM_EDAT       ,
                             ARM_CNT        ,
                             ARM_TEXT       ,
                             BFCOM_SDAT1    ,
                             BFCOM_EDAT1    ,
                             BFCOM_DEPT1    ,
                             BFCOM_JOBTP1   : String;
                             BFCOM_AVGM1    : Double;
                             BFCOM_AVAMT1   ,
                             BFCOM_EVAMT1   ,
                             BFCOM_SDAT2    ,
                             BFCOM_EDAT2    ,
                             BFCOM_DEPT2    ,
                             BFCOM_JOBTP2   : String;
                             BFCOM_AVGM2    : Double;
                             BFCOM_AVAMT2   ,
                             BFCOM_EVAMT2   ,
                             BFCOM_SDAT3    ,
                             BFCOM_EDAT3    ,
                             BFCOM_DEPT3    ,
                             BFCOM_JOBTP3   : String;
                             BFCOM_AVGM3    : Double;
                             BFCOM_AVAMT3   ,
                             BFCOM_EVAMT3   ,
                             BFCOM_SDAT4    ,
                             BFCOM_EDAT4    ,
                             BFCOM_DEPT4    ,
                             BFCOM_JOBTP4   : String;
                             BFCOM_AVGM4    : Double;
                             BFCOM_AVAMT4   ,
                             BFCOM_EVAMT4   ,
                             BFCOM_SDAT5    ,
                             BFCOM_EDAT5    ,
                             BFCOM_DEPT5    ,
                             BFCOM_JOBTP5   : String;
                             BFCOM_AVGM5    : Double;
                             BFCOM_AVAMT5   ,
                             BFCOM_EVAMT5   ,
                             USES_EVMT      ,
                             TOT_EVMT       ,
                             JAN_EVMT       ,
                             POSRK_HOBNG    ,
                             EXEC_HOBNG     ,
                             BAL_CLS        ,
                             BAL_DATE       ,
                             NEXT_BAL       : String) : Integer;
    Function F_Update_Data(  SEQ            ,
                             NAME           ,
                             JOBTYPE_NM     ,
                             DEPT_NM        ,
                             POSRK_NM       ,
                             BIRTH_DAT      ,
                             UNI_SDAT       ,
                             UNI_EDAT       ,
                             UNI_SCHOOL     ,
                             UNI_CNT        ,
                             UNI_TEXT       ,
                             ARM_SDAT       ,
                             ARM_EDAT       ,
                             ARM_CNT        ,
                             ARM_TEXT       ,
                             BFCOM_SDAT1    ,
                             BFCOM_EDAT1    ,
                             BFCOM_DEPT1    ,
                             BFCOM_JOBTP1   : String;
                             BFCOM_AVGM1    : Double;
                             BFCOM_AVAMT1   ,
                             BFCOM_EVAMT1   ,
                             BFCOM_SDAT2    ,
                             BFCOM_EDAT2    ,
                             BFCOM_DEPT2    ,
                             BFCOM_JOBTP2   : String;
                             BFCOM_AVGM2    : Double;
                             BFCOM_AVAMT2   ,
                             BFCOM_EVAMT2   ,
                             BFCOM_SDAT3    ,
                             BFCOM_EDAT3    ,
                             BFCOM_DEPT3    ,
                             BFCOM_JOBTP3   : String;
                             BFCOM_AVGM3    : Double;
                             BFCOM_AVAMT3   ,
                             BFCOM_EVAMT3   ,
                             BFCOM_SDAT4    ,
                             BFCOM_EDAT4    ,
                             BFCOM_DEPT4    ,
                             BFCOM_JOBTP4   : String;
                             BFCOM_AVGM4    : Double;
                             BFCOM_AVAMT4   ,
                             BFCOM_EVAMT4   ,
                             BFCOM_SDAT5    ,
                             BFCOM_EDAT5    ,
                             BFCOM_DEPT5    ,
                             BFCOM_JOBTP5   : String;
                             BFCOM_AVGM5    : Double;
                             BFCOM_AVAMT5   ,
                             BFCOM_EVAMT5   ,
                             USES_EVMT      ,
                             TOT_EVMT       ,
                             JAN_EVMT       ,
                             POSRK_HOBNG    ,
                             EXEC_HOBNG     ,
                             BAL_CLS        ,
                             BAL_DATE       ,
                             NEXT_BAL       : String) : Integer;
  public
    { Public declarations }
  end;

var
  GA3060S: TGA3060S;

implementation

uses
    GA8690B,
    mUtils,
    GADMCOT
    ;

{$R *.DFM}

procedure TGA3060S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA3060S := nil;
   Action := caFree;
end;

procedure TGA3060S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA3060S.bbt_printClick(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    GA8690R := TGA8690R.create(Application);

    with GA8690R do
    begin
      QRLabel64.Caption := ed_JOBTYPE.Text;
      QRLabel65.Caption := ed_POSRK.Text;
      QRLabel66.Caption := ed_NM1.Text;
      QRLabel67.Caption := ed_DEPT.Text;
      QRLabel68.Caption := InsertBar(me_BRTH.Text);

      QRLabel71.Caption := ed_School.Text;
      QRLabel72.Caption := Edit9.Text;
      QRLabel73.Caption := Edit10.Text;

      if Length(MkEd3.Text) > 0 then
        QRLabel74.Caption := Copy(MkEd3.Text,1,4) + '년 ' + Copy(MkEd3.Text,5,2) + '월 '+
                                     Copy(MkEd3.Text,7,2) + '일부터 ';
      if Length(MkEd4.Text) > 0 then
        QRLabel74.Caption := GA8690R.QRLabel74.Caption+
                                     Copy(MkEd4.Text,1,4) + '년 ' + Copy(MkEd4.Text,5,2) + '월 '+
                                     Copy(MkEd4.Text,7,2) + '일까지';

      if Length(MkEd1.Text) > 0 then
        QRLabel69.Caption := Copy(MkEd1.Text,1,4) + '년 ' + Copy(MkEd1.Text,5,2) + '월 '+
                                     Copy(MkEd1.Text,7,2) + '일부터'
      else
        QRLabel69.Caption := '';

      if Length(MkEd2.Text) > 0 then
        QRLabel70.Caption := Copy(MkEd2.Text,1,4) + '년 ' + Copy(MkEd2.Text,5,2) + '월 '+
                                     Copy(MkEd2.Text,7,2) + '일까지'
      else
        QRLabel70.Caption := '';

      QRLabel72.Caption := Edit9.Text;

      // 학력1
      if Length(med_DTE1.Text) > 0 then
        QRLabel31.Caption := Copy(med_DTE1.Text,1,4) + '년 ' + Copy(med_DTE1.Text,5,2) + '월 '+
                                     Copy(med_DTE1.Text,7,2) + '일부터'
      else
        QRLabel31.Caption := '';

      if Length(med_DTE1_1.Text) > 0 then
        QRLabel32.Caption := Copy(med_DTE1_1.Text,1,4) + '년 ' + Copy(med_DTE1_1.Text,5,2) + '월 '+
                                     Copy(med_DTE1_1.Text,7,2) + '일까지'
      else
        QRLabel32.Caption := '';


      // 학력2
      if Length(med_DTE2.Text) > 0 then
        QRLabel33.Caption := Copy(med_DTE2.Text,1,4) + '년 ' + Copy(med_DTE2.Text,5,2) + '월 '+
                                     Copy(med_DTE2.Text,7,2) + '일부터'
      else
        QRLabel33.Caption := '';

      if Length(med_DTE2_1.Text) > 0 then
        QRLabel34.Caption := Copy(med_DTE2_1.Text,1,4) + '년 ' + Copy(med_DTE2_1.Text,5,2) + '월 '+
                                     Copy(med_DTE2_1.Text,7,2) + '일까지'
      else
        QRLabel34.Caption := '';

      // 학력3
      if Length(med_DTE3.Text) > 0 then
        Caption := Copy(med_DTE3.Text,1,4) + '년 ' + Copy(med_DTE3.Text,5,2) + '월 '+
                                     Copy(med_DTE3.Text,7,2) + '일부터'
      else
        QRLabel35.Caption := '';

      if Length(med_DTE3_1.Text) > 0 then
        QRLabel36.Caption := Copy(med_DTE3_1.Text,1,4) + '년 ' + Copy(med_DTE3_1.Text,5,2) + '월 '+
                                     Copy(med_DTE3_1.Text,7,2) + '일까지'
      else
        QRLabel36.Caption := '';

      // 학력4
      if Length(med_DTE4.Text) > 0 then
        QRLabel37.Caption := Copy(med_DTE4.Text,1,4) + '년 ' + Copy(med_DTE4.Text,5,2) + '월 '+
                                     Copy(med_DTE4.Text,7,2) + '일부터'
      else
        QRLabel37.Caption := '';

      if Length(med_DTE4_1.Text) > 0 then
        QRLabel38.Caption := Copy(med_DTE4_1.Text,1,4) + '년 ' + Copy(med_DTE4_1.Text,5,2) + '월 '+
                                     Copy(med_DTE4_1.Text,7,2) + '일까지'
      else
        QRLabel38.Caption := '';

      // 학력5
      if Length(med_DTE5.Text) > 0 then
        QRLabel39.Caption := Copy(med_DTE5.Text,1,4) + '년 ' + Copy(med_DTE5.Text,5,2) + '월 '+
                                     Copy(med_DTE5.Text,7,2) + '일부터'
      else
        QRLabel39.Caption := '';

      if Length(med_DTE5_1.Text) > 0 then
        QRLabel40.Caption := Copy(med_DTE5_1.Text,1,4) + '년 ' + Copy(med_DTE5_1.Text,5,2) + '월 '+
                                     Copy(med_DTE5_1.Text,7,2) + '일까지'
      else
        QRLabel40.Caption := '';

      QRLabel41.Caption := Edit11.Text;
      QRLabel42.Caption := Edit14.Text;
      QRLabel43.Caption := Edit17.Text;
      QRLabel44.Caption := Edit20.Text;
      QRLabel45.Caption := Edit23.Text;

      QRLabel46.Caption := Edit12.Text;
      QRLabel47.Caption := Edit15.Text;
      QRLabel48.Caption := Edit18.Text;
      QRLabel49.Caption := Edit21.Text;
      QRLabel50.Caption := Edit24.Text;

      QRLabel51.Caption := Copy(med_DTE1_1_1.Text,1,2) + '년 ' + Copy(med_DTE1_1_1.Text,3,2) + '월 '+
                           Copy(med_DTE1_1_1.Text,5,2) + '일';
      QRLabel52.Caption := Copy(med_DTE2_1_1.Text,1,2) + '년 ' + Copy(med_DTE2_1_1.Text,3,2) + '월 '+
                           Copy(med_DTE2_1_1.Text,5,2) + '일';
      QRLabel53.Caption := Copy(med_DTE3_1_1.Text,1,2) + '년 ' + Copy(med_DTE3_1_1.Text,3,2) + '월 '+
                           Copy(med_DTE3_1_1.Text,5,2) + '일';
      QRLabel54.Caption := Copy(med_DTE4_1_1.Text,1,2) + '년 ' + Copy(med_DTE4_1_1.Text,3,2) + '월 '+
                           Copy(med_DTE4_1_1.Text,5,2) + '일';
      QRLabel55.Caption := Copy(med_DTE5_1_1.Text,1,2) + '년 ' + Copy(med_DTE5_1_1.Text,3,2) + '월 '+
                                   Copy(med_DTE5_1_1.Text,5,2) + '일';

      QRLabel56.Caption := ed1.Text;
      QRLabel57.Caption := ed2.Text;
      QRLabel58.Caption := ed3.Text;
      QRLabel59.Caption := ed4.Text;
      QRLabel60.Caption := ed5.Text;

      QRLabel75.Caption := Copy(med_DTE1_1_1_1.Text,1,2) + '년 ' + Copy(med_DTE1_1_1_1.Text,3,2) + '월 '+
                                   Copy(med_DTE1_1_1_1.Text,5,2) + '일';
      QRLabel76.Caption := Copy(med_DTE2_1_1_1.Text,1,2) + '년 ' + Copy(med_DTE2_1_1_1.Text,3,2) + '월 '+
                                   Copy(med_DTE2_1_1_1.Text,5,2) + '일';
      QRLabel77.Caption := Copy(med_DTE3_1_1_1.Text,1,2) + '년 ' + Copy(med_DTE3_1_1_1.Text,3,2) + '월 '+
                                   Copy(med_DTE3_1_1_1.Text,5,2) + '일';
      QRLabel78.Caption := Copy(med_DTE4_1_1_1.Text,1,2) + '년 ' + Copy(med_DTE4_1_1_1.Text,3,2) + '월 '+
                                   Copy(med_DTE4_1_1_1.Text,5,2) + '일';
      QRLabel79.Caption := Copy(med_DTE5_1_1_1.Text,1,2) + '년 ' + Copy(med_DTE5_1_1_1.Text,3,2) + '월 '+
                                   Copy(med_DTE5_1_1_1.Text,5,2) + '일';

      // 계
      QRLabel61.Caption := Copy(ed_4.Text,1,2) + '년 ' + Copy(ed_4.Text,3,2) + '월 '+
                                   Copy(ed_4.Text,5,2) + '일';

      // 학력인정년수
      QRLabel80.Caption := ed_1.Text;

      // 경력인정년수
      QRLabel84.Caption := Copy(ed_4.Text,1,2) + '년 ' + Copy(ed_4.Text,3,2) + '월 '+
                                   Copy(ed_4.Text,5,2) + '일';

      // 총인정년수
      QRLabel81.Caption := Copy(ed_2.Text,1,2) + '년 ' + Copy(ed_2.Text,3,2) + '월 '+
                                   Copy(ed_2.Text,5,2) + '일';

      // 차기승급년월일
      QRLabel83.Caption := Copy(ed_7.Text,1,4) + '년 ' + Copy(ed_7.Text,5,2) + '월 '+
                                   Copy(ed_7.Text,7,2) + '일';

      // 잔여월수
      QRLabel85.Caption := Copy(ed_5.Text,1,2) + '월 ' + Copy(ed_5.Text,3,2) + '일';

      // 학력인정년수
      QRLabel82.Caption := ed_3.Text;

      // 사정호봉
      QRLabel86.Caption := ed_6.Text;

      // 작성자
      QRLabel87.Caption := ed_NM2.Text;

      Screen.Cursor := crDefault;
      QuickRep1.preview;
      Close;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA3060S.bbt_clearClick(Sender: TObject);
begin
    Clear_Edit_Box;
end;

procedure TGA3060S.eDTP1Change(Sender: TObject);
var
  nTag : Integer;
  myMask1 : TMaskEdit;
  myDTP1 : TDateTimePicker;
begin
  nTag := (Sender as TDateTimePicker).Tag;

  myMask1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag)));
  myDTP1 := TDateTimePicker(FindComponent('eDTP'+IntToStr(nTag)));
  myMask1.Text := DateToStr2(myDTP1.Date);
end;

procedure TGA3060S.eDTP1_1Change(Sender: TObject);
var
  nTag : Integer;
  myMask1_1 : TMaskEdit;
  myDTP1_1 : TDateTimePicker;
begin
  nTag := (Sender as TDateTimePicker).Tag;

  myMask1_1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag) + '_1'));
  myDTP1_1 := TDateTimePicker(FindComponent('eDTP'+IntToStr(nTag) + '_1'));
  myMask1_1.Text := DateToStr2(myDTP1_1.Date);
end;

procedure TGA3060S.ed1Exit(Sender: TObject);
var
  nTag : Integer;
  myMask1,myMask1_1,myMask1_1_1,myMask1_1_1_1: TMaskEdit;
  myDTP1,myDTP1_1 : TDateTimePicker;
begin
  nTag := (Sender as TEdit).Tag;

  myMask1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag)));
  myMask1_1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag) + '_1'));
  myMask1_1_1_1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag) + '_1_1_1'));

  myDTP1 := TDateTimePicker(FindComponent('eDTP'+IntToStr(nTag)));
  myDTP1_1 := TDateTimePicker(FindComponent('eDTP'+IntToStr(nTag) + '_1'));

  School_Term(nTag);
end;

procedure TGA3060S.med_DTE1Change(Sender: TObject);
var
  nTag : Integer;
  myMask1,myMask1_1,myMask1_1_1,myMask1_1_1_1: TMaskEdit;
  myDTP1,myDTP1_1 : TDateTimePicker;
begin
  if (Sender as TMaskEdit).Focused then
    Exit;

  nTag := (Sender as TMaskEdit).Tag;

  myMask1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag)));
  myMask1_1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag) + '_1'));
  myMask1_1_1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag) + '_1_1'));
  myMask1_1_1_1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag) + '_1_1_1'));

  myDTP1 := TDateTimePicker(FindComponent('eDTP'+IntToStr(nTag)));
  myDTP1_1 := TDateTimePicker(FindComponent('eDTP'+IntToStr(nTag) + '_1'));

  myMask1.Text := DateToStr2(myDTP1.Date);
  School_Term(nTag);
end;

procedure TGA3060S.med_DTE1_1Change(Sender: TObject);
var
  nTag : Integer;
  myMask1,myMask1_1,myMask1_1_1,myMask1_1_1_1: TMaskEdit;
  myDTP1,myDTP1_1 : TDateTimePicker;
begin
  if (Sender as TMaskEdit).Focused then
    Exit;

  nTag := (Sender as TMaskEdit).Tag;

  myMask1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag)));
  myMask1_1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag) + '_1'));
  myMask1_1_1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag) + '_1_1'));
  myMask1_1_1_1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag) + '_1_1_1'));

  myDTP1 := TDateTimePicker(FindComponent('eDTP'+IntToStr(nTag)));
  myDTP1_1 := TDateTimePicker(FindComponent('eDTP'+IntToStr(nTag) + '_1'));

  myMask1_1.Text := DateToStr2(myDTP1_1.Date);

  School_Term(nTag);
end;

procedure TGA3060S.med_DTE1Exit(Sender: TObject);
var
  nTag : Integer;
  myMask1,myMask1_1,myMask1_1_1,myMask1_1_1_1: TMaskEdit;
  myDTP1,myDTP1_1 : TDateTimePicker;
begin

  nTag := (Sender as TMaskEdit).Tag;

  myMask1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag)));
  myMask1_1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag) + '_1'));
  myMask1_1_1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag) + '_1_1'));
  myMask1_1_1_1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag) + '_1_1_1'));

  myDTP1 := TDateTimePicker(FindComponent('eDTP'+IntToStr(nTag)));
  myDTP1_1 := TDateTimePicker(FindComponent('eDTP'+IntToStr(nTag) + '_1'));

  if Length(myMask1.Text) = 0 then
  begin
    myMask1_1_1.Clear;
    myMask1_1_1_1.Clear;
  end
  else
    myDTP1.Date := StrToDate2(myMask1.Text);

  School_Term(nTag);
end;

procedure TGA3060S.med_DTE1_1Exit(Sender: TObject);
var
  nTag : Integer;
  myMask1,myMask1_1,myMask1_1_1,myMask1_1_1_1: TMaskEdit;
  myDTP1,myDTP1_1 : TDateTimePicker;
begin
  if (Sender as TMaskEdit).Focused then
    Exit;

  nTag := (Sender as TMaskEdit).Tag;

  myMask1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag)));
  myMask1_1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag) + '_1'));
  myMask1_1_1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag) + '_1_1'));
  myMask1_1_1_1 := TMaskEdit(FindComponent('med_DTE'+IntToStr(nTag) + '_1_1_1'));

  myDTP1 := TDateTimePicker(FindComponent('eDTP'+IntToStr(nTag)));
  myDTP1_1 := TDateTimePicker(FindComponent('eDTP'+IntToStr(nTag) + '_1'));

  if Length(myMask1_1.Text) = 0 then
  begin
    myMask1_1_1.Clear;
    myMask1_1_1_1.Clear;
  end
  else
    myDTP1_1.Date := StrToDate2(myMask1_1.Text);

  School_Term(nTag);
end;

procedure TGA3060S.DTP2Enter(Sender: TObject);
begin
  if Length(MkEd2.Text) = 8 then
    DTP2.Date := StrToDate2(MkEd2.Text);
end;

procedure TGA3060S.DTP3Enter(Sender: TObject);
begin
  if Length(MkEd3.Text) = 8 then
    DTP3.Date := StrToDate2(MkEd3.Text);
end;

procedure TGA3060S.DTP4Enter(Sender: TObject);
begin
  if Length(MkEd4.Text) = 8 then
    DTP4.Date := StrToDate2(MkEd4.Text);
end;

procedure TGA3060S.DTP1CloseUp(Sender: TObject);
var
  i : Integer;
begin
  MkEd1.Text := DateToStr2(dtp1.Date);

  for i := 1 to 5 do
    School_Term(i);
end;

procedure TGA3060S.DTP2CloseUp(Sender: TObject);
var
  i : Integer;
begin
  MkEd2.Text := DateToStr2(dtp2.Date);

  for i := 1 to 5 do
    School_Term(i);
end;

procedure TGA3060S.DTP3CloseUp(Sender: TObject);
begin
  MkEd3.Text := DateToStr2(DTP3.Date);
end;

procedure TGA3060S.DTP4CloseUp(Sender: TObject);
begin
  MkEd4.Text := DateToStr2(DTP4.Date);
end;

procedure TGA3060S.Edit9Change(Sender: TObject);
begin
  ed_1.Text := Edit9.Text;
end;

procedure TGA3060S.ed_1Change(Sender: TObject);
var
  nYY : Integer;
begin
  if Length(ed_1.Text) = 0 then
  begin
    ed_2.Text :=  ed_4.Text;
  end
  else
  begin
    if Length(ed_4.Text) = 0 then
    begin
      if Length(ed_1.Text) = 1 then
        ed_2.Text := '0'+ed_1.Text + '0000'
      else
        ed_2.Text := ed_1.Text + '0000';
    end
    else
    begin
      nYY := StrToInt(Copy(ed_4.Text,1,2))+StrToInt(ed_1.Text);
      if nYY < 10 then
        ed_2.Text := '0'+IntToStr(nYY)+Copy(ed_4.Text,3,4)
      else
        ed_2.Text := IntToStr(nYY)+Copy(ed_4.Text,3,4);
    end;
  end;
end;

procedure TGA3060S.ed_4Change(Sender: TObject);
var
  nYY : Integer;
begin
  if Length(ed_1.Text) = 0 then
  begin
    ed_2.Text :=  ed_4.Text;
  end
  else
  begin
    if Length(ed_4.Text) = 0 then
    begin
      if Length(ed_1.Text) = 1 then
        ed_2.Text := '0'+ed_1.Text + '0000'
      else
        ed_2.Text := ed_1.Text + '0000';
    end
    else
    begin
      nYY := StrToInt(Copy(ed_4.Text,1,2))+StrToInt(ed_1.Text);
      if nYY < 10 then
        ed_2.Text := '0'+IntToStr(nYY)+Copy(ed_4.Text,3,4)
      else
        ed_2.Text := IntToStr(nYY)+Copy(ed_4.Text,3,4);
    end;
  end;
end;

procedure TGA3060S.ed_2Change(Sender: TObject);
var
  nYY : Integer;
begin
  ed_5.Text := Copy(ed_2.Text,3,4);

  if Length(ed_2.Text) <> 0 then
  begin
    nYY := StrToInt(Copy(ed_2.Text,1,2));
    if Length(ed_3.Text) > 0 then
    begin
      ed_6.Text := IntToStr(StrToInt(ed_3.Text)-nYY);
    end;
  end;
  Perform1;
end;

procedure TGA3060S.ed_5Change(Sender: TObject);
begin
  Perform1;
end;

procedure TGA3060S.ed_3Change(Sender: TObject);
var
  nYY,nYY1 : Integer;
begin
  if Length(ed_2.Text) <> 0 then
    nYY := StrToInt(Copy(ed_2.Text,1,2))
  else
    nYY := 0;

  if Length(ed_3.Text) <> 0 then
    nYY1 := StrToInt(ed_3.Text)
  else
    nYY1 := 0;

  ed_6.Text := IntToStr(nYY1-nYY);
end;

procedure TGA3060S.ed_8Change(Sender: TObject);
begin
  if (Sender as TMaskEdit).Focused then
    Exit;

  Perform1;
end;

procedure TGA3060S.ed_8Exit(Sender: TObject);
begin
  if Length(ed_8.Text) = 0 then
  begin
    ed_8.Clear;
    ed_8.Clear;
  end
  else
    DTP10.Date := StrToDate2(ed_8.Text);

  Perform1;
end;

procedure TGA3060S.DTP10Change(Sender: TObject);
begin
  ed_8.Text := DateToStr2(DTP10.Date);
end;

procedure TGA3060S.School_Term(nTag:Integer);
var
  Date1,Date2 : TDate;
  nTerm : Integer;
  nPer : Real;
  ndate,cmp_Date1,cmp_Date2 : TDate;
  yy,mm,dd : Word;
  sYY,sMM,sDD : String;
  myMask1,myMask1_1,myMask1_1_1,myMask1_1_1_1: TMaskEdit;
  myDTP1,myDTP1_1 : TDateTimePicker;
  myED : TEdit;
begin
  myMask1 := TMaskEdit(FindComponent('med_DTE' + IntToStr(nTag)));
  myMask1_1 := TMaskEdit(FindComponent('med_DTE' + IntToStr(nTag) + '_1'));
  myMask1_1_1 := TMaskEdit(FindComponent('med_DTE' + IntToStr(nTag) + '_1_1'));
  myMask1_1_1_1 := TMaskEdit(FindComponent('med_DTE' + IntToStr(nTag) + '_1_1_1'));

  myDTP1 := TDateTimePicker(FindComponent('eDTP' + IntToStr(nTag)));
  myDTP1_1 := TDateTimePicker(FindComponent('eDTP' + IntToStr(nTag) + '_1'));

  if (Length(myMask1.Text) <> 8) or (Length(myMask1_1.Text) <> 8) then
    Exit;

  Date1 := StrToDate2(myMask1.Text);
  Date2 := StrToDate2(myMask1_1.Text);

  nTerm := 0;
  nDate := Date2 - Date1 + 2;

  // 학력사항이 입력되면
  if (Length(MkEd1.Text) = 8) and (Length(MkEd2.Text) = 8) then
  begin
    cmp_Date1 := StrToDate2(MkEd1.Text);
    cmp_Date2 := StrToDate2(MkEd2.Text);

    if cmp_Date1 < Date1 then
      cmp_Date1 := Date1;

    if cmp_Date2 > Date2 then
      cmp_Date2 := Date2;

    while cmp_Date1 <= cmp_Date2 do
    begin
      cmp_Date1 := cmp_Date1 + 1;
      Inc(nTerm);
    end;
  end;


  nDate := nDate - nTerm;

  // 학력사항이 입력되면
  if (Length(MkEd3.Text) = 8) and (Length(MkEd4.Text) = 8) then
  begin
    cmp_Date1 := StrToDate2(MkEd3.Text);
    cmp_Date2 := StrToDate2(MkEd4.Text);

    if cmp_Date1 < Date1 then
      cmp_Date1 := Date1;

    if cmp_Date2 > Date2 then
      cmp_Date2 := Date2;

    while cmp_Date1 <= cmp_Date2 do
    begin
      cmp_Date1 := cmp_Date1 + 1;
      Inc(nTerm);
    end;
  end;


  if nDate <= 1 then
  begin
    sYY := '00';
    sMM := '00';
    sDD := '00';
  end
  else
  begin
    decodedate(nDate,yy,mm,dd);
    yy := yy - 1900;
    mm := mm - 1;

    sYY := IntToStr(yy);
    sMM := IntToStr(mm);
    sDD := IntToStr(dd);
  end;

  if Length(sYY) = 1 then
    sYY := '0' + sYY;

  if Length(sMM) = 1 then
    sMM := '0' + sMM;

  if Length(sDD) = 1 then
    sDD := '0' + sDD;

  myMask1_1_1.text := sYY + sMM + sDD;

  myED := TEdit(FindComponent('ed' + IntToStr(nTag)));
  if Length(myED.Text) > 0  then
  begin
    nPer := StrToFloat(myED.Text);

    //nDate := Round(nDate-nTerm);
    yy := StrToInt(sYY);
    mm := StrToInt(sMM);
    dd := StrToInt(sDD);
    dd := yy * 365 + mm * 30 + dd;

    nTerm := Round(dd * nPer / 100);

    yy := Trunc(nTerm/365);
    nTerm := Trunc(nTerm mod 365);

    mm := Trunc(nTerm/30);
    nTerm := Trunc(nTerm mod 30);
    
    dd := nTerm;

    sYY := IntToStr(yy);
    sMM := IntToStr(mm);
    sDD := IntToStr(dd);

    if Length(sYY) = 1 then
      sYY := '0' + sYY;

    if Length(sMM) = 1 then
      sMM := '0' + sMM;

    if Length(sDD) = 1 then
      sDD := '0' + sDD;

    myMask1_1_1_1.text := sYY + sMM + sDD;
  end
  else
    myMask1_1_1_1.text := myMask1_1_1.text;

  total_Exp;
end;

procedure TGA3060S.total_Exp;
var
  i : Integer;
  myMask1_1_1_1: TMaskEdit;
  nTerm,nYY,nMM,nDD : Integer;
  sYY,sMM,sDD : String;
begin
  nYY := 0;
  nMM := 0;
  nDD := 0;
  for i := 1 to 5 do
  begin
    myMask1_1_1_1 := TMaskEdit(FindComponent('med_DTE' + IntToStr(i) + '_1_1_1'));

    if Length(myMask1_1_1_1.Text) = 0 then
      Continue;

    nYY := nYY+StrToInt(Copy(myMask1_1_1_1.Text,1,2));
    nMM := nMM+StrToInt(Copy(myMask1_1_1_1.Text,3,2));
    nDD := nDD+StrToInt(Copy(myMask1_1_1_1.Text,5,2));
  end;

  nTerm := nYY*365+nMM*30+nDD;

  nYY := Trunc(nTerm/365);
  nTerm := Trunc(nTerm mod 365);

  nMM := Trunc(nTerm/30);
  nTerm := Trunc(nTerm mod 30);

  nDD := nTerm;

  sYY := IntToStr(nYY);
  sMM := IntToStr(nMM);
  sDD := IntToStr(nDD);

  if Length(sYY) = 1 then
    sYY := '0' + sYY;

  if Length(sMM) = 1 then
    sMM := '0' + sMM;

  if Length(sDD) = 1 then
    sDD := '0' + sDD;

  ed_4.text := sYY+sMM+sDD;
end;

procedure TGA3060S.Perform1;
var
  n1,n2,nYY : Integer;
  Date1 : TDate;
begin
  if (Length(ed_5.Text) = 0) or (Length(ed_8.Text) = 0) then
  begin
    ed_7.Clear;
    Exit;
  end;

  if RG_1.Checked then
  begin
    n1 := StrToInt(Copy(ed_5.Text,3,2));
    nYY := StrToInt(Copy(ed_8.Text,1,4))+1;

    ed_7.Text := IntToStr(nYY)+Copy(ed_8.Text,5,2) + '01';
  end
  else
  begin
    n1 := StrToInt(Copy(ed_5.Text,3,2));
    n2 := StrToInt(Copy(ed_8.Text,7,2));

    if n1 > n2 then
    begin
      nYY := StrToInt(Copy(ed_8.Text,1,4))+1;
      ed_7.Text := IntToStr(nYY)+Copy(ed_8.Text,5,2) + '01';
    end
    else
    begin
      nYY := StrToInt(Copy(ed_8.Text,1,4))+1;
      Date1 := StrToDate(IntToStr(nYY) + '-' + Copy(ed_8.Text,5,2) + '-' + '01');
      Date1 := IncMonth(Date1,1);

      ed_7.Text := FormatDateTime('yyyymmdd',Date1);
    end;
  end;
end;

procedure TGA3060S.DTP_BrthChange(Sender: TObject);
begin
  me_BRTH.Text := DateToStr2(DTP_Brth.Date);
end;

procedure TGA3060S.eDTP1Enter(Sender: TObject);
begin
  if Length(MkEd1.Text) = 8 then
    DTP1.Date := StrToDate2(MkEd1.Text);
end;

procedure TGA3060S.MkEd1Exit(Sender: TObject);
var
  i : Integer;
begin
  for i := 1 to 5 do
    School_Term(i);
end;

procedure TGA3060S.MkEd2Exit(Sender: TObject);
var
  i : Integer;
begin
  for i := 1 to 5 do
    School_Term(i);
end;


procedure TGA3060S.FormShow(Sender: TObject);
begin
      IF GADMCOS.CDSet_Sysdate.Active = False then GADMCOS.CDSet_Sysdate.Active := True;
      DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      DTP3.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      DTP4.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      eDTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      eDTP1_1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      eDTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      eDTP2_1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      eDTP3.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      eDTP3_1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      eDTP4.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      eDTP4_1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      eDTP5.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      eDTP5_1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      DTP10.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      IF GADMCOS.CDSet_Sysdate.Active = True then GADMCOS.CDSet_Sysdate.Active := False;
end;



procedure TGA3060S.Open_CDSet1_Procedure(SEQ : String);
begin
    with CDSet1 do
    begin
        Sql.Clear;
        Sql.Add(' SELECT * FROM  GAHOBNGCMP');
        Sql.Add(' WHERE  SEQ = ' + '''' + Trim(SEQ) + ''' ');
        Open;
    end;
end;


procedure TGA3060S.Clear_Edit_Box;
var
  i : Integer;
begin
  for i := 0 to (ComponentCount - 1) do
  begin
    if (Components[i] is TEdit) then
      TEdit(Components[i]).Clear;
    if (Components[i] is TMaskEdit) then
      TMaskEdit(Components[i]).Clear;
  end;
end;

procedure TGA3060S.DisPlay_Open_Data_Procedure;
begin
  with CDSet1 do
  begin
      ed_NM1.Text     := FieldByName('NAME').AsString;
      ed_NM2.Text     := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_DEPT.Text    := FieldByName('DEPT_NM').AsString;
      ed_POSRK.Text   := FieldByName('POSRK_NM').AsString;
      me_BRTH.Text    := FieldByName('BIRTH_DAT').AsString;
      MkEd1.Text      := FieldByName('UNI_SDAT').AsString;
      MkEd2.Text      := FieldByName('UNI_EDAT').AsString;
      ed_School.Text  := FieldByName('UNI_SCHOOL').AsString;
      Edit9.Text      := FieldByName('UNI_CNT').AsString;
      Edit10.Text     := FieldByName('UNI_TEXT').AsString;
      MkEd3.Text      := FieldByName('ARM_SDAT').AsString;
      MkEd4.Text      := FieldByName('ARM_EDAT').AsString;

      med_DTE1.Text     := FieldByName('BFCOM_SDAT1').AsString;
      med_DTE1_1.Text   := FieldByName('BFCOM_EDAT1').AsString;
      Edit11.Text       := FieldByName('BFCOM_DEPT1').AsString;
      Edit12.Text       := FieldByName('BFCOM_JOBTP1').AsString;
      med_DTE1_1_1.Text := FieldByName('BFCOM_AVAMT1').AsString;
      ed1.Text          := FieldByName('BFCOM_AVGM1').AsString;
      med_DTE1_1_1_1.Text := FieldByName('BFCOM_EVAMT1').AsString;

      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
      ed_JOBTYPE.Text := FieldByName('EDIT_ID').AsString;
  end;
end;


Function TGA3060S.F_Inseert_Data( SEQ            ,
                                  NAME           ,
                                  JOBTYPE_NM     ,
                                  DEPT_NM        ,
                                  POSRK_NM       ,
                                  BIRTH_DAT      ,
                                  UNI_SDAT       ,
                                  UNI_EDAT       ,
                                  UNI_SCHOOL     ,
                                  UNI_CNT        ,
                                  UNI_TEXT       ,
                                  ARM_SDAT       ,
                                  ARM_EDAT       ,
                                  ARM_CNT        ,
                                  ARM_TEXT       ,
                                  BFCOM_SDAT1    ,
                                  BFCOM_EDAT1    ,
                                  BFCOM_DEPT1    ,
                                  BFCOM_JOBTP1   : String;
                                  BFCOM_AVGM1    : Double;
                                  BFCOM_AVAMT1   ,
                                  BFCOM_EVAMT1   ,
                                  BFCOM_SDAT2    ,
                                  BFCOM_EDAT2    ,
                                  BFCOM_DEPT2    ,
                                  BFCOM_JOBTP2   : String;
                                  BFCOM_AVGM2    : Double;
                                  BFCOM_AVAMT2   ,
                                  BFCOM_EVAMT2   ,
                                  BFCOM_SDAT3    ,
                                  BFCOM_EDAT3    ,
                                  BFCOM_DEPT3    ,
                                  BFCOM_JOBTP3   : String;
                                  BFCOM_AVGM3    : Double;
                                  BFCOM_AVAMT3   ,
                                  BFCOM_EVAMT3   ,
                                  BFCOM_SDAT4    ,
                                  BFCOM_EDAT4    ,
                                  BFCOM_DEPT4    ,
                                  BFCOM_JOBTP4   : String;
                                  BFCOM_AVGM4    : Double;
                                  BFCOM_AVAMT4   ,
                                  BFCOM_EVAMT4   ,
                                  BFCOM_SDAT5    ,
                                  BFCOM_EDAT5    ,
                                  BFCOM_DEPT5    ,
                                  BFCOM_JOBTP5   : String;
                                  BFCOM_AVGM5    : Double;
                                  BFCOM_AVAMT5   ,
                                  BFCOM_EVAMT5   ,
                                  USES_EVMT      ,
                                  TOT_EVMT       ,
                                  JAN_EVMT       ,
                                  POSRK_HOBNG    ,
                                  EXEC_HOBNG     ,
                                  BAL_CLS        ,
                                  BAL_DATE       ,
                                  NEXT_BAL       : String) : Integer;
var
  iResult : Integer;
  ADOQuery1 : TADOQuery;
begin
    iResult := 1;
    ADOQuery1 := TADOQuery.Create(Application);
    ADOQuery1.Connection :=  GADMCOS.ADOConn;
    with ADOQuery1 do
    begin
       Try
          Sql.Clear;
          Sql.Add(' INSERT INTO GAHOBNGCMP (SEQ,NAME, ');
          if Trim(JOBTYPE_NM) <> ''   then Sql.Add(' JOBTYPE_NM     , ');
          if Trim(DEPT_NM) <> ''      then Sql.Add(' DEPT_NM        , ');
          if Trim(POSRK_NM) <> ''     then Sql.Add(' POSRK_NM       , ');
          if Trim(BIRTH_DAT) <> ''    then Sql.Add(' BIRTH_DAT      , ');
          if Trim(UNI_SDAT) <> ''     then Sql.Add(' UNI_SDAT       , ');
          if Trim(UNI_EDAT) <> ''     then Sql.Add(' UNI_EDAT       , ');
          if Trim(UNI_SCHOOL) <> ''   then Sql.Add(' UNI_SCHOOL     , ');
          if Trim(UNI_CNT) <> ''      then Sql.Add(' UNI_CNT        , ');
          if Trim(UNI_TEXT) <> ''     then Sql.Add(' UNI_TEXT       , ');
          if Trim(ARM_SDAT) <> ''     then Sql.Add(' ARM_SDAT       , ');
          if Trim(ARM_EDAT) <> ''     then Sql.Add(' ARM_EDAT       , ');
          if Trim(ARM_CNT) <> ''      then Sql.Add(' ARM_CNT        , ');
          if Trim(ARM_TEXT) <> ''     then Sql.Add(' ARM_TEXT       , ');
          if Trim(BFCOM_SDAT1) <> ''  then Sql.Add(' BFCOM_SDAT1    , ');
          if Trim(BFCOM_EDAT1) <> ''  then Sql.Add(' BFCOM_EDAT1    , ');
          if Trim(BFCOM_DEPT1) <> ''  then Sql.Add(' BFCOM_DEPT1    , ');
          if Trim(BFCOM_JOBTP1) <> '' then Sql.Add(' BFCOM_JOBTP1   , ');
          Sql.Add(' BFCOM_AVGM1    , ');
          if Trim(BFCOM_AVAMT1) <> '' then Sql.Add(' BFCOM_AVAMT1   , ');
          if Trim(BFCOM_EVAMT1) <> '' then Sql.Add(' BFCOM_EVAMT1   , ');
          if Trim(BFCOM_SDAT2) <> ''  then Sql.Add(' BFCOM_SDAT2    , ');
          if Trim(BFCOM_EDAT2) <> ''  then Sql.Add(' BFCOM_EDAT2    , ');
          if Trim(BFCOM_DEPT2) <> ''  then Sql.Add(' BFCOM_DEPT2    , ');
          if Trim(BFCOM_JOBTP2) <> '' then Sql.Add(' BFCOM_JOBTP2   , ');
          Sql.Add(' BFCOM_AVGM2    , ');
          if Trim(BFCOM_AVAMT2) <> '' then Sql.Add(' BFCOM_AVAMT2   , ');
          if Trim(BFCOM_EVAMT2) <> '' then Sql.Add(' BFCOM_EVAMT2   , ');
          if Trim(BFCOM_SDAT3) <> ''  then Sql.Add(' BFCOM_SDAT3    , ');
          if Trim(BFCOM_EDAT3) <> ''  then Sql.Add(' BFCOM_EDAT3    , ');
          if Trim(BFCOM_DEPT3) <> ''  then Sql.Add(' BFCOM_DEPT3    , ');
          if Trim(BFCOM_JOBTP3) <> '' then Sql.Add(' BFCOM_JOBTP3   , ');
          Sql.Add(' BFCOM_AVGM3    , ');
          if Trim(BFCOM_AVAMT3) <> '' then Sql.Add(' BFCOM_AVAMT3   , ');
          if Trim(BFCOM_EVAMT3) <> '' then Sql.Add(' BFCOM_EVAMT3   , ');
          if Trim(BFCOM_SDAT4) <> ''  then Sql.Add(' BFCOM_SDAT4    , ');
          if Trim(BFCOM_EDAT4) <> ''  then Sql.Add(' BFCOM_EDAT4    , ');
          if Trim(BFCOM_DEPT4) <> ''  then Sql.Add(' BFCOM_DEPT4    , ');
          if Trim(BFCOM_JOBTP4) <> '' then Sql.Add(' BFCOM_JOBTP4   , ');
          Sql.Add(' BFCOM_AVGM4    , ');
          if Trim(BFCOM_AVAMT4) <> '' then Sql.Add(' BFCOM_AVAMT4   , ');
          if Trim(BFCOM_EVAMT4) <> '' then Sql.Add(' BFCOM_EVAMT4   , ');
          if Trim(BFCOM_SDAT5) <> ''  then Sql.Add(' BFCOM_SDAT5    , ');
          if Trim(BFCOM_EDAT5) <> ''  then Sql.Add(' BFCOM_EDAT5    , ');
          if Trim(BFCOM_DEPT5) <> ''  then Sql.Add(' BFCOM_DEPT5    , ');
          if Trim(BFCOM_JOBTP5) <> '' then Sql.Add(' BFCOM_JOBTP5   , ');
          Sql.Add(' BFCOM_AVGM5    , ');
          if Trim(BFCOM_AVAMT5) <> '' then Sql.Add(' BFCOM_AVAMT5   , ');
          if Trim(BFCOM_EVAMT5) <> '' then Sql.Add(' BFCOM_EVAMT5   , ');
          if Trim(USES_EVMT) <> ''    then Sql.Add(' USES_EVMT      , ');
          if Trim(TOT_EVMT) <> ''     then Sql.Add(' TOT_EVMT       , ');
          if Trim(JAN_EVMT) <> ''     then Sql.Add(' JAN_EVMT       , ');
          if Trim(POSRK_HOBNG) <> ''  then Sql.Add(' POSRK_HOBNG    , ');
          if Trim(EXEC_HOBNG) <> ''   then Sql.Add(' EXEC_HOBNG     , ');
          if Trim(BAL_CLS) <> ''      then Sql.Add(' BAL_CLS        , ');
          if Trim(BAL_DATE) <> ''     then Sql.Add(' BAL_DATE       , ');
          if Trim(BAL_DATE) <> ''     then Sql.Add(' NEXT_BAL       , ');
          Sql.Add(' EDIT_DTE, EDIT_ID ) VALUES (     ');
          Sql.Add(' ' + '''' + Trim(SEQ) + ''', ');
          Sql.Add(' ' + '''' + Trim(NAME) + ''', ');
          if Trim(DEPT_NM) <> ''      then Sql.Add(' ' + '''' + Trim(DEPT_NM      ) + '''  , ');
          if Trim(POSRK_NM) <> ''     then Sql.Add(' ' + '''' + Trim(POSRK_NM     ) + '''  , ');
          if Trim(BIRTH_DAT) <> ''    then Sql.Add(' ' + '''' + Trim(BIRTH_DAT    ) + '''  , ');
          if Trim(UNI_SDAT) <> ''     then Sql.Add(' ' + '''' + Trim(UNI_SDAT     ) + '''  , ');
          if Trim(UNI_EDAT) <> ''     then Sql.Add(' ' + '''' + Trim(UNI_EDAT     ) + '''  , ');
          if Trim(UNI_SCHOOL) <> ''   then Sql.Add(' ' + '''' + Trim(UNI_SCHOOL   ) + '''  , ');
          if Trim(UNI_CNT) <> ''      then Sql.Add(' ' + '''' + Trim(UNI_CNT      ) + '''  , ');
          if Trim(UNI_TEXT) <> ''     then Sql.Add(' ' + '''' + Trim(UNI_TEXT     ) + '''  , ');
          if Trim(ARM_SDAT) <> ''     then Sql.Add(' ' + '''' + Trim(ARM_SDAT     ) + '''  , ');
          if Trim(ARM_EDAT) <> ''     then Sql.Add(' ' + '''' + Trim(ARM_EDAT     ) + '''  , ');
          if Trim(ARM_CNT) <> ''      then Sql.Add(' ' + '''' + Trim(ARM_CNT      ) + '''  , ');
          if Trim(ARM_TEXT) <> ''     then Sql.Add(' ' + '''' + Trim(ARM_TEXT     ) + '''  , ');
          if Trim(BFCOM_SDAT1) <> ''  then Sql.Add(' ' + '''' + Trim(BFCOM_SDAT1  ) + '''  , ');
          if Trim(BFCOM_EDAT1) <> ''  then Sql.Add(' ' + '''' + Trim(BFCOM_EDAT1  ) + '''  , ');
          if Trim(BFCOM_DEPT1) <> ''  then Sql.Add(' ' + '''' + Trim(BFCOM_DEPT1  ) + '''  , ');
          if Trim(BFCOM_JOBTP1) <> '' then Sql.Add(' ' + '''' + Trim(BFCOM_JOBTP1 ) + '''  , ');
          Sql.Add(' ' + FloatToStr(BFCOM_AVGM1  ) + '  , ');
          if Trim(BFCOM_AVAMT1) <> '' then Sql.Add(' ' + '''' + Trim(BFCOM_AVAMT1 ) + '''  , ');
          if Trim(BFCOM_EVAMT1) <> '' then Sql.Add(' ' + '''' + Trim(BFCOM_EVAMT1 ) + '''  , ');
          if Trim(BFCOM_SDAT2) <> ''  then Sql.Add(' ' + '''' + Trim(BFCOM_SDAT2  ) + '''  , ');
          if Trim(BFCOM_EDAT2) <> ''  then Sql.Add(' ' + '''' + Trim(BFCOM_EDAT2  ) + '''  , ');
          if Trim(BFCOM_DEPT2) <> ''  then Sql.Add(' ' + '''' + Trim(BFCOM_DEPT2  ) + '''  , ');
          if Trim(BFCOM_JOBTP2) <> '' then Sql.Add(' ' + '''' + Trim(BFCOM_JOBTP2 ) + '''  , ');
          Sql.Add(' ' + FloatToStr(BFCOM_AVGM2  ) + ' , ');
          if Trim(BFCOM_AVAMT2) <> '' then Sql.Add(' ' + '''' + Trim(BFCOM_AVAMT2 ) + '''  , ');
          if Trim(BFCOM_EVAMT2) <> '' then Sql.Add(' ' + '''' + Trim(BFCOM_EVAMT2 ) + '''  , ');
          if Trim(BFCOM_SDAT3) <> ''  then Sql.Add(' ' + '''' + Trim(BFCOM_SDAT3  ) + '''  , ');
          if Trim(BFCOM_EDAT3) <> ''  then Sql.Add(' ' + '''' + Trim(BFCOM_EDAT3  ) + '''  , ');
          if Trim(BFCOM_DEPT3) <> ''  then Sql.Add(' ' + '''' + Trim(BFCOM_DEPT3  ) + '''  , ');
          if Trim(BFCOM_JOBTP3) <> '' then Sql.Add(' ' + '''' + Trim(BFCOM_JOBTP3 ) + '''  , ');
          Sql.Add(' ' + FloatToStr(BFCOM_AVGM3  ) + '  , ');
          if Trim(BFCOM_AVAMT3) <> '' then Sql.Add(' ' + '''' + Trim(BFCOM_AVAMT3 ) + '''  , ');
          if Trim(BFCOM_EVAMT3) <> '' then Sql.Add(' ' + '''' + Trim(BFCOM_EVAMT3 ) + '''  , ');
          if Trim(BFCOM_SDAT4) <> ''  then Sql.Add(' ' + '''' + Trim(BFCOM_SDAT4  ) + '''  , ');
          if Trim(BFCOM_EDAT4) <> ''  then Sql.Add(' ' + '''' + Trim(BFCOM_EDAT4  ) + '''  , ');
          if Trim(BFCOM_DEPT4) <> ''  then Sql.Add(' ' + '''' + Trim(BFCOM_DEPT4  ) + '''  , ');
          if Trim(BFCOM_JOBTP4) <> '' then Sql.Add(' ' + '''' + Trim(BFCOM_JOBTP4 ) + '''  , ');
          Sql.Add(' ' + FloatToStr(BFCOM_AVGM4  ) + '  , ');
          if Trim(BFCOM_AVAMT4) <> '' then Sql.Add(' ' + '''' + Trim(BFCOM_AVAMT4 ) + '''  , ');
          if Trim(BFCOM_EVAMT4) <> '' then Sql.Add(' ' + '''' + Trim(BFCOM_EVAMT4 ) + '''  , ');
          if Trim(BFCOM_SDAT5) <> ''  then Sql.Add(' ' + '''' + Trim(BFCOM_SDAT5  ) + '''  , ');
          if Trim(BFCOM_EDAT5) <> ''  then Sql.Add(' ' + '''' + Trim(BFCOM_EDAT5  ) + '''  , ');
          if Trim(BFCOM_DEPT5) <> ''  then Sql.Add(' ' + '''' + Trim(BFCOM_DEPT5  ) + '''  , ');
          if Trim(BFCOM_JOBTP5) <> '' then Sql.Add(' ' + '''' + Trim(BFCOM_JOBTP5 ) + '''  , ');
          Sql.Add(' ' + FloatToStr(BFCOM_AVGM5  ) + '  , ');
          if Trim(BFCOM_AVAMT5) <> '' then Sql.Add(' ' + '''' + Trim(BFCOM_AVAMT5 ) + '''  , ');
          if Trim(BFCOM_EVAMT5) <> '' then Sql.Add(' ' + '''' + Trim(BFCOM_EVAMT5 ) + '''  , ');
          if Trim(USES_EVMT) <> ''    then Sql.Add(' ' + '''' + Trim(USES_EVMT    ) + '''  , ');
          if Trim(TOT_EVMT) <> ''     then Sql.Add(' ' + '''' + Trim(TOT_EVMT     ) + '''  , ');
          if Trim(JAN_EVMT) <> ''     then Sql.Add(' ' + '''' + Trim(JAN_EVMT     ) + '''  , ');
          if Trim(POSRK_HOBNG) <> ''  then Sql.Add(' ' + '''' + Trim(POSRK_HOBNG  ) + '''  , ');
          if Trim(EXEC_HOBNG) <> ''   then Sql.Add(' ' + '''' + Trim(EXEC_HOBNG   ) + '''  , ');
          if Trim(BAL_CLS) <> ''      then Sql.Add(' ' + '''' + Trim(BAL_CLS      ) + '''  , ');
          if Trim(BAL_DATE) <> ''     then Sql.Add(' ' + '''' + Trim(BAL_DATE     ) + '''  , ');
          if Trim(BAL_DATE) <> ''     then Sql.Add(' ' + '''' + Trim(NEXT_BAL     ) + '''  , ');
          Sql.Add(' CONVERT(CHAR(8),GETDATE(),112) ');
          Sql.Add(' ' + '''' + Trim(s_Userid) + ''' )');
          ExecSql;
       except
          iResult := 0;
       end;
    end;
    ADOQuery1.Destroy;
    Result := iResult;
end;


Function TGA3060S.Max_Seq_Return  : String;
var
  iResult : String;
  ADOQuery1 : TADOQuery;
begin
    iResult := '1';
    ADOQuery1 := TADOQuery.Create(Application);
    ADOQuery1.Connection :=  GADMCOS.ADOConn;
    with ADOQuery1 do
    begin
       Try
          Sql.Clear;
          Sql.Add(' SELECT ISNULL(MAX(CONVERT(INT,SEQ)),0) FROM GAHOBNGCMP ');
          Open;
          if Fields[0].AsInteger > 0  then
            iResult := IntToStr(Fields[0].AsInteger + 1);
       except
          iResult := '1';
       end;
    end;
end;

Function TGA3060S.F_Update_Data(  SEQ            ,
                                  NAME           ,
                                  JOBTYPE_NM     ,
                                  DEPT_NM        ,
                                  POSRK_NM       ,
                                  BIRTH_DAT      ,
                                  UNI_SDAT       ,
                                  UNI_EDAT       ,
                                  UNI_SCHOOL     ,
                                  UNI_CNT        ,
                                  UNI_TEXT       ,
                                  ARM_SDAT       ,
                                  ARM_EDAT       ,
                                  ARM_CNT        ,
                                  ARM_TEXT       ,
                                  BFCOM_SDAT1    ,
                                  BFCOM_EDAT1    ,
                                  BFCOM_DEPT1    ,
                                  BFCOM_JOBTP1   : String;
                                  BFCOM_AVGM1    : Double;
                                  BFCOM_AVAMT1   ,
                                  BFCOM_EVAMT1   ,
                                  BFCOM_SDAT2    ,
                                  BFCOM_EDAT2    ,
                                  BFCOM_DEPT2    ,
                                  BFCOM_JOBTP2   : String;
                                  BFCOM_AVGM2    : Double;
                                  BFCOM_AVAMT2   ,
                                  BFCOM_EVAMT2   ,
                                  BFCOM_SDAT3    ,
                                  BFCOM_EDAT3    ,
                                  BFCOM_DEPT3    ,
                                  BFCOM_JOBTP3   : String;
                                  BFCOM_AVGM3    : Double;
                                  BFCOM_AVAMT3   ,
                                  BFCOM_EVAMT3   ,
                                  BFCOM_SDAT4    ,
                                  BFCOM_EDAT4    ,
                                  BFCOM_DEPT4    ,
                                  BFCOM_JOBTP4   : String;
                                  BFCOM_AVGM4    : Double;
                                  BFCOM_AVAMT4   ,
                                  BFCOM_EVAMT4   ,
                                  BFCOM_SDAT5    ,
                                  BFCOM_EDAT5    ,
                                  BFCOM_DEPT5    ,
                                  BFCOM_JOBTP5   : String;
                                  BFCOM_AVGM5    : Double;
                                  BFCOM_AVAMT5   ,
                                  BFCOM_EVAMT5   ,
                                  USES_EVMT      ,
                                  TOT_EVMT       ,
                                  JAN_EVMT       ,
                                  POSRK_HOBNG    ,
                                  EXEC_HOBNG     ,
                                  BAL_CLS        ,
                                  BAL_DATE       ,
                                  NEXT_BAL       : String) : Integer;
var
  iResult : Integer;
  ADOQuery1 : TADOQuery;
begin
    iResult := 1;
    ADOQuery1 := TADOQuery.Create(Application);
    ADOQuery1.Connection :=  GADMCOS.ADOConn;
    with ADOQuery1 do
    begin
       Try
          Sql.Clear;
          Sql.Add(' UPDATE FROM GAHOBNGCMP SET  ');
          if Trim(JOBTYPE_NM) <> ''   then Sql.Add(' JOBTYPE_NM   = ' + '''' + Trim(JOBTYPE_NM   ) + '''  , ');
          if Trim(DEPT_NM) <> ''      then Sql.Add(' DEPT_NM      = ' + '''' + Trim(DEPT_NM      ) + '''  , ');
          if Trim(POSRK_NM) <> ''     then Sql.Add(' POSRK_NM     = ' + '''' + Trim(POSRK_NM     ) + '''  , ');
          if Trim(BIRTH_DAT) <> ''    then Sql.Add(' BIRTH_DAT    = ' + '''' + Trim(BIRTH_DAT    ) + '''  , ');
          if Trim(UNI_SDAT) <> ''     then Sql.Add(' UNI_SDAT     = ' + '''' + Trim(UNI_SDAT     ) + '''  , ');
          if Trim(UNI_EDAT) <> ''     then Sql.Add(' UNI_EDAT     = ' + '''' + Trim(UNI_EDAT     ) + '''  , ');
          if Trim(UNI_SCHOOL) <> ''   then Sql.Add(' UNI_SCHOOL   = ' + '''' + Trim(UNI_SCHOOL   ) + '''  , ');
          if Trim(UNI_CNT) <> ''      then Sql.Add(' UNI_CNT      = ' + '''' + Trim(UNI_CNT      ) + '''  , ');
          if Trim(UNI_TEXT) <> ''     then Sql.Add(' UNI_TEXT     = ' + '''' + Trim(UNI_TEXT     ) + '''  , ');
          if Trim(ARM_SDAT) <> ''     then Sql.Add(' ARM_SDAT     = ' + '''' + Trim(ARM_SDAT     ) + '''  , ');
          if Trim(ARM_EDAT) <> ''     then Sql.Add(' ARM_EDAT     = ' + '''' + Trim(ARM_EDAT     ) + '''  , ');
          if Trim(ARM_CNT) <> ''      then Sql.Add(' ARM_CNT      = ' + '''' + Trim(ARM_CNT      ) + '''  , ');
          if Trim(ARM_TEXT) <> ''     then Sql.Add(' ARM_TEXT     = ' + '''' + Trim(ARM_TEXT     ) + '''  , ');
          if Trim(BFCOM_SDAT1) <> ''  then Sql.Add(' BFCOM_SDAT1  = ' + '''' + Trim(BFCOM_SDAT1  ) + '''  , ');
          if Trim(BFCOM_EDAT1) <> ''  then Sql.Add(' BFCOM_EDAT1  = ' + '''' + Trim(BFCOM_EDAT1  ) + '''  , ');
          if Trim(BFCOM_DEPT1) <> ''  then Sql.Add(' BFCOM_DEPT1  = ' + '''' + Trim(BFCOM_DEPT1  ) + '''  , ');
          if Trim(BFCOM_JOBTP1) <> '' then Sql.Add(' BFCOM_JOBTP1 = ' + '''' + Trim(BFCOM_JOBTP1 ) + '''  , ');
          Sql.Add(' BFCOM_AVGM1   = ' + FloatToStr(BFCOM_AVGM1) + '  , ');
          if Trim(BFCOM_AVAMT1) <> '' then Sql.Add(' BFCOM_AVAMT1 = ' + '''' + Trim(BFCOM_AVAMT1 ) + '''  , ');
          if Trim(BFCOM_EVAMT1) <> '' then Sql.Add(' BFCOM_EVAMT1 = ' + '''' + Trim(BFCOM_EVAMT1 ) + '''  , ');
          if Trim(BFCOM_SDAT2) <> ''  then Sql.Add(' BFCOM_SDAT2  = ' + '''' + Trim(BFCOM_SDAT2  ) + '''  , ');
          if Trim(BFCOM_EDAT2) <> ''  then Sql.Add(' BFCOM_EDAT2  = ' + '''' + Trim(BFCOM_EDAT2  ) + '''  , ');
          if Trim(BFCOM_DEPT2) <> ''  then Sql.Add(' BFCOM_DEPT2  = ' + '''' + Trim(BFCOM_DEPT2  ) + '''  , ');
          if Trim(BFCOM_JOBTP2) <> '' then Sql.Add(' BFCOM_JOBTP2 = ' + '''' + Trim(BFCOM_JOBTP2 ) + '''  , ');
          Sql.Add(' BFCOM_AVGM2   = ' + FloatToStr(BFCOM_AVGM2) + '  , ');
          if Trim(BFCOM_AVAMT2) <> '' then Sql.Add(' BFCOM_AVAMT2 = ' + '''' + Trim(BFCOM_AVAMT2 ) + '''  , ');
          if Trim(BFCOM_EVAMT2) <> '' then Sql.Add(' BFCOM_EVAMT2 = ' + '''' + Trim(BFCOM_EVAMT2 ) + '''  , ');
          if Trim(BFCOM_SDAT3) <> ''  then Sql.Add(' BFCOM_SDAT3  = ' + '''' + Trim(BFCOM_SDAT3  ) + '''  , ');
          if Trim(BFCOM_EDAT3) <> ''  then Sql.Add(' BFCOM_EDAT3  = ' + '''' + Trim(BFCOM_EDAT3  ) + '''  , ');
          if Trim(BFCOM_DEPT3) <> ''  then Sql.Add(' BFCOM_DEPT3  = ' + '''' + Trim(BFCOM_DEPT3  ) + '''  , ');
          if Trim(BFCOM_JOBTP3) <> '' then Sql.Add(' BFCOM_JOBTP3 = ' + '''' + Trim(BFCOM_JOBTP3 ) + '''  , ');
          Sql.Add(' BFCOM_AVGM3    = ' + FloatToStr(BFCOM_AVGM3) + '  , ');
          if Trim(BFCOM_AVAMT3) <> '' then Sql.Add(' BFCOM_AVAMT3 = ' + '''' + Trim(BFCOM_AVAMT3 ) + '''  , ');
          if Trim(BFCOM_EVAMT3) <> '' then Sql.Add(' BFCOM_EVAMT3 = ' + '''' + Trim(BFCOM_EVAMT3 ) + '''  , ');
          if Trim(BFCOM_SDAT4) <> ''  then Sql.Add(' BFCOM_SDAT4  = ' + '''' + Trim(BFCOM_SDAT4  ) + '''  , ');
          if Trim(BFCOM_EDAT4) <> ''  then Sql.Add(' BFCOM_EDAT4  = ' + '''' + Trim(BFCOM_EDAT4  ) + '''  , ');
          if Trim(BFCOM_DEPT4) <> ''  then Sql.Add(' BFCOM_DEPT4  = ' + '''' + Trim(BFCOM_DEPT4  ) + '''  , ');
          if Trim(BFCOM_JOBTP4) <> '' then Sql.Add(' BFCOM_JOBTP4 = ' + '''' + Trim(BFCOM_JOBTP4 ) + '''  , ');
          Sql.Add(' BFCOM_AVGM4    = ' + FloatToStr(BFCOM_AVGM4) + '  , ');
          if Trim(BFCOM_AVAMT4) <> '' then Sql.Add(' BFCOM_AVAMT4 = ' + '''' + Trim(BFCOM_AVAMT4 ) + '''  , ');
          if Trim(BFCOM_EVAMT4) <> '' then Sql.Add(' BFCOM_EVAMT4 = ' + '''' + Trim(BFCOM_EVAMT4 ) + '''  , ');
          if Trim(BFCOM_SDAT5) <> ''  then Sql.Add(' BFCOM_SDAT5  = ' + '''' + Trim(BFCOM_SDAT5  ) + '''  , ');
          if Trim(BFCOM_EDAT5) <> ''  then Sql.Add(' BFCOM_EDAT5  = ' + '''' + Trim(BFCOM_EDAT5  ) + '''  , ');
          if Trim(BFCOM_DEPT5) <> ''  then Sql.Add(' BFCOM_DEPT5  = ' + '''' + Trim(BFCOM_DEPT5  ) + '''  , ');
          if Trim(BFCOM_JOBTP5) <> '' then Sql.Add(' BFCOM_JOBTP5 = ' + '''' + Trim(BFCOM_JOBTP5 ) + '''  , ');
          Sql.Add(' BFCOM_AVGM5    = ' + FloatToStr(BFCOM_AVGM5) + '  , ');
          if Trim(BFCOM_AVAMT5) <> '' then Sql.Add(' BFCOM_AVAMT5 = ' + '''' + Trim(BFCOM_AVAMT5 ) + '''  , ');
          if Trim(BFCOM_EVAMT5) <> '' then Sql.Add(' BFCOM_EVAMT5 = ' + '''' + Trim(BFCOM_EVAMT5 ) + '''  , ');
          if Trim(USES_EVMT) <> ''    then Sql.Add(' USES_EVMT    = ' + '''' + Trim(USES_EVMT    ) + '''  , ');
          if Trim(TOT_EVMT) <> ''     then Sql.Add(' TOT_EVMT     = ' + '''' + Trim(TOT_EVMT     ) + '''  , ');
          if Trim(JAN_EVMT) <> ''     then Sql.Add(' JAN_EVMT     = ' + '''' + Trim(JAN_EVMT     ) + '''  , ');
          if Trim(POSRK_HOBNG) <> ''  then Sql.Add(' POSRK_HOBNG  = ' + '''' + Trim(POSRK_HOBNG  ) + '''  , ');
          if Trim(EXEC_HOBNG) <> ''   then Sql.Add(' EXEC_HOBNG   = ' + '''' + Trim(EXEC_HOBNG   ) + '''  , ');
          if Trim(BAL_CLS) <> ''      then Sql.Add(' BAL_CLS      = ' + '''' + Trim(BAL_CLS      ) + '''  , ');
          if Trim(BAL_DATE) <> ''     then Sql.Add(' BAL_DATE     = ' + '''' + Trim(BAL_DATE     ) + '''  , ');
          if Trim(BAL_DATE) <> ''     then Sql.Add(' NEXT_BAL     = ' + '''' + Trim(NEXT_BAL     ) + '''  , ');
          Sql.Add(' EDIT_DTE = CONVERT(CHAR(8),GETDATE(),112), ');
          Sql.Add(' EDIT_ID = ' + '''' + Trim(s_Userid) + ''' )');
          Sql.Add('WHERE SEQ  = ' + '''' + Trim(SEQ)  + ''' ');
          Sql.Add('  AND NAME = ' + '''' + Trim(NAME) + ''' ');
          ExecSql;
       except
          iResult := 0;
       end;
    end;
    ADOQuery1.Destroy;
    Result := iResult;
end;


procedure TGA3060S.MkEd3Exit(Sender: TObject);
var
  i : Integer;
begin
  for i := 1 to 5 do
    School_Term(i);
end;

procedure TGA3060S.MkEd4Exit(Sender: TObject);
var
  i : Integer;
begin
  if StrToDate2(MkEd3.Text) > StrToDate2(MkEd4.Text) then exit;
  MkEd5.Text :=  get_DiffYYMMDD(MkEd3.Text,MkEd4.Text);
end;


end.
