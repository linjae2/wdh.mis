//------------------------------------------------------------------------------
// 프로그램명 : 직원조회(교육연구부,간호부)(GA9730S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9730T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, checklst, DBCtrls, Buttons, ExtCtrls, Grids, DBGridEH, ComCtrls,
  Db, DBClient, DBGrids, Mask, Spin, Menus, ADODB,Variants;

type
  TGA9730S = class(TForm)
    Panel2: TPanel;
    bbt_close: TBitBtn;
    bbt_find: TBitBtn;
    Panel1: TPanel;
    GroupBox2: TGroupBox;
    dblcbx_DEPT_CD: TDBLookupComboBox;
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
    ckbx_BRTH: TCheckBox;
    Label2: TLabel;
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
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    Panel12: TPanel;
    dblcbx_LIC_NO: TDBLookupComboBox;
    dblcbx_CD: TDBLookupComboBox;
    dblcbx_AWARD_CD: TDBLookupComboBox;
    dblcbx_SCHOLAR_CLS_CD: TDBLookupComboBox;
    dblcbx_SCHOOL_NM_CD: TDBLookupComboBox;
    ckbx_MRY: TCheckBox;
    ckbx_GAWOIWKT: TCheckBox;
    BitBtn1: TBitBtn;
    PopupMenu1: TPopupMenu;
    ppDelete: TMenuItem;
    sg_CdList: TStringGrid;
    Label13: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label25: TLabel;
    Label26: TLabel;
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
    DS12: TDataSource;
    GroupBox1: TGroupBox;
    Label21: TLabel;
    cbb_MAS_NM: TComboBox;
    dblcbx_MAS_NM: TDBLookupComboBox;
    Panel5: TPanel;
    cbb_DOC_NM: TComboBox;
    dblcbx_DOC_NM: TDBLookupComboBox;
    Label18: TLabel;
    GroupBox12: TGroupBox;
    sg_List: TStringGrid;
    Panel14: TPanel;
    GroupBox4: TGroupBox;
    Panel10: TPanel;
    Label22: TLabel;
    Label23: TLabel;
    dblcbx_DEPT1: TDBLookupComboBox;
    dblcbx_DEPT2: TDBLookupComboBox;
    DSDEPT: TDataSource;
    DSDEPT2: TDataSource;
    ComboBox1: TComboBox;
    ckbx_PPDTE2: TCheckBox;
    pl_Wait2: TPanel;
    Label10: TLabel;
    Animate1: TAnimate;
    CDSet12: TADOQuery;
    CDSetDEPT2: TADOQuery;
    CDSetDEPT2CCD: TStringField;
    CDSetDEPT2CODNAME: TStringField;
    CDSetDEPT: TADOQuery;
    CDSetDEPTCCD: TStringField;
    CDSetDEPTCODNAME: TStringField;
    CBoxSUS_DTE2: TCheckBox;
    Memo1: TMemo;
    DTP_BRTH1: TDateTimePicker;
    DTP_BRTH2: TDateTimePicker;
    DTP_DTE1: TDateTimePicker;
    CDSet1: TADOQuery;
    CDSet1Ca_NO: TIntegerField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1ENG_NM: TStringField;
    CDSet1HANMUN_NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1BRTH: TStringField;
    CDSet1BRTH_CLS: TStringField;
    CDSet1PYSTEP: TStringField;
    CDSet1PYSTEP_DTE: TStringField;
    CDSet1IN_DTE: TStringField;
    CDSet1BLN_DTE: TStringField;
    CDSet1POSRK_DTE: TStringField;
    CDSet1EDTE: TStringField;
    CDSet1Lu_BOHUN_CD: TStringField;
    CDSet1BOHUN_NO: TStringField;
    CDSet1BOHUN_ORG: TStringField;
    CDSet1RET_DTE: TStringField;
    CDSet1SCOOL_NM: TStringField;
    CDSet1SUBJECT: TStringField;
    CDSet1DUTY_CD1: TStringField;
    CDSet1Lu_DUTY_CD1: TStringField;
    CDSet1POS_DTE1: TStringField;
    CDSet1POS_EDTE1: TStringField;
    CDSet1DUTY_CD2: TStringField;
    CDSet1Lu_DUTY_CD2: TStringField;
    CDSet1POS_DTE2: TStringField;
    CDSet1POS_EDTE2: TStringField;
    CDSet1DUTY_CD3: TStringField;
    CDSet1Lu_DUTY_CD3: TStringField;
    CDSet1POS_DTE3: TStringField;
    CDSet1POS_EDTE3: TStringField;
    CDSet1DUTY_CD4: TStringField;
    CDSet1Lu_DUTY_CD4: TStringField;
    CDSet1POS_DTE4: TStringField;
    CDSet1POS_EDTE4: TStringField;
    CDSet1DUTY_CD5: TStringField;
    CDSet1Lu_DUTY_CD5: TStringField;
    CDSet1POS_DTE5: TStringField;
    CDSet1POS_EDTE5: TStringField;
    CDSet1Lu_JOB_CD: TStringField;
    CDSet1Lu_BRANCH_CD: TStringField;
    CDSet1Lu_COST_UNT_CD: TStringField;
    CDSet1Lu_ENTR_CLS_CD: TStringField;
    CDSet1Lu_HDC_CD: TStringField;
    CDSet1Lu_HDC_TYPE: TStringField;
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
    CDSet1HGHT: TBCDField;
    CDSet1DEPT_CD: TStringField;
    CDSet1JIK_CD: TStringField;
    CDSet1ADDR_ZIP: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1PA_PLACE_CD: TStringField;
    CDSet1Ca_DUTY: TStringField;
    CDSet1SEX_CLS: TStringField;
    CDSet1BWT: TBCDField;
    CDSet1PTM_WKTM: TBCDField;
    DS1: TDataSource;
    CDSet11: TADOQuery;
    CDSet11DTE: TStringField;
    CDSet11EDTE: TStringField;
    CDSet11Lu_CLS_CD: TStringField;
    CDSet11Lu_JOBTYPE_CD: TStringField;
    CDSet11Lu_POSRK_CD: TStringField;
    CDSet11Lu_DUTY_CD: TStringField;
    CDSet11PYSTEP: TStringField;
    CDSet11Lu_BLN_CD: TStringField;
    CDSet11Lu_WKAT_CD: TStringField;
    CDSet11Lu_JOB_CD: TStringField;
    CDSet11CTNT: TStringField;
    CDSet11DUTY_CD: TStringField;
    CDSet11WKAT_CD: TStringField;
    CDSet11BLN_CD: TStringField;
    CDSet11JOB_CD: TStringField;
    CDSet11ID: TStringField;
    CDSet11JOBTYPE_CD: TStringField;
    CDSet11CLS_CD: TStringField;
    CDSet11POSRK_CD: TStringField;
    CDSet11SEQ: TIntegerField;
    CDSet11NAME: TStringField;
    DS11: TDataSource;
    bbt_JobType: TBitBtn;
    bbt_Posrk: TBitBtn;
    bbt_Job: TBitBtn;
    pl_Posrk: TPanel;
    Panel18: TPanel;
    BitBtn7: TBitBtn;
    BitBtn8: TBitBtn;
    BitBtn4: TBitBtn;
    cklbx_Posrk: TCheckListBox;
    Panel19: TPanel;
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
    pl_Job: TPanel;
    Panel20: TPanel;
    BitBtn9: TBitBtn;
    BitBtn10: TBitBtn;
    BitBtn5: TBitBtn;
    cklbx_Job: TCheckListBox;
    Panel21: TPanel;
    dblcbx_JOB_CD: TDBLookupComboBox;
    dblcbx_JOBTYPE_CD: TDBLookupComboBox;
    dblcbx_POSRK_CD: TDBLookupComboBox;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure ppDeleteClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure cbb_Dept2Exit(Sender: TObject);
    procedure cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
    procedure cbb_SchoolExit(Sender: TObject);
    procedure cbb_SchoolKeyPress(Sender: TObject; var Key: Char);
    procedure dblcbx_SCHOOL_NM_CDEnter(Sender: TObject);
    procedure sg_ListKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dblcbx_MAS_NMEnter(Sender: TObject);
    procedure dblcbx_DOC_NMEnter(Sender: TObject);
    procedure cbb_MAS_NMExit(Sender: TObject);
    procedure cbb_DOC_NMExit(Sender: TObject);
    procedure cbb_MAS_NMKeyPress(Sender: TObject; var Key: Char);
    procedure cbb_DOC_NMKeyPress(Sender: TObject; var Key: Char);
    procedure cbb_DeptClick(Sender: TObject);
    procedure cbb_Dept2Click(Sender: TObject);
    procedure cbb_MAS_NMClick(Sender: TObject);
    procedure cbb_DOC_NMClick(Sender: TObject);
    procedure cbb_SchoolClick(Sender: TObject);
    procedure dblcbx_DEPT1Click(Sender: TObject);
