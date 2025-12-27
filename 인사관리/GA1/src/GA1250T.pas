// 프로그램명 : 직원조회(GA1250S)
unit GA1250T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, checklst, DBCtrls, Buttons, ExtCtrls, Grids, DBGridEH, ComCtrls,
  Db, DBClient, DBGrids, Mask, Spin, Menus, Variants, ADODB;

type
  TGA1250S = class(TForm)
    Panel2: TPanel;
    bbt_close: TBitBtn;
    bbt_find: TBitBtn;
    DS1: TDataSource;
    Panel1: TPanel;
    GroupBox2: TGroupBox;
    dblcbx_JOBTYPE_CD: TDBLookupComboBox;
    dblcbx_POSRK_CD: TDBLookupComboBox;
    dblcbx_DEPT_CD: TDBLookupComboBox;
    dblcbx_JOB_CD: TDBLookupComboBox;
    dblcbx_Lu_COST_UNT_CD: TDBLookupComboBox;
    dblcbx_DUTY_CD: TDBLookupComboBox;
    GroupBox3: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    Label5: TLabel;
    CBoxIN_DTE: TCheckBox;
    DTP_INDTE1: TDateTimePicker;
    DTP_INDTE2: TDateTimePicker;
    DTP_RETDTE2: TDateTimePicker;
    DTP_RETDTE1: TDateTimePicker;
    CBoxRET_DTE: TCheckBox;
    CBoxSUS_DTE: TCheckBox;
    DTP_SUSDTE1: TDateTimePicker;
    DTP_SUSDTE2: TDateTimePicker;
    ckbx_DTP_PADTE: TCheckBox;
    ckbx_PPDTE1: TCheckBox;
    GroupBox1: TGroupBox;
    dblcbx_HDC_CD: TDBLookupComboBox;
    dblcbx_HDC_TYPE: TDBLookupComboBox;
    dblcbx_BOHUN_CD: TDBLookupComboBox;
    GroupBox4: TGroupBox;
    ckbx_BRTH: TCheckBox;
    dblcbx_MIL_CLS_CD: TDBLookupComboBox;
    GroupBox5: TGroupBox;
    ckbx_SCHOLAR: TCheckBox;
    GroupBox6: TGroupBox;
    GroupBox7: TGroupBox;
    ckbx_Giv: TCheckBox;
    Label3: TLabel;
    GroupBox8: TGroupBox;
    ckbx_Dte: TCheckBox;
    Label4: TLabel;
    GroupBox9: TGroupBox;
    ckbx_UNION_YN: TCheckBox;
    DTP_PADTE1: TDateTimePicker;
    Label8: TLabel;
    DTP_PADTE2: TDateTimePicker;
    DTP_PPDTE1: TDateTimePicker;
    Label9: TLabel;
    DTP_PPDTE2: TDateTimePicker;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    Panel12: TPanel;
    Panel13: TPanel;
    dblcbx_LIC_NO: TDBLookupComboBox;
    dblcbx_CD: TDBLookupComboBox;
    dblcbx_AWARD_CD: TDBLookupComboBox;
    dblcbx_SCHOLAR_CLS_CD: TDBLookupComboBox;
    dblcbx_SCHOOL_NM_CD: TDBLookupComboBox;
    dblcbx_SUBJECT_CD: TDBLookupComboBox;
    ckbx_MRY: TCheckBox;
    ckbx_GAWOIWKT: TCheckBox;
    GroupBox10: TGroupBox;
    Panel10: TPanel;
    ckbx_PYSTEP: TCheckBox;
    ed_PYSTEP1: TEdit;
    dblcbx_ADDR1_CD: TDBLookupComboBox;
    cbx_BOHUN_ORG: TComboBox;
    DS2: TDataSource;
    BitBtn1: TBitBtn;
    PopupMenu1: TPopupMenu;
    ppDelete: TMenuItem;
    sg_CdList: TStringGrid;
    Label13: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    mked_Giv1: TMaskEdit;
    mked_Giv2: TMaskEdit;
    mked_Dte1: TMaskEdit;
    mked_Dte2: TMaskEdit;
    ed_SCHOLAR1: TEdit;
    Label1: TLabel;
    ed_SCHOLAR2: TEdit;
    cbb_Dept: TComboBox;
    cbb_Dept2: TComboBox;
    cbb_School: TComboBox;
    cbb_Subject: TComboBox;
    DS12: TDataSource;
    GroupBox11: TGroupBox;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    ckbx_POSRK_DTE: TCheckBox;
    DTP_POSRK_DTE1: TDateTimePicker;
    DTP_POSRK_DTE2: TDateTimePicker;
    DTP_BLN_DTE2: TDateTimePicker;
    DTP_BLN_DTE1: TDateTimePicker;
    ckbx_BLN_DTE: TCheckBox;
    ckbx_POS_DTE1: TCheckBox;
    DTP_POS_DTE1: TDateTimePicker;
    DTP_POS_DTE2: TDateTimePicker;
    ckbx_POS_DTE2: TCheckBox;
    DTP_POS_DTE3: TDateTimePicker;
    DTP_POS_DTE4: TDateTimePicker;
    Panel11: TPanel;
    GroupBox13: TGroupBox;
    ckbx_SEX1: TCheckBox;
    ckbx_SEX2: TCheckBox;
    Panel15: TPanel;
    bbt_JobType: TBitBtn;
    bbt_Posrk: TBitBtn;
    bbt_Job: TBitBtn;
    ckbx_PPDTE2: TCheckBox;
    Panel14: TPanel;
    sg_List: TStringGrid;
    pl_JobType: TPanel;
    Panel17: TPanel;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    Rdbtn_1: TRadioButton;
    Rdbtn_2: TRadioButton;
    Rdbtn_3: TRadioButton;
    Rdbtn_4: TRadioButton;
    bbt_CancelAll: TBitBtn;
    cklbx_JobType: TCheckListBox;
    Panel16: TPanel;
    pl_Posrk: TPanel;
    Panel18: TPanel;
    BitBtn7: TBitBtn;
    BitBtn8: TBitBtn;
    BitBtn4: TBitBtn;
    cklbx_Posrk: TCheckListBox;
    Panel19: TPanel;
    pl_Job: TPanel;
    Panel20: TPanel;
    BitBtn9: TBitBtn;
    BitBtn10: TBitBtn;
    BitBtn5: TBitBtn;
    cklbx_Job: TCheckListBox;
    Panel21: TPanel;
    CBoxSUS_DTE2: TCheckBox;
    Label2: TLabel;
    DTP_BRTH1: TDateTimePicker;
    DTP_BRTH2: TDateTimePicker;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1ENG_NM: TStringField;
    CDSet1HANMUN_NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1BRTH: TStringField;
    CDSet1BRTH_CLS: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_DUTY_CD1: TStringField;
    CDSet1POS_DTE1: TStringField;
    CDSet1POS_EDTE1: TStringField;
    CDSet1Lu_DUTY_CD2: TStringField;
    CDSet1POS_DTE2: TStringField;
    CDSet1POS_EDTE2: TStringField;
    CDSet1Lu_DUTY_CD3: TStringField;
    CDSet1POS_DTE3: TStringField;
    CDSet1POS_EDTE3: TStringField;
    CDSet1Lu_DUTY_CD4: TStringField;
    CDSet1POS_DTE4: TStringField;
    CDSet1POS_EDTE4: TStringField;
    CDSet1Lu_DUTY_CD5: TStringField;
    CDSet1POS_DTE5: TStringField;
    CDSet1POS_EDTE5: TStringField;
    CDSet1Lu_JOB_CD: TStringField;
    CDSet1Lu_BRANCH_CD: TStringField;
    CDSet1Lu_COST_UNT_CD: TStringField;
    CDSet1Lu_ENTR_CLS_CD: TStringField;
    CDSet1IN_DTE: TStringField;
    CDSet1BLN_DTE: TStringField;
    CDSet1POSRK_DTE: TStringField;
    CDSet1Lu_BOHUN_CD: TStringField;
    CDSet1BOHUN_NO: TStringField;
    CDSet1BOHUN_ORG: TStringField;
    CDSet1Lu_HDC_CD: TStringField;
    CDSet1Lu_HDC_TYPE: TStringField;
    CDSet1RET_DTE: TStringField;
    CDSet1Lu_ADDR1_CD: TStringField;
    CDSet1HOUSE_HNM: TStringField;
    CDSet1Lu_RELA_HCD: TStringField;
    CDSet1HOUSEH_NAM: TStringField;
    CDSet1BONKWAN: TStringField;
    CDSet1Lu_RLIGN_NM: TStringField;
    CDSet1Lu_HOBBY_CD: TStringField;
    CDSet1HOUSING_YN: TStringField;
    CDSet1MRY: TStringField;
    CDSet1ABO: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1Lu_ADDR_ZIP: TStringField;
    CDSet1HOUSE_TEL: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1PA_DUTY_YN: TStringField;
    CDSet1Lu_PA_PLACE_CD: TStringField;
    CDSet1PA_FROM: TStringField;
    CDSet1PA_TO: TStringField;
    CDSet1SUSPN_YN: TStringField;
    CDSet1SUSPN_FROM: TStringField;
    CDSet1SUSPN_TO: TStringField;
    CDSet1PPTIME_FROM: TStringField;
    CDSet1PPTIME_TO: TStringField;
    CDSet1INTEL: TStringField;
    CDSet1PAGER_NO: TStringField;
    CDSet1HPHONE_NO: TStringField;
    CDSet1ADDR2: TStringField;
    CDSet1PREV_ID: TStringField;
    CDSet1UNION_YN: TStringField;
    CDSet1LICNO: TStringField;
    CDSet1REGIT_NO: TStringField;
    CDSet1EMAIL_ADDR: TStringField;
    CDSet1JOB_CD: TStringField;
    CDSet1BRANCH_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1ENTR_CLS_CD: TStringField;
    CDSet1BOHUN_CD: TStringField;
    CDSet1HDC_CD: TStringField;
    CDSet1HDC_TYPE: TStringField;
    CDSet1ADDR1_CD: TStringField;
    CDSet1RELA_HCD: TStringField;
    CDSet1RLIGN_NM: TStringField;
    CDSet1HOBBY_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1JIK_CD: TStringField;
    CDSet1ADDR_ZIP: TStringField;
    CDSet1Ca_NO: TIntegerField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1PA_PLACE_CD: TStringField;
    CDSet1DUTY_CD2: TStringField;
    CDSet1DUTY_CD3: TStringField;
    CDSet1DUTY_CD4: TStringField;
    CDSet1DUTY_CD5: TStringField;
    CDSet1DUTY_CD1: TStringField;
    CDSet1Ca_DUTY: TStringField;
    CDSet2: TADOQuery;
    CDSet12: TADOQuery;
    CDSet1SEX_CLS: TStringField;
    CDSet1HGHT: TBCDField;
    CDSet1BWT: TBCDField;
    CDSet1PTM_WKTM: TBCDField;
    pl_Wait2: TPanel;
    Label10: TLabel;
    Animate1: TAnimate;
    Memo1: TMemo;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    CDSet1SCOOL_NM: TStringField;
    CDSet1SUBJECT: TStringField;
    CDSet1EDTE: TStringField;
    DTP_DTE1: TDateTimePicker;
    CDSet1JUSO1: TStringField;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure ppDeleteClick(Sender: TObject);
    procedure cbx_BOHUN_ORGClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure cbb_Dept2Exit(Sender: TObject);
    procedure cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
    procedure dblcbx_DEPT_CDEnter(Sender: TObject);
    procedure dblcbx_JOBTYPE_CDClick(Sender: TObject);
    procedure cbb_SchoolExit(Sender: TObject);
    procedure cbb_SchoolKeyPress(Sender: TObject; var Key: Char);
    procedure cbb_SubjectExit(Sender: TObject);
    procedure cbb_SubjectKeyPress(Sender: TObject; var Key: Char);
    procedure dblcbx_SCHOOL_NM_CDEnter(Sender: TObject);
    procedure dblcbx_SUBJECT_CDEnter(Sender: TObject);
    procedure sg_ListKeyDown(Sender: TObject; var Key: Word;   Shift: TShiftState);
    procedure cbb_DeptChange(Sender: TObject);
    procedure cbb_Dept2Change(Sender: TObject);
    procedure dblcbx_SCHOLAR_CLS_CDKeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
    procedure dblcbx_JOBTYPE_CDExit(Sender: TObject);
    procedure bbt_JobTypeClick(Sender: TObject);
    procedure bbt_PosrkClick(Sender: TObject);
    procedure bbt_JobClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn7Click(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn8Click(Sender: TObject);
    procedure BitBtn10Click(Sender: TObject);
    procedure Rdbtn_1Click(Sender: TObject);
    procedure bbt_CancelAllClick(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure CheckBox3Click(Sender: TObject);
    procedure CheckBox4Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
  private
    st_DeptCd, st_DeptCd2, st_SchoolCd : TStringList;
    function find_School(ItemIndex : Integer) : Boolean;
    function find_Subject(ItemIndex : Integer) : Boolean;
    procedure Add_Item(Job:Integer;KeyValue:String;sText:String);
    { Private declarations }
  public
    gb_Where : String;
    { Public declarations }
  end;

const
  JOBTYPE         = 0; // 직종
  POSRK           = 1; // 직급
  DEPT            = 2; // 부서
  JOB             = 3; // 직무
  DUTY            = 4; // 직책
  COST_UNT        = 5; // 근무지명
  HDC_CD          = 6; // 장애등급
  HDC_TYPE        = 7; // 장애유형
  BOHUN_CD        = 8; // 보훈등급
  BOHUN_ORG       = 9; // 보훈발급지청
  LIC_CD          = 10; // 자격면허명
  AWARD_CD        = 11; // 상훈명
  MIL_CLS_CD      = 12; // 군벌
  ADDR1_CD        = 13; // 원적
  CD              = 14; // 징계구분
  SCHOLAR_CLS_CD  = 15; // 학력구분
  SCHOOL_NM_CD    = 16; // 학교명
  SUBJECT_CD      = 17; // 전공학과

var
  GA1250S: TGA1250S;

implementation

uses
    GA1251T,GADMCOT, mUtils ;

{$R *.DFM}

procedure TGA1250S.bbt_closeClick(Sender: TObject);
begin
   GA1250S.Close;
   GA1250S.Free;
end;

procedure TGA1250S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  st_DeptCd.Destroy;
  st_DeptCd2.Destroy;

  GA1250S := nil;
  Action := caFree;
end;

procedure TGA1250S.FormShow(Sender: TObject);
begin
  with GADMCOS do
  begin
    CDSet_jobtype.Active := False;
    CDSet_jobtype.Active := True;

    CDSet007.Active := False;
    CDSet007.Active := True;

    CDSet008.Active := False;
    CDSet008.Active := True;

    CDSet009.Active := False;
    CDSet009.Active := True;

    CDSet010.Active := False;
    CDSet010.Active := True;

    CDSet011.Active := False;
    CDSet011.Active := True;

    CDSet012.Active := False;
    CDSet012.Active := True;

    CDSet013.Active := False;
    CDSet013.Active := True;

    CDSet021.Active := False;
    CDSet021.Active := True;

    CDSet023.Active := False;
    CDSet023.Active := True;

    CDSet024.Active := False;
    CDSet024.Active := True;

    CDSet027.Active := False;
    CDSet027.Active := True;

    CDSet028.Active := False;
    CDSet028.Active := True;

    CDSet033.Active := False;
    CDSet033.Active := True;

    CDSet040.Active := False;
    CDSet040.Active := True;

    CDSet041.Active := False;
    CDSet041.Active := True;

    CDSet042.Active := False;
    CDSet042.Active := True;

    CDSet043.Active := False;
    CDSet043.Active := True;

    CDSet044.Active := False;
    CDSet044.Active := True;

    CDSet045.Active := False;
    CDSet045.Active := True;

    CDSetZIP.Active := False;
    CDSetZIP.Active := True;

    CDSet_dept.Active := False;
    CDSet_dept.Active := True;
  end;
end;

procedure TGA1250S.FormCreate(Sender: TObject);
var
  nDate : TDate;
  nYear : Integer;
begin

  st_DeptCd   := TStringList.Create;
  st_DeptCd2  := TStringList.Create;
  st_SchoolCd := TStringList.Create;

  With sg_List do
  begin
    Cells[JOBTYPE,0]        := '직종';
    Cells[POSRK,0]          := '직급';
    Cells[DEPT,0]           := '부서';
    Cells[JOB,0]            := '직무';
    Cells[DUTY,0]           := '직책';
    Cells[COST_UNT,0]       := '근무지';
    Cells[HDC_CD,0]         := '장애등급';
    Cells[HDC_TYPE,0]       := '장애유형';
    Cells[BOHUN_CD,0]       := '보훈등급';
    Cells[BOHUN_ORG,0]      := '보훈발급';
    Cells[LIC_CD,0]         := '자격면허';
    Cells[AWARD_CD,0]       := '상훈명';
    Cells[MIL_CLS_CD,0]     := '군벌';
    Cells[ADDR1_CD,0]       := '원적';
    Cells[CD,0]             := '징계';
    Cells[SCHOLAR_CLS_CD,0] := '학력';
    Cells[SCHOOL_NM_CD,0]   := '학교명';
    Cells[SUBJECT_CD,0]     := '전공';
  end;

  //----------------------------------------------------------------------------
  //	RPC Name	: gaa_sel_GAINSAMT1251					|
  //	Description	: 직원테이블의 보훈발급지청을 조회한다.			|
  //	Relational Table: GAINSAMT						|
  //----------------------------------------------------------------------------
  with CDSet2 do
  begin
    Active := True;
    While Not Eof do
    begin
      cbx_BOHUN_ORG.Items.Add(FieldByName('BOHUN_ORG').AsString);
      Next;
    end;
    Active := False;
  end;

 with GADMCOS.CDSet_jobtype do
  begin
    Active := False;
    Active := True;

    First;
    While Not Eof do
    begin
      if AnsiCompareText(Trim(FieldByName('YN').AsString), 'Y') = 0 then
         cklbx_JobType.Items.Add(Format('%-100s',[FieldByName('CODNAME').AsString])+
                                 FieldByName('CCD').AsString);
      Next;
    end;
  end;

  // 직종
  with GADMCOS.CDSet007 do
  begin
    Active := False;
    Active := True;

    First;
    While Not Eof do
    begin
      if AnsiCompareText(Trim(FieldByName('YN').AsString), 'Y') = 0 then
         cklbx_Posrk.Items.Add(Format('%-100s',[FieldByName('CODNAME').AsString])+
                               FieldByName('CCD').AsString);
      Next;
    end;
  end;

  with GADMCOS.CDSet009 do
  begin
    Active := False;
    Active := True;

    First;
    While Not Eof do
    begin
      if AnsiCompareText(Trim(FieldByName('YN').AsString), 'Y') = 0 then
         cklbx_Job.Items.Add(Format('%-100s',[FieldByName('CODNAME').AsString])+
                              FieldByName('CCD').AsString);
      Next;
    end;
  end;

  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;

  // 현 시스템의 일자를 가져온다.
  nDate := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

  DTP_INDTE1.Date    := nDate;
  DTP_INDTE2.Date    := nDate;
  DTP_RETDTE1.Date   := nDate;
  DTP_RETDTE2.Date   := nDate;
  DTP_SUSDTE1.Date   := nDate;
  DTP_SUSDTE2.Date   := nDate;
  DTP_PADTE1.Date    := nDate;
  DTP_PADTE2.Date    := nDate;
  DTP_PPDTE1.Date    := nDate;
  DTP_PPDTE2.Date    := nDate;
  DTP_POSRK_DTE1.Date:= nDate;
  DTP_POSRK_DTE2.Date:= nDate;
  DTP_BLN_DTE2.Date  := nDate;
  DTP_BLN_DTE1.Date  := nDate;
  DTP_POS_DTE1.Date  := nDate;
  DTP_POS_DTE2.Date  := nDate;
  DTP_POS_DTE3.Date  := nDate;
  DTP_POS_DTE4.Date  := nDate;
  DTP_BRTH1.Date     := nDate;
  DTP_BRTH2.Date     := nDate;
  DTP_DTE1.Date     := nDate;
  // Spin Button에 년도와월을 Setting힌다.
  with GADMCOS.CDSet_Sysdate do
  begin
    nYear := StrToInt(Copy(FieldByName('SYS_DATE').Value,1,4));
    mked_Giv1.Text   := Copy(FieldByName('SYS_DATE').Value,1,6);
    mked_Giv2.Text   := Copy(FieldByName('SYS_DATE').Value,1,6);
    mked_Dte1.Text   := Copy(FieldByName('SYS_DATE').Value,1,6);
    mked_Dte2.Text   := Copy(FieldByName('SYS_DATE').Value,1,6);
    ed_SCHOLAR1.Text := Copy(FieldByName('SYS_DATE').Value,1,4);
    ed_SCHOLAR2.Text := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value;
  end;

  //----------------------------------------------------------------------
  // Description	: 공통부서테이블을 조회한다.(인사사용만)
  // Relational Table: CCDEPART
  //----------------------------------------------------------------------
  With GADMCOS.CDSet099 do
  begin
    First;
    While Not Eof do
    begin
      cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
      st_DeptCd.Add(FieldByName('CCD').AsString);
      Next;
    end;
  end;

  With GADMCOS.CDSet_dept do
  begin
    First;
    While Not Eof do
    begin
      cbb_Dept2.Items.Add(FieldByName('CODNAME').AsString);
      st_DeptCd2.Add(FieldByName('CCD').AsString);
      Next;
    end;
  end;
end;

procedure TGA1250S.CDSet1CalcFields(DataSet: TDataSet);
begin
   //그리드에 번호를 매긴다
   DataSet.FieldByName('Ca_NO').AsInteger := ABS(DataSet.RecNo);

   if Length(trim(DataSet.FieldByName('JOB_CD').AsString)) > 0 then
   // 2008-03-04 직무가 공란으로 들어간 사람들도 있으므로....공백 없앰 처리. 명훈교수님 직책이 안나오는 현상 발생 (총무과 이주희)
     DataSet.FieldByName('Ca_Duty').AsString := DataSet.FieldByName('Lu_JOB_CD').AsString
   else
     DataSet.FieldByName('Ca_Duty').AsString := DataSet.FieldByName('Lu_DUTY_CD1').AsString;
end;

procedure TGA1250S.ppDeleteClick(Sender: TObject);
var
  i : Integer;
begin
  With sg_List do
  begin
    if Row = 0 then
      Exit;
      
    if Length(Cells[Col,Row]) = 0 then
    begin
      ShowMessage('삭제할 내용이 없습니다 !');
      Exit;
    end;

    for i := Row to RowCount-1 do
    begin
      Cells[Col, i] := Cells[Col,i+1];
      sg_CdList.Cells[Col, i] := sg_CdList.Cells[Col,i+1];
    end;
    Cells[Col, i] := '';
    sg_CdList.Cells[Col, i] := '';
  end;
end;

procedure TGA1250S.cbx_BOHUN_ORGClick(Sender: TObject);
var
  i,nTag : Integer;
  bool_Chk : Boolean;
  sKeyValue,sText : String;
begin
  bool_Chk := False;
  With cbx_BOHUN_ORG do
  begin
    sText := Text;

    if Length(sText) = 0 then
      Exit;

    nTag := BOHUN_ORG;
    for i := 1 to sg_List.RowCount-1 do
    begin
      if Length(sg_List.Cells[nTag,i]) = 0 then
      begin
        Bool_Chk := False;
        Break;
      end
      else if sg_List.Cells[nTag,i] = sText then
      begin
        sg_List.Row := i;
        sg_List.Col := nTag;
        ShowMessage('이미 조회목록에 있습니다 !');
        bool_Chk := True;
        Exit;
      end;
    end;
    
    if Bool_Chk = False then
    begin
      sg_List.Cells[nTag,i] := sText;
    end;
  end;
end;

procedure TGA1250S.BitBtn1Click(Sender: TObject);
var
  i : Integer;
  Temp : TComponent;
begin
  With sg_List do
  begin
    For i := 1 to RowCount-1 do
    begin
      Rows[i].Clear;
      sg_CdList.Rows[i].Clear;
    end;
  end;

  for i := 0 to ComponentCount-1 do
  begin
    Temp := Components[i];
    if (Temp is TDBLookupComboBox) then
    begin
      (Temp as TDBLookupComboBox).KeyValue := '';
    end
    else if (Temp is TCheckBox) then
    begin
      (Temp as TCheckBox).Checked := False;
    end
    else if (Temp is TComboBox) then
    begin
      (Temp as TComboBox).Text := '';
    end;
  end;
end;

procedure TGA1250S.bbt_findClick(Sender: TObject);
var
  i  : Integer;
  sJobType : String;
  sString,sString1 : String;
  first_ck : Boolean;
  sYear,sPYSTEP,sDte1,sDte2,sGiv1,sGiv2,sSCHOLAR1,sSCHOLAR2,sBrth1,sBrth2 : String;
  sDTP_INDTE1,sDTP_INDTE2,sDTP_RETDTE1,sDTP_RETDTE2,sDTP_SUSDTE1,sDTP_SUSDTE2 : String;
  sDTP_PADTE1,sDTP_PADTE2,sDTP_PPDTE1,sDTP_PPDTE2,sDTP_DTE1 : String;
  sResult       : String;
  sRJobType     : String;
  sRPOSRK       : String;
  sRDEPT        : String;
  sRJOB         : String;
  sRDUTY        : String;
  sRCOST_UNT    : String;
  sRHDC_CD      : String;
  sRHDC_TYPE    : String;
  sRBOHUN_CD    : String;
  sRBOHUN_ORG   : String;
  sRLIC_CD      : String;
  sRAWARD_CD    : String;
  sRMIL_CLS_CD  : String;
  sRADDR1_CD    : String;
  sRCD          : String;
  sRSCHOLAR_CLS_CD   : String;
  sRSCHOOL_NM_CD     : String;
  sRSUBJECT_CD       : String;
  sBRTH     : String;
  sGiv      : String;
  sDte      : String;
  sSCHOLAR  : String;
  sUNION_YN : String;
  sMRY      : String;
  sGAWOIWKT : String;
  sRMIC_CLS_CD: String;
  sIN_DTE     : String;
  sRET_DTE    : String;
  sDTP_PADTE  : String;
  sDTP_SUSDTE : String;
  sDTP_PPDTE,sDTP_PPDTE_2 : String;
  sPOSRK_DTE  : String;
  sBLN_DTE    : String;
  sPOS_DTE    : String;
  sPOS_DTE2   : String;
  sSEX        : String;
  sRPOSRK_DTE : String;
  sRBLN_DTE  : String;
  sRPOS_DTE  : String;
  sRPOS_DTE2 : String;
  sRSEX : String;
begin
  try
    pl_Wait2.Visible := True;
    sysDelay(1);
    With sg_CdList do
    begin
      if ckbx_PYSTEP.Checked then
      begin
        if Length(Trim(ed_PYSTEP1.Text)) = 0 then
        begin
          ShowMessage('호봉을 입력하세요 !');
          ed_PYSTEP1.SetFocus;
          Exit;
        end;
        sPYSTEP := ed_PYSTEP1.Text;
      end;

      if ckbx_BRTH.Checked then
      begin
        if DTP_BRTH1.Date > DTP_BRTH2.Date then
        begin
          ShowMessage('범위가 잘못되었습니다 !');
          DTP_BRTH1.SetFocus;
          Exit;
        end;

        sBrth1 := Copy(DateToStr2(DTP_BRTH1.Date),3,8);
        sBrth2 := Copy(DateToStr2(DTP_BRTH2.Date),3,8);
      end;

      if ckbx_SCHOLAR.Checked then
      begin
        if (Length(Trim(ed_SCHOLAR1.Text)) = 0) and
           (Length(Trim(ed_SCHOLAR2.Text)) = 0) then
        begin
          ShowMessage('졸업년도를 입력하세요 !');
          ed_SCHOLAR1.SetFocus;
          Exit;
        end;

        if (Length(Trim(ed_SCHOLAR1.Text)) <> 0) and
           (Length(Trim(ed_SCHOLAR2.Text)) <> 0) then
          if Trim(ed_SCHOLAR1.Text) > Trim(ed_SCHOLAR2.Text) then
          begin
            ShowMessage('범위가 잘못되었습니다 !');
            ed_SCHOLAR1.SetFocus;
            Exit;
          end;

        if Length(Trim(ed_SCHOLAR1.Text)) = 0 then
        begin
          sSCHOLAR1 := '';
        end
        else
        begin
          sSCHOLAR1 := ed_SCHOLAR1.Text;
        end;

        if Length(Trim(ed_SCHOLAR2.Text)) = 0 then
        begin
          sSCHOLAR2 := '';
        end
        else
        begin
          sSCHOLAR2 := ed_SCHOLAR2.Text;
        end;
      end;

      if ckbx_Giv.Checked then
      begin
        if (Length(Trim(mked_Giv1.Text)) = 0) and
           (Length(Trim(mked_Giv2.Text)) = 0) then
        begin
          ShowMessage('수여년월을 입력하세요 !');
          mked_Giv1.SetFocus;
          Exit;
        end;

        if (Length(Trim(mked_Giv1.Text)) <> 0) and
           (Length(Trim(mked_Giv2.Text)) <> 0) then
          if Trim(mked_Giv1.Text) > Trim(mked_Giv2.Text) then
          begin
            ShowMessage('범위가 잘못되었습니다 !');
            mked_Giv1.SetFocus;
            Exit;
          end;

        if Length(Trim(mked_Giv1.Text)) = 0 then
        begin
          sGiv1 := '';
        end
        else
        begin
          sGiv1 := mked_Giv1.Text;
        end;

        if Length(Trim(mked_Giv2.Text)) = 0 then
        begin
          sGiv2 := '';
        end
        else
        begin
          sGiv2 := mked_Giv2.Text;
        end;
      end;

      if ckbx_Dte.Checked then
      begin
        if (Length(Trim(mked_Dte1.Text)) = 0) and
           (Length(Trim(mked_Dte2.Text)) = 0) then
        begin
          ShowMessage('징계년월을 입력하세요 !');
          mked_Dte1.SetFocus;
          Exit;
        end;

        if (Length(Trim(mked_Dte1.Text)) <> 0) and
           (Length(Trim(mked_Dte2.Text)) <> 0) then
          if Trim(mked_Dte1.Text) > Trim(mked_Dte2.Text) then
          begin
            ShowMessage('범위가 잘못되었습니다 !');
            mked_Dte1.SetFocus;
            Exit;
          end;

        if Length(Trim(mked_Dte1.Text)) = 0 then
        begin
          sDte1 := '';
        end
        else
        begin
          sDte1 := mked_Dte1.Text;
        end;

        if Length(Trim(mked_Dte2.Text)) = 0 then
        begin
          sDte2 := '';
        end
        else
        begin
          sDte2 := mked_Dte2.Text;
        end;
      end;

      sString := '';
      first_ck := False;
      // 직종
      if Length(Cells[JOBTYPE,1]) <> 0 then
      begin
        sJobType := '(JOBTYPE_CD = ';
        sRJobType := '직종이 ';
        sResult := '';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[JOBTYPE,i+1]) <> 0 then
          begin
            sString := sString+sJobType+''''+Cells[JOBTYPE,i]+''''+') or ';
            sResult := sResult+ sg_List.Cells[JOBTYPE,i]+', ';
          end
          else
          begin
            sString := sString+sJobType+''''+Cells[JOBTYPE,i]+''''+')';
            sResult := sResult+ sg_List.Cells[JOBTYPE,i]+'인 직원';
            Break;
          end;
        end;

        sRJobType := sRJobType+sResult;
        sString := '('+sString+ ')';
      end;

      // 직급
      if Length(Cells[POSRK,1]) <> 0 then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString + ' and (';
          sJobType := '(POSRK_CD = ';
        end
        else
        begin
          sJobType := '(POSRK_CD = ';
          first_ck := True;
        end;

        sRPOSRK := '직급이 ';
        sResult := '';

        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[POSRK,i+1]) <> 0 then
          begin
            sString := sString+sJobType+''''+Cells[POSRK,i]+''''+') or ';
            sResult := sResult+ sg_List.Cells[POSRK,i]+', ';
          end
          else
          begin
            sString := sString+sJobType+''''+Cells[POSRK,i]+''''+')';
            sResult := sResult+ sg_List.Cells[POSRK,i]+'인 직원';
            Break;
          end;
        end;
        if first_ck then
          sString := '('+sString+ ')'
        else
          sString := sString+ ')';
        sRPOSRK := sRPOSRK+sResult;
        first_ck := False;
      end;

      // 부서
      if Length(Cells[DEPT,1]) <> 0 then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString + ' and (';
          sJobType := '(DEPT_CD = ';
        end
        else
        begin
          sJobType := '(DEPT_CD = ';
          first_ck := True;
        end;

        sRDEPT := '부서가 ';
        sResult := '';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[DEPT,i+1]) <> 0 then
          begin
            sString := sString+sJobType+''''+Cells[DEPT,i]+''''+') or ';
            sResult := sResult+ sg_List.Cells[DEPT,i]+', ';
          end
          else
          begin
            sString := sString+sJobType+''''+Cells[DEPT,i]+''''+')';
            sResult := sResult+ sg_List.Cells[DEPT,i]+'인 직원';
            Break;
          end;
        end;

        if first_ck then
          sString := '('+sString+ ')'
        else
          sString := sString+ ')';
        first_ck := False;
        sRDEPT := sRDEPT+sResult;
      end;

      // 직무
      if Length(Cells[JOB,1]) <> 0 then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString + ' and (';
          sJobType := '(JOB_CD = ';
        end
        else
        begin
          sJobType := '(JOB_CD = ';
          first_ck := True;
        end;

        sRJOB := '직무가 ';
        sResult := '';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[JOB,i+1]) <> 0 then
          begin
            sString := sString+sJobType+''''+Cells[JOB,i]+''''+') or ';
            sResult := sResult+ sg_List.Cells[JOB,i]+', ';
          end
          else
          begin
            sString := sString+sJobType+''''+Cells[JOB,i]+''''+')';
            sResult := sResult+ sg_List.Cells[JOB,i]+'인 직원';
            Break;
          end;
        end;
        if first_ck then
          sString := '('+sString+ ')'
        else
          sString := sString+ ')';
        first_ck := False;
        sRJOB := sRJOB+sResult;
      end;

      // 직책
      if Length(Cells[DUTY,1]) <> 0 then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString + ' and (';
        end
        else
          first_ck := True;

        sRDUTY := '직책이 ';
        sResult := '';
        sJobType := 'DUTY_CD1 in (';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[DUTY,i+1]) <> 0 then
          begin
            sString := sString+sJobType+''''+Cells[DUTY,i]+''''+',';
            sResult := sResult+ sg_List.Cells[DUTY,i]+', ';
          end
          else
          begin
            if i = 1 then
            begin
              sString := sString+sJobType+''''+Cells[DUTY,i]+''''+')';
            end
            else
            begin
              sString := sString+''''+Cells[DUTY,i]+''''+')';
            end;

            sResult := sResult+ sg_List.Cells[DUTY,i]+'인 직원';
            Break;
          end;
        end;
        sRDUTY := sRDUTY+sResult;

        sJobType := 'or DUTY_CD2 in (';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[DUTY,i+1]) <> 0 then
            sString := sString+sJobType+''''+Cells[DUTY,i]+''''+','
          else
          begin
            if i = 1 then
            begin
              sString := sString+sJobType+''''+Cells[DUTY,i]+''''+')';
            end
            else
            begin
              sString := sString+''''+Cells[DUTY,i]+''''+')';
            end;

            Break;
          end;
        end;
        sJobType := 'or DUTY_CD3 in (';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[DUTY,i+1]) <> 0 then
            sString := sString+sJobType+''''+Cells[DUTY,i]+''''+','
          else
          begin
            if i = 1 then
            begin
              sString := sString+sJobType+''''+Cells[DUTY,i]+''''+')';
            end
            else
            begin
              sString := sString+''''+Cells[DUTY,i]+''''+')';
            end;

            Break;
          end;
        end;
        sJobType := 'or DUTY_CD4 in (';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[DUTY,i+1]) <> 0 then
            sString := sString+sJobType+''''+Cells[DUTY,i]+''''+','
          else
          begin
            if i = 1 then
            begin
              sString := sString+sJobType+''''+Cells[DUTY,i]+''''+')';
            end
            else
            begin
              sString := sString+''''+Cells[DUTY,i]+''''+')';
            end;

            Break;
          end;
        end;
        sJobType := 'or DUTY_CD5 in ( ';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[DUTY,i+1]) <> 0 then
            sString := sString+sJobType+''''+Cells[DUTY,i]+''''+','
          else
          begin
            if i = 1 then
            begin
              sString := sString+sJobType+''''+Cells[DUTY,i]+''''+')';
            end
            else
            begin
              sString := sString+''''+Cells[DUTY,i]+''''+')';
            end;

            Break;
          end;
        end;

        if first_ck then
          sString := '('+sString+ ')'
        else
          sString := sString+ ')';
        first_ck := False;
      end;

      // 근무지명
      if Length(Cells[COST_UNT,1]) <> 0 then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString + ' and (';
          sJobType := '(COST_UNT_CD = ';
        end
        else
        begin
          sJobType := '(COST_UNT_CD = ';
          first_ck := True;
        end;

        sRCOST_UNT := '근무지가 ';
        sResult := '';

        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[COST_UNT,i+1]) <> 0 then
          begin
            sString := sString+sJobType+''''+Cells[COST_UNT,i]+''''+') or ';
            sResult := sResult+ sg_List.Cells[COST_UNT,i]+', ';
          end
          else
          begin
            sString := sString+sJobType+''''+Cells[COST_UNT,i]+''''+')';
            sResult := sResult+ sg_List.Cells[COST_UNT,i]+'인 직원';
            Break;
          end;
        end;
        if first_ck then
          sString := '('+sString+ ')'
        else
          sString := sString+ ')';
        first_ck := False;
        sRCOST_UNT := sRCOST_UNT+sResult;
      end;

      // 장애등급
      if Length(Cells[HDC_CD,1]) <> 0 then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString + ' and (';
          sJobType := '(HDC_CD = ';
        end
        else
        begin
          sJobType := '(HDC_CD = ';
          first_ck := True;
        end;

        sRHDC_CD := '장애등급이 ';
        sResult := '';

        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[HDC_CD,i+1]) <> 0 then
          begin
            sString := sString+sJobType+''''+Cells[HDC_CD,i]+''''+') or ';
            sResult := sResult+ sg_List.Cells[HDC_CD,i]+', ';
          end
          else
          begin
            sString := sString+sJobType+''''+Cells[HDC_CD,i]+''''+') ';
            sResult := sResult+ sg_List.Cells[HDC_CD,i]+'인 직원';
            Break;
          end;
        end;
        if first_ck then
          sString := '('+sString+ ')'
        else
          sString := sString+ ')';
        first_ck := False;
        sRHDC_CD := sRHDC_CD+sResult;
      end;

      // 장애유형
      if Length(Cells[HDC_TYPE,1]) <> 0 then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString + ' and (';
          sJobType := '(HDC_TYPE = ';
        end
        else
        begin
          sJobType := '(HDC_TYPE = ';
          first_ck := True;
        end;

        sRHDC_TYPE := '장애유형이 ';
        sResult := '';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[HDC_TYPE,i+1]) <> 0 then
          begin
            sString := sString+sJobType+''''+Cells[HDC_TYPE,i]+''''+') or ';
            sResult := sResult+ sg_List.Cells[HDC_TYPE,i]+', ';
          end
          else
          begin
            sString := sString+sJobType+''''+Cells[HDC_TYPE,i]+''''+') ';
            sResult := sResult+ sg_List.Cells[HDC_TYPE,i]+'인 직원';
            Break;
          end;
        end;
        if first_ck then
          sString := '('+sString+ ')'
        else
          sString := sString+ ')';
        first_ck := False;
        sRHDC_TYPE := sRHDC_TYPE+sResult;
      end;

      // 보훈급
      if Length(Cells[BOHUN_CD,1]) <> 0 then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString + ' and (';
          sJobType := '(BOHUN_CD = ';
        end
        else
        begin
          sJobType := '(BOHUN_CD = ';
          first_ck := True;
        end;

        sRBOHUN_CD := '보훈등급이 ';
        sResult := '';
        sJobType := '(BOHUN_CD = ';
        for i := 1 to RowCount - 1 do
        begin
          if Trim(Cells[BOHUN_CD,i + 1]) <> '' then
          begin
            sString := sString + sJobType + '''' + Cells[BOHUN_CD,i] + '''' + ') or ';
            sResult := sResult + sg_List.Cells[BOHUN_CD,i] + ', ';
          end
          else
          begin
            sString := sString + sJobType + '''' + Cells[BOHUN_CD,i] + '''' + ') ';
            sResult := sResult + sg_List.Cells[BOHUN_CD,i] + '인 직원';
            Break;
          end;
        end;
        if first_ck then
          sString := '('+sString+ ')'
        else
          sString := sString+ ')';
        first_ck := False;
        sRBOHUN_CD := sRBOHUN_CD+sResult;
      end;

      // 보훈발급지청
      if Length(Cells[BOHUN_ORG,1]) <> 0 then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString + ' and (';
          sJobType := '(BOHUN_ORG = ';
        end
        else
        begin
          sJobType := '(BOHUN_ORG = ';
          first_ck := True;
        end;

        sRBOHUN_ORG := '보훈발급지청이 ';
        sResult := '';

        sJobType := '(BOHUN_ORG = ';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[BOHUN_ORG,i+1]) <> 0 then
          begin
            sString := sString+sJobType+''''+Cells[BOHUN_ORG,i]+''''+') or ';
            sResult := sResult+ sg_List.Cells[BOHUN_ORG,i]+', ';
          end
          else
          begin
            sString := sString+sJobType+''''+Cells[BOHUN_ORG,i]+''''+') ';
            sResult := sResult+ sg_List.Cells[BOHUN_ORG,i]+'인 직원';
            Break;
          end;
        end;
        if first_ck then
          sString := '('+sString+ ')'
        else
          sString := sString+ ')';
        sRBOHUN_ORG := sRBOHUN_ORG+sResult;
        first_ck := False;
      end;

      // 자격면허명
      if Length(Cells[LIC_CD,1]) <> 0 then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString + ' and (';
        end
        else
          sString := sString + '(';

        sJobtype :=' ID in ';
        sString1 := ' LIC_CD in (';
        sRLIC_CD := '자격면허명이 ';
        sResult := '';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[LIC_CD,i+1]) <> 0 then
          begin
            sString1 := sString1+''''+Cells[LIC_CD,i]+''''+',';
            sResult := sResult+ sg_List.Cells[LIC_CD,i]+', ';
          end
          else
          begin
            sString1 := sString1+''''+Cells[LIC_CD,i]+''''+') ';
            sResult := sResult+ sg_List.Cells[LIC_CD,i]+'인 직원';
            Break;
          end;
        end;
        sString1 := ' (select distinct ID from GAQULICT where'+sString1;
        sString := sString+sJobtype+sString1;
        sString := sString+ '))';
        sRLIC_CD := sRLIC_CD+' '+sResult;
      end;

      // 상훈명
      if Length(Cells[AWARD_CD,1]) <> 0 then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString + ' and (';
        end
        else
          sString := sString + '(';

        sJobtype :=' ID in ';
        sString1 := ' AWARD_CD in (';
        sRAWARD_CD := '상훈명이 ';
        sResult := '';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[AWARD_CD,i+1]) <> 0 then
          begin
            sString1 := sString1+''''+Cells[AWARD_CD,i]+''''+',';
            sResult := sResult+ sg_List.Cells[AWARD_CD,i]+', ';
          end
          else
          begin
            sString1 := sString1+''''+Cells[AWARD_CD,i]+''''+') ';
            sResult := sResult+ sg_List.Cells[AWARD_CD,i]+'인 직원';
            Break;
          end;
        end;
        sString1 := ' (select distinct ID from GAAWARDT where'+sString1;
        sString := sString+sJobtype+sString1;
        sString := sString+ '))';
        sRAWARD_CD := sRAWARD_CD+sResult;
      end;

      // 군벌
      if Length(Cells[MIL_CLS_CD,1]) <> 0 then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString + ' and (';
        end
        else
          sString := sString + '(';

        sJobtype :=' ID in ';
        sString1 := ' MIL_CLS_CD in (';
        sRMIC_CLS_CD := '군벌이 ';
        sResult := '';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[MIL_CLS_CD,i+1]) <> 0 then
          begin
            sString1 := sString1+''''+Cells[MIL_CLS_CD,i]+''''+',';
            sResult := sResult+ sg_List.Cells[MIL_CLS_CD,i]+', ';
          end
          else
          begin
            sString1 := sString1+''''+Cells[MIL_CLS_CD,i]+''''+') ';
            sResult := sResult+ sg_List.Cells[MIL_CLS_CD,i]+'인 직원';
            Break;
          end;
        end;
        sString1 := ' (select distinct ID from GAMILSET where'+sString1;
        sString := sString+sJobtype+sString1;
        sString := sString+ '))';
        sRMIL_CLS_CD := sRMIL_CLS_CD+sResult;
      end;

      // 원적
      if Length(Cells[ADDR1_CD,1]) <> 0 then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString + ' and (';
          sJobType := '(ADDR1_CD = ';
        end
        else
        begin
          sJobType := '(ADDR1_CD = ';
          first_ck := True;
        end;

        sRADDR1_CD := '원적이 ';
        sResult := '';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[ADDR1_CD,i+1]) <> 0 then
          begin
            sString := sString+sJobType+''''+Cells[ADDR1_CD,i]+''''+') or ';
            sResult := sResult+ sg_List.Cells[ADDR1_CD,i]+', ';
          end
          else
          begin
            sString := sString+sJobType+''''+Cells[ADDR1_CD,i]+''''+') ';
            sResult := sResult+ sg_List.Cells[ADDR1_CD,i]+'인 직원';
            Break;
          end;
        end;
        if first_ck then
          sString := '('+sString+ ')'
        else
          sString := sString+ ')';
        sRADDR1_CD := sRADDR1_CD+sResult;
      end;

      // 징계구분
      if Length(Cells[CD,1]) <> 0 then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString + ' and (';
        end
        else
          sString := sString + '(';

        sJobtype :=' ID in ';
        sString1 := ' CD in (';
        sRCD := '징계구분이 ';
        sResult := '';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[CD,i+1]) <> 0 then
          begin
            sString1 := sString1+''''+Cells[CD,i]+''''+',';
            sResult := sResult+ sg_List.Cells[CD,i]+', ';
          end
          else
          begin
            sString1 := sString1+''''+Cells[CD,i]+''''+') ';
            sResult := sResult+ sg_List.Cells[CD,i]+'인 직원';
            Break;
          end;
        end;
        sString1 := ' (select distinct ID from GAPUNSHT where'+sString1;
        sString := sString + sJobtype+sString1;
        sString := sString + '))';
        sRCD := sRCD + sResult;
      end;

      // 학력구분
      if Length(Cells[SCHOLAR_CLS_CD,1]) <> 0 then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString + ' and (';
        end
        else
          sString := sString + '(';

        sJobtype :=' ID in ';
        sString1 := ' in (';
        sRSCHOLAR_CLS_CD := '최종학력구분이 ';
        sResult := '';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[SCHOLAR_CLS_CD,i+1]) <> 0 then
          begin
            sString1 := sString1+''''+Cells[SCHOLAR_CLS_CD,i]+''''+',';
            sResult := sResult+ sg_List.Cells[SCHOLAR_CLS_CD,i]+', ';
          end
          else
          begin
            sString1 := sString1+''''+Cells[SCHOLAR_CLS_CD,i]+''''+') ';
            sResult := sResult+ sg_List.Cells[SCHOLAR_CLS_CD,i]+'인 직원';
            Break;
          end;
        end;

        sString1 := '  (select A.ID from GASCHOLT A,'+
                    '   (select ID,MAX(SCHOLAR_SDTE) SCHOLAR_SDTE from GASCHOLT group by ID) B'+
                    '    where A.ID =  B.ID and A.SCHOLAR_SDTE = B.SCHOLAR_SDTE and A.SCHOLAR_CLS_CD ' +
                    sString1;

        sString := sString+sJobtype+sString1;
        sString := sString+ '))';
        sRSCHOLAR_CLS_CD := sRSCHOLAR_CLS_CD+sResult;
      end;

      // 학교명
      if Length(Cells[SCHOOL_NM_CD,1]) <> 0 then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString + ' and (';
        end
        else
          sString := sString + '(';

        sJobtype :=' ID in ';
        sString1 := ' SCHOOL_NM_CD in (';
        sRSCHOOL_NM_CD := '학교가 ';
        sResult := '';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[SCHOOL_NM_CD,i+1]) <> 0 then
          begin
            sString1 := sString1+''''+Cells[SCHOOL_NM_CD,i]+''''+',';
            sResult := sResult+ sg_List.Cells[SCHOOL_NM_CD,i]+', ';
          end
          else
          begin
            sString1 := sString1+''''+Cells[SCHOOL_NM_CD,i]+''''+') ';
            sResult := sResult+ sg_List.Cells[SCHOOL_NM_CD,i]+'인 직원';
            Break;
          end;
        end;
        sString1 := ' (select distinct ID from GASCHOLT where'+sString1;
        sString := sString+sJobtype+sString1;
        sString := sString+ '))';
        sRSCHOOL_NM_CD:= sRSCHOOL_NM_CD+sResult;
      end;

      // 전공학과
      if Length(Cells[SUBJECT_CD,1]) <> 0 then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString + ' and (';
        end
        else
          sString := sString + '(';

        sJobtype :=' ID in ';
        sString1 := ' SUBJECT_CD in (';
        sRSUBJECT_CD := '전공학과가 ';
        sResult := '';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[SUBJECT_CD,i+1]) <> 0 then
          begin
            sString1 := sString1+''''+Cells[SUBJECT_CD,i]+''''+',';
            sResult := sResult+ sg_List.Cells[SUBJECT_CD,i]+', ';
          end
          else
          begin
            sString1 := sString1+''''+Cells[SUBJECT_CD,i]+''''+') ';
            sResult := sResult+ sg_List.Cells[SUBJECT_CD,i]+'인 직원';
            Break;
          end;
        end;
        sString1 := ' (select distinct ID from GASCHOLT where'+sString1;
        sString := sString+sJobtype+sString1;
        sString := sString+ '))';
        sRSUBJECT_CD:= sRSUBJECT_CD+sResult;
      end;

      // 호봉
      if ckbx_PYSTEP.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and (PYSTEP = '+''''+sPYSTEP+''''+')'
        end
        else
          sString := '(PYSTEP = '+''''+sPYSTEP+''''+')';
        sPYSTEP := '호봉이 '+sPYSTEP+'인 직원';
      end;

      // 생일
      if ckbx_BRTH.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sYear := Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,1,2);
        if Length(sBrth1) = 0 then
        begin
          sString := sString+''''+sYear+''''+'||(substr(SSN,1,6) <= '+''''+sBRTH2+''''+')';
          sBRTH := '생일이 '+insertbar(sBRTH2)+'보다 작거나 같은 직원';
        end
        else if Length(sBrth2) = 0 then
        begin
          sString := sString+'(substr(SSN,1,6) >= '+''''+sYear+''''+'||'+''''+sBRTH1+''''+')';
          sBRTH := '생일이 '+insertbar(sBRTH1)+'보다 크거나 같은 직원';
        end
        else
        begin
          sString := sString+'(substr(SSN,1,6) >= '+''''+sBRTH1+''''+
                                   ') and (substr(SSN,1,6) <= '+''''+sBRTH2+''''+')';
          sBRTH := '생일이 '+insertbar(sYear+sBRTH1)+'보다 크거나 같고 '+insertbar(sYear+sBRTH2)+'보다 작거나 같은 직원';
       end;
      end;

      // 상훈년도
      if ckbx_Giv.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        if Length(sGiv1) = 0 then
        begin
          sString := sString+'(ID in (select distinct ID from GAAWARDT where '+
          'substring(GIV_DTE,1,6) <= '+''''+sGIV2+''''+'))';
          sGiv := '상훈 수여년도가 '+Copy(sGIV2,1,4)+'-'+Copy(sGIV2,5,2)+'보다 작거나 같은 직원';
        end
        else if Length(sGIV2) = 0 then
        begin
          sString := sString+'(ID in (select distinct ID from GAAWARDT where '+
          'substring(GIV_DTE,1,6) >= '+''''+sGIV1+''''+'))';
          sGiv := '상훈 수여년도가 '+Copy(sGIV1,1,4)+'-'+Copy(sGIV1,5,2)+'보다 크거나 같은 직원';
        end
        else
        begin
          sString := sString+'(ID in (select distinct ID from GAAWARDT where '+
          '(substring(GIV_DTE,1,6) >= '+''''+sGIV1+''''+' and substring(GIV_DTE,1,6) <= '+
          ''''+sGIV2+''''+')))';
          sGiv := '상훈 수여년도가 '+Copy(sGIV2,1,4)+'-'+Copy(sGIV2,5,2)+'보다 작거나 같고 '+
                  Copy(sGIV1,1,4)+'-'+Copy(sGIV1,5,2)+'보다 크거나 같은 직원';
        end;
      end;

      // 징계 년월
      if ckbx_Dte.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        if Length(sDTE1) = 0 then
        begin
          sString := sString+'(ID in (select distinct ID from GAPUNSHT where '+
          'substring(DTE,1,6) <= '+''''+sDTE2+''''+'))';
          sDTE := '징계년월이 '+Copy(sDTE2,1,4)+'-'+Copy(sDTE2,5,2)+'보다 작거나 같은 직원';
        end
        else if Length(sDTE2) = 0 then
        begin
          sString := sString+'(ID in (select distinct ID from GAPUNSHT where '+
          'substring(DTE,1,6) >= '+''''+sDTE1+''''+'))';
          sDTE := '징계년월이 '+Copy(sDTE1,1,4)+'-'+Copy(sDTE1,5,2)+'보다 크거나 같은 직원';
        end
        else
        begin
          sString := sString+'(ID in (select distinct ID from GAPUNSHT where '+
          '(substring(DTE,1,6) >= '+''''+sDTE1+''''+' and substring(DTE,1,6) <= '+
          ''''+sDTE2+''''+')))';
          sDTE := '징계년월이 '+Copy(sDTE2,1,4)+'-'+Copy(sDTE2,5,2)+'보다 작거나 같고 '+Copy(sDTE1,1,4)+'-'+Copy(sDTE1,5,2)+'보다 크거나 같은 직원';
        end;
      end;

      // 졸업년도
      if ckbx_SCHOLAR.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        if Length(sSCHOLAR1) = 0 then
        begin
          sString := sString+'(ID in (select distinct ID from GASCHOLT where '+
          'substring(SCHOLAR_EDTE,1,4) <= '+''''+sSCHOLAR2+''''+'))';
          sSCHOLAR := '졸업년도가 '+sSCHOLAR2+'보다 작거나 같은 직원';
        end
        else if Length(sSCHOLAR2) = 0 then
        begin
          sString := sString+'(ID in (select distinct ID from GASCHOLT where '+
          'substring(SCHOLAR_EDTE,1,4) >= '+''''+sSCHOLAR1+''''+'))';
          sSCHOLAR := '졸업년도가 '+sSCHOLAR1+'보다 크거나 같은 직원';
        end
        else
        begin
          sString := sString+'(ID in (select distinct ID from GASCHOLT where '+
          '(substring(SCHOLAR_EDTE,1,4) >= '+''''+sSCHOLAR1+''''+' and substring(SCHOLAR_EDTE,1,4) <= '+
          ''''+sSCHOLAR2+''''+')))';
          sSCHOLAR := '졸업년도가 '+sSCHOLAR2+'보다 작거나 같고 '+sSCHOLAR1+'보다 크거나 같은 직원';
        end;
      end;

      // 노조가입여부
      if ckbx_UNION_YN.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sString := sString+'(ID in (select distinct ID from GBSALBCT where UNFEE_DEDCD = ''T''))';
        sUNION_YN := '노조에 가입한 직원';
      end;

      // 결혼여부
      if ckbx_MRY.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sString := sString+'(MRY = ''1'')';
        sMry := '결혼한 직원'
      end;

      // 본원외 경력
      if ckbx_GAWOIWKT.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sString := sString+'(ID in (select distinct ID from GAWOIWKT))';
        sGAWOIWKT := '본원외 경력이 있는 직원';
      end;

      // 입사일자
    if  (CBoxIN_DTE.Checked ) and (CBoxRET_DTE.Checked = false)  then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sDTP_INDTE1 := DateToStr2(DTP_INDTE1.Date);
        sDTP_INDTE2 := DateToStr2(DTP_INDTE2.Date);
        sString := sString+'(IN_DTE >= '+''''+sDTP_INDTE1+''''+' and IN_DTE <= '+
                  ''''+sDTP_INDTE2+''''+')';

        sIN_DTE := '입사일자가 '+InsertBar(sDTP_INDTE1)+'보다 크거나 같고 '+
                   InsertBar(sDTP_INDTE2)+'보다 작거나 같은 직원';
      end

      // 퇴직일자
    else if (CBoxRET_DTE.Checked) and (CBoxIN_DTE.Checked = false) then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sDTP_RETDTE1 := DateToStr2(DTP_RETDTE1.Date);
        sDTP_RETDTE2 := DateToStr2(DTP_RETDTE2.Date);
        sString := sString+'(RET_DTE >= '+''''+sDTP_RETDTE1+''''+' and RET_DTE <= '+
                   ''''+sDTP_RETDTE2+''''+')';
        sRET_DTE := '퇴직일자가 '+InsertBar(sDTP_RETDTE1)+'보다 크거나 같고 '+
                    InsertBar(sDTP_RETDTE2)+'보다 작거나 같은 직원';
      end
  else if (CBoxRET_DTE.Checked) and (CBoxIN_DTE.Checked ) then
    BEGIN
     if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sDTP_INDTE1 := DateToStr2(DTP_INDTE1.Date);
        sDTP_INDTE2 := DateToStr2(DTP_INDTE2.Date);
        sDTP_RETDTE1 := DateToStr2(DTP_RETDTE1.Date);
        sDTP_RETDTE2 := DateToStr2(DTP_RETDTE2.Date);

        sString := sString+'(IN_DTE >= '+''''+sDTP_INDTE1+''''+' and IN_DTE <= '+
                  ''''+sDTP_INDTE2+''''+')'+'and(RET_DTE >= '+''''+sDTP_RETDTE1+''''+' and RET_DTE <= '+
                   ''''+sDTP_RETDTE2+''''+')';

    END
   else if (CBoxRET_DTE.Checked = false) and (CBoxIN_DTE.Checked = false) then
      begin

        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;
         sDTP_DTE1  := DateToStr2(DTP_DTE1.Date);

        sString :=  sString+'IN_DTE <= '+''''+sDTP_DTE1+''''+ 'and ((RET_DTE >= '+''''+sDTP_DTE1+''''+' OR RTRIM(RET_DTE) IS NULL))'   ;

      end;

      // 휴직일자 시작일
      if CBoxSUS_DTE.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sDTP_SUSDTE1 := DateToStr2(DTP_SUSDTE1.Date);
        sDTP_SUSDTE2 := DateToStr2(DTP_SUSDTE2.Date);

        sString := sString+'(ID in (select distinct ID from GAAPOINT where '+
          '(DTE >= '+''''+sDTP_SUSDTE1+''''+' and DTE <= '+
          ''''+sDTP_SUSDTE2+''''+') and (CLS_CD in (''28'',''29'',''30'',''31'',''32'',''33''))))';
        sDTP_SUSDTE := '휴직일자가 '+InsertBar(sDTP_SUSDTE1)+'보다 크거나 같고 '+
                       InsertBar(sDTP_SUSDTE2)+'보다 작거나 같은 직원';
       end;

      // 휴직일자 종료일
      if CBoxSUS_DTE2.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sDTP_SUSDTE1 := DateToStr2(DTP_SUSDTE1.Date);
        sDTP_SUSDTE2 := DateToStr2(DTP_SUSDTE2.Date);

        sString := sString+'(ID in ('+
        'select C.ID from (select A.ID, A.DTE, A.EDTE from GAAPOINT A where ' +
        'A.EDTE >= '+''''+sDTP_SUSDTE1+''''+' and EDTE <= '+ ''''+sDTP_SUSDTE2+'''' +
        'and A.CLS_CD in (''28'',''29'',''30'',''31'',''32'',''33'') and ' +
        'A.ID not in (select B.ID from GAAPOINT B where ' +
        'B.DTE >= A.DTE and B.DTE <= A.EDTE and B.CLS_CD in (''23'',''92'') ' +
        'and A.ID = B.ID ) ) C ))';

        sDTP_SUSDTE := '휴직일자가 '+InsertBar(sDTP_SUSDTE1)+'보다 크거나 같고 '+
                       InsertBar(sDTP_SUSDTE2)+'보다 작거나 같은 직원';
      end;


      // 파견일자
      if ckbx_DTP_PADTE.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sDTP_PADTE1 := DateToStr2(DTP_PADTE1.Date);
        sDTP_PADTE2 := DateToStr2(DTP_PADTE2.Date);

        sString := sString+'(ID in (select distinct ID from GAAPOINT where '+
          '(DTE >= '+''''+sDTP_PADTE1+''''+' and DTE <= '+
          ''''+sDTP_PADTE2+''''+') and (CLS_CD = ''22'')))';
        sDTP_PADTE := '파견일자가 '+InsertBar(sDTP_PADTE1)+'보다 크거나 같고 '+
                       InsertBar(sDTP_PADTE2)+'보다 작거나 같은 직원';

      end;

      // 촉탁시간제계약시작일자
      if ckbx_PPDTE1.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sDTP_PPDTE1 := DateToStr2(DTP_PPDTE1.Date);
        sDTP_PPDTE2 := DateToStr2(DTP_PPDTE2.Date);
        sString := sString+'(PPTIME_FROM >= '+''''+sDTP_PPDTE1+''''+' and PPTIME_FROM <= '+
                   ''''+sDTP_PPDTE2+''''+')';
        sDTP_PPDTE := '촉탁시간제계약시작일자가 '+InsertBar(sDTP_PPDTE1)+'보다 크거나 같고 '+
                      InsertBar(sDTP_PPDTE2)+'보다 작거나 같은 직원';
      end;

      // 촉탁시간제계약종료일자
      if ckbx_PPDTE2.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sDTP_PPDTE1 := DateToStr2(DTP_PPDTE1.Date);
        sDTP_PPDTE2 := DateToStr2(DTP_PPDTE2.Date);
        sString := sString+'(PPTIME_TO >= '+''''+sDTP_PPDTE1+''''+' and PPTIME_TO <= '+
                   ''''+sDTP_PPDTE2+''''+')';
        sDTP_PPDTE_2 := '촉탁시간제계약종료일자가 '+InsertBar(sDTP_PPDTE1)+'보다 크거나 같고 '+
                      InsertBar(sDTP_PPDTE2)+'보다 작거나 같은 직원';
      end;

      // 직급발령일
      if ckbx_POSRK_DTE.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sDTP_PADTE1 := DateToStr2(DTP_POSRK_DTE1.Date);
        sDTP_PADTE2 := DateToStr2(DTP_POSRK_DTE2.Date);
        sString := sString+'(POSRK_DTE >= '+''''+sDTP_PADTE1+''''+' and POSRK_DTE <= '+
                   ''''+sDTP_PADTE2+''''+')'+' and (POSRK_DTE is not null or datalength(POSRK_DTE) > 0)';
        sRPOSRK_DTE := '직급발령일자가 '+InsertBar(sDTP_PADTE1)+'보다 크거나 같고 '+
                      InsertBar(sDTP_PADTE2)+'보다 작거나 같은 직원';
      end;

      // 부서발령일
      if ckbx_BLN_DTE.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sDTP_PADTE1 := DateToStr2(DTP_BLN_DTE1.Date);
        sDTP_PADTE2 := DateToStr2(DTP_BLN_DTE2.Date);
        sString := sString+'(BLN_DTE >= '+''''+sDTP_PADTE1+''''+' and BLN_DTE <= '+
                   ''''+sDTP_PADTE2+''''+')'+' and (BLN_DTE is not null or datalength(BLN_DTE) > 0)';
        sRBLN_DTE := '부서발령일자가 '+InsertBar(sDTP_PADTE1)+'보다 크거나 같고 '+
                      InsertBar(sDTP_PADTE2)+'보다 작거나 같은 직원';
      end;

      // 직책발령일
      if ckbx_POS_DTE1.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sDTP_PADTE1 := DateToStr2(DTP_POS_DTE1.Date);
        sDTP_PADTE2 := DateToStr2(DTP_POS_DTE2.Date);
        sString := sString+'((POS_DTE1 >= '+''''+sDTP_PADTE1+''''+' and POS_DTE1 <= '+
                   ''''+sDTP_PADTE2+''''+')'+
                   ' or (POS_DTE2 >= '+''''+sDTP_PADTE1+''''+' and POS_DTE2 <= '+
                   ''''+sDTP_PADTE2+''''+')'+
                   ' or (POS_DTE3 >= '+''''+sDTP_PADTE1+''''+' and POS_DTE3 <= '+
                   ''''+sDTP_PADTE2+''''+')'+
                   ' or (POS_DTE4 >= '+''''+sDTP_PADTE1+''''+' and POS_DTE4 <= '+
                   ''''+sDTP_PADTE2+''''+')'+
                   ' or (POS_DTE5 >= '+''''+sDTP_PADTE1+''''+' and POS_DTE5 <= '+
                   ''''+sDTP_PADTE2+''''+'))';
        sRPOS_DTE := '직책발령일자가 '+InsertBar(sDTP_PADTE1)+'보다 크거나 같고 '+
                      InsertBar(sDTP_PADTE2)+'보다 작거나 같은 직원';
      end;

      // 직책종료일
      if ckbx_POS_DTE2.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sDTP_PADTE1 := DateToStr2(DTP_POS_DTE3.Date);
        sDTP_PADTE2 := DateToStr2(DTP_POS_DTE4.Date);
        sString := sString+'((POS_EDTE1 >= '+''''+sDTP_PADTE1+''''+' and POS_EDTE1 <= '+
                   ''''+sDTP_PADTE2+''''+')'+
                   ' or (POS_EDTE2 >= '+''''+sDTP_PADTE1+''''+' and POS_EDTE2 <= '+
                   ''''+sDTP_PADTE2+''''+')'+
                   ' or (POS_EDTE3 >= '+''''+sDTP_PADTE1+''''+' and POS_EDTE3 <= '+
                   ''''+sDTP_PADTE2+''''+')'+
                   ' or (POS_EDTE4 >= '+''''+sDTP_PADTE1+''''+' and POS_EDTE4 <= '+
                   ''''+sDTP_PADTE2+''''+')'+
                   ' or (POS_EDTE5 >= '+''''+sDTP_PADTE1+''''+' and POS_EDTE5 <= '+
                   ''''+sDTP_PADTE2+''''+'))';
        sRPOS_DTE2 := '직책종료일자가 '+InsertBar(sDTP_PADTE1)+'보다 크거나 같고 '+
                      InsertBar(sDTP_PADTE2)+'보다 작거나 같은 직원';
      end;

      // 성별
      if (ckbx_SEX1.Checked) or  (ckbx_SEX2.Checked) then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        if (ckbx_SEX1.Checked) and (ckbx_SEX2.Checked =  False) then
        begin
          sString := sString+'(substring(SSN,7,1) = ''1'') and (datalength(SSN) = 13)';
          sRSEX := '성별이 남자인 직원';
        end;

        if (ckbx_SEX1.Checked =  False) and (ckbx_SEX2.Checked) then
        begin
          sString := sString+'(substring(SSN,7,1) = ''2'') and (datalength(SSN) = 13)';
          sRSEX := '성별이 여자인 직원';
        end;
      end;

      if sString = '(datalength(RTRIM(RET_DTE)) = 0 or RTRIM(RET_DTE) is null)' then
      begin
        if MessageDlg('전체조회를 하시겠습니까?.',mtConfirmation,[mbYes,mbNo],0) = mrNo then
        begin
          pl_Wait2.Visible := False;
          Exit;
        end;
      end;

      With CDSet1 do
      begin
        try
          Screen.Cursor := crSqlWait;
          gb_Where := sString;

          Close;
          SQL.Clear;
         { SQL.Add(' SELECT A.*,SCHOOL_NM_CD SCOOL_NM,E.CODNAME SUBJECT, H.EDTE FROM ( ');
          SQL.Add(' SELECT *, NULL CHK_YN FROM GAINSAMT  ');
          SQL.Add(' WHERE '  + sString  + ' ) A,');
          SQL.Add(' (SELECT A.ID,A.SCHOOL_NM_CD,SUBJECT_CD FROM GASCHOLT A,   ');
          SQL.Add('   (SELECT  ID,MAX(SCHOLAR_SDTE) SCHOLAR_SDTE FROM GASCHOLT ');
          SQL.Add('     GROUP BY ID) B ');
          SQL.Add('   WHERE A.ID =  B.ID  ');
          SQL.Add('     AND A.SCHOLAR_SDTE = B.SCHOLAR_SDTE ');
          SQL.Add('  ) C ,/*(SELECT	CCD,	CODNAME FROM CCCODEST  WHERE CODEGUBN = ''001'' ) D,*/');
          SQL.Add('  (SELECT	CCD,	CODNAME FROM CCCODEST  WHERE CODEGUBN = ''023'' ) E,( ');
          SQL.Add('      SELECT F.ID, F.EDTE FROM GAAPOINT F,( ');
          SQL.Add('   SELECT ID, MAX(DTE) DTE, MAX(SEQ) SEQ FROM GAAPOINT ');
          SQL.Add('  WHERE 1=1 ');
          SQL.Add('  GROUP BY ID ) G ');
          SQL.Add('  WHERE F.ID = G.ID ');
          SQL.Add('    AND F.DTE = G.DTE ');
          SQL.Add('    AND F.SEQ = G.SEQ ) H ');
          SQL.Add(' WHERE A.ID *= C.ID ');
          SQL.Add('   /*AND C.SCHOOL_NM_CD *= D.CCD*/ ');
          SQL.Add('   AND C.SUBJECT_CD   *= E.CCD ');
          SQL.Add('   AND A.ID *= H.ID ');
          SQL.Add(' ORDER BY A.ID ');
          }
          SQL.Add(' SELECT A.*                                                                                                       ');
          SQL.Add('      ,case when isnull(A.SEX_CLS,'''') ='''' and  substring(A.SSN,7,1) in (''1'',''3'',''5'',''7'') then ''M''   ');
          SQL.Add('            when isnull(A.SEX_CLS,'''') ='''' and  substring(A.SSN,7,1) in (''2'',''4'',''6'',''8'') then ''F''   ');
          SQL.Add('            when A.SEX_CLS =''1'' then ''M'' else ''F'' end  SEX                                                  ');
          SQL.Add('      ,case when isnull(K.UNFEE_DEDCD,'''') =''T'' then ''Y'' else ''N'' end UNIONY                               ');
          SQL.Add('      ,case when isnull(A.MRY,''0'') = ''1'' then ''Y'' else ''N'' end  MRYYN                                     ');
          SQL.Add('      ,case when isnull(A.HOUSING_YN,''0'') = ''1'' then ''Y'' else ''N'' end  HOUSING                            ');
          SQL.Add('      ,SCHOOL_NM_CD SCOOL_NM,E.CODNAME SUBJECT, H.EDTE                                                            ');
          SQL.Add('      ,case when len(A.ADDR_ZIP) =6 then Y.ZIPNM                                                                  ');
          SQL.Add('            when len(A.ADDR_ZIP) =5 then A.JUSO else '''' end  JUSO1                                              ');
          SQL.Add('      ,(SELECT SORT FROM CCCODEST AB where A.JOBTYPE_CD = AB.CCD AND AB.CODEGUBN = ''005'') SORT                  ');
          SQL.Add('      ,(SELECT SORT FROM CCCODEST AC where A.POSRK_CD   = AC.CCD AND AC.CODEGUBN = ''007'') SSORT                 ');
          SQL.Add('      ,NULL CHK_YN                                                                                                ');
          SQL.Add(' FROM  GAINSAMT A,                                                                                                ');
          SQL.Add(' ( SELECT A.ID,A.SCHOOL_NM_CD,SUBJECT_CD FROM GASCHOLT A,   ');
          SQL.Add('   (select  ID,MAX(SCHOLAR_SDTE) SCHOLAR_SDTE from GASCHOLT ');
          SQL.Add('     group by ID) B  ');
          SQL.Add('   WHERE A.ID =  B.ID  ');
          SQL.Add('     AND A.SCHOLAR_SDTE = B.SCHOLAR_SDTE ');
          SQL.Add('  ) C ,/*(SELECT	CCD,	CODNAME FROM CCCODEST  WHERE CODEGUBN = ''001'' ) D,*/');
          SQL.Add('  (SELECT	CCD,	CODNAME FROM CCCODEST  WHERE CODEGUBN = ''023'' ) E,( ');
          SQL.Add('      SELECT F.ID, F.EDTE FROM GAAPOINT F,( ');
          SQL.Add('   SELECT ID, MAX(DTE) DTE, MAX(SEQ) SEQ FROM GAAPOINT ');
          SQL.Add('  WHERE 1=1 ');
          SQL.Add('  GROUP BY ID ) G ');
          SQL.Add('  WHERE F.ID = G.ID ');
          SQL.Add('    AND F.DTE = G.DTE ');
          SQL.Add('    AND F.SEQ = G.SEQ ) H ');
          SQL.Add('    ,GBSALBCT K  ');
          SQL.Add('   , (select ZIPCODE ,ZIPNM from GAZIPNOT group by ZIPCODE ,ZIPNM ) Y ');
          SQL.Add(' WHERE '  + sString + ' ');
          SQL.Add('   AND A.ID *= C.ID ');
          SQL.Add('   /*AND C.SCHOOL_NM_CD *= D.CCD*/ ');
          SQL.Add('   AND C.SUBJECT_CD   *= E.CCD ');
          SQL.Add('   AND A.ID *= H.ID ');
          SQL.Add('   AND A.ID *= K.ID ');
          SQL.Add('   AND A.ADDR_ZIP *= Y.ZIPCODE ');
          SQL.Add('   AND substring(A.ID,1,1) not in (''T'',''Y'',''U'') ');
          SQL.Add('   AND isnull(A.CLNC_ACT_YN,'''') <> ''출근관리용''');

          mEMO1.Text := sQL.Text;
          Open;

        finally
          Screen.Cursor := crDefault;
        end;
      end;

      i := 1;
      if GA1251S = nil then
      begin
        GA1251S := TGA1251S.create(Application); //화면을 활성화
        GA1251S.mm_Result.Clear;

        // 기본사항
        if Length(sRJobType) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRJobType);
          Inc(i);
        end;
        if Length(sRPOSRK) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRPOSRK);
          Inc(i);
        end;
        if Length(sRDEPT) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRDEPT);
          Inc(i);
        end;
        if Length(sRJOB) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRJOB);
          Inc(i);
        end;
        if Length(sRDUTY) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRDUTY);
          Inc(i);
        end;
        if Length(sRCOST_UNT) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRCOST_UNT);
          Inc(i);
        end;
        if Length(sPYSTEP) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sPYSTEP);
          Inc(i);
        end;

        // 날짜관련사항
        if Length(sIN_DTE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sIN_DTE);
          Inc(i);
        end;
        if Length(sRET_DTE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRET_DTE);
          Inc(i);
        end;
        if Length(sDTP_SUSDTE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_SUSDTE);
          Inc(i);
        end;
        if Length(sDTP_PADTE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_PADTE);
          Inc(i);
        end;
        if Length(sDTP_PPDTE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_PPDTE);
          Inc(i);
        end;
        if Length(sDTP_PPDTE_2) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_PPDTE_2);
          Inc(i);
        end;
        if Length(sBRTH) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sBRTH);
          Inc(i);
        end;

        // 장애/보훈사항
        if Length(sRHDC_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRHDC_CD);
          Inc(i);
        end;
        if Length(sRHDC_TYPE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRHDC_TYPE);
          Inc(i);
        end;
        if Length(sRBOHUN_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRBOHUN_CD);
          Inc(i);
        end;
        if Length(sRBOHUN_ORG) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRBOHUN_ORG);
          Inc(i);
        end;

        // 선택사항
        if Length(sUNION_YN) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sUNION_YN);
          Inc(i);
        end;
        if Length(sMRY) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sMRY);
          Inc(i);
        end;
        if Length(sGAWOIWKT) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sGAWOIWKT);
          Inc(i);
        end;

        // 자격면허
        if Length(sRLIC_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRLIC_CD);
          Inc(i);
        end;

        // 상훈
        if Length(sGiv) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sGiv);
          Inc(i);
        end;
        if Length(sRAWARD_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRAWARD_CD);
          Inc(i);
        end;

        // 병역
        if Length(sRMIL_CLS_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRMIL_CLS_CD);
          Inc(i);
        end;

        // 원적
        if Length(sRADDR1_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRADDR1_CD);
          Inc(i);
        end;

        // 징계
        if Length(sDte) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDte);
          Inc(i);
        end;
        if Length(sRCD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRCD);
          Inc(i);
        end;

        // 학력
        if Length(sRSCHOLAR_CLS_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSCHOLAR_CLS_CD);
          Inc(i);
        end;
        if Length(sRSCHOOL_NM_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSCHOOL_NM_CD);
          Inc(i);
        end;
        if Length(sRSUBJECT_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSUBJECT_CD);
          Inc(i);
        end;
        if Length(sSCHOLAR) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sSCHOLAR);
          Inc(i);
        end;
        if Length(sRPOSRK_DTE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRPOSRK_DTE);
          Inc(i);
        end;
        if Length(sRBLN_DTE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRBLN_DTE);
          Inc(i);
        end;
        if Length(sRPOS_DTE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRPOS_DTE);
          Inc(i);
        end;
        if Length(sRPOS_DTE2) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRPOS_DTE2);
          Inc(i);
        end;
        if Length(sRSEX) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSEX);
          Inc(i);
        end;

        GA1251S.StringGrid_Data_Setting;
        GA1251S.show;
        
      end
      else
      begin
        GA1251S.mm_Result.Clear;
        GA1251S.WindowState := wsNormal;
        // 기본사항
        if Length(sRJobType) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRJobType);
          Inc(i);
        end;
        if Length(sRPOSRK) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRPOSRK);
          Inc(i);
        end;
        if Length(sRDEPT) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRDEPT);
          Inc(i);
        end;
        if Length(sRJOB) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRJOB);
          Inc(i);
        end;
        if Length(sRDUTY) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRDUTY);
          Inc(i);
        end;
        if Length(sRCOST_UNT) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRCOST_UNT);
          Inc(i);
        end;
        if Length(sPYSTEP) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sPYSTEP);
          Inc(i);
        end;

        // 날짜관련사항
        if Length(sIN_DTE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sIN_DTE);
          Inc(i);
        end;
        if Length(sRET_DTE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRET_DTE);
          Inc(i);
        end;
        if Length(sDTP_SUSDTE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_SUSDTE);
          Inc(i);
        end;
        if Length(sDTP_PADTE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_PADTE);
          Inc(i);
        end;
        if Length(sDTP_PPDTE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_PPDTE);
          Inc(i);
        end;
        if Length(sBRTH) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sBRTH);
          Inc(i);
        end;

        // 장애/보훈사항
        if Length(sRHDC_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRHDC_CD);
          Inc(i);
        end;
        if Length(sRHDC_TYPE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRHDC_TYPE);
          Inc(i);
        end;
        if Length(sRBOHUN_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRBOHUN_CD);
          Inc(i);
        end;
        if Length(sRBOHUN_ORG) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRBOHUN_ORG);
          Inc(i);
        end;

        // 선택사항
        if Length(sUNION_YN) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sUNION_YN);
          Inc(i);
        end;
        if Length(sMRY) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sMRY);
          Inc(i);
        end;
        if Length(sGAWOIWKT) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sGAWOIWKT);
          Inc(i);
        end;

        // 자격면허
        if Length(sRLIC_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRLIC_CD);
          Inc(i);
        end;

        // 상훈
        if Length(sGiv) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sGiv);
          Inc(i);
        end;
        if Length(sRAWARD_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRAWARD_CD);
          Inc(i);
        end;

        // 병역
        if Length(sRMIL_CLS_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRMIL_CLS_CD);
          Inc(i);
        end;

        // 원적
        if Length(sRADDR1_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRADDR1_CD);
          Inc(i);
        end;

        // 징계
        if Length(sDte) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDte);
          Inc(i);
        end;
        if Length(sRCD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRCD);
          Inc(i);
        end;

        // 학력
        if Length(sRSCHOLAR_CLS_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSCHOLAR_CLS_CD);
          Inc(i);
        end;
        if Length(sRSCHOOL_NM_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSCHOOL_NM_CD);
          Inc(i);
        end;
        if Length(sRSUBJECT_CD) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSUBJECT_CD);
          Inc(i);
        end;
        if Length(sSCHOLAR) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sSCHOLAR);
          Inc(i);
        end;
        if Length(sRPOSRK_DTE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRPOSRK_DTE);
          Inc(i);
        end;
        if Length(sRBLN_DTE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRBLN_DTE);
          Inc(i);
        end;
        if Length(sRPOS_DTE) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRPOS_DTE);
          Inc(i);
        end;
        if Length(sRPOS_DTE2) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRPOS_DTE2);
          Inc(i);
        end;
        if Length(sRSEX) > 0 then
        begin
          GA1251S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSEX);
          Inc(i);
        end;

        GA1251S.show;
      end;
    end;
    
  finally
    pl_Wait2.Visible := False;
  end;