//    procedure ComboBox1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
//    procedure dblcbx_JOBTYPE_CDKeyDown(Sender: TObject; var Key: Word;
//      Shift: TShiftState);
    procedure dblcbx_JOBTYPE_CDClick(Sender: TObject);
    procedure BitBtn8Click(Sender: TObject);
    procedure BitBtn7Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure bbt_CancelAllClick(Sender: TObject);
    procedure BitBtn10Click(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure dblcbx_JOBTYPE_CDExit(Sender: TObject);
    procedure ComboBox2Change(Sender: TObject);
    procedure dblcbx_DEPT_CDClick(Sender: TObject);
    procedure dblcbx_LIC_NOClick(Sender: TObject);
    procedure dblcbx_DUTY_CDClick(Sender: TObject);
    procedure dblcbx_Lu_COST_UNT_CDClick(Sender: TObject);
    procedure bbt_JobTypeClick(Sender: TObject);
    procedure bbt_PosrkClick(Sender: TObject);
    procedure bbt_JobClick(Sender: TObject);

  private
    st_jobcd,st_DeptCd,st_SchoolCd : TStringList;

    function find_School(Sender:TObject;ItemIndex,n_Tag : Integer) : Boolean;
    procedure Add_Item(Job:Integer;KeyValue:String;sText:String);

    { Private declarations }
  public
    gb_Where : String;
    { Public declarations }
  end;

const
  JOBTYPE                 = 0; // 직종
  POSRK                   = 1; // 직급
  DEPT                    = 2; // 부서
  JOB                     = 3; // 직무
  DUTY                    = 4; // 직책
  COST_UNT                = 5; // 근무지명
  LIC_CD                  = 6; // 자격면허명
  AWARD_CD                = 7; // 상훈명
  CD                      = 8; // 징계구분
  SCHOLAR_CLS_CD          = 9; // 학력구분
  SCHOOL_NM_CD            = 10; // 학교명
  MAS_NM                  = 11; // 간호부 석사학교
  DOC_NM                  = 12; // 간호부 박사학교
  HOSPI_CD                = 13; // 간호부 병동

var
  GA9730S: TGA9730S;

implementation

uses
    GADMCOT,
    GA9731T,
    mUtils
    ;

{$R *.DFM}

function TGA9730S.find_School(Sender:TObject;ItemIndex,n_Tag : Integer) : Boolean;
var
  i,nTag : Integer;
  bool_Chk : Boolean;
  KeyValue,sText : String;
begin
  nTag := 0;
  bool_Chk := False;

  With (Sender as TComboBox) do
  begin
    if ItemIndex < 0 then
     Exit;

    sText := Text;
    KeyValue := st_SchoolCd[ItemIndex];
    nTag := n_Tag;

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

procedure TGA9730S.bbt_closeClick(Sender: TObject);
begin
   GA9730S.Close;
   GA9730S.Free;
end;

procedure TGA9730S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  st_DeptCd.Destroy;
  GA9730S := nil;
  Action := caFree;
end;

procedure TGA9730S.CDSet1CalcFields(DataSet: TDataSet);
begin
   //그리드에 번호를 매긴다
//   DataSet.FieldByName('Ca_NO').AsInteger := DataSet.RecNo;
   DataSet.FieldByName('Ca_NO').AsInteger := ABS(DataSet.RecNo);

end;

procedure TGA9730S.FormCreate(Sender: TObject);
var
  nDate : TDate;
  nYear : Integer;
begin
  st_DeptCd := TStringList.Create;
  st_SchoolCd := TStringList.Create;

  if (s_INSA_CLS = '1') then
  begin
    Caption := 'GA9730S_직원조회(교육연구부)';
{    ComboBox1.Clear;
    ComboBox1.Items.Strings[0] := '의과계전임의' ;
    ComboBox1.Items.Strings[1] := '의과계전공의' ;
    ComboBox1.Items.Strings[2] := '치과계전공의' ;
    ComboBox1.Items.Strings[3] := '촉탁의사직'   ;
    ComboBox1.Items.Strings[4] := '전임의(무급)'   ;
    ComboBox1.Items.Strings[5] := '연수의사'   		;
    ComboBox1.Items.Strings[6] := '의과계전공의(군위탁)' ;
    ComboBox1.Items.Strings[7] := '치과계전공의(군위탁)' ;
    ComboBox1.Items.Strings[8] := '치과계전임의' ;
  end
  else if (s_INSA_CLS = '2') then
  begin
    Caption := 'GA9730S_직원조회(간호부)';
    ComboBox1.Clear;
    ComboBox1.Items.Strings[0] := '간호직' ;
    ComboBox1.Items.Strings[1] := '간호운영기능직' ;
    ComboBox1.Items.Strings[2] := '단시간근무자' ;
    ComboBox1.Items.Strings[3] := '촉탁간호직' ;
    GroupBox1.Visible := True;
    Panel5.Visible := True;
    GroupBox4.Visible := True;
    Panel10.Visible := True;
 }
    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_CCDEPART9730					|
    //	Description	: 공통부서테이블을 조회한다.				|
    //	Relational Table: CCDEPART						|
    //--------------------------------------------------------------------------
    With CDSetDEPT do
    begin
      Active:= False;
      Active:= True;
    end;
  end
  else
  begin
    Caption := 'GA9730S_직원조회';
    GroupBox1.Visible := True;
    Panel5.Visible := True;
    GroupBox4.Visible := True;
    Panel10.Visible := True;

    With CDSetDEPT do
    begin
      Active:= False;
      Active:= True;
    end;
  end;

  With sg_List do
  begin
    Cells[JOBTYPE,0] := '직종';
    Cells[POSRK,0] := '직급';
    Cells[DEPT,0] := '부서';
    Cells[JOB,0] := '직무';
    Cells[DUTY,0] := '직책';
    Cells[COST_UNT,0] := '근무지';
    Cells[LIC_CD,0] := '자격면허';
    Cells[AWARD_CD,0] := '상훈명';
    Cells[CD,0] := '징계';
    Cells[SCHOLAR_CLS_CD,0] := '학력';
    Cells[SCHOOL_NM_CD,0] := '학교명';
    Cells[MAS_NM,0] := '석사학교';
    Cells[DOC_NM,0] := '박사학교';
    Cells[HOSPI_CD,0] := '병동';
  end;

   // with GADMCOS.CDSet005 do
 with GADMCOS.CDSet_jobtype do
  begin
    Active := False;
    Active := True;

    First;
    While Not Eof do
    begin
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
      cklbx_Job.Items.Add(Format('%-100s',[FieldByName('CODNAME').AsString])+
                           FieldByName('CCD').AsString);
      Next;
    end;
  end;

  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;

  // 현 시스템의 일자를 가져온다.
  nDate := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

  DTP_INDTE1.Date := nDate;
  DTP_INDTE2.Date := nDate;
  DTP_RETDTE1.Date := nDate;
  DTP_RETDTE2.Date := nDate;
  DTP_SUSDTE1.Date := nDate;
  DTP_SUSDTE2.Date := nDate;
  DTP_PADTE1.Date := nDate;
  DTP_PADTE2.Date := nDate;
  DTP_PPDTE1.Date := nDate;
  DTP_PPDTE2.Date := nDate;
  DTP_BRTH1.Date     := nDate;
  DTP_BRTH2.Date     := nDate;
  DTP_DTE1.Date     := nDate;

  // Spin Button에 년도와월을 Setting힌다.
  nYear := StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
  mked_Giv1.Text := Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,1,6);
  mked_Giv2.Text := Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,1,6);
  mked_Dte1.Text := Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,1,6);
  mked_Dte2.Text := Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,1,6);
  ed_SCHOLAR1.Text := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value;
  ed_SCHOLAR2.Text := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value;

  With GADMCOS.CDSet099 do
  begin
    Active := False;
    Active := True;
    While Not Eof do
    begin
      cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
      cbb_Dept2.Items.Add(FieldByName('CODNAME').AsString);
      st_DeptCd.Add(FieldByName('CCD').AsString);
      Next;
    end;
  end;


end;

procedure TGA9730S.FormShow(Sender: TObject);
begin
  with GADMCOS do
  begin
    CDSet001.Active := False;
    CDSet001.Active := True;

    CDSet005.Active := False;
    CDSet005.Active := True;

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