end;

procedure TGA1250S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    dblcbx_DEPT_CD.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;
  cbb_Dept.Visible := False;
  dblcbx_DEPT_CD.Visible := True;
end;

procedure TGA1250S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        dblcbx_DEPT_CD.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
        dblcbx_JOBTYPE_CDClick(dblcbx_DEPT_CD);
      end;
      cbb_Dept.DroppedDown := False;
    end
    else
    begin
      cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA1250S.cbb_Dept2Exit(Sender: TObject);
begin
  if cbb_Dept2.ItemIndex >= 0 then
    dblcbx_Lu_COST_UNT_CD.KeyValue := st_DeptCD2[cbb_Dept2.ItemIndex];
    
  cbb_Dept2.Visible := False;
  dblcbx_Lu_COST_UNT_CD.Visible := True;
end;

procedure TGA1250S.cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
var
  S : array[0..255] of Char;
  sText : String;
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept2.Text)) = 0 then
      Exit;

    if cbb_Dept2.DroppedDown then
    begin
      if cbb_Dept2.ItemIndex >= 0 then
      begin
        dblcbx_Lu_COST_UNT_CD.KeyValue := st_DeptCD2[cbb_Dept2.ItemIndex];
        dblcbx_JOBTYPE_CDClick(dblcbx_Lu_COST_UNT_CD);
      end;
      cbb_Dept2.DroppedDown := False;
    end
    else
    begin
      sText := cbb_Dept2.Text;
      StrPCopy(S, sText);
      cbb_Dept2.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA1250S.dblcbx_DEPT_CDEnter(Sender: TObject);
begin
  if ((Sender as TDBLookupCombobox).ReadOnly = False) and
     ((Sender as TDBLookupCombobox).Name = 'dblcbx_DEPT_CD') then
  begin
    if (dblcbx_DEPT_CD.KeyValue <> null) then
    begin
      cbb_Dept.ItemIndex := st_DeptCd.IndexOf(dblcbx_DEPT_CD.KeyValue);
    end
    else
      cbb_Dept.ItemIndex := -1;
    cbb_Dept.Visible := True;
    (Sender as TDBLookupCombobox).Visible := False;
    cbb_Dept.SetFocus;
  end
  else if ((Sender as TDBLookupCombobox).ReadOnly = False) and
     ((Sender as TDBLookupCombobox).Name = 'dblcbx_Lu_COST_UNT_CD') then
  begin
    if (dblcbx_Lu_COST_UNT_CD.KeyValue <> null) then
    begin
      cbb_Dept2.ItemIndex := st_DeptCd2.IndexOf(dblcbx_Lu_COST_UNT_CD.KeyValue);
    end
    else
      cbb_Dept2.ItemIndex := -1;
    cbb_Dept2.Visible := True;
    (Sender as TDBLookupCombobox).Visible := False;
    cbb_Dept2.SetFocus;
  end;
end;