procedure TGA9730S.ppDeleteClick(Sender: TObject);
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

procedure TGA9730S.BitBtn1Click(Sender: TObject);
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

{
procedure TGA9730S.bbt_findClick(Sender: TObject);
var
  i  : Integer;
  sJobType : String;
  sString, sString1, sString2 : String;
  first_ck : Boolean;
  sDte1,sDte2,sGiv1,sGiv2,sSCHOLAR1,sSCHOLAR2,sBrth1,sBrth2 : String;
  sMAS_NM,sDOC_NM : String;
  sDTP_INDTE1,sDTP_INDTE2,sDTP_RETDTE1,sDTP_RETDTE2,sDTP_SUSDTE1,sDTP_SUSDTE2 : String;
  sDTP_PADTE1,sDTP_PADTE2,sDTP_PPDTE1,sDTP_PPDTE2 : String;
  sHOSPI_CD : String;
  sResult : String;
  sRJobType : String;
  sRPOSRK       : String;
  sRDEPT        : String;
  sRJOB         : String;
  sRDUTY        : String;
  sRCOST_UNT    : String;
  sRLIC_CD         : String;
  sRAWARD_CD       : String;
  sRCD             : String;
  sRSCHOLAR_CLS_CD   : String;
  sRSCHOOL_NM_CD     : String;
  sBRTH : String;
  sGiv : String;
  sDte : String;
  sSCHOLAR : String;
  sUNION_YN : String;
  sMRY : String;
  sGAWOIWKT : String;
  sIN_DTE : String;
  sRET_DTE : String;
  sDTP_PADTE : String;
  sDTP_SUSDTE : String;
  sDTP_PPDTE,sDTP_PPDTE_2 : String;
  sRMAS_NM : String;
  sRDOC_NM : String;
  sRHOSPI_CD : String;
  Cnt : Integer;
begin
  try
    pl_Wait2.Visible := True;
    sysDelay(1);
    With sg_CdList do
    begin
      if ckbx_BRTH.Checked then
      begin
        if (Length(Trim(ed_BRTH1.Text)) = 0) and
           (Length(Trim(ed_BRTH2.Text)) = 0) then
        begin
          ShowMessage('생년을 입력하세요 !');
          ed_BRTH1.SetFocus;
          Exit;
        end;

        if (Length(Trim(ed_BRTH1.Text)) <> 0) and
           (Length(Trim(ed_BRTH2.Text)) <> 0) then
          if Trim(ed_BRTH1.Text) > Trim(ed_BRTH2.Text) then
          begin
            ShowMessage('범위가 잘못되었습니다 !');
            ed_BRTH1.SetFocus;
            Exit;
          end;

        if Length(Trim(ed_BRTH1.Text)) = 0 then
        begin
          sBrth1 := '';
        end
        else
        begin
          sBrth1 := ed_BRTH1.Text;
        end;

        if Length(Trim(ed_BRTH2.Text)) = 0 then
        begin
          sBrth2 := '';
        end
        else
        begin
          sBrth2 := ed_BRTH2.Text;
        end;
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
            sResult := sResult+ sg_List.Cells[JOBTYPE,i]+', ';//+'이거나 ';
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
            sResult := sResult+ sg_List.Cells[POSRK,i]+', ';//+'이거나 ';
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
            sResult := sResult+ sg_List.Cells[DEPT,i]+', ';//+'이거나 ';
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
            sResult := sResult+ sg_List.Cells[JOB,i]+', ';//+'이거나 ';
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
            sResult := sResult+ sg_List.Cells[DUTY,i]+', ';//+'이거나 ';
          end
          else
          begin
            sString := sString+''''+Cells[DUTY,i]+''''+')';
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
            sString := sString+''''+Cells[DUTY,i]+''''+')';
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
            sString := sString+''''+Cells[DUTY,i]+''''+')';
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
            sString := sString+''''+Cells[DUTY,i]+''''+')';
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
            sString := sString+''''+Cells[DUTY,i]+''''+')';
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
            sResult := sResult+ sg_List.Cells[COST_UNT,i]+', ';//+'이거나 ';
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
            sResult := sResult+ sg_List.Cells[LIC_CD,i]+', ';//+'이거나 ';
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
            sResult := sResult+ sg_List.Cells[AWARD_CD,i]+', ';//+'이거나 ';
          end
          else
          begin
            sString1 := sString1+''''+Cells[AWARD_CD,i]+''''+') ';
            sResult := sResult+ sg_List.Cells[AWARD_CD,i]+'인 직원';
            Break;
          end;
        end;
        sString1 := ' (select distinct ID from GAAWARNT where'+sString1;
        sString := sString+sJobtype+sString1;
        sString := sString+ '))';
        sRAWARD_CD := sRAWARD_CD+sResult;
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
            sResult := sResult+ sg_List.Cells[CD,i]+', ';//+'이거나 ';
          end
          else
          begin
            sString1 := sString1+''''+Cells[CD,i]+''''+') ';
            sResult := sResult+ sg_List.Cells[CD,i]+'인 직원';
            Break;
          end;
        end;
        sString1 := ' (select distinct ID from GAPUNSNT where'+sString1;
        sString := sString+sJobtype+sString1;
        sString := sString+ '))';
        sRCD := sRCD+sResult;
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
        sString1 := ' SCHOLAR_CLS_CD in (';
        sRSCHOLAR_CLS_CD := '학력구분이 ';
        sResult := '';
        for i := 1 to RowCount-1 do
        begin
          if Length(Cells[SCHOLAR_CLS_CD,i+1]) <> 0 then
          begin
            sString1 := sString1+''''+Cells[SCHOLAR_CLS_CD,i]+''''+',';
            sResult := sResult+ sg_List.Cells[SCHOLAR_CLS_CD,i]+'이거나 ';
          end
          else
          begin
            sString1 := sString1+''''+Cells[SCHOLAR_CLS_CD,i]+''''+') ';
            sResult := sResult+ sg_List.Cells[SCHOLAR_CLS_CD,i]+'인 직원';
            Break;
          end;
        end;
        sString1 := ' (select distinct ID from GASCHOLT where'+sString1;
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
            sResult := sResult+ sg_List.Cells[SCHOOL_NM_CD,i]+'이거나 ';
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

      if (s_INSA_CLS = '2') or (s_INSA_CLS = '0') then
      begin
        // 간호부 석사학교명
        if Length(Cells[MAS_NM,1]) <> 0 then
        begin
          if Length(sString) > 0 then
          begin
            sString := sString + ' and (';
          end
          else
            sString := sString + '(';

          sJobtype :=' ID in ';
          sString1 := ' MAS_NM in (';
          sRMAS_NM := '석사학교가 ';
          sResult := '';
          for i := 1 to RowCount-1 do
          begin
            if Length(Cells[MAS_NM,i+1]) <> 0 then
            begin
              sString1 := sString1+''''+Cells[MAS_NM,i]+''''+',';
              sResult := sResult+ sg_List.Cells[MAS_NM,i]+'이거나 ';
            end
            else
            begin
              sString1 := sString1+''''+Cells[MAS_NM,i]+''''+') ';
              sResult := sResult+ sg_List.Cells[MAS_NM,i]+'인 직원';
              Break;
            end;
          end;
          sString1 := ' (select distinct ID from GANURSET where'+sString1;
          sString := sString+sJobtype+sString1;
          sString := sString+ '))';
          sRMAS_NM := sRMAS_NM+sResult;
        end;
      end;  

      if (s_INSA_CLS = '2') or (s_INSA_CLS = '0') then
      begin
        // 간호부 박사학교명
        if Length(Cells[DOC_NM,1]) <> 0 then
        begin
          if Length(sString) > 0 then
          begin
            sString := sString + ' and (';
          end
          else
            sString := sString + '(';

          sJobtype :=' ID in ';
          sString1 := ' DOC_NM in (';
          sRDOC_NM := '박사학교가 ';
          sResult := '';
          for i := 1 to RowCount-1 do
          begin
            if Length(Cells[DOC_NM,i+1]) <> 0 then
            begin
              sString1 := sString1+''''+Cells[DOC_NM,i]+''''+',';
              sResult := sResult+ sg_List.Cells[DOC_NM,i]+'이거나 ';
            end
            else
            begin
              sString1 := sString1+''''+Cells[DOC_NM,i]+''''+') ';
              sResult := sResult+ sg_List.Cells[DOC_NM,i]+'인 직원';
              Break;
            end;
          end;
          sString1 := ' (select distinct ID from GANURSET where'+sString1;
          sString := sString+sJobtype+sString1;
          sString := sString+ '))';
          sRDOC_NM := sRDOC_NM+sResult;
        end;
      end;

      if (s_INSA_CLS = '2') or (s_INSA_CLS = '0') then
      begin
        // 간호부 병동
        if Length(Cells[HOSPI_CD,1]) <> 0 then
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

          sRHOSPI_CD := '병동이 ';
          sResult := '';

          for i := 1 to RowCount-1 do
          begin
            if Length(Cells[HOSPI_CD,i+1]) <> 0 then
            begin
              sString := sString+sJobType+''''+Cells[HOSPI_CD,i]+''''+') or ';
              sResult := sResult+ sg_List.Cells[HOSPI_CD,i]+'이거나 ';
            end
            else
            begin
              sString := sString+sJobType+''''+Cells[HOSPI_CD,i]+''''+')';
              sResult := sResult+ sg_List.Cells[HOSPI_CD,i]+'인 직원';
              Break;
            end;
          end;
          if first_ck then
            sString := '('+sString+ ')'
          else
            sString := sString+ ')';
          first_ck := False;
          sRHOSPI_CD := sRHOSPI_CD+sResult;
        end
        else
        begin
          if (Length(dblcbx_DEPT1.Text) > 0) then
          begin
            //------------------------------------------------------------------
            //	RPC Name	: gaa_sel_CCDEPART9730_1				|
            //	Description	: 공통부서테이블을 조회한다.				|
            //	Relational Table: CCDEPART						|
            //------------------------------------------------------------------
            With CDSetDEPT2 do
            begin
              Close;
              SQL.Clear;

              sString2 := ' SELECT '
                        +'    DEPT_CD	CCD, '
                        +'    DEPT_NM CODNAME '
                        +' FROM CCDEPART '
                        +' WHERE RELAT_DEPT_CD = ''' + dblcbx_DEPT1.KeyValue + ''' '
                        +' ORDER BY DEPT_NM';

              SQL.Text := sString2;
              Open;

              if not IsEmpty then
              begin
                Cnt := RecordCount;
                if Length(sString2) > 0 then
                begin
                  sString := sString + ' and (';
                  sJobType := '(DEPT_CD = ';
                end
                else
                begin
                  sJobType := '(DEPT_CD = ';
                  first_ck := True;
                end;

                sRHOSPI_CD := '병동이 ';
                sResult := '';

                for i := 1 to Cnt do
                begin
                  if i <> Cnt then
                  begin
                    sString := sString+sJobType+''''+FieldByName('CCD').AsString+''''+') or ';
                    sResult := sResult+ FieldByName('CODNAME').AsString+'이거나 ';
                  end
                  else
                  begin
                    sString := sString+sJobType+''''+FieldByName('CCD').AsString+''''+')';
                    sResult := sResult+ FieldByName('CODNAME').AsString+'인 직원';
                    Break;
                  end;
                  Next;
                end;
                if first_ck then
                  sString := '('+sString+ ')'
                else
                  sString := sString+ ')';
                first_ck := False;
                sRHOSPI_CD := sRHOSPI_CD+sResult;
              end;
            end;
          end;
        end;
      end;

      // 생일
      if ckbx_BRTH.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        if Length(sBrth1) = 0 then
        begin
          sString := sString+'(substring(BRTH,1,4) <= '+''''+sBRTH2+''''+')';
          sBRTH := '생일년도가 '+sBRTH2+'보다 작거나 같은 직원';
        end
        else if Length(sBrth2) = 0 then
        begin
          sString := sString+'(substring(BRTH,1,4) >= '+''''+sBRTH1+''''+')';
          sBRTH := '생일년도가 '+sBRTH1+'보다 크거나 같은 직원';
        end
        else
        begin
          sString := sString+'(substring(BRTH,1,4) >= '+''''+sBRTH1+''''+
                                   ') and (substring(BRTH,1,4) <= '+''''+sBRTH2+''''+')';
          sBRTH := '생일년도가 '+sBRTH1+'보다 크거나 같고 '+sBRTH2+'보다 작거나 같은 직원';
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
          '(substring(GIV_DTE,1,6) >= '+''''+sGIV1+''''+' and substr(GIV_DTE,1,6) <= '+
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

        sString := sString+'(UNION_YN = '+''+'1'+''+')';
        sUNION_YN := '노조에 가입한 직원';
      end;

      // 결혼여부
      if ckbx_MRY.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sString := sString+'(MRY = '+''+'1'+''+')';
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
      if CBoxIN_DTE.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sDTP_INDTE1 := DateToStr2(DTP_INDTE1.Date);
        sDTP_INDTE2 := DateToStr2(DTP_INDTE2.Date);
        sString := sString+'(IN_DTE >= '+''''+sDTP_INDTE1+''''+' and IN_DTE <= '+
                   ''''+sDTP_INDTE2+''''+')'+' and (RET_DTE IS NULL or datalength(RET_DTE) = 0)';
        sIN_DTE := '입사일자가 '+InsertBar(sDTP_INDTE1)+'보다 크거나 같고 '+
                   InsertBar(sDTP_INDTE2)+'보다 작거나 같은 직원';
      end;

      // 퇴직일자
      if CBoxRET_DTE.Checked then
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
      else
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;
        sString := sString+'(datalength(RET_DTE) = 0 or RET_DTE is null)';
      end;


      // 휴직일자
      if CBoxSUS_DTE.Checked then
      begin
        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sDTP_SUSDTE1 := DateToStr2(DTP_SUSDTE1.Date);
        sDTP_SUSDTE2 := DateToStr2(DTP_SUSDTE2.Date);
        sString := sString+'(SUSPN_FROM >= '+''''+sDTP_SUSDTE1+''''+' and SUSPN_FROM <= '+
                   ''''+sDTP_SUSDTE2+''''+')'+
                   sString+' and (SUSPN_TO >= '+''''+sDTP_SUSDTE1+''''+' and SUSPN_TO <= '+
                   ''''+sDTP_SUSDTE2+''''+')'+
                   ' and (RET_DTE IS NULL or datalength(RET_DTE) = 0)';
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
        sString := sString+'(PA_FROM >= '+''''+sDTP_PADTE1+''''+' and PA_FROM <= '+
                   ''''+sDTP_PADTE2+''''+')'+
                   sString+' and (PA_TO >= '+''''+sDTP_PADTE1+''''+' and PA_TO <= '+
                   ''''+sDTP_PADTE2+''''+')'+
                   ' and (RET_DTE IS NULL or datalength(RET_DTE) = 0)';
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
                   //' and (RET_DTE IS NULL or length(RET_DTE) = 0)';
        sDTP_PPDTE_2 := '촉탁시간제계약종료일자가 '+InsertBar(sDTP_PPDTE1)+'보다 크거나 같고 '+
                      InsertBar(sDTP_PPDTE2)+'보다 작거나 같은 직원';
      end;

      if Length(sString) = 0 then
      begin
        pl_Wait2.Visible := False;
        ShowMessage('조회조건을 선택하세요 !');
        Exit;
      end;

      if (s_INSA_CLS = '1') then
        sString := sString + ' and (JOBTYPE_CD in (''14'',''15'',''16'',''80'',''91'',''92'',''95'',''96'',''97''))'
      else if (s_INSA_CLS = '2') or (s_INSA_CLS = '0') then
        sString := sString + ' and (JOBTYPE_CD in (''32'',''43'',''61'',''72''))';

      With CDSet1 do
      begin
        try
          Screen.Cursor := crSqlWait;
          gb_Where := sString;

          Close;
          SQL.Clear;
          SQL.Text := ' SELECT *, NULL CHK_YN FROM GAINSAMT WHERE '
                     + sString  + ' order by ID';

          Open;

        finally
          Screen.Cursor := crDefault;
        end;
      end;

      i := 1;
      if GA9731S = nil then
      begin
        GA9731S := TGA9731S.create(Application); //화면을 활성화
        GA9731S.mm_Result.Clear;

        // 기본사항
        if Length(sRJobType) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRJobType);
          Inc(i);
        end;
        if Length(sRPOSRK) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRPOSRK);
          Inc(i);
        end;
        if Length(sRDEPT) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRDEPT);
          Inc(i);
        end;
        if Length(sRJOB) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRJOB);
          Inc(i);
        end;
        if Length(sRDUTY) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRDUTY);
          Inc(i);
        end;
        if Length(sRCOST_UNT) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRCOST_UNT);
          Inc(i);
        end;

        // 날짜관련사항
        if Length(sIN_DTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sIN_DTE);
          Inc(i);
        end;
        if Length(sRET_DTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRET_DTE);
          Inc(i);
        end;
        if Length(sDTP_SUSDTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_SUSDTE);
          Inc(i);
        end;
        if Length(sDTP_PADTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_PADTE);
          Inc(i);
        end;
        if Length(sDTP_PPDTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_PPDTE);
          Inc(i);
        end;
        if Length(sDTP_PPDTE_2) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_PPDTE_2);
          Inc(i);
        end;
        if Length(sBRTH) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sBRTH);
          Inc(i);
        end;

        // 선택사항
        if Length(sUNION_YN) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sUNION_YN);
          Inc(i);
        end;
        if Length(sMRY) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sMRY);
          Inc(i);
        end;
        if Length(sGAWOIWKT) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sGAWOIWKT);
          Inc(i);
        end;

        // 자격면허
        if Length(sRLIC_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRLIC_CD);
          Inc(i);
        end;

        // 상훈
        if Length(sGiv) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sGiv);
          Inc(i);
        end;
        if Length(sRAWARD_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRAWARD_CD);
          Inc(i);
        end;

        // 징계
        if Length(sDte) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDte);
          Inc(i);
        end;
        if Length(sRCD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRCD);
          Inc(i);
        end;

        // 학력
        if Length(sRSCHOLAR_CLS_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSCHOLAR_CLS_CD);
          Inc(i);
        end;
        if Length(sRSCHOOL_NM_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSCHOOL_NM_CD);
          Inc(i);
        end;
        if Length(sSCHOLAR) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sSCHOLAR);
          Inc(i);
        end;
        if (s_INSA_CLS = '2') or (s_INSA_CLS = '0') then
        begin
          // 박사학교
          if Length(sRMAS_NM) > 0 then
          begin
            GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRMAS_NM);
            Inc(i);
          end;
          // 석사학교
          if Length(sRDOC_NM) > 0 then
          begin
            GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRDOC_NM);
            Inc(i);
          end;
          // 간호부 병동
          if Length(sRHOSPI_CD) > 0 then
          begin
            GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRHOSPI_CD);
            Inc(i);
          end;
        end;

        GA9731S.show
      end
      else
      begin
        GA9731S.mm_Result.Clear;
        GA9731S.WindowState := wsNormal;
        // 기본사항
        if Length(sRJobType) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRJobType);
          Inc(i);
        end;
        if Length(sRPOSRK) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRPOSRK);
          Inc(i);
        end;
        if Length(sRDEPT) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRDEPT);
          Inc(i);
        end;
        if Length(sRJOB) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRJOB);
          Inc(i);
        end;
        if Length(sRDUTY) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRDUTY);
          Inc(i);
        end;
        if Length(sRCOST_UNT) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRCOST_UNT);
          Inc(i);
        end;

        // 날짜관련사항
        if Length(sIN_DTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sIN_DTE);
          Inc(i);
        end;
        if Length(sRET_DTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRET_DTE);
          Inc(i);
        end;
        if Length(sDTP_SUSDTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_SUSDTE);
          Inc(i);
        end;
        if Length(sDTP_PADTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_PADTE);
          Inc(i);
        end;
        if Length(sDTP_PPDTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_PPDTE);
          Inc(i);
        end;
        if Length(sBRTH) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sBRTH);
          Inc(i);
        end;

        // 선택사항
        if Length(sUNION_YN) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sUNION_YN);
          Inc(i);
        end;
        if Length(sMRY) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sMRY);
          Inc(i);
        end;
        if Length(sGAWOIWKT) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sGAWOIWKT);
          Inc(i);
        end;

        // 자격면허
        if Length(sRLIC_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRLIC_CD);
          Inc(i);
        end;

        // 상훈
        if Length(sGiv) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sGiv);
          Inc(i);
        end;
        if Length(sRAWARD_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRAWARD_CD);
          Inc(i);
        end;

        // 징계
        if Length(sDte) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDte);
          Inc(i);
        end;
        if Length(sRCD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRCD);
          Inc(i);
        end;

        // 학력
        if Length(sRSCHOLAR_CLS_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSCHOLAR_CLS_CD);
          Inc(i);
        end;
        if Length(sRSCHOOL_NM_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSCHOOL_NM_CD);
          Inc(i);
        end;
        if Length(sSCHOLAR) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sSCHOLAR);
          Inc(i);
        end;
        if (s_INSA_CLS = '2') or (s_INSA_CLS = '0') then
        begin
          // 박사학교
          if Length(sRMAS_NM) > 0 then
          begin
            GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRMAS_NM);
            Inc(i);
          end;
          // 석사학교
          if Length(sRDOC_NM) > 0 then
          begin
            GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRDOC_NM);
            Inc(i);
          end;
          // 간호부 병동
          if Length(sRHOSPI_CD) > 0 then
          begin
            GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRHOSPI_CD);
            Inc(i);
          end;
        end;

        GA9731S.Show;
      end;
    end;
  finally
    pl_Wait2.Visible := False;
  end;
end;
}

procedure TGA9730S.bbt_findClick(Sender: TObject);
var
  i  : Integer;
  sJobType : String;
  sString,sString1 : String;
  first_ck : Boolean;
  sYear,sPYSTEP,sDte1,sDte2,sGiv1,sGiv2,sSCHOLAR1,sSCHOLAR2,sBrth1,sBrth2 : String;
  sDTP_INDTE1,sDTP_INDTE2,sDTP_RETDTE1,sDTP_RETDTE2,sDTP_SUSDTE1,sDTP_SUSDTE2 : String;
  sDTP_PADTE1,sDTP_PADTE2,sDTP_PPDTE1,sDTP_PPDTE2,sDTP_DTE1 : String;
  sResult : String;
  sRJobType : String;
  sRPOSRK       : String;
  sRDEPT        : String;
  sRJOB         : String;
  sRDUTY        : String;
  sRCOST_UNT    : String;
  sRHDC_CD      : String;
  sRHDC_TYPE    : String;
  sRBOHUN_CD     : String;
  sRBOHUN_ORG      : String;
  sRLIC_CD         : String;
  sRAWARD_CD       : String;
  sRMIL_CLS_CD     : String;
  sRADDR1_CD       : String;
  sRCD             : String;
  sRSCHOLAR_CLS_CD   : String;
  sRSCHOOL_NM_CD     : String;
  sRSUBJECT_CD       : String;
  sBRTH : String;
  sGiv : String;
  sDte : String;
  sSCHOLAR : String;
  sUNION_YN : String;
  sMRY : String;
  sGAWOIWKT : String;
  sRMIC_CLS_CD : String;
  sIN_DTE : String;
  sRET_DTE : String;
  sDTP_PADTE : String;
  sDTP_SUSDTE : String;
  sDTP_PPDTE,sDTP_PPDTE_2 : String;
  sPOSRK_DTE : String;
  sBLN_DTE : String;
  sPOS_DTE : String;
  sPOS_DTE2 : String;
  sSEX : String;
  sRPOSRK_DTE : String;
  sRBLN_DTE : String;
  sRPOS_DTE : String;
  sRPOS_DTE2 : String;
  sRSEX : String;
begin
  try
    pl_Wait2.Visible := True;
    sysDelay(1);
    With sg_CdList do
    begin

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
          //sString := sString+'(substr(SSN,1,6) >= '+''''+sYear+''''+'||'+''''+sBRTH1+''''+
          //                         ') and (substr(SSN,1,6) <= '+''''+sYear+''''+'||'+''''+sBRTH2+''''+')';
          //sBRTH := '생일이 '+insertbar(sBRTH1)+'보다 크거나 같고 '+insertbar(sBRTH2)+'보다 작거나 같은 직원';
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
        //select distinct unfee_dedcd from gbsalbct
        //sString := sString+'(UNION_YN = '+''+'1'+''+')';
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
//2008.12.17
//                   ''''+sDTP_INDTE2+''''+')'+' and (RET_DTE IS NULL or datalength(RET_DTE) = 0)';
//2008.12.17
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
{        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;

        sDTP_RETDTE1 := DateToStr2(DTP_RETDTE1.Date);
        sDTP_RETDTE2 := DateToStr2(DTP_RETDTE2.Date);
        sString := sString+'(RET_DTE >= '+''''+sDTP_RETDTE1+''''+' and RET_DTE <= '+
                   ''''+sDTP_RETDTE2+''''+')';
        sRET_DTE := '퇴직일자가 '+InsertBar(sDTP_RETDTE1)+'보다 크거나 같고 '+
                    InsertBar(sDTP_RETDTE2)+'보다 작거나 같은 직원';


        sIN_DTE := '입사일자가 '+InsertBar(sDTP_INDTE1)+'보다 크거나 같고 '+
                   InsertBar(sDTP_INDTE2)+'보다 작거나 같은 직원';
}
    END
   else if (CBoxRET_DTE.Checked = false) and (CBoxIN_DTE.Checked = false) then
      begin

        if Length(sString) > 0 then
        begin
          sString := sString+' and '
        end;
         sDTP_DTE1  := DateToStr2(DTP_DTE1.Date);

        sString :=  sString+'IN_DTE <= '+''''+sDTP_DTE1+''''+ 'and ((RET_DTE >= '+''''+sDTP_DTE1+''''+' OR RTRIM(RET_DTE) IS NULL))'   ;
//        sString := sString+'(datalength(RET_DTE) = 0 or RET_DTE is null)';
//2008.12.17}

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

       { sString := sString+'(ID in (select distinct ID from GAAPOINT where '+
          '(EDTE >= '+''''+sDTP_SUSDTE1+''''+' and EDTE <= '+
          ''''+sDTP_SUSDTE2+''''+') and (CLS_CD in (''28'',''29'',''30'',''31'',''32'',''33''))))';
        }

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
                   //' and (RET_DTE IS NULL or length(RET_DTE) = 0)';
        sDTP_PPDTE_2 := '촉탁시간제계약종료일자가 '+InsertBar(sDTP_PPDTE1)+'보다 크거나 같고 '+
                      InsertBar(sDTP_PPDTE2)+'보다 작거나 같은 직원';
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
          SQL.Add(' SELECT A.*,SCHOOL_NM_CD SCOOL_NM,E.CODNAME SUBJECT, H.EDTE FROM ( ');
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
          SQL.Add('   AND  A.JOBTYPE_CD in (''16'',''21'',''22'',''23'',''24'',''93'',''94'',''95'',''96'',''97'', ');
          SQL.Add('         ''Z01'',''Z06'',''Z07'',''Z10'',''Z24'',''Z26'',''Z27'',''Z29'',''Z30'')  ');
          SQL.Add(' ORDER BY A.ID ');
          mEMO1.Text := sQL.Text;
          Open;

        finally
          Screen.Cursor := crDefault;
        end;
      end;

      i := 1;
      if GA9731S = nil then
      begin
        GA9731S := TGA9731S.create(Application); //화면을 활성화
        GA9731S.mm_Result.Clear;

        // 기본사항
        if Length(sRJobType) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRJobType);
          Inc(i);
        end;
        if Length(sRDEPT) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRDEPT);
          Inc(i);
        end;
        if Length(sRJOB) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRJOB);
          Inc(i);
        end;
        if Length(sRDUTY) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRDUTY);
          Inc(i);
        end;
        if Length(sRCOST_UNT) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRCOST_UNT);
          Inc(i);
        end;
        if Length(sPYSTEP) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sPYSTEP);
          Inc(i);
        end;

        // 날짜관련사항
        if Length(sIN_DTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sIN_DTE);
          Inc(i);
        end;
        if Length(sRET_DTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRET_DTE);
          Inc(i);
        end;
        if Length(sDTP_SUSDTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_SUSDTE);
          Inc(i);
        end;
        if Length(sDTP_PADTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_PADTE);
          Inc(i);
        end;
        if Length(sDTP_PPDTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_PPDTE);
          Inc(i);
        end;
        if Length(sDTP_PPDTE_2) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_PPDTE_2);
          Inc(i);
        end;
        if Length(sBRTH) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sBRTH);
          Inc(i);
        end;

         // 선택사항
        if Length(sUNION_YN) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sUNION_YN);
          Inc(i);
        end;
        if Length(sMRY) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sMRY);
          Inc(i);
        end;
        if Length(sGAWOIWKT) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sGAWOIWKT);
          Inc(i);
        end;

        // 자격면허
        if Length(sRLIC_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRLIC_CD);
          Inc(i);
        end;

        // 상훈
        if Length(sGiv) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sGiv);
          Inc(i);
        end;
        if Length(sRAWARD_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRAWARD_CD);
          Inc(i);
        end;

        // 병역
        if Length(sRMIL_CLS_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRMIL_CLS_CD);
          Inc(i);
        end;

         // 징계
        if Length(sDte) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDte);
          Inc(i);
        end;
        if Length(sRCD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRCD);
          Inc(i);
        end;

        // 학력
        if Length(sRSCHOLAR_CLS_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSCHOLAR_CLS_CD);
          Inc(i);
        end;
        if Length(sRSCHOOL_NM_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSCHOOL_NM_CD);
          Inc(i);
        end;
        if Length(sRSUBJECT_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSUBJECT_CD);
          Inc(i);
        end;
        if Length(sSCHOLAR) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sSCHOLAR);
          Inc(i);
        end;
        if Length(sRPOSRK_DTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRPOSRK_DTE);
          Inc(i);
        end;
        if Length(sRBLN_DTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRBLN_DTE);
          Inc(i);
        end;
        if Length(sRPOS_DTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRPOS_DTE);
          Inc(i);
        end;
        if Length(sRPOS_DTE2) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRPOS_DTE2);
          Inc(i);
        end;
        if Length(sRSEX) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSEX);
          Inc(i);
        end;

        GA9731S.StringGrid_Data_Setting;
        GA9731S.show;

      end
      else
      begin
        GA9731S.mm_Result.Clear;
        GA9731S.WindowState := wsNormal;
        // 기본사항
        if Length(sRJobType) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRJobType);
          Inc(i);
        end;
        if Length(sRDEPT) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRDEPT);
          Inc(i);
        end;
        if Length(sRJOB) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRJOB);
          Inc(i);
        end;
        if Length(sRDUTY) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRDUTY);
          Inc(i);
        end;
        if Length(sRCOST_UNT) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRCOST_UNT);
          Inc(i);
        end;
        if Length(sPYSTEP) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sPYSTEP);
          Inc(i);
        end;

        // 날짜관련사항
        if Length(sIN_DTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sIN_DTE);
          Inc(i);
        end;
        if Length(sRET_DTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRET_DTE);
          Inc(i);
        end;
        if Length(sDTP_SUSDTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_SUSDTE);
          Inc(i);
        end;
        if Length(sDTP_PADTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_PADTE);
          Inc(i);
        end;
        if Length(sDTP_PPDTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDTP_PPDTE);
          Inc(i);
        end;
        if Length(sBRTH) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sBRTH);
          Inc(i);
        end;


        // 선택사항
        if Length(sUNION_YN) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sUNION_YN);
          Inc(i);
        end;
        if Length(sMRY) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sMRY);
          Inc(i);
        end;
        if Length(sGAWOIWKT) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sGAWOIWKT);
          Inc(i);
        end;

        // 자격면허
        if Length(sRLIC_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRLIC_CD);
          Inc(i);
        end;

        // 상훈
        if Length(sGiv) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sGiv);
          Inc(i);
        end;
        if Length(sRAWARD_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRAWARD_CD);
          Inc(i);
        end;

        // 병역
        if Length(sRMIL_CLS_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRMIL_CLS_CD);
          Inc(i);
        end;

        // 징계
        if Length(sDte) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sDte);
          Inc(i);
        end;
        if Length(sRCD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRCD);
          Inc(i);
        end;

        // 학력
        if Length(sRSCHOLAR_CLS_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSCHOLAR_CLS_CD);
          Inc(i);
        end;
        if Length(sRSCHOOL_NM_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSCHOOL_NM_CD);
          Inc(i);
        end;
        if Length(sRSUBJECT_CD) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSUBJECT_CD);
          Inc(i);
        end;
        if Length(sSCHOLAR) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sSCHOLAR);
          Inc(i);
        end;
        if Length(sRPOSRK_DTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRPOSRK_DTE);
          Inc(i);
        end;
        if Length(sRBLN_DTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRBLN_DTE);
          Inc(i);
        end;
        if Length(sRPOS_DTE) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRPOS_DTE);
          Inc(i);
        end;
        if Length(sRPOS_DTE2) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRPOS_DTE2);
          Inc(i);
        end;
        if Length(sRSEX) > 0 then
        begin
          GA9731S.mm_Result.Lines.Add(Format('%2s',[IntToStr(i)])+'.  '+sRSEX);
          Inc(i);
        end;

        GA9731S.show;

      end;

    end;


  finally
    pl_Wait2.Visible := False;
  end;
end;



procedure TGA9730S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    dblcbx_DEPT_CD.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;
  cbb_Dept.Visible := False;
  dblcbx_DEPT_CD.Visible := True;
end;

procedure TGA9730S.dblcbx_JOBTYPE_CDClick(Sender: TObject);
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

procedure TGA9730S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
var
  S : array[0..255] of Char;
  sText : String;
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
      sText := cbb_Dept.Text;
      StrPCopy(S, sText);
      cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA9730S.cbb_Dept2Exit(Sender: TObject);
begin
  if cbb_Dept2.ItemIndex >= 0 then
    dblcbx_Lu_COST_UNT_CD.KeyValue := st_DeptCD[cbb_Dept2.ItemIndex];

  cbb_Dept2.Visible := False;
  dblcbx_Lu_COST_UNT_CD.Visible := True;
end;

procedure TGA9730S.cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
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
        dblcbx_Lu_COST_UNT_CD.KeyValue := st_DeptCD[cbb_Dept2.ItemIndex];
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

procedure TGA9730S.cbb_SchoolExit(Sender: TObject);
begin
  if cbb_School.ItemIndex >= 0 then
  begin
    dblcbx_SCHOOL_NM_CD.KeyValue := st_SchoolCD[cbb_School.ItemIndex];
  end;
  cbb_School.Visible := False;
  dblcbx_SCHOOL_NM_CD.Visible := True;
end;

procedure TGA9730S.cbb_SchoolKeyPress(Sender: TObject; var Key: Char);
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
    if find_School(cbb_School,cbb_School.ItemIndex,SCHOOL_NM_CD) then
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
      end;

      SendMessage(cbb_School.Handle, CB_SHOWDROPDOWN, Integer(True), 0);

      Key := #0;
    end;
  end;
end;

procedure TGA9730S.dblcbx_SCHOOL_NM_CDEnter(Sender: TObject);
begin
  if ((Sender as TDBLookupCombobox).ReadOnly = False) then
  begin
    if (dblcbx_SCHOOL_NM_CD.Text <> '') then
      cbb_School.Text := dblcbx_SCHOOL_NM_CD.Text;

    cbb_School.Visible := True;
    (Sender as TDBLookupCombobox).Visible := False;
    cbb_School.SetFocus;
  end;
end;

procedure TGA9730S.sg_ListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    ppDeleteClick(Sender);
  end;
end;

procedure TGA9730S.dblcbx_MAS_NMEnter(Sender: TObject);
begin
  if ((Sender as TDBLookupCombobox).ReadOnly = False) then
  begin
    if (dblcbx_MAS_NM.Text <> '') then
      cbb_MAS_NM.Text := dblcbx_MAS_NM.Text;

    cbb_MAS_NM.Visible := True;
    (Sender as TDBLookupCombobox).Visible := False;
    cbb_MAS_NM.SetFocus;
  end;
end;

procedure TGA9730S.dblcbx_DOC_NMEnter(Sender: TObject);
begin
  if ((Sender as TDBLookupCombobox).ReadOnly = False) then
  begin
    if (dblcbx_DOC_NM.Text <> '') then
      cbb_DOC_NM.Text := dblcbx_DOC_NM.Text;

    cbb_DOC_NM.Visible := True;
    (Sender as TDBLookupCombobox).Visible := False;
    cbb_DOC_NM.SetFocus;
  end;
end;

procedure TGA9730S.cbb_MAS_NMExit(Sender: TObject);
begin
  if cbb_MAS_NM.ItemIndex >= 0 then
  begin
    dblcbx_MAS_NM.KeyValue := st_SchoolCD[cbb_MAS_NM.ItemIndex];
  end;
  cbb_MAS_NM.Visible := False;
  dblcbx_MAS_NM.Visible := True;
end;

procedure TGA9730S.cbb_DOC_NMExit(Sender: TObject);
begin
  if cbb_DOC_NM.ItemIndex >= 0 then
  begin
    dblcbx_DOC_NM.KeyValue := st_SchoolCD[cbb_DOC_NM.ItemIndex];
  end;
  cbb_DOC_NM.Visible := False;
  dblcbx_DOC_NM.Visible := True;
end;

procedure TGA9730S.cbb_MAS_NMKeyPress(Sender: TObject; var Key: Char);
var
  S : array[0..255] of Char;
  sText, sString : String;
begin

  if Key <> #13 then
    Exit;

  if Length(Trim(cbb_MAS_NM.Text)) = 0 then
    Exit;

  if cbb_MAS_NM.DroppedDown then
  begin
    if find_School(cbb_MAS_NM,cbb_MAS_NM.ItemIndex,MAS_NM) then
      cbb_MAS_NM.DroppedDown := False;
  end
  else
  begin
    if (Length(Trim(cbb_MAS_NM.Text)) > 0) and (Key = #13) then
    begin
      sText := cbb_MAS_NM.Text+'%';
      cbb_MAS_NM.Clear;
      st_SchoolCd.Clear;

      //------------------------------------------------------------------------
      //	RPC Name	: gaa_sel_CCCODESTGASCHOLT				|
      //	Description	: 공통코드테이블을 조회한다. 				|
      //	Relational Table: CCCODEST						|
      //------------------------------------------------------------------------
      With CDSet12 do
      begin
        Close;
        SQL.Clear;
        sString := ' SELECT '
                  +'    CCD,      '
                  +'    CODEGUBN, '
                  +'    CODNAME,  '
                  +'    ETC       '
                  +' FROM CCCODEST '
                  +' WHERE CODEGUBN = ''001'' '
                  +' AND   CODNAME LIKE ''' + sText + ''' ';

        SQL.Text := sString;
        Open;

        While Not Eof do
        begin
          cbb_MAS_NM.Items.Add(FieldByName('CODNAME').AsString);
          st_SchoolCd.Add(FieldByName('CCD').AsString);
          Next;
        end;
      end;

      if CDSet12.IsEmpty then
      begin
        cbb_MAS_NM.Text := Copy(sText,1,Length(sText)-1);
        ShowMessage('검색대상이 없습니다 !');
        Exit;
      end;

      StrPCopy(S, cbb_MAS_NM.Text);
      // LB_SELECTSTRING message는 S(Edit1.Text)에 가장 근접한 list item의
      // index를 리턴한다
      with cbb_MAS_NM do
      begin
        ItemIndex := Perform(LB_SELECTSTRING, 0, LongInt(@S));

        dblcbx_MAS_NM.KeyValue := st_SchoolCd[ItemIndex];
        cbb_MAS_NM.Text := Items[ItemIndex];
      end;

      SendMessage(cbb_MAS_NM.Handle, CB_SHOWDROPDOWN, Integer(True), 0);

      Key := #0;
    end;
  end;
end;

procedure TGA9730S.cbb_DOC_NMKeyPress(Sender: TObject; var Key: Char);
var
  S : array[0..255] of Char;
  sText, sString : String;
begin

  if Key <> #13 then
    Exit;

  if Length(Trim(cbb_DOC_NM.Text)) = 0 then
    Exit;

  if cbb_DOC_NM.DroppedDown then
  begin
    if find_School(cbb_DOC_NM,cbb_DOC_NM.ItemIndex,DOC_NM) then
      cbb_DOC_NM.DroppedDown := False;
  end
  else
  begin
    if (Length(Trim(cbb_DOC_NM.Text)) > 0) and (Key = #13) then
    begin
      sText := cbb_DOC_NM.Text+'%';
      cbb_DOC_NM.Clear;
      st_SchoolCd.Clear;

      //------------------------------------------------------------------------
      //	RPC Name	: gaa_sel_CCCODESTGASCHOLT				|
      //	Description	: 공통코드테이블을 조회한다. 				|
      //	Relational Table: CCCODEST						|
      //------------------------------------------------------------------------
      With CDSet12 do
      begin
        Close;
        SQL.Clear;
        sString := ' SELECT '
                  +'    CCD,      '
                  +'    CODEGUBN, '
                  +'    CODNAME,  '
                  +'    ETC       '
                  +' FROM CCCODEST '
                  +' WHERE CODEGUBN = ''001'' '
                  +' AND   CODNAME LIKE ''' + sText + ''' ';

        SQL.Text := sString;
        Open;
        
        While Not Eof do
        begin
          cbb_DOC_NM.Items.Add(FieldByName('CODNAME').AsString);
          st_SchoolCd.Add(FieldByName('CCD').AsString);
          Next;
        end;
      end;

      if CDSet12.IsEmpty then
      begin
        cbb_DOC_NM.Text := Copy(sText,1,Length(sText)-1);
        ShowMessage('검색대상이 없습니다 !');
        Exit;
      end;

      StrPCopy(S, cbb_DOC_NM.Text);
      // LB_SELECTSTRING message는 S(Edit1.Text)에 가장 근접한 list item의
      // index를 리턴한다
      with cbb_DOC_NM do
      begin
        ItemIndex := Perform(LB_SELECTSTRING, 0, LongInt(@S));

        dblcbx_DOC_NM.KeyValue := st_SchoolCd[ItemIndex];
        cbb_DOC_NM.Text := Items[ItemIndex];
      end;

      SendMessage(cbb_DOC_NM.Handle, CB_SHOWDROPDOWN, Integer(True), 0);

      Key := #0;
    end;
  end;
end;

procedure TGA9730S.cbb_DeptClick(Sender: TObject);
begin

  if cbb_Dept.ItemIndex >= 0 then
  begin
    dblcbx_DEPT_CD.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
    dblcbx_JOBTYPE_CDClick(dblcbx_DEPT_CD);
  end;
  
end;

procedure TGA9730S.cbb_Dept2Click(Sender: TObject);
begin
{
  if cbb_Dept2.ItemIndex >= 0 then
  begin
    dblcbx_Lu_COST_UNT_CD.KeyValue := st_DeptCD[cbb_Dept2.ItemIndex];
    dblcbx_JOBTYPE_CDClick(dblcbx_DEPT_CD);
  end;
  }
end;

procedure TGA9730S.cbb_MAS_NMClick(Sender: TObject);
begin
{
  if cbb_MAS_NM.ItemIndex >= 0 then
  begin
    dblcbx_MAS_NM.KeyValue := st_SchoolCD[cbb_MAS_NM.ItemIndex];
    dblcbx_JOBTYPE_CDClick(dblcbx_MAS_NM);
  end;
  }
end;

procedure TGA9730S.cbb_DOC_NMClick(Sender: TObject);
begin
{
  if cbb_DOC_NM.ItemIndex >= 0 then
  begin
    dblcbx_DOC_NM.KeyValue := st_SchoolCD[cbb_DOC_NM.ItemIndex];
    dblcbx_JOBTYPE_CDClick(dblcbx_MAS_NM);
  end;
  }
end;

procedure TGA9730S.cbb_SchoolClick(Sender: TObject);
begin
{
  if cbb_School.ItemIndex >= 0 then
  begin
    dblcbx_SCHOOL_NM_CD.KeyValue := st_SchoolCD[cbb_School.ItemIndex];
    dblcbx_JOBTYPE_CDClick(dblcbx_SCHOOL_NM_CD);
  end;
  }
end;

procedure TGA9730S.dblcbx_DEPT1Click(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    With CDSetDEPT2 do
    begin
      Close;
      SQL.Clear;

      sString := ' SELECT '
                +'    DEPT_CD	CCD, '
                +'    DEPT_NM CODNAME '
                +' FROM CCDEPART '
                +' WHERE RELAT_DEPT_CD = ''' + dblcbx_DEPT1.KeyValue + ''' '
                +' ORDER BY DEPT_NM';

      SQL.Text := sString;
      Open;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;
{
procedure TGA9730S.ComboBox1Click(Sender: TObject);
var
  i,nTag : Integer;
  bool_Chk : Boolean;
  sText,KeyValue : String;
begin
  bool_Chk := False;
  With ComboBox1 do
  begin
    sText := Text;

    if Length(sText) = 0 then
      Exit;

    nTag := JOBTYPE;

  if (s_INSA_CLS = '1') then // 교육연구부
  begin
    if ItemIndex = 0 then
      KeyValue := '14' // 의과계전임의
    else if ItemIndex = 1 then
      KeyValue := '15' // 의과계전공의
    else if ItemIndex = 2 then
      KeyValue := '16' // 치과계전공의
    else if ItemIndex = 3 then
      KeyValue := '80' // 촉탁의사직
    else if ItemIndex = 4 then
      KeyValue := '91' // 전임의(무급)
    else if ItemIndex = 5 then
      KeyValue := '92' // 연수의사
    else if ItemIndex = 6 then
      KeyValue := '95' // 의과계전공의(군위탁)
    else if ItemIndex = 7 then
      KeyValue := '96' // 치과계전공의(군위탁)
    else if ItemIndex = 8 then
      KeyValue := '97';// 치과계전임의
  end
  else if (s_INSA_CLS = '2') then // 간호부
  begin
    if ItemIndex = 0 then
      KeyValue := '32' //간호직
    else if ItemIndex = 1 then
      KeyValue := '43' //간호운영기능직
    else if ItemIndex = 2 then
      KeyValue := '61' //단시간근무자
    else if ItemIndex = 3 then
      KeyValue := '72';//촉탁간호직
  end;

    if (dblcbx_JOBTYPE_CD.Text <> '') then
    begin
      //클라이언트 데이터셋을 초기화하기 위해 닫는다.
      GADMCOS.CDSet0507.Active := False;
      //직종콤보에서 직종코드를 얻어온다.
      //직종에 대한직급만 선택한다.
      GADMCOS.CDSet0507.Filter := 'JOBTYPE_CD = '''+KeyValue+'''';   // 직급
      GADMCOS.CDSet0507.Filtered := True;
      GADMCOS.CDSet0507.Active := True;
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

}
procedure TGA9730S.Add_Item(Job:Integer;KeyValue:String;sText:String);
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

procedure TGA9730S.BitBtn8Click(Sender: TObject);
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
procedure TGA9730S.BitBtn7Click(Sender: TObject);
begin
 pl_POSRK.Visible := False;
end;

procedure TGA9730S.BitBtn4Click(Sender: TObject);
var
  i,nIndex : Integer;
  sCD,sText : String;
begin
  for i := 0 to cklbx_Posrk.Items.Count-1 do
  begin
    cklbx_Posrk.State[i] := cbUnChecked;
  end;
end;

procedure TGA9730S.BitBtn3Click(Sender: TObject);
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

procedure TGA9730S.BitBtn2Click(Sender: TObject);
begin
 pl_JOBTYPE.Visible := False;
end;

procedure TGA9730S.bbt_CancelAllClick(Sender: TObject);
var
  i,nIndex : Integer;
  sCD,sText : String;
begin
  for i := 0 to cklbx_JobType.Items.Count-1 do
  begin
    cklbx_JobType.State[i] := cbUnChecked;
  end;
end;

procedure TGA9730S.BitBtn10Click(Sender: TObject);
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

procedure TGA9730S.BitBtn9Click(Sender: TObject);
begin
    pl_JOB.Visible := False;
end;

procedure TGA9730S.BitBtn5Click(Sender: TObject);
var
  i,nIndex : Integer;
  sCD,sText : String;
begin
  for i := 0 to cklbx_Job.Items.Count-1 do
  begin
    cklbx_Job.State[i] := cbUnChecked;
  end;
end;

procedure TGA9730S.dblcbx_JOBTYPE_CDExit(Sender: TObject);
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
procedure TGA9730S.ComboBox2Change(Sender: TObject);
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

procedure TGA9730S.dblcbx_DEPT_CDClick(Sender: TObject);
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


procedure TGA9730S.dblcbx_LIC_NOClick(Sender: TObject);
var
  i,nTag : Integer;
  bool_Chk : Boolean;
  sText : String;
  sKeyValue : String;
begin
 if (dblcbx_LIC_NO.KeyValue <> null) then
  begin
     //클라이언트 데이터셋을 초기화하기 위해 닫는다.
     GADMCOS.CDSet0507.Active := False;
     //직종콤보에서 직종코드를 얻어온다.
     sKeyValue := dblcbx_LIC_NO.KeyValue;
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

procedure TGA9730S.dblcbx_DUTY_CDClick(Sender: TObject);
var
  i,nTag : Integer;
  bool_Chk : Boolean;
  sText : String;
  sKeyValue : String;
begin
 if (dblcbx_DUTY_CD.KeyValue <> null) then
  begin
     //클라이언트 데이터셋을 초기화하기 위해 닫는다.
     GADMCOS.CDSet0507.Active := False;
     //직종콤보에서 직종코드를 얻어온다.
     sKeyValue := dblcbx_DUTY_CD.KeyValue;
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


procedure TGA9730S.dblcbx_Lu_COST_UNT_CDClick(Sender: TObject);
var
  i,nTag : Integer;
  bool_Chk : Boolean;
  sText : String;
  sKeyValue : String;
begin
 if (dblcbx_Lu_COST_UNT_CD.KeyValue <> null) then
  begin
     //클라이언트 데이터셋을 초기화하기 위해 닫는다.
     GADMCOS.CDSet0507.Active := False;
     //직종콤보에서 직종코드를 얻어온다.
     sKeyValue := dblcbx_Lu_COST_UNT_CD.KeyValue;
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


procedure TGA9730S.bbt_JobTypeClick(Sender: TObject);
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

procedure TGA9730S.bbt_PosrkClick(Sender: TObject);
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

procedure TGA9730S.bbt_JobClick(Sender: TObject);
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
end.