procedure TGA1250S.dblcbx_JOBTYPE_CDClick(Sender: TObject);
var
  i,nTag : Integer;
  bool_Chk : Boolean;
  sText : String;
  sKeyValue : String;
begin
  if (dblcbx_JOBTYPE_CD.KeyValue <> null) then
  begin
     //클라이언트 데이터셋을 초기화하기 위해 닫는다.
     GADMCOS.CDSet0507.Active := False;
     //직종콤보에서 직종코드를 얻어온다.
     sKeyValue := dblcbx_JOBTYPE_CD.KeyValue;
     //직종에 대한직급만 선택한다.
     GADMCOS.CDSet0507.Filter := 'JOBTYPE_CD = '''+sKeyValue+'''';   // 직급
     GADMCOS.CDSet0507.Filtered := True;
     GADMCOS.CDSet0507.Active := True;
  end;

  bool_Chk := False;
  With (Sender as TDBLookupComboBox) do
  begin
    sText := Text;

    if Length(sText) = 0 then
      Exit;

    nTag := (Sender as TDBLookupComboBox).Tag;
    if (Length(sg_CdList.Cells[nTag,sg_CdList.RowCount-1]) <> 0) then
    begin
      sg_CdList.RowCount := sg_CdList.RowCount+1;
      sg_List.RowCount := sg_List.RowCount+1;
    end;

    for i := 1 to sg_CdList.RowCount-1 do
    begin
      if Length(sg_CdList.Cells[nTag,i]) = 0 then
      begin
        Bool_Chk := False;
        Break;
      end
      else if sg_CdList.Cells[nTag,i] = KeyValue then
      begin
        sg_List.Row := i;
        sg_List.Col := nTag;
        ShowMessage('이미 조회목록에 있습니다 !');
        bool_Chk := True;
        Exit;
      end;
    end;

    if Bool_Chk = False then
    begin
      sg_CdList.Cells[nTag,i] := KeyValue;
      sg_List.Cells[nTag,i] := sText;
    end;
  end;
end;

procedure TGA1250S.cbb_SchoolExit(Sender: TObject);
begin
  if cbb_School.ItemIndex >= 0 then
  begin
    dblcbx_SCHOOL_NM_CD.KeyValue := st_SchoolCD[cbb_School.ItemIndex];
  end;
  cbb_School.Visible := False;
  dblcbx_SCHOOL_NM_CD.Visible := True;
end;

procedure TGA1250S.cbb_SchoolKeyPress(Sender: TObject; var Key: Char);
var
  S : array[0..255] of Char;
  sText, sString : String;
begin

  if Key <> #13 then
    Exit;

  if Length(Trim(cbb_School.Text)) = 0 then
    Exit;

  if cbb_School.DroppedDown then
  begin
    if find_School(cbb_School.ItemIndex) then
      cbb_School.DroppedDown := False;
  end
  else
  begin
    if (Length(Trim(cbb_School.Text)) > 0) and (Key = #13) then
    begin
      sText := cbb_School.Text+'%';
      cbb_School.Clear;
      st_SchoolCd.Clear;

      With CDSet12 do
      begin
        Close;
        SQL.Clear;

        //-------------------------------------------------------------------
        //	RPC Name	: gaa_sel_CCCODESTGASCHOLT				|
        //	Description	: 공통코드테이블을 조회한다. 				|
        //	Relational Table: CCCODEST						|
        //-------------------------------------------------------------------
        sString := ' SELECT CCD, CODEGUBN, CODNAME, ETC '
                  +' FROM CCCODEST '
                  +' WHERE CODEGUBN = ''001'' '
                  +' AND CODNAME LIKE ''' + sText + ''' ';

        sString := sString + ' ORDER BY CODNAME';
        SQL.Text := sString;
        Open;

        While Not Eof do
        begin
          cbb_School.Items.Add(FieldByName('CODNAME').AsString);
          st_SchoolCd.Add(FieldByName('CCD').AsString);
          Next;
        end;
      end;

      if CDSet12.IsEmpty then
      begin
        cbb_School.Text := Copy(sText,1,Length(sText)-1);
        ShowMessage('검색대상이 없습니다 !');
        Exit;
      end;

      StrPCopy(S, cbb_School.Text);
      // LB_SELECTSTRING message는 S(Edit1.Text)에 가장 근접한 list item의
      // index를 리턴한다
      with cbb_School do
      begin
        ItemIndex := Perform(LB_SELECTSTRING, 0, LongInt(@S));

        dblcbx_SCHOOL_NM_CD.KeyValue := st_SchoolCd[ItemIndex];
        cbb_School.Text := Items[ItemIndex];
        //find_School(ItemIndex);
      end;

      SendMessage(cbb_School.Handle, CB_SHOWDROPDOWN, Integer(True), 0);

      Key := #0;
    end;
  end;
end;

procedure TGA1250S.cbb_SubjectExit(Sender: TObject);
begin
  if cbb_Subject.ItemIndex >= 0 then
  begin
    dblcbx_SUBJECT_CD.KeyValue := st_SchoolCD[cbb_Subject.ItemIndex];
  end;
  cbb_Subject.Visible := False;
  dblcbx_SUBJECT_CD.Visible := True;
end;

procedure TGA1250S.cbb_SubjectKeyPress(Sender: TObject; var Key: Char);
var
  S : array[0..255] of Char;
  sText, sString : String;
begin
  if Key <> #13 then
    Exit;

  if Length(Trim(cbb_Subject.Text)) = 0 then
    Exit;

  if cbb_Subject.DroppedDown then
  begin
    if find_Subject(cbb_Subject.ItemIndex) then
      cbb_Subject.DroppedDown := False;
  end
  else
  begin
    if (Length(Trim(cbb_Subject.Text)) > 0) and (Key = #13) then
    begin
      sText := cbb_Subject.Text+'%';
      cbb_Subject.Clear;
      st_SchoolCd.Clear;

      With CDSet12 do
      begin
        Close;
        SQL.Clear;

        //-------------------------------------------------------------------
        //	RPC Name	: gaa_sel_CCCODESTGASCHOLT				|
        //	Description	: 공통코드테이블을 조회한다. 				|
        //	Relational Table: CCCODEST						|
        //-------------------------------------------------------------------
        sString := ' SELECT CCD, CODEGUBN, CODNAME, ETC '
                  +' FROM CCCODEST '
                  +' WHERE CODEGUBN = ''023'' '
                  +' AND CODNAME LIKE ''' + sText + ''' ';

        sString := sString + ' ORDER BY CCD';
        SQL.Text := sString;
        Open;

        While Not Eof do
        begin
          cbb_Subject.Items.Add(FieldByName('CODNAME').AsString);
          st_SchoolCd.Add(FieldByName('CCD').AsString);
          Next;
        end;
      end;

      if CDSet12.IsEmpty then
      begin
        cbb_Subject.Text := Copy(sText,1,Length(sText)-1);
        ShowMessage('검색대상이 없습니다 !');
        Exit;
      end;

      StrPCopy(S, cbb_Subject.Text);
      with cbb_Subject do
      begin
        ItemIndex := Perform(LB_SELECTSTRING, 0, LongInt(@S));

        dblcbx_SUBJECT_CD.KeyValue := st_SchoolCd[ItemIndex];
        cbb_Subject.Text := Items[ItemIndex];
      end;

      SendMessage(cbb_Subject.Handle, CB_SHOWDROPDOWN, Integer(True), 0);

      Key := #0;
    end;
  end;
end;

procedure TGA1250S.dblcbx_SCHOOL_NM_CDEnter(Sender: TObject);
begin
  if ((Sender as TDBLookupCombobox).ReadOnly = False) then
  begin
    if (dblcbx_SCHOOL_NM_CD.KeyValue <> null) then
      cbb_School.Text := dblcbx_SCHOOL_NM_CD.Text;
    cbb_School.Visible := True;
    (Sender as TDBLookupCombobox).Visible := False;
    cbb_School.SetFocus;
  end;
end;

procedure TGA1250S.dblcbx_SUBJECT_CDEnter(Sender: TObject);
begin
  if ((Sender as TDBLookupCombobox).ReadOnly = False) then
  begin
    if (dblcbx_SUBJECT_CD.KeyValue <> null) then
      cbb_Subject.Text := dblcbx_SUBJECT_CD.Text;
    cbb_Subject.Visible := True;
    (Sender as TDBLookupCombobox).Visible := False;
    cbb_Subject.SetFocus;
  end;
end;

function TGA1250S.find_School(ItemIndex : Integer) : Boolean;
var
  i,nTag : Integer;
  bool_Chk : Boolean;
  KeyValue,sText : String;
begin
  bool_Chk := False;
  With cbb_School do
  begin
    if ItemIndex < 0 then
     Exit;

    sText := Text;
    KeyValue := st_SchoolCd[ItemIndex];
    nTag := SCHOOL_NM_CD;
    for i := 1 to sg_CdList.RowCount-1 do
    begin
      if Length(sg_CdList.Cells[nTag,i]) = 0 then
      begin
        Bool_Chk := False;
        Break;
      end
      else if sg_CdList.Cells[nTag,i] = KeyValue then
      begin
        sg_List.Row := i;
        sg_List.Col := nTag;
        ShowMessage('이미 조회목록에 있습니다 !');
        find_School := False;
        bool_Chk := True;
        Exit;
      end;
    end;

    if Bool_Chk = False then
    begin
      sg_CdList.Cells[nTag,i] := KeyValue;
      sg_List.Cells[nTag,i] := sText;
      find_School := True;
    end;
  end;
end;

function TGA1250S.find_Subject(ItemIndex : Integer) : Boolean;
var
  i,nTag : Integer;
  bool_Chk : Boolean;
  KeyValue,sText : String;
begin
  bool_Chk := False;
  With cbb_Subject do
  begin
    if ItemIndex < 0 then
     Exit;

    sText := Text; 
    KeyValue := st_SchoolCd[ItemIndex];
    nTag := SUBJECT_CD;
    for i := 1 to sg_CdList.RowCount-1 do
    begin
      if Length(sg_CdList.Cells[nTag,i]) = 0 then
      begin
        Bool_Chk := False;
        Break;
      end
      else if sg_CdList.Cells[nTag,i] = KeyValue then
      begin
        sg_List.Row := i;
        sg_List.Col := nTag;
        ShowMessage('이미 조회목록에 있습니다 !');
        find_Subject := False;
        bool_Chk := True;
        Exit;
      end;
    end;

    if Bool_Chk = False then
    begin
      sg_CdList.Cells[nTag,i] := KeyValue;
      sg_List.Cells[nTag,i] := sText;
      find_Subject := True;
    end;
  end;
end;

procedure TGA1250S.sg_ListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    ppDeleteClick(Sender);
  end;
end;

procedure TGA1250S.cbb_DeptChange(Sender: TObject);
begin
  if not cbb_Dept.Droppeddown then
  begin
    if cbb_Dept.ItemIndex >= 0 then
    begin
      dblcbx_DEPT_CD.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
      dblcbx_JOBTYPE_CDClick(dblcbx_DEPT_CD);
      //cbb_Dept.ItemIndex := -1;
    end;
  end;
end;

procedure TGA1250S.cbb_Dept2Change(Sender: TObject);
begin
  if not cbb_Dept2.Droppeddown then
  begin
    if cbb_Dept2.ItemIndex >= 0 then
    begin
      dblcbx_Lu_COST_UNT_CD.KeyValue := st_DeptCD2[cbb_Dept2.ItemIndex];
      dblcbx_JOBTYPE_CDClick(dblcbx_Lu_COST_UNT_CD);
    end;
  end;
end;

procedure TGA1250S.dblcbx_SCHOLAR_CLS_CDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    (Sender as TDBLookupComboBox).KeyValue := '';
  end;
end;

procedure TGA1250S.dblcbx_JOBTYPE_CDExit(Sender: TObject);
var
   sKeyValue : String;
begin
   if (dblcbx_JOBTYPE_CD.KeyValue <> null) then
   begin
      //클라이언트 데이터셋을 초기화하기 위해 닫는다.
      GADMCOS.CDSet0507.Active := False;
      //직종콤보에서 직종코드를 얻어온다.
      sKeyValue := dblcbx_JOBTYPE_CD.KeyValue;
      //직종에 대한직급만 선택한다.
      GADMCOS.CDSet0507.Filter := 'JOBTYPE_CD = '''+sKeyValue+'''';   // 직급
      GADMCOS.CDSet0507.Filtered := True;
      GADMCOS.CDSet0507.Active := True;
   end;
end;

procedure TGA1250S.bbt_JobTypeClick(Sender: TObject);
var
  i,nTag : Integer;
  bool_Chk : Boolean;
  sText : String;
  sKeyValue : String;
  pXY : TPoint;
begin
  bool_Chk := False;
  nTag := JOBTYPE;

  for i := 0 to cklbx_JobType.Items.Count-1 do
    cklbx_JobType.State[I] := cbUnChecked;
     
  if Length(sg_CdList.Cells[nTag,1]) = 0 then
  begin
    pl_JOBTYPE.Visible := True;
    Exit;
  end;

  for i := 1 to sg_CdList.RowCount-1 do
  begin
    if Length(sg_CdList.Cells[nTag,i]) = 0 then
    begin
      Continue;
    end
    else
    begin
      sText := Format('%-100s',[sg_List.Cells[nTag,i]])+sg_CdList.Cells[nTag,i];
      if cklbx_JobType.Items.IndexOf(sText) >= 0 then
        cklbx_JobType.Checked[cklbx_JobType.Items.IndexOf(sText)] := True;
    end;
  end;
  pl_JobType.Visible := True;

end;

procedure TGA1250S.bbt_PosrkClick(Sender: TObject);
var
  i,nTag : Integer;
  bool_Chk : Boolean;
  sText : String;
  sKeyValue : String;
  pXY : TPoint;
begin
  bool_Chk := False;
  nTag := POSRK;

  for i := 0 to cklbx_POSRK.Items.Count-1 do
    cklbx_POSRK.State[i] := cbUnChecked;

  if Length(sg_CdList.Cells[nTag,1]) = 0 then
  begin
    pl_POSRK.Visible := True;
    Exit;
  end;

  for i := 1 to sg_CdList.RowCount-1 do
  begin
    if Length(sg_CdList.Cells[nTag,i]) = 0 then
    begin
      Continue;
    end
    else
    begin
      sText := Format('%-100s',[sg_List.Cells[nTag,i]])+sg_CdList.Cells[nTag,i];
      if cklbx_POSRK.Items.IndexOf(sText) >= 0 then
        cklbx_POSRK.Checked[cklbx_POSRK.Items.IndexOf(sText)] := True;
    end;
  end;
  pl_POSRK.Visible := True;
end;

procedure TGA1250S.bbt_JobClick(Sender: TObject);
var
  i,nTag : Integer;
  bool_Chk : Boolean;
  sText : String;
  sKeyValue : String;
  pXY : TPoint;
begin
  bool_Chk := False;
  nTag := JOB;

  for i := 0 to cklbx_JOB.Items.Count-1 do
    cklbx_JOB.State[i] := cbUnChecked;

  if Length(sg_CdList.Cells[nTag,1]) = 0 then
  begin
    pl_JOB.Visible := True;
    Exit;
  end;

  for i := 1 to sg_CdList.RowCount-1 do
  begin
    if Length(sg_CdList.Cells[nTag,i]) = 0 then
    begin
      Continue;
    end
    else
    begin
      sText := Format('%-100s',[sg_List.Cells[nTag,i]])+sg_CdList.Cells[nTag,i];
      if cklbx_JOB.Items.IndexOf(sText) >= 0 then
        cklbx_JOB.Checked[cklbx_JOB.Items.IndexOf(sText)] := True;
    end;
  end;
  pl_JOB.Visible := True;
end;

procedure TGA1250S.BitBtn2Click(Sender: TObject);
begin
  pl_JOBTYPE.Visible := False;
end;

procedure TGA1250S.BitBtn7Click(Sender: TObject);
begin
  pl_POSRK.Visible := False;
end;

procedure TGA1250S.BitBtn9Click(Sender: TObject);
begin
  pl_JOB.Visible := False;
end;

procedure TGA1250S.BitBtn3Click(Sender: TObject);
var
  i : Integer;
  sCD,sText : String;
begin
  for i := 0 to cklbx_JobType.Items.Count-1 do
  begin
    if cklbx_JobType.State[i] = cbChecked then
    begin
      sText := Trim(Copy(cklbx_JobType.Items[i],1,100));
      sCD := Trim(Copy(cklbx_JobType.Items[i],101,Length(cklbx_JobType.Items[i])));
      Add_Item(JOBTYPE,sCD,sText);
    end;
  end;
  pl_JOBTYPE.Visible := False;
end;

procedure TGA1250S.Add_Item(Job:Integer;KeyValue:String;sText:String);
var
  i,nTag : Integer;
  bool_Chk : Boolean;
begin
  bool_Chk := False;

  nTag := Job;
  if (Length(sg_CdList.Cells[nTag,sg_CdList.RowCount-1]) <> 0) then
  begin
    sg_CdList.RowCount := sg_CdList.RowCount+1;
    sg_List.RowCount := sg_List.RowCount+1;
  end;

  for i := 1 to sg_CdList.RowCount-1 do
  begin
    if Length(sg_CdList.Cells[nTag,i]) = 0 then
    begin
      Bool_Chk := False;
      Break;
    end
    else if sg_CdList.Cells[nTag,i] = KeyValue then
    begin
      bool_Chk := True;
      Exit;
    end;
  end;

  if Bool_Chk = False then
  begin
    sg_CdList.Cells[nTag,i] := KeyValue;
    sg_List.Cells[nTag,i] := sText;
  end;
end;

procedure TGA1250S.BitBtn8Click(Sender: TObject);
var
  i : Integer;
  sCD,sText : String;
begin
  for i := 0 to cklbx_POSRK.Items.Count-1 do
  begin
    if cklbx_POSRK.State[i] = cbChecked then
    begin
      sText := Trim(Copy(cklbx_POSRK.Items[i],1,100));
      sCD := Trim(Copy(cklbx_POSRK.Items[i],101,Length(cklbx_POSRK.Items[i])));
      Add_Item(POSRK,sCD,sText);
    end;
  end;
  pl_POSRK.Visible := False;
end;

procedure TGA1250S.BitBtn10Click(Sender: TObject);
var
  i : Integer;
  sCD,sText : String;
begin
  for i := 0 to cklbx_Job.Items.Count-1 do
  begin
    if cklbx_Job.State[i] = cbChecked then
    begin
      sText := Trim(Copy(cklbx_Job.Items[i],1,100));
      sCD := Trim(Copy(cklbx_Job.Items[i],101,Length(cklbx_Job.Items[i])));
      Add_Item(JOB,sCD,sText);
    end;
  end;
  pl_JOB.Visible := False;
end;

procedure TGA1250S.Rdbtn_1Click(Sender: TObject);
var
  i,nIndex : Integer;
  sCD,sText : String;
begin

  for i := 0 to cklbx_JobType.Items.Count-1 do
  begin
    cklbx_JobType.State[i] := cbUnChecked;
  end;

  for i := 0 to cklbx_JobType.Items.Count-1 do
  begin
    sCD := Trim(Copy(cklbx_JobType.Items[i],101,Length(cklbx_JobType.Items[i])));
    if (Sender as TRadioButton).Tag = 1 then
    begin
      if (sCD = '01') or (sCD = '03') or (sCD = '04') or (sCD = '10') or
         (sCD = '11') or (sCD = '12') or (sCD = '13') or (sCD = '17') or
         (sCD = '20') or (sCD = '21') or (sCD = '22') or (sCD = '23') then
      begin
        cklbx_JobType.State[i] := cbChecked;
      end;
    end
    else if (Sender as TRadioButton).Tag = 2 then
    begin
      if (sCD = '02') or (sCD = '31') or (sCD = '32') or (sCD = '33') or
         (sCD = '34') or (sCD = '35') or (sCD = '36') or (sCD = '37') or
         (sCD = '38') or (sCD = '40') or (sCD = '41') or (sCD = '42') or
         (sCD = '43') or (sCD = '45') or (sCD = '46') or (sCD = '47') or
         (sCD = '48') or (sCD = '51') or (sCD = '52') or
         (sCD = '63') or (sCD = '71') or (sCD = '72') or (sCD = '73') or
         (sCD = '74') or (sCD = '75') or (sCD = '76') or (sCD = '77') or
         (sCD = '78') or (sCD = '79') or (sCD = '80') or (sCD = '81') or
         (sCD = '99') then
      begin
        cklbx_JobType.State[i] := cbChecked;
      end;
    end
    else if (Sender as TRadioButton).Tag = 3 then
    begin
      if (sCD = '61') then
      begin
        cklbx_JobType.State[i] := cbChecked;
      end;
    end
    else if (Sender as TRadioButton).Tag = 4 then
    begin
      if (sCD = '14') or (sCD = '97') or (sCD = '91') or (sCD = '15') or
         (sCD = '95') or (sCD = '16') or (sCD = '96') or (sCD = '92') then
      begin
        cklbx_JobType.State[i] := cbChecked;
      end;
    end;

  end;
end;

procedure TGA1250S.bbt_CancelAllClick(Sender: TObject);
var
  i,nIndex : Integer;
  sCD,sText : String;
begin
  for i := 0 to cklbx_JobType.Items.Count-1 do
  begin
    cklbx_JobType.State[i] := cbUnChecked;
  end;
end;

procedure TGA1250S.BitBtn4Click(Sender: TObject);
var
  i,nIndex : Integer;
  sCD,sText : String;
begin
  for i := 0 to cklbx_Posrk.Items.Count-1 do
  begin
    cklbx_Posrk.State[i] := cbUnChecked;
  end;
end;

procedure TGA1250S.BitBtn5Click(Sender: TObject);
var
  i,nIndex : Integer;
  sCD,sText : String;
begin
  for i := 0 to cklbx_Job.Items.Count-1 do
  begin
    cklbx_Job.State[i] := cbUnChecked;
  end;
end;



procedure TGA1250S.CheckBox1Click(Sender: TObject);
var
  i,nTag : Integer;
  bool_Chk : Boolean;
  sText : String;
  sKeyValue : String;
begin
    nTag := dblcbx_HDC_CD.Tag;

    if sg_CdList.RowCount < GADMCOS.CDSet043.RecordCount + 1 then
    begin
      sg_CdList.RowCount := GADMCOS.CDSet043.RecordCount + 1 ;
      sg_List.RowCount := GADMCOS.CDSet043.RecordCount + 1;
    end;

    for i := 1 to sg_CdList.RowCount - 1 do
    begin
      sg_CdList.Cells[nTag,i] := '';
      sg_List.Cells[nTag,i] := '';
    end;
    if CheckBox1.Checked = False then exit;

    with GADMCOS.CDSet043 do
    begin
      First;
      i := 1;
      While Not Eof do
      begin
        sg_CdList.Cells[nTag,i] := FieldByName('CCD').AsString;
        sg_List.Cells[nTag,i] := FieldByName('CODNAME').AsString;
        INC(i);
        Next;
      end;
    end;
end;

procedure TGA1250S.CheckBox2Click(Sender: TObject);
var
  i,nTag : Integer;
  bool_Chk : Boolean;
  sText : String;
  sKeyValue : String;
begin
    nTag := dblcbx_HDC_TYPE.Tag;
    if sg_CdList.RowCount < GADMCOS.CDSet045.RecordCount + 1 then
    begin
      sg_CdList.RowCount := GADMCOS.CDSet045.RecordCount + 1 ;
      sg_List.RowCount := GADMCOS.CDSet045.RecordCount + 1;
    end;


    for i := 1 to sg_CdList.RowCount - 1 do
    begin
      sg_CdList.Cells[nTag,i] := '';
      sg_List.Cells[nTag,i] := '';
    end;
    if CheckBox2.Checked = False then exit;


    with GADMCOS.CDSet045 do
    begin
      First;
      i := 1;
      While Not Eof do
      begin
        sg_CdList.Cells[nTag,i] := FieldByName('CCD').AsString;
        sg_List.Cells[nTag,i] := FieldByName('CODNAME').AsString;
        INC(i);
        Next;
      end;
    end;
end;

procedure TGA1250S.CheckBox3Click(Sender: TObject);
var
  i,nTag : Integer;
  bool_Chk : Boolean;
  sText : String;
  sKeyValue : String;
begin
    if sg_CdList.RowCount < GADMCOS.CDSet042.RecordCount + 1 then
    begin
      sg_CdList.RowCount := GADMCOS.CDSet042.RecordCount + 1 ;
      sg_List.RowCount := GADMCOS.CDSet042.RecordCount + 1;
    end;
    nTag := dblcbx_BOHUN_CD.Tag;
    for i := 1 to sg_CdList.RowCount - 1 do
    begin
      sg_CdList.Cells[nTag,i] := '';
      sg_List.Cells[nTag,i] := '';
    end;
    if CheckBox3.Checked = False then exit;

    with GADMCOS.CDSet042 do
    begin
      First;
      i := 1;
      While Not Eof do
      begin
        sg_CdList.Cells[nTag,i] := FieldByName('CCD').AsString;
        sg_List.Cells[nTag,i] := FieldByName('CODNAME').AsString;
        INC(i);
        Next;
      end;
    end;
end;

procedure TGA1250S.CheckBox4Click(Sender: TObject);
var
  i,nTag : Integer;
  bool_Chk : Boolean;
  sText : String;
  sKeyValue : String;
begin
    nTag := dblcbx_LIC_NO.Tag;
    if sg_CdList.RowCount < GADMCOS.CDSet024.RecordCount + 1 then
    begin
      sg_CdList.RowCount := GADMCOS.CDSet024.RecordCount + 1 ;
      sg_List.RowCount := GADMCOS.CDSet024.RecordCount + 1;
    end;


    for i := 1 to sg_CdList.RowCount - 1 do
    begin
      sg_CdList.Cells[nTag,i] := '';
      sg_List.Cells[nTag,i] := '';
    end;
    if CheckBox4.Checked = False then exit;

    bool_Chk := False;
    with GADMCOS.CDSet024 do
    begin
      First;
      i := 1;
      While Not Eof do
      begin
        sg_CdList.Cells[nTag,i] := FieldByName('CCD').AsString;
        sg_List.Cells[nTag,i] := FieldByName('CODNAME').AsString;
        INC(i);
        Next;
      end;
    end;
end;

procedure TGA1250S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible = False then Memo1.Visible := True
    else Memo1.Visible := False;
  end;end;

end.
