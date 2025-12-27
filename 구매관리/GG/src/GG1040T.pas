{==============================================================================
   화일이름 : GG1040T.PAS
   작 성 일 : 1998년 12월 01일
   작 성 자 : 권혁준
   화일설명 : 장비 기본관리 화면
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}

unit GG1040T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, Mask, DBCtrls,
  Numedit, Db, DBClient, Provider, EntProv, endbclient, ADODB,variants,
  eprovider;


type
  TGG1040S0 = class(TForm)
    bbt_Save: TBitBtn;
    bbt_Query5: TBitBtn;
    bbt_Save1: TBitBtn;
    bbt_Insert: TBitBtn;
    bbt_Modify: TBitBtn;
    bbt_Delete: TBitBtn;
    bbt_Query2: TBitBtn;
    bbt_1130: TBitBtn;
    bbt_1200: TBitBtn;
    bbt_Exit: TBitBtn;
    bbt_1220: TBitBtn;
    bbt_Query1: TBitBtn;
    bbt_1160: TBitBtn;
    dtp_chkdte: TDateTimePicker;
    dtp_chkdte1: TDateTimePicker;
    DBGrid1: TDBGrid;
    DBGrid3: TDBGrid;
    DBGrid4: TDBGrid;
    DBGrid5: TDBGrid;
    st_mgtno: TEdit;
    ed_remk: TEdit;
    ed_wkma1: TEdit;
    ed_wkma2: TEdit;
    ed_wkma3: TEdit;
    gbx_PreChk: TGroupBox;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    lb_InstDate: TLabel;
    lb_SvMaual: TLabel;
    lb_AsId: TLabel;
    lb_AsPhone1: TLabel;
    lb_AsPhone2: TLabel;
    lb_OpManual: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label41: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    Label57: TLabel;
    Label58: TLabel;
    PageControl1: TPageControl;
    PageControl2: TPageControl;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel9: TPanel;
    Panel10: TPanel;
    Panel12: TPanel;
    rg_QueryCondition: TRadioGroup;
    st_modelnm: TStaticText;
    st_assetacq: TStaticText;
    st_acqprc: TStaticText;
    st_operdept: TStaticText;
    st_makercd: TStaticText;
    st_vendornm: TStaticText;
    st_sz: TStaticText;
    st_acqdte: TStaticText;
    st_lstchk_dte: TStaticText;
    st_chk_schdte: TStaticText;
    st_assetfrct: TStaticText;
    st_rep_freq: TStaticText;
    st_rep_totmony: TStaticText;
    st_equipno: TStaticText;
    st_equipnm: TStaticText;
    st_deptcd: TStaticText;
    st_deptnm: TStaticText;
    st_wkma1: TStaticText;
    st_wkma2: TStaticText;
    st_wkma3: TStaticText;
    StaticText35: TStaticText;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet4: TTabSheet;
    TabSheet5: TTabSheet;
    TabSheet7: TTabSheet;
    TabSheet8: TTabSheet;
    TabSheet9: TTabSheet;
    dtp_InstDate: TDateTimePicker;
    Label18: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    gbx_JeWon: TGroupBox;
    lb_ElecPwer: TLabel;
    Label63: TLabel;
    lb_VolTage: TLabel;
    Label64: TLabel;
    lb_Weightt: TLabel;
    lb_EqipNote: TLabel;
    Label65: TLabel;
    st_poscd: TStaticText;
    Label9: TLabel;
    rg_OneAll: TRadioGroup;
    lb_UserId: TLabel;
    pn_Usernm: TPanel;
    pn_AsName: TPanel;
    pn_ChkManSum: TPanel;
    pn_ChkTimeSum: TPanel;
    ned_ChkTime1: TNumEdit;
    ned_ChkTime2: TNumEdit;
    ned_ChkTime3: TNumEdit;
    Panel4: TPanel;
    Panel5: TPanel;
    Panel14: TPanel;
    Panel15: TPanel;
    Label3: TLabel;
    st_serialno: TStaticText;
    TabSheet6: TTabSheet;
    Panel13: TPanel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    reqdtp_f: TDateTimePicker;
    reqdtp_t: TDateTimePicker;
    ed_Rep_Did: TEdit;
    bbt_Query6: TBitBtn;
    DBGrid2: TDBGrid;
    Panel8: TPanel;
    bbt_1060: TBitBtn;
    bbt_1270: TBitBtn;
    bbt_Cancel: TBitBtn;
    sbt_Service: TSpeedButton;
    sbt_Operation: TSpeedButton;
    bbt_Insert2: TBitBtn;
    bbt_Delete2: TBitBtn;
    sbt_1030: TSpeedButton;
    DS_MNG: TDataSource;
    dbrg_prechkactyn: TDBRadioGroup;
    dbrg_equipgrd: TDBRadioGroup;
    dbrg_srvicdcontyn: TDBRadioGroup;
    dbe_ascontact1: TDBEdit;
    dbe_ascontact2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    dbm_equipd: TDBMemo;
    dbe_scrprd: TDBEdit;
    dtp_OutSrcTo: TDateTimePicker;
    dtp_OutSrcFrom: TDateTimePicker;
    DS_ACC: TDataSource;
    SG1: TStringGrid;
    Cbochk_schdte: TComboBox;
    DS_REP1: TDataSource;
    st_Req_Psnm: TStaticText;
    Cbochk_dte: TComboBox;
    lb_AdmCause: TLabel;
    dbm_grddecirsn: TDBMemo;
    ed_asdid: TEdit;
    ed_UserId: TEdit;
    GroupBox1: TGroupBox;
    Label14: TLabel;
    ed_deptcd: TEdit;
    GroupBox4: TGroupBox;
    dtp_StartDate: TDateTimePicker;
    Label1: TLabel;
    dtp_EndDate: TDateTimePicker;
    GroupBox2: TGroupBox;
    RadioGroup1: TRadioGroup;
    Panel18: TPanel;
    Label66: TLabel;
    Label67: TLabel;
    Label68: TLabel;
    ed1: TEdit;
    ed2: TEdit;
    ed3: TEdit;
    GroupBox3: TGroupBox;
    RadioGroup2: TRadioGroup;
    Panel19: TPanel;
    Label19: TLabel;
    ed_grd: TEdit;
    DS_Q1: TDataSource;
    DS_Q2: TDataSource;
    DS_Q3: TDataSource;
    DS_Q4: TDataSource;
    DBGrid6: TDBGrid;
    DS_Q5: TDataSource;
    lb_ChkCycl: TLabel;
    dbe_prechkterm: TDBEdit;
    lb_ChkCycl2: TLabel;
    lb_OutSrcYn1: TLabel;
    lb_OutSrcYn2: TLabel;
    rg_currequiplnd: TRadioGroup;
    st_svol: TStaticText;
    st_ovol: TStaticText;
    Shape1: TShape;
    StaticText1: TStaticText;
    Shape2: TShape;
    Shape3: TShape;
    StaticText2: TStaticText;
    StaticText3: TStaticText;
    DBLuCbo: TDBLookupComboBox;
    CDSET_Q4: TADOQuery;
    CDSET_1040: TADOQuery;
    DS_1040: TDataSource;
    CDSET_Q1: TADOQuery;
    CDSET_Q1EQUIP_MGTNO: TStringField;
    CDSET_Q1MODEL_NM: TStringField;
    CDSET_Q1SZ: TStringField;
    CDSET_Q1ASSET_OPER_DEPT: TStringField;
    CDSET_Q1VENDOR_CD: TStringField;
    CDSET_Q1VENDOR_NM: TStringField;
    CDSET_Q1ACQ_DTE: TStringField;
    CDSET_Q1ACQ_PRC: TFloatField;
    CDSET_Q1ASSET_FRCT_CD: TStringField;
    CDSET_Q1DEPT_NM: TStringField;
    CDSET_Q2: TADOQuery;
    CDSET_Q2EQUIP_MGTNO: TStringField;
    CDSET_Q2MODEL_NM: TStringField;
    CDSET_Q2SZ: TStringField;
    CDSET_Q2ASSET_OPER_DEPT: TStringField;
    CDSET_Q2VENDOR_CD: TStringField;
    CDSET_Q2VENDOR_NM: TStringField;
    CDSET_Q2ACQ_DTE: TStringField;
    CDSET_Q2ACQ_PRC: TFloatField;
    CDSET_Q2DEPT_NM: TStringField;
    CDSET_Q3: TADOQuery;
    CDSET_Q3EQUIP_MGTNO: TStringField;
    CDSET_Q3EQUIP_GRD: TStringField;
    CDSET_Q3MODEL_NM: TStringField;
    CDSET_Q3SZ: TStringField;
    CDSET_Q3ASSET_OPER_DEPT: TStringField;
    CDSET_Q3DEPT_NM: TStringField;
    CDSET_Q3VENDOR_CD: TStringField;
    CDSET_Q3VENDOR_NM: TStringField;
    CDSET_Q3ACQ_DTE: TStringField;
    CDSET_Q3ACQ_PRC: TFloatField;
    CDSET_Q4EQUIP_MGTNO: TStringField;
    CDSET_Q4MODEL_NM: TStringField;
    CDSET_Q4SZ: TStringField;
    CDSET_Q4ASSET_OPER_DEPT: TStringField;
    CDSET_Q4DEPT_NM: TStringField;
    CDSET_Q4VENDOR_CD: TStringField;
    CDSET_Q4VENDOR_NM: TStringField;
    CDSET_Q4ACQ_DTE: TStringField;
    CDSET_Q4ACQ_PRC: TFloatField;
    CDSET_Q5: TADOQuery;
    CDSET_Q5CHK_SCHDTE: TStringField;
    CDSET_Q5CHK_DTE: TStringField;
    CDSET_MNG: TADOQuery;
    CDSET_MNGEQUIP_MGTNO: TStringField;
    CDSET_MNGSET_END_DTE: TStringField;
    CDSET_MNGEQUIP_GRD: TStringField;
    CDSET_MNGSCR_PRD: TStringField;
    CDSET_MNGGRD_DECI_RSN: TStringField;
    CDSET_MNGPRECHK_ACT_YN: TStringField;
    CDSET_MNGPRECHK_TERM: TStringField;
    CDSET_MNGSRV_MANU: TStringField;
    CDSET_MNGOPR_MANU: TStringField;
    CDSET_MNGCHK_SCHDTE: TStringField;
    CDSET_MNGLST_CHK_DTE: TStringField;
    CDSET_MNGAS_DID: TStringField;
    CDSET_MNGAS_CONTACT_1: TStringField;
    CDSET_MNGAS_CONTACT_2: TStringField;
    CDSET_MNGSRVICE_CONT_YN: TStringField;
    CDSET_MNGSRVICE_CONT_SDTE: TStringField;
    CDSET_MNGSRVICE_CONT_EDTE: TStringField;
    CDSET_MNGREP_FREQ: TStringField;
    CDSET_MNGREP_TOT_MONY: TStringField;
    CDSET_MNGWATT: TStringField;
    CDSET_MNGRVOLT: TStringField;
    CDSET_MNGWGHT: TStringField;
    CDSET_MNGEQUIP_D: TStringField;
    CDSET_MNGCURR_EQUIP_LND: TStringField;
    CDSET_MNGFST_RDTE: TStringField;
    CDSET_MNGFST_EDITID: TStringField;
    CDSET_MNGEDIT_DTE: TStringField;
    CDSET_MNGEDIT_ID: TStringField;
    CDSET_ACC: TADOQuery;
    CDSET_ACCLINENO1: TStringField;
    CDSET_ACCSEQNO: TIntegerField;
    CDSET_ACCMODEL_NM: TStringField;
    CDSET_ACCACQ_DTE: TStringField;
    CDSET_ACCVENDOR_CD: TStringField;
    CDSET_FREITEM: TADOQuery;
    CDSET_REP1: TADOQuery;
    CDSET_FREITEMCCD: TStringField;
    CDSET_FREITEMCODNAME: TStringField;
    CDSET_MNG1: TADOQuery;
    CDSET_REP1EQUIP_MGTNO: TStringField;
    CDSET_REP1REQ_NO: TStringField;
    CDSET_REP1REP_REQ_DTETM: TStringField;
    CDSET_REP1REQ_DEPT: TStringField;
    CDSET_REP1REQ_CTNT: TStringField;
    CDSET_REP1REP_REQ_PSN: TStringField;
    CDSET_REP1RSN: TStringField;
    CDSET_REP1REMK: TStringField;
    CDSET_REP1REP_DID: TStringField;
    CDSET_REP1ACPT_DTE: TStringField;
    CDSET_REP1EDIT_ID: TStringField;
    CDSET_REP1REP_STR_DTE: TStringField;
    CDSET_REP1REP_END_DTE: TStringField;
    CDSET_REP1AFTER_RK: TStringField;
    CDSET_REP1MODEL_NM: TStringField;
    CDSET_REP1SZ: TStringField;
    CDSET_REP1ASSET_OPER_DEPT: TStringField;
    CDSET_REP1line_no: TStringField;
    CDSET_REP1NM: TStringField;
    CDSET_PRE1: TADOQuery;
    DS_PRE1: TDataSource;
    EP_PRE1: TEnteraProvider;
    CDSET_PRE1PM_CD: TStringField;
    CDSET_PRE1CODNAME: TStringField;
    CDSET_PRE1EDIT_ID: TStringField;
    CDSET_PRE1EQUIP_MGTNO: TStringField;
    CDSET_1040EQUIP_MGTNO: TStringField;
    CDSET_1040CHK_SCHDTE: TStringField;
    CDSET_1040CHK_DTE: TStringField;
    CDSET_1040flag: TStringField;
    ADOQuery1: TADOQuery;
    CDSET_REP1lu_reqdept_nm: TStringField;
    CDSET_REP1lu_operdept_nm: TStringField;
    procedure bbt_1160Click(Sender: TObject);
    procedure bbt_1130Click(Sender: TObject);
    procedure bbt_1200Click(Sender: TObject);
    procedure bbt_1220Click(Sender: TObject);
    procedure bbt_1060Click(Sender: TObject);
    procedure bbt_InsertClick(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);

    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure rg_OneAllClick(Sender: TObject);
    procedure rg_QueryConditionClick(Sender: TObject);
    procedure ned_ChkTime1Enter(Sender: TObject);
    procedure ned_ChkTime1Exit(Sender: TObject);
    procedure bbt_1270Click(Sender: TObject);
    procedure sbt_ServiceClick(Sender: TObject);
    procedure sbt_OperationClick(Sender: TObject);
    procedure bbt_Insert2Click(Sender: TObject);
    procedure sbt_1030Click(Sender: TObject);
    procedure bbt_Query2Click(Sender: TObject);
    procedure st_mgtnoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PageControl2Change(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure dbrg_equipgrdChange(Sender: TObject);
    procedure CDSET_MNGNewRecord(DataSet: TDataSet);
    procedure CDSET_MNGBeforeInsert(DataSet: TDataSet);
    procedure dbm_grddecirsnExit(Sender: TObject);
    procedure dbrg_prechkactynChange(Sender: TObject);
    procedure dbrg_srvicdcontynChange(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure bbt_ModifyClick(Sender: TObject);
    procedure DBGrid5TitleClick(Column: TColumn);
    procedure DBGrid5KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid5ColExit(Sender: TObject);
    procedure bbt_Query5Click(Sender: TObject);
    procedure bbt_Save1Click(Sender: TObject);
    procedure DBGrid3EditButtonClick(Sender: TObject);
    procedure SG1DrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure SG1Click(Sender: TObject);
    procedure bbt_Delete2Click(Sender: TObject);
    procedure bbt_Query6Click(Sender: TObject);
    procedure ed_Rep_DidKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_wkma1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_wkma2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_wkma3KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_asdidKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_CancelClick(Sender: TObject);
    procedure ed_UserIdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RadioGroup1Click(Sender: TObject);
    procedure RadioGroup2Click(Sender: TObject);
    procedure bbt_Query1Click(Sender: TObject);
    procedure ed_deptcdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DS_Q4DataChange(Sender: TObject; Field: TField);
    procedure dtp_chkdte1KeyPress(Sender: TObject; var Key: Char);
    procedure ed_wkma1Exit(Sender: TObject);
    procedure dtp_InstDateKeyPress(Sender: TObject; var Key: Char);
    procedure DBLuCboClick(Sender: TObject);
    procedure ed_deptcdKeyPress(Sender: TObject; var Key: Char);
    procedure CDSET_1040NewRecord(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);

  private
    procedure Text_Clear;
    function IsCdDup : Boolean;
    function IsschdteDup : Boolean;
    function MGTNOIsNot: Boolean;
    procedure sg1_init;
    function IsLeapYear(year:integer) : Boolean;
    function Date_calculate(year,mon: integer) : string;
    function LastDay(dNow : TDateTime) : TDateTime;
    { Private declarations }
  public
  	mode : Integer;
    { Public declarations }
  end;

var
  GG1040S0: TGG1040S0;
  index_count: integer;
  pre_time : Integer;
  cflag : string;
  newdate : string;
  Tyear : string;
implementation

uses  GECommon,GGDMT, GEWait, GGFunc, GG1030T, GG1040T4, GG1060T, GG1160T,
  GG1130T; //, GG1060T;
//GG0000T, GG1130T, GG1160T, GG1200T, GG1220T,
//     GG1060T, GG1050T, GG1270B, GG1040T1, GG1040T2, GG1040T3, GG1030T,
//     GGDMT, ccc111p1, GG1040T4, gga_t_01_c, GGFunc, GEWait;
{$R *.DFM}

function TGG1040S0.IsCdDup : Boolean;
var  PM_CD : String;
begin
  Result := False;
  if CDSet_PRE1.State = dsBrowse then exit;
  if not(CDSet_PRE1.Active) then exit;
  if (dbgrid5.Fields[0].Text = '') then exit;
{  with CDSet_PRE1 do begin
    PM_CD := dbgrid5.Fields[0].Text;

    CDSet_Cloned.Clone(GGDMS.CDSet_PRE1);
    if CDSet_Cloned.Locate('PM_CD', PM_CD,[]) then  begin
       ShowMessage('PM코드가 이미 존재합니다.!!');
       Cancel;
       Dbgrid5.SelectedIndex := 0;
       Result := True;
       Exit;
    end else Result := False;
  end;}
end;


function TGG1040S0.IsschdteDup : Boolean;
var
  MGTNO, DTE : String;
begin
  Result := False;

  with CDSet_1040 do begin
    MGTNO := st_mgtno.Text;
    DTE   := newdate; //formatdatetime('yyyymmdd',dtp_predate.Date); //점검에정일
    GGDMS.CDSet_Cloned1.Clone(CDSet_1040);

    if CDSet_1040.Locate('EQUIP_MGTNO;CHK_SCHDTE',VarArrayOf([MGTNO,DTE]) ,[]) then begin
      MessageDlg('점검예정일이 이미 등록되었습니다.', mtInformation, [mbOK],0);
      Cancel;
      Result := True;
      Exit;
    end else Result := False;
  end;
end;


function TGG1040S0.MGTNOIsNot: Boolean;
var
  MGTNO, DTE : String;
begin
    Result := False;
    with CDSet_MNG1  do begin
       Active := False;
       Parameters.ParamByName('I_EQUIP_MGTNO').Value := st_mgtno.Text;
       Active := True;
       if CDSet_MNG1.recordcount = 0 then  begin
          Result := True;
          Exit;
       end else Result := False;
    end;
end;



function TGG1040S0.IsLeapYear(year:integer) : Boolean;
begin
  Result := (Year mod 4 = 0); 	{ years divisible by 4 are... }
end;


function TGG1040S0.Date_calculate(year,mon: integer) : string;
var lastday : integer;
const
  DaysPerMonth: array[1..12] of Integer = (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);
begin
  if MON = 2 then begin
    if (IsLeapYear(YEAR)) then
      lastday := (DaysPerMonth[mon]) + 1
    else
      lastday := DaysPerMonth[mon];
  end else lastday := DaysPerMonth[mon];
  result := inttostr(lastday);
end;


function TGG1040S0.LastDay(dNow : TDateTime) : TDateTime;
var
   wYear, wMonth, wDay : Word;
begin
   DecodeDate(dNow, wYear, wMonth, wDay);
   Inc(wMonth);
   wDay := 1;
   if (wMonth > 12) then begin
      wMonth := 1;
      Inc(wYear);
   end;
   Result := EncodeDate(wYear, wMonth, wDay) - 1;
end;

procedure TGG1040S0.sg1_init;
var i,j, a : integer;
begin
   sg1.ColWidths[0] := 30;

   for i := 1 to 37 do begin
      sg1.ColWidths[i] := 18;
   end;


   for i := 0 to 12 do  begin
      sg1.RowHeights[i] := 19;
   end;


   for i := 1 to 12 do begin
      sg1.Cells[0,i] := IntToStr(i) + '월';
   end;

   for i := 1 to 5 do begin
   case i of
   1 : a:= 1;
   2 : a:= 8;
   3 : a:= 15;
   4 : a:= 22;
   5 : a:= 29;
   end;
   sg1.Cells[a,0] := '일';
   sg1.Cells[a+1,0] := '월';
   sg1.Cells[a+2,0] := '화';
   sg1.Cells[a+3,0] := '수';
   sg1.Cells[a+4,0] := '목';
   sg1.Cells[a+5,0] := '금';
   sg1.Cells[a+6,0] := '토';
   end;
   sg1.Cells[36, 0] := '일';
   sg1.Cells[37, 0] := '월';

   for i := 1 to 35 do
     for j := 1 to 12  do  begin
        sg1.Cells[i,j] := '';
        next;
     end;
end;


procedure TGG1040S0.bbt_1130Click(Sender: TObject);
begin
  if GG1130S0 = nil then  begin
    GG1130S0 := TGG1130S0.Create(Application);
    GG1130S0.Show;
  end
  else
  begin
    GG1130S0.WindowState := wsNormal;
    GG1130S0.Show;
  end;
end;

procedure TGG1040S0.bbt_1160Click(Sender: TObject);
begin
  if GG1160S0 = nil then
  begin
    GG1160S0 := TGG1160S0.Create(Application);
    GG1160S0.Show;
  end
  else
  begin
    GG1160S0.WindowState := wsNormal;
    GG1160S0.Show;
  end;
end;

procedure TGG1040S0.bbt_1200Click(Sender: TObject);
begin
{  if GG1200S0 = nil then
  begin
    GG1200S0 := TGG1200S0.Create(Application);
    GG1200S0.Show;
  end
  else
  begin
    GG1200S0.WindowState := wsNormal;
    GG1200S0.Show;
  end;}
end;

procedure TGG1040S0.bbt_1220Click(Sender: TObject);
begin
{  if GG1220S0 = nil then
  begin
    GG1220S0 := TGG1220S0.Create(Application);
    GG1220S0.Show;
  end
  else
  begin
    GG1220S0.WindowState := wsNormal;
    GG1220S0.Show;
  end;}
end;

procedure TGG1040S0.bbt_1060Click(Sender: TObject);
begin
//jsr  if not(CDSet_REP1.Active) then exit;
//jsr  if CDSet_REP1.RecordCount < 1 then exit;

 if GG1060S0 = nil then
  begin
//   GG1060S0 := ShowClientWindow(TGG1060S0, GG1060S0);
    GG1060S0 := TGG1060S0.Create(Application);
    //PageControl1.ActivePage := tabsheet2;
    GG1060S0.reqhistory;
    //GG1060S0.parthistory;
    GG1060S0.Show;
  end
  else
  begin
    GG1060S0.WindowState := wsNormal;
    //PageControl1.ActivePage := tabsheet2;
    GG1060S0.reqhistory;
    //GG1060S0.parthistory;
    GG1060S0.Show;
  end;

end;

procedure TGG1040S0.bbt_1270Click(Sender: TObject);
var
edate : string;
begin
    if CDSet_REP1.FieldByName('REp_end_dte').asstring = '' then  begin
       MessageDlg('수리가 완료되지 않았습니다.', mtInformation, [mbOK],0);
       exit;
    end;

{    if GG1270R0 = nil then
    GG1270R0 := TGG1270R0.Create(Application);

    with GG1270R0, CDSet1 do
    begin
      Active := False;
      EP1.Parameters.ParamByName('I_EQUIP_MGTNO').value := CDSet_REP1.FieldByName('EQUIP_MGTNO').asstring;
      EP1.Parameters.ParamByName('I_REQ_NO').value      := CDSet_REP1.FieldByName('REQ_NO').asstring;
      Active := True;

    if RecordCount > 0 then First;
      while not EOF do
      begin
      Edit;
      FieldByName('line_no').Value := RecNo;  //inttostr(i);
      Next;
      end;

    edate := GG1040S0.CDSET_REP1.FieldByName('REP_END_DTE').asstring;
    GG1270R0.QRLabel24.Caption := copy(edate, 1,4) + '년  ' + copy(edate, 5,2) + '월  ' + copy(edate, 7,2) + '일';

    end;



    //if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
      GG1270R0.QuickRep1.Preview;
    //else
    //  GG1270R0.QuickRep1.Print;

    GG1270R0.Close;
 }
end;

procedure TGG1040S0.bbt_InsertClick(Sender: TObject);
begin
  with CDSet_PRE1 do begin
    Active := False;
    CDSet_PRE1.Parameters.ParamByName('I_CODEGUBN').value    := '--';
    CDSet_PRE1.Parameters.ParamByName('I_EQUIP_MGTNO').value := '--';
    Active := True
  end;

  CDSET_PRE1.Append;
  DBGrid5.EditorMode := True;
  DBGrid5.SelectedIndex := 0;
  DBGrid5.SetFocus;
end;

procedure TGG1040S0.bbt_ExitClick(Sender: TObject);
begin
  GG1040S0.Close;
end;


procedure TGG1040S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1040S0 := nil;
  Action := caFree;
end;

procedure TGG1040S0.FormShow(Sender: TObject);
begin
  lb_Admcause.Visible    := False;
  dbm_grddecirsn.Visible := False;
  dtp_InstDate.Date      := Date;
  dtp_OutSrcTo.Date      := Date;
  dtp_OutSrcFrom.Date    := Date;
  reqdtp_f.Date          := Date;
  reqdtp_t.Date          := Date;
  dtp_chkdte1.Date       := Date;
  dtp_chkdte.Date        := Date;
  Tyear := copy(datetostr(date),1,4);
end;

procedure TGG1040S0.rg_OneAllClick(Sender: TObject);
begin
  if rg_OneAll.ItemIndex = 1 then {전체조회이면 개인번호가 없어지계}
  begin
    lb_UserId.Visible := False;
    ed_UserId.Visible := False;
    ed_UserId.Text := '';
    pn_Usernm.Caption := '';
    pn_Usernm.Visible := False;
  end
  else
  begin
    lb_UserId.Visible := True;
    ed_UserId.Visible := True;
    pn_Usernm.Visible := True;
    //ed_UserId.SetFocus;
  end;
end;

procedure TGG1040S0.rg_QueryConditionClick(Sender: TObject);
begin
  {조회기준이 점검예정일이나 점검결과일 일때}
  GroupBox2.Visible := (rg_QueryCondition.ItemIndex = 0);
  GroupBox3.Visible := (rg_QueryCondition.ItemIndex = 2);

  if rg_QueryCondition.ItemIndex in [0,1,2] then begin
    DBGrid1.Height := 398;
    DBGrid6.Visible := False;
  end else
  begin
    DBGrid1.Height  := 260;
    DBGrid6.Visible := True;
  end;


  if rg_QueryCondition.ItemIndex in [1,2] then  begin
    GroupBox1.Visible := True;
    //ed_deptcd.SetFocus;
  end else
  begin
    ed_deptcd.Text := '';
    //Pn_deptnm.Caption := '';
    GroupBox1.Visible := False;
  end;

  if rg_QueryCondition.ItemIndex in [3] then begin
    GroupBox4.Visible := True;
    //dtp_StartDate.Visible := True;
    //dtp_EndDate.Visible   := True;
    //label1.Visible        := True;
    dtp_StartDate.Date    := Date;
    dtp_EndDate.Date      := Date;
  end else
  begin
    GroupBox4.Visible := False;
    //dtp_StartDate.Visible := False;
    //dtp_EndDate.Visible   := False;
    label1.Visible        := False;
  end;
end;


procedure TGG1040S0.ned_ChkTime1Enter(Sender: TObject);
begin
  {if ( (Sender as TNumEdit).Text <> '' ) then
  begin
    pre_time := StrToInt( ( Sender as TNumEdit ).Text );
  end
 // else
 //   pre_time := 0; }
end;



procedure TGG1040S0.ned_ChkTime1Exit(Sender: TObject);
var c_time, i_bef_time, timesum : Integer;
begin
  if (Sender as TNumEdit).Text = ''   then
      (Sender as TNumEdit).Text := '0';

  pn_ChkTimeSum.Caption := inttostr(strtoint(ned_ChkTime1.Text) + strtoint(ned_ChkTime2.Text) + strtoint(ned_ChkTime3.Text));

  {if ( (Sender as TNumEdit).Text <> ''  ) then
  begin
    c_time := StrToInt( (Sender as TNumEdit).Text );
  end
  else
    begin
    (Sender as TNumEdit).Text := '0';
    c_time := 0;
    end;
  if c_time = 0 then
  begin
   // MessageDlg( '시간을 입력하십시요',mtWarning,[mbOK],0 );
   // (Sender as TNumEdit).Text := IntToStr(pre_time);
    //(Sender as TNumEdit).SetFocus;
  end
  else if c_time  <> pre_time  then
  begin
    i_bef_time := StrToInt( pn_ChkTimeSum.Caption );
    timesum := i_bef_time  + c_time - pre_time ;
    pn_ChkTimeSum.Caption := IntToStr( timesum );
  end;  }
end;



procedure TGG1040S0.sbt_ServiceClick(Sender: TObject);
begin
  if MGTNOIsNot = true then
     begin
     showmessage('장비기본정보부터 입력하세요');
     exit;
     end;

//  if GG1040S1 = nil then
{  begin
    if not(CDSet_MNG.Active) then exit;
    GG1040S1 := TGG1040S1.Create(Application);
    GG1040S1.label3.Caption := 'S';
    GG1040S1.Pn_Equip_Mgtno.Caption := st_mgtno.Text;
    GG1040S1.Pn_Equip_Nm.Caption := st_modelnm.Caption ;
    GG1040S1.BitBtn1Click(Sender);
    GG1040S1.Show;
  end
  else
  begin
    if not(CDSet_MNG.Active) then exit;
    GG1040S1.WindowState := wsNormal;
    GG1040S1.label3.Caption := 'S';
    GG1040S1.Pn_Equip_Mgtno.Caption := st_mgtno.Text;
    GG1040S1.Pn_Equip_Nm.Caption := st_modelnm.Caption ;
    GG1040S1.BitBtn1Click(Sender);
    GG1040S1.Show;
  end;}
end;

procedure TGG1040S0.sbt_OperationClick(Sender: TObject);
begin
  if MGTNOIsNot = true then
     begin
     showmessage('장비기본정보부터 입력하세요');
     exit;
     end;

{  if GG1040S2 = nil then
  begin
    GG1040S2 := TGG1040S2.Create(Application);
    GG1040S2.label3.Caption := 'O';
    GG1040S2.Pn_Equip_Mgtno.Caption := st_mgtno.Text;
    GG1040S2.Pn_Equip_Nm.Caption := st_modelnm.Caption ;
    GG1040S2.BitBtn1Click(Sender);
    GG1040S2.Show;
  end
  else
  begin
    GG1040S2.WindowState := wsNormal;
    GG1040S2.label3.Caption := 'O';
    GG1040S2.Pn_Equip_Mgtno.Caption := st_mgtno.Text;
    GG1040S2.Pn_Equip_Nm.Caption := st_modelnm.Caption ;
    GG1040S2.BitBtn1Click(Sender);
    GG1040S2.Show;
  end;}
end;

procedure TGG1040S0.bbt_Insert2Click(Sender: TObject);
var
  lQuery : TADOQuery;
  llRc   : Integer;
  i : integer;
  scell : string;
begin
{  scell := sg1.cells[sg1.col, sg1.row];
  if scell = '' then exit;
  newdate := Tyear + formatfloat('00', sg1.row) + formatfloat('00', strtoint(scell));

  if MessageDlg('점검예정일 : ' + newdate + '을 새로 등록하시곘습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
  if IsschdteDup then Exit;

  lQuery := TADOQuery.Create(Application);
  lQuery.Connection := GGDMS.ADOConnection1 ;
  llRc := begin_work(lQuery);

  try
    lQuery.Close;
    lQuery.SQL.Clear;
    lQuery.SQL.Add('insert into GGPRCOMT(EQUIP_MGTNO,CHK_SCHDTE) ');
    lQuery.SQL.Add('values(rtrim('''+st_mgtno.Text+'''), ');
    lQuery.SQL.Add(' rtrim('''+newdate+''')) ');
    lQuery.ExecSQL;
  except
       on E: Exception do begin
          llRc := rollback_work(lQuery);
          ShowMessage(E.Message);
          lQuery.Destroy ;
          Exit;
        end;
  end;}
//  if CDSet_1040.State in [dsEdit, dsInsert] then CDset_1040.Post;
{  rc := CDSet_1040.ApplyUpdates(0);
  if rc <> 0 then  begin
     ShowMessage('저장하지 못했습니다 !');
     CDSet_1040.UndoLastChange(True);
     Exit;
  end;}
//  ShowMessage('저장되었습니다 !');
    /////////////

  {  GGDMS.cdset_1040_04.active := False;
    GGDMS.EP_1040_04.Parameters.ParamByName('I_EQUIP_MGTNO').value := st_mgtno.Text;
    GGDMS.EP_1040_04.Parameters.ParamByName('I_CHK_SCHDTE').value := Tyear + '%';
    GGDMS.cdset_1040_04.active := True;
   }
  //  Cbochk_schdte.Clear;
{    for i := 1 to GGDMS.cdset_1040_04.RecordCount do
    begin
      GG1040S0.Cbochk_schdte.Items.Add(GGDMS.cdset_1040_04.FieldByName('chk_schdte').value);
      GGDMS.cdset_1040_04.Next;
    end;
    sg1.Cells[sg1.col, sg1.row] := sg1.Cells[sg1.col, sg1.row];
  end;
  end;}
  {if GG1040S3 = nil then
  begin
    GG1040S3 := TGG1040S3.Create(Application);
    GG1040S3.Pn_Equip_Mgtno.Caption := st_mgtno.Text;
    GG1040S3.Pn_Equip_Nm.Caption := st_modelnm.Caption ;
    GG1040S3.Show;
  end
  else
  begin
    GG1040S3.WindowState := wsNormal;
    GG1040S3.Pn_Equip_Mgtno.Caption := st_mgtno.Text;
    GG1040S3.Pn_Equip_Nm.Caption := st_modelnm.Caption ;
    GG1040S3.Show;
  end; }
end;

procedure TGG1040S0.sbt_1030Click(Sender: TObject);
begin
  if GG1030S0 = nil then
  begin
    GG1030S0 := TGG1030S0.Create(Application);
    GG1030S0.Show;
  end
  else
  begin
    GG1030S0.WindowState := wsNormal;
    GG1030S0.Show;
  end;
end;

procedure TGG1040S0.Text_Clear;
begin
  st_modelnm.Caption     := '';
  st_sz.Caption          := '';
  st_assetacq.Caption    := '';
  st_acqdte.Caption      := '';
  st_serialno.Caption    := '';
  st_acqprc.Caption      := '';
  st_makercd.Caption     := '';
  st_poscd.Caption       := '';
  st_assetfrct.Caption   := '';
  st_vendornm.Caption    := '';
  st_operdept.Caption    := '';
  st_rep_freq.Caption    := '';
  st_rep_totmony.Caption := '';
  st_lstchk_dte.Caption  := '';
  st_chk_schdte.Caption  := '';
  ed_asdid.Text          := '';
  pn_AsName.Caption      := '';
  dtp_InstDate.Date      := Date;
  dtp_OutSrcFrom.Date    := Date;
  dtp_OutSrcTo.Date      := Date;
  rg_currequiplnd.ItemIndex := 1;
  st_svol.Caption := '';
  st_ovol.Caption := '';

end;

procedure TGG1040S0.bbt_Query2Click(Sender: TObject);
begin
  PageControl2Change(Sender);
  if Trim(st_mgtno.Text) = '' then exit;

  //PageControl2.ActivePage := tabsheet5;

  Text_Clear;

  with GGDMS, CDSet_B do
  begin
    Active := False;
    with CDSet_B.Parameters do
    begin
      ParamByName('I_MGTNO').value   := st_mgtno.Text;
      ParamByName('I_MGTDEPT').value := s_DeptCd;
    end;
    Active := True;

    if RecordCount < 1 then
      begin
        MessageDlg('부서 : ' + s_DeptCd + '의 등록된 장비번호가 아닙니다.!!!', mtInformation, [mbOK],0);
        //dtp_InstDate.Date    := Date;
        GGDMS.CDSet_B.Active := False;
        CDSet_MNG.Active := False;
        //EP_MNG.Parameters.ParamByName('I_EQUIP_MGTNO').Value := st_mgtno.Text;
        //CDSet_MNG.Active := True;
        exit;
      end;
    st_modelnm.Caption   := FieldByName('MODEL_NM').AsString;       //장비명
    st_sz.Caption        := FieldByName('SZ').AsString;             //규격
    st_assetacq.Caption  := FieldByName('ASSET_ACQ_CD').AsString;   //취득구분코드
    st_acqdte.Caption    := StrToDate3(FieldByName('ACQ_DTE').AsString); //도입일자
    st_serialno.Caption  := FieldByName('SERIAL_NO').AsString;      //제작번호
    if FieldByName('ACQ_PRC').AsString <> '' then
    st_acqprc.Caption    := formatfloat('#,##0', strtofloat(FieldByName('ACQ_PRC').AsString));        //취득가액
    st_makercd.Caption   := FieldByName('MAKER_NM').AsString;       //제조회사
    st_poscd.Caption     := FieldByName('POS_CD').AsString;         //위치코드
    st_assetfrct.Caption := FieldByName('ASSET_FRCT_CD').AsString;  //자산분류코드
    st_vendornm.Caption  := FieldByName('VENDOR_NM').AsString;      //대리점
    st_operdept.Caption  := FieldByName('DEPT_NM').AsString;        //자산운용부서

  end;


  // 관리항목
  with CDSet_MNG  do
  begin
    Active := False;
    CDSet_MNG.Parameters.ParamByName('I_EQUIP_MGTNO').Value := st_mgtno.Text;
    Active := True;
    if CDSET_MNG.RecordCount > 0 then  mode := 1;

   IF Recordcount < 1 then
     CDSet_MNG.Append
   else
     begin
     st_rep_freq.Caption    := formatfloat('#,##0', strtofloat(FieldByName('REP_FREQ').AsString));     // 수리횟수
     st_rep_totmony.Caption := formatfloat('#,##0', strtofloat(FieldByName('REP_TOT_MONY').AsString)); //수리금액
     st_lstchk_dte.Caption  := StrToDate3(FieldByName('LST_CHK_DTE').AsString); //최종점검일

     if FieldByName('CURR_EQUIP_LND').AsString = 'Y' then rg_currequiplnd.ItemIndex := 0
                                                     else rg_currequiplnd.ItemIndex := 1;

     st_svol.Caption := FieldByName('SRV_MANU').AsString;
     st_ovol.Caption := FieldByName('OPR_MANU').AsString;

     ed_asdid.Text       := FieldByName('as_did').AsString;
     pn_AsName.Caption   := GetPsNm(ed_asdid.Text);
     if FieldByName('SET_END_DTE').AsString <> '' then
     dtp_InstDate.Date   := StrToDate2(FieldByName('SET_END_DTE').AsString);
     if FieldByName('SRVICE_CONT_SDTE').Value <> '' then
     dtp_OutSrcFrom.Date := StrToDate2(FieldByName('SRVICE_CONT_SDTE').Value);
     if FieldByName('SRVICE_CONT_EDTE').Value <> '' then
     dtp_OutSrcTo.Date   := StrToDate2(FieldByName('SRVICE_CONT_EDTE').Value);

     // 현재날자를 기준으로 예방정비실적공통 테이블에서 점검예정일을 SELECT한다.

       with GGDMS do
       begin
       CDSet_RCHK.Active := False;
       CDSet_RCHK.Parameters.ParamByName('I_EQUIP_MGTNO').value := st_mgtno.Text;
       CDSet_RCHK.Active := True;
       st_chk_schdte.Caption  := StrToDate3(CDSet_RCHK.FieldByName('CHK_SCHDTE').AsString);   //점검예정일
       end;
     end;
  end;
end;


procedure TGG1040S0.st_mgtnoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then bbt_Query2Click(Sender);
end;


procedure TGG1040S0.PageControl2Change(Sender: TObject);
var
a, i, posi, lastday, mon : integer;
begin
  if PageControl2.ActivePage = Tabsheet5  then //관리항목
  begin
  with CDSet_MNG  do
    begin
    Active := False;
    CDSet_MNG.Parameters.ParamByName('I_EQUIP_MGTNO').Value := Trim(st_mgtno.Text);
    Active := True;                        

   IF Recordcount < 1 then
     CDSet_MNG.Append
   else
     begin
     st_rep_freq.Caption    := formatfloat('#,##0', strtofloat(FieldByName('REP_FREQ').AsString));     // 수리횟수
     st_rep_totmony.Caption := formatfloat('#,##0', strtofloat(FieldByName('REP_TOT_MONY').AsString)); //수리금액
//     st_lstchk_dte.Caption  := StrToDate3(FieldByName('LST_CHK_DTE').AsString); //최종점검일

     if FieldByName('CURR_EQUIP_LND').AsString = 'Y' then rg_currequiplnd.ItemIndex := 0
                                                     else rg_currequiplnd.ItemIndex := 1;

     st_svol.Caption := FieldByName('SRV_MANU').AsString;
     st_ovol.Caption := FieldByName('OPR_MANU').AsString;

     ed_asdid.Text       := FieldByName('as_did').AsString;
//     pn_AsName.Caption   := GetPsNm(ed_asdid.Text);
     if FieldByName('SET_END_DTE').AsString <> '' then
//     dtp_InstDate.Date   := StrToDate2(FieldByName('SET_END_DTE').AsString);
     if FieldByName('SRVICE_CONT_SDTE').Value <> '' then
//     dtp_OutSrcFrom.Date := StrToDate2(FieldByName('SRVICE_CONT_SDTE').Value);
     if FieldByName('SRVICE_CONT_EDTE').Value <> '' then
//     dtp_OutSrcTo.Date   := StrToDate2(FieldByName('SRVICE_CONT_EDTE').Value);

     // 현재날자를 기준으로 예방정비실적공통 테이블에서 점검예정일을 SELECT한다.

       with GGDMS do
       begin
       CDSet_RCHK.Active := False;
//       EP_RCHK.Parameters.ParamByName('I_EQUIP_MGTNO').value := st_mgtno.Text;
       CDSet_RCHK.Active := True;
//       st_chk_schdte.Caption  := StrToDate3(CDSet_RCHK.FieldByName('CHK_SCHDTE').AsString);   //점검예정일
       end;
     end;
   end;

  end
  else if PageControl2.ActivePage = Tabsheet7 then  //악세사리조회
    begin
      if MGTNOIsNot = true then
      begin
      CDSet_ACC.Active := False;
      exit;
      end;
      if not(CDSet_MNG.Active) then Exit;
      with CDSet_ACC  do
      begin
        Active := False;
//        EP_ACC.Parameters.ParamByName('I_MGTNO').value := st_mgtno.Text;;
        Active := True;
        //i := 0;
        First;
        while not EOF do
          begin
          Edit;
          //INC(i);
          FieldByName('line_no').Value := RecNo;  //inttostr(i);
          Next;
          end;
      end;
   end

  else if PageControl2.ActivePage = tabsheet8 then     //예방점검기준
    begin
      if MGTNOIsNot = True then
      begin
//      GGDMS.CDSet_PRE1.Active := False;
      bbt_Insert.Enabled := False;
      bbt_Modify.Enabled := False;
      bbt_Delete.Enabled := False;
      exit;
      end;

      //if not(CDSet_MNG.Active) then Exit;
      with GGDMS, CDSet_PRE1  do
      begin
      Active := False;
      CDSet_PRE1.Parameters.ParamByName('I_CODEGUBN').value    := '141';
      CDSet_PRE1.Parameters.ParamByName('I_EQUIP_MGTNO').value := st_mgtno.Text;
      Active := True;
      bbt_Insert.Enabled := True;
      bbt_Modify.Enabled := True;
      bbt_Delete.Enabled := True;
      end;
    end

  else if PageControl2.ActivePage = tabsheet9 then    //예방점검일정
    begin
      if MGTNOIsNot = True then
      begin
{      GGDMS.cdset_1040.active := False;
      GGDMS.cdset_1040_04.active := False;
      GGDMS.cdset_1040_02.active := False;
      bbt_Insert2.Enabled := False;
      bbt_Delete2.Enabled := False;}
      Cbochk_schdte.Clear;
      Cbochk_dte.Clear;
      // 달력에 날자 넣기(1월 - 12월)
      sg1_init;

      for mon := 1 to 12 do
      begin
        lastday := strtoint(date_calculate(strtoint(Tyear), mon));
        posi := dayofweek(strtodate(Tyear + '-' + formatfloat('00',mon) + '-' + '01'));
        a := 0;
        for i := posi to posi + lastday -1 do
        begin
          a := a + 1;
          sg1.cells[i,mon] := inttostr(a);
        end;
      end;
      ///////////

      exit;
      end;

      if not(CDSet_MNG.Active) then Exit;
      bbt_Insert2.Enabled := True;
      bbt_Delete2.Enabled := True;
{      GGDMS.cdset_1040.active := False;
      GGDMS.EP_1040.Parameters.ParamByName('I_EQUIP_MGTNO').value := GG1040S0.st_mgtno.Text;
      GGDMS.EP_1040.Parameters.ParamByName('I_CHK_SCHDTE').value := Tyear + '%';
      GGDMS.cdset_1040.active := True;

      // 점검예정일 조회
      GGDMS.cdset_1040_04.active := False;
      GGDMS.EP_1040_04.Parameters.ParamByName('I_EQUIP_MGTNO').value := GG1040S0.st_mgtno.Text;
      GGDMS.EP_1040_04.Parameters.ParamByName('I_CHK_SCHDTE').value := Tyear + '%';
      GGDMS.cdset_1040_04.active := True;}

      Cbochk_schdte.Clear;
      for i := 1 to GGDMS.cdset_1040_04.RecordCount do
      begin
        Cbochk_schdte.Items.Add(GGDMS.cdset_1040_04.FieldByName('chk_schdte').value);
        GGDMS.cdset_1040_04.Next;
      end;

      // 점검일조회
{      GGDMS.cdset_1040_02.active := False;
      GGDMS.EP_1040_02.Parameters.ParamByName('I_EQUIP_MGTNO').value := GG1040S0.st_mgtno.Text;
      GGDMS.EP_1040_02.Parameters.ParamByName('I_CHK_DTE').value := Tyear + '%';
      GGDMS.cdset_1040_02.active := True;
 }
      Cbochk_dte.Clear;
{      for i := 1 to GGDMS.cdset_1040_02.RecordCount do
      begin
        Cbochk_dte.Items.Add(GGDMS.cdset_1040_02.FieldByName('chk_dte').value);
        GGDMS.cdset_1040_02.Next;
      end;
 }

      // 달력에 날자 넣기(1월 - 12월)
      sg1_init;

      for mon := 1 to 12 do
      begin
        lastday := strtoint(date_calculate(strtoint(Tyear), mon));
        posi := dayofweek(strtodate(Tyear + '-' + formatfloat('00',mon) + '-' + '01'));
        a := 0;
        for i := posi to posi + lastday -1 do
        begin
          a := a + 1;
          sg1.cells[i,mon] := inttostr(a);
        end;
      end;
    end;

end;

procedure TGG1040S0.bbt_SaveClick(Sender: TObject);
begin
  if GGDMS.CDSet_B.Active = False then
  begin
  MessageDlg( '장비번호를 입력하세요.',mtWarning,[mbOK],0 );
  //st_mgtno.SetFocus;
  exit;
  end;


  if ed_asdid.Text = '' then
  begin
  MessageDlg( 'A/S수리답당자를 입력하세요.',mtWarning,[mbOK],0 );
  exit;
  end;

  if dbrg_equipgrd.ItemIndex = -1 then
  begin
  MessageDlg( '장비등급을 선택하세요.',mtWarning,[mbOK],0 );
  exit;
  end;

  with CDSet_MNG do
  begin
    Edit;
    if st_rep_freq.Caption    = '' then
      FieldByName('REP_FREQ').value    := 0;
    if st_rep_totmony.Caption = '' then
    FieldByName('REP_TOT_MONY').value  := 0;

    FieldByName('SET_END_DTE').value      := formatdatetime('yyyymmdd',dtp_instDate.Date); //설치완료일자
                         //최종점검일자
    FieldByName('AS_DID').value      := ed_asdid.Text;

    if dbrg_srvicdcontyn.ItemIndex = 0 then
    begin
    FieldByName('SRVICE_CONT_SDTE').value := formatdatetime('yyyymmdd',dtp_OutSrcFrom.Date);         //용역계약시작일자
    FieldByName('SRVICE_CONT_EDTE').value := formatdatetime('yyyymmdd',dtp_OutSrcTo.Date);           //영역계약종료일자
    end
    else
    begin
    FieldByName('SRVICE_CONT_SDTE').value := '';
    FieldByName('SRVICE_CONT_EDTE').value := '';
    end;

    if mode  = 1 then begin 
      with ADOQuery1.SQL do begin
        Clear;
        ADD(' insert into GGABASET                                       ');
        ADD('            (                                               ');
        ADD('              EQUIP_MGTNO,         /*장비관리번호*/         ');
        ADD('              SET_END_DTE,         /*설치완료일자*/         ');
        ADD('              EQUIP_GRD,           /*장비등급*/             ');
        ADD('              SCR_PRD,             /*보증기간*/             ');
        ADD('              GRD_DECI_RSN,        /*등급판정사유*/         ');
        ADD('              PRECHK_ACT_YN,       /*예방점검실시여부*/     ');
        ADD('              PRECHK_TERM,         /*예방점검주기*/         ');
        ADD('              SRV_MANU,            /*SERVICEMANUAL 권수*/   ');
        ADD('              OPR_MANU,            /*OPERATIONMANUAL 권수*/ ');
        ADD('              AS_DID,              /*AS 담당자 */           ');
        ADD('              AS_CONTACT_1,        /*AS 연락처1 */          ');
        ADD('              AS_CONTACT_2,        /*AS 연락처2 */          ');
        ADD('              SRVICE_CONT_YN,      /* 용역계약여부 */       ');
        ADD('              SRVICE_CONT_SDTE,    /*용역계약시작일자 */    ');
        ADD('              SRVICE_CONT_EDTE,    /*용역계약종료일자 */    ');
        ADD('              REP_FREQ,                                     ');
        ADD(' 	     			 REP_TOT_MONY,                                 ');
        ADD('              WATT,                /*소비전력*/             ');
        ADD('              RVOLT,               /*정격전합*/             ');
        ADD('              WGHT,                /*중량*/                 ');
        ADD('              EQUIP_D,             /*장비제원*/             ');
        ADD('              CURR_EQUIP_LND,      /*현재장비대출여부*/     ');
        ADD('              FST_RDTE,            /*최초입력일자*/         ');
        ADD('              FST_EDITID,          /*최초입력자 */          ');
        ADD('              EDIT_DTE,            /*수정일자*/             ');
        ADD('              EDIT_ID                                       ');
        ADD('                     )                                      ');
        ADD('                     values (                               ');
        ADD('         :EQUIP_MGTNO      ,       /*장비관리번호*/         ');
        ADD(' 				:SET_END_DTE      ,       /*설치완료일자*/         ');
        ADD(' 				:EQUIP_GRD        ,       /*장비등급*/             ');
        ADD(' 				:SCR_PRD          ,     	/*보증기간*/             ');
        ADD(' 				:GRD_DECI_RSN     ,       /*등급판정사유*/         ');
        ADD(' 				:PRECHK_ACT_YN    ,       /*예방점검실시여부*/     ');
        ADD('					:PRECHK_TERM      ,     	/*예방점검주기*/         ');
        ADD(' 				:SRV_MANU         ,     	/*SERVICEMANUAL 권수*/   ');
        ADD(' 				:OPR_MANU         ,     	/*OPERATIONMANUAL 권수*/ ');
        ADD('					:AS_DID           ,       /*AS 담당자 */           ');
        ADD(' 				:AS_CONTACT_1     ,       /*AS 연락처1 */          ');
        ADD(' 				:AS_CONTACT_2     ,       /*AS 연락처2 */          ');
        ADD(' 				:SRVICE_CONT_YN   ,       /* 용역계약여부 */       ');
        ADD(' 				:SRVICE_CONT_SDTE ,       /*용역계약시작일자 */    ');
        ADD(' 				:SRVICE_CONT_EDTE ,       /*용역계약종료일자 */    ');
        ADD(' 				:REP_FREQ         ,                                ');
        ADD(' 				:REP_TOT_MONY     ,                                ');
        ADD(' 				:WATT             ,     	/*소비전력*/             ');
        ADD(' 				:RVOLT            ,    	  /*정격전합*/             ');
        ADD(' 				:WGHT             ,     	/*중량*/                 ');
        ADD(' 				:EQUIP_D          ,       /*장비제원*/             ');
        ADD(' 				:CURR_EQUIP_LND   ,       /*현재장비대출여부*/     ');
        ADD(' 				:FST_RDTE         ,       /*최초입력일자*/         ');
        ADD(' 				:FST_EDITID       ,       /*최초입력자 */          ');
        ADD(' 				:EDIT_DTE         ,       /*수정일자*/             ');
        ADD(' 				:EDIT_ID                                           ');
        ADD('        )           						                             ');
      end;
      with ADOQuery1.Parameters do begin
      	ParamByName('EQUIP_MGTNO').Value 				:= CDSet_MNG.FieldByName('EQUIP_MGTNO').AsString;
        ParamByName('SET_END_DTE').Value        := CDSet_MNG.FieldByName('SET_END_DTE').value;
        ParamByName('EQUIP_GRD').Value          := CDSet_MNG.FieldByName('EQUIP_GRD').value;
        ParamByName('SCR_PRD').Value            := CDSet_MNG.FieldByName('SCR_PRD').value;
        ParamByName('GRD_DECI_RSN').Value       := CDSet_MNG.FieldByName('GRD_DECI_RSN').value;
        ParamByName('PRECHK_ACT_YN').Value      := CDSet_MNG.FieldByName('PRECHK_ACT_YN').value;
        ParamByName('PRECHK_TERM').Value        := CDSet_MNG.FieldByName('PRECHK_TERM').value;
        ParamByName('SRV_MANU').Value           := CDSet_MNG.FieldByName('SRV_MANU').value;
        ParamByName('OPR_MANU').Value           := CDSet_MNG.FieldByName('OPR_MANU').value;
        ParamByName('AS_DID').Value             := CDSet_MNG.FieldByName('AS_DID').value;
        ParamByName('AS_CONTACT_1').Value       := CDSet_MNG.FieldByName('AS_CONTACT_1').value;
        ParamByName('AS_CONTACT_2').Value       := CDSet_MNG.FieldByName('AS_CONTACT_2').value;
        ParamByName('SRVICE_CONT_YN').Value     := CDSet_MNG.FieldByName('SRVICE_CONT_YN').value;
        ParamByName('SRVICE_CONT_SDTE').Value   := CDSet_MNG.FieldByName('SRVICE_CONT_SDTE').value;
        ParamByName('SRVICE_CONT_EDTE').Value   := CDSet_MNG.FieldByName('SRVICE_CONT_EDTE').value;
        ParamByName('REP_FREQ').Value           := CDSet_MNG.FieldByName('REP_FREQ').value;
        ParamByName('REP_TOT_MONY').Value       := CDSet_MNG.FieldByName('REP_TOT_MONY').value;
        ParamByName('WATT').Value               := CDSet_MNG.FieldByName('WATT').value;
        ParamByName('RVOLT').Value              := CDSet_MNG.FieldByName('RVOLT').value;
        ParamByName('WGHT').Value               := CDSet_MNG.FieldByName('WGHT').value;
        ParamByName('EQUIP_D').Value            := CDSet_MNG.FieldByName('EQUIP_D').value;
        ParamByName('CURR_EQUIP_LND').Value     := CDSet_MNG.FieldByName('CURR_EQUIP_LND').value;
        ParamByName('FST_RDTE').Value           := CDSet_MNG.FieldByName('FST_RDTE').value;
        ParamByName('FST_EDITID').Value         := CDSet_MNG.FieldByName('FST_EDITID').value;
        ParamByName('EDIT_DTE').Value           := CDSet_MNG.FieldByName('EDIT_DTE').value;
        ParamByName('EDIT_ID').Value            := CDSet_MNG.FieldByName('EDIT_ID').value;
      end;
      ADOQuery1.ExecSql;
    end;

   //s_UserId
{    rc := ApplyUpdates(0);
    if rc <> 0 then
    begin
      UndoLastChange(True);
      Exit;
    end;
    }
    showmessage('저장되었습니다 !');
  end;
end;



procedure TGG1040S0.dbrg_equipgrdChange(Sender: TObject);
begin
  index_count := -1;
  //장비등급(라디오버튼) 중 어느것을 선택했는지 알기위해
  index_count := dbrg_equipgrd.ItemIndex;
  //장비등급이 'D'등급이면 등급판정사유를 입력하도록
  if index_count = 3 then
  begin
    lb_Admcause.Visible := True;
    dbm_grddecirsn.Visible := True;
    //dbm_grddecirsn.SetFocus;
  end
  else
  begin
    lb_Admcause.Visible := False;
    dbm_grddecirsn.Visible := False;
    dbm_grddecirsn.Text := '';
  end;
end;


procedure TGG1040S0.CDSET_MNGNewRecord(DataSet: TDataSet);
begin
  CDSet_MNG.FieldByName('EQUIP_MGTNO').value := st_mgtno.Text; //장비관리번호
end;


procedure TGG1040S0.CDSET_MNGBeforeInsert(DataSet: TDataSet);
begin
  if Length(Trim(st_mgtno.Text)) = 0 then
  begin
    MessageDlg('장비번호가 입력되지 않았습니다.!!', mtWarning, [mbOK],0);
    CDSet_MNG.Cancel;
  end;
end;


procedure TGG1040S0.dbm_grddecirsnExit(Sender: TObject);
begin
  //만약 등급판정사유를 입력하지 않으면 안넘어 가도록 함
  if length(dbm_grddecirsn.Text) < 10 then
  begin
    MessageDlg('D등급 판정사유를 입력하세요', mtConfirmation,
               [mbOK], 0 );
    //dbm_grddecirsn.SetFocus;
  end;
end;


procedure TGG1040S0.dbrg_prechkactynChange(Sender: TObject);
begin
  if dbrg_prechkactyn.ItemIndex = 0 then
    begin
    lb_ChkCycl.Visible := True;
    lb_ChkCycl2.Visible := True;
    dbe_prechkterm.Visible := True;
    //dbe_prechkterm.SetFocus;
    end
  else
    begin
    dbe_prechkterm.Text := '';
    lb_ChkCycl.Visible := False;
    lb_ChkCycl2.Visible := False;
    dbe_prechkterm.Visible := False;
    end;
end;

procedure TGG1040S0.dbrg_srvicdcontynChange(Sender: TObject);
begin
  if dbrg_srvicdcontyn.ItemIndex = 0 then
  begin
  lb_OutSrcYn1.Visible := True;
  lb_OutSrcYn2.Visible := True;
  dtp_OutSrcTo.Visible := True;
  dtp_OutSrcFrom.Visible := True;
  end
  else
  begin
  lb_OutSrcYn1.Visible := False;
  lb_OutSrcYn2.Visible := False;
  dtp_OutSrcTo.Visible := False;
  dtp_OutSrcFrom.Visible := False;
  end;
end;

procedure TGG1040S0.bbt_DeleteClick(Sender: TObject);
begin
{   if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
     GGDMS.CDSET_PRE1.Delete;
     rc := GGDMS.CDSET_PRE1.ApplyUpdates(0);
     if rc <> 0 then
     begin
      GGDMS.CDSET_PRE1.UndoLastChange(True);
      ShowMessage('삭제중 에러가 발생했습니다.');
      Exit;
     end
     else
     ShowMessage('삭제되었습니다.')
   end;}
end;

procedure TGG1040S0.bbt_ModifyClick(Sender: TObject);
begin

  if GGDMS.CDSet_PRE1.State in [dsEdit, dsInsert] then GGDMS.CDSet_PRE1.Post;

  with GGDMS, CDSet_PRE1 do begin
    Edit;
    FieldByName('EDIT_ID').value := '111';
    
{    rc := ApplyUpdates(0);
    if rc <> 0 then
    begin
      ShowMessage('저장중 에러가 발생했습니다.');
      UndoLastChange(True);
      Exit;
    end;
    }
    showmessage('저장되었습니다 !');
  end;

end;

procedure TGG1040S0.DBGrid5TitleClick(Column: TColumn);
begin
///  GGDMS.CDSet_PRE1.IndexFieldNames := Column.FieldName;
end;


procedure TGG1040S0.DBGrid5KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
//  if key = VK_ESCAPE then GGDMS.CDSet_PRE1.Cancel;
//  if Key = VK_RETURN then SendMessage(dbgrid5.Handle, WM_KEYDOWN, VK_TAB,0);
end;


procedure TGG1040S0.DBGrid5ColExit(Sender: TObject);
begin
//  if dbgrid5.SelectedIndex = 0 then
//  begin
    if IsCdDup then exit;
    PostMessage(dbgrid5.Handle, WM_KEYDOWN, VK_TAB,0);

{    if GGDMS.CDSet_PRE1.State in [dsedit] then
    begin
      if dbgrid5.Fields[1].text <> '' then
      begin
      MessageDlg('해당코드는 수정할 수 없습니다.!!' + #13 + '삭제를 하고 새로운 코드를 등록하세요', mtInformation, [mbOK],0);
      GGDMS.CDSET_PRE1.Cancel;
      Dbgrid5.SelectedIndex := 0;
      end;
    end;


    if GGDMS.CDSet_PRE1.State in [dsInsert] then
    begin
    with CDSet_FREITEM do
    begin
      if dbgrid5.Fields[0].text = '' then Exit;
      Active := False;
      EP_FREITEM.Parameters.ParamByName('I_CODEGUBN').value := '141';
      EP_FREITEM.Parameters.ParamByName('I_CCD').value := dbgrid5.Fields[0].Text;
      Active := True;
      if RecordCount < 1 then
      begin
        MessageDlg('해당코드에 대한 자료가 없습니다.!!', mtInformation, [mbOK],0);
        dbgrid5.Fields[0].Text := '';
        GGDMS.CDSET_PRE1.Cancel;
        Dbgrid5.SelectedIndex := 0;
        exit;
      end;
      dbgrid5.Fields[1].Text := FieldByName('CODNAME').AsString;
   end;
   end;
  end;}
end;


procedure TGG1040S0.bbt_Query5Click(Sender: TObject);
var
i : integer;
//inwonsu : integer;
begin
  if GG1040S4 = nil then
  begin
    GG1040S4 := TGG1040S4.Create(Application);
  end;

  with GGDMS do
    begin
    CDSet_CHKDTE.Active := False;
    CDSet_CHKDTE.Parameters.ParamByName('I_CHK_SCHDTE').value := formatdatetime('yyyymmdd',dtp_chkdte.DATE);
    CDSet_CHKDTE.Parameters.ParamByName('I_MGTDEPT').value := s_DeptCd;
    CDSet_CHKDTE.Active := True;
    end;

  IF GGDMS.CDSet_CHKDTE.Recordcount = 0 then
    begin
    st_equipno.Caption := '';
    st_equipnm.Caption := '';
    st_deptcd.Caption  := '';
    st_deptnm.Caption  := '';
    ed_wkma1.Text      := '';
    st_wkma1.Caption   := '';
    ed_wkma2.Text      := '';
    st_wkma2.Caption   := '';
    ed_wkma3.Text      := '';
    st_wkma3.Caption   := '';
    ned_ChkTime1.Text  := '0';
    ned_ChkTime2.Text  := '0';
    ned_ChkTime3.Text  := '0';
    dtp_chkdte1.Date := Date;
    ed_remk.Text := '';
    pn_ChkManSum.Caption := '0';
    pn_ChkTimeSum.Caption := '0';
    GGDMS.CDSet_PRE.Active := False;
    Exit;
    end;
  IF GGDMS.CDSet_CHKDTE.Recordcount = 1 then
  begin
    st_equipno.Caption := GGDMS.CDSet_CHKDTE.FieldByName('EQUIP_MGTNO').AsString;
    st_equipnm.Caption := GGDMS.CDSet_CHKDTE.FieldByName('MODEL_NM').AsString;
    st_deptcd.Caption  := GGDMS.CDSet_CHKDTE.FieldByName('ASSET_OPER_DEPT').AsString;
    st_deptnm.Caption  := GGDMS.CDSet_CHKDTE.FieldByName('DEPT_NM').AsString;
    //inwonsu := 0;

    ed_wkma1.Text      := GGDMS.CDSet_CHKDTE.FieldByName('WKMA_1').AsString;
    //if Trim(ed_wkma1.Text) <> '' then
    //inc(inwonsu);
//    st_wkma1.Caption   := GetPsNm(ed_wkma1.Text);

//    ed_wkma2.Text      := GGDMS.CDSet_CHKDTE.FieldByName('WKMA_2').AsString;
    //if Trim(ed_wkma2.Text) <> '' then
    //inc(inwonsu);
//    st_wkma2.Caption   := GetPsNm(ed_wkma2.Text);

//    ed_wkma3.Text      := GGDMS.CDSet_CHKDTE.FieldByName('WKMA_3').AsString;
    //if Trim(ed_wkma3.Text) <> '' then
    //inc(inwonsu);
//    st_wkma3.Caption   := GetPsNm(ed_wkma3.Text);

    ed_wkma1Exit(Sender);
    //pn_ChkManSum.Caption := inttostr(inwonsu);

//    ned_ChkTime1.Text  := inttostr(GGDMS.CDSet_CHKDTE.FieldByName('WKHR_1').value);
//    ned_ChkTime2.Text  := inttostr(GGDMS.CDSet_CHKDTE.FieldByName('WKHR_2').value);
//    ned_ChkTime3.Text  := inttostr(GGDMS.CDSet_CHKDTE.FieldByName('WKHR_3').value);

    //ned_ChkTime1Exit(Sender);
    pn_ChkTimeSum.Caption := GGDMS.CDSet_CHKDTE.FieldByName('WKHR_1').value + GGDMS.CDSet_CHKDTE.FieldByName('WKHR_2').value + GGDMS.CDSet_CHKDTE.FieldByName('WKHR_3').value;


    if GGDMS.CDSet_CHKDTE.FieldByName('CHK_DTE').asstring <> '' then
//    dtp_chkdte1.Date := StrToDate2(GGDMS.CDSet_CHKDTE.FieldByName('CHK_DTE').asstring)
    else
    dtp_chkdte1.Date := Date;

    ed_remk.Text := GGDMS.CDSet_CHKDTE.FieldByName('REMK').AsString;

    //////////////
    with GGDMS do
    begin
    CDSet_PRE.Active := False;
//    EP_PRE.Parameters.ParamByName('I_CODEGUBN').value    := '141';
//    EP_PRE.Parameters.ParamByName('I_EQUIP_MGTNO').value := CDSet_CHKDTE.FieldByName('EQUIP_MGTNO').asstring;
//    EP_PRE.Parameters.ParamByName('I_CHK_SCHDTE').value  := formatdatetime('yyyymmdd',dtp_chkdte.Date);
    CDSet_PRE.Active := True;

    if CDSet_PRE.RecordCount < 1 then
    /////장비번호 와 점검예정일이 예방정비실적명세 존재하지 않을 경우CDSET_PRE1 ===> CDSET_PRE
    begin
    cflag := 'I';
    CDSet_PRE1.Active := False;
    CDSet_PRE1.Parameters.ParamByName('I_CODEGUBN').value    := '141';
    CDSet_PRE1.Parameters.ParamByName('I_EQUIP_MGTNO').value := CDSet_CHKDTE.FieldByName('EQUIP_MGTNO').AsString;
    CDSet_PRE1.Active := True;


      if CDSet_PRE1.RecordCount <> 0 then
      begin
      CDSet_PRE1.First;
      i := 0;
      while not GGDMS.CDSET_PRE1.EOF do
      begin
        inc(i);
        CDSET_PRE.Append;
        CDSet_PRE.FieldByName('EQUIP_MGTNO').value := CDSet_PRE1.FieldByName('EQUIP_MGTNO').Asstring;//장비관리번호
        CDSet_PRE.FieldByName('CHK_SCHDTE').value  := formatdatetime('yyyymmdd',dtp_chkdte.DATE); //'19990101'; //접검예정일
        CDSet_PRE.FieldByName('PM_CD').value       := CDSet_PRE1.FieldByName('PM_CD').Asstring;
        CDSet_PRE.FieldByName('CODNAME').value     := CDSet_PRE1.FieldByName('CODNAME').Asstring; //PM코드명
        CDSet_PRE.FieldByName('CHK_RSLT').value    := 'N';  //점검결과 N으로 SETTING
        CDSet_PRE.FieldByName('line_no').value      := inttostr(i);
        CDSET_PRE1.Next;
      end;
      end;
    end
    else
    begin
      cflag := 'E';
      // 순번매기기
      i := 0;
      CDSet_PRE.First;
      while not CDSet_PRE.EOF do
       begin
         CDSet_PRE.Edit;
         INC(i);
         CDSet_PRE.FieldByName('line_no').Value := inttostr(i);
         CDSet_PRE.Next;
       end;


    end;
   end; //with GGDMS
  end;  //if
   /////////////



{  IF GGDMS.CDSet_CHKDTE.Recordcount > 1 then
  begin
  if GG1040S4 = nil then
  begin
    GG1040S4 := TGG1040S4.Create(Application);
    GG1040S4.st_chkdte.Caption := datetostr(dtp_chkdte.Date); //formatdatetime('yyyymmdd',dtp_chkdte.Date);
    GG1040S4.Show;
  end
  else
  begin
    GG1040S4.WindowState := wsNormal;
    GG1040S4.st_chkdte.Caption := datetostr(dtp_chkdte.Date); //formatdatetime('yyyymmdd',dtp_chkdte.Date);
    GG1040S4.Show;
  end;
  end;
 }
end;


procedure TGG1040S0.bbt_Save1Click(Sender: TObject);
var
EQUIP_MGTNO, CHK_SCHDTE, CHK_DTE, REMK, EDIT_ID, ROW_CNT, stateflag : string;
WKMA_1, WKMA_2, WKMA_3, WKHR_1, WKHR_2, WKHR_3 : string;
PM_CD, CHK_RSLT : Variant;
rv, i : integer;
begin
  if st_equipno.Caption = '' then
  begin
  MessageDlg( '장비코드가 없습니다..',mtWarning,[mbOK],0 );
  exit;
  end;

  //SHOWMESSAGE(CFLAG);
  with GGDMS do
  begin
  if not(CDSet_PRE.Active) then Exit;
  with CDSet_PRE do
  begin
    First;
    Edit;
    Post;

    EQUIP_MGTNO   := st_equipno.Caption;
    CHK_SCHDTE    := formatdatetime('yyyymmdd',dtp_chkdte.Date);
    CHK_DTE       := formatdatetime('yyyymmdd',dtp_chkdte1.Date);
    REMK          := ed_remk.Text;
    EDIT_ID       := '1111';
    WKMA_1        := ed_wkma1.Text;
    WKMA_2        := ed_wkma2.Text;
    WKMA_3        := ed_wkma3.Text;
    WKHR_1        := ned_ChkTime1.Text;
    WKHR_2        := ned_ChkTime2.Text;
    WKHR_3        := ned_ChkTime3.Text;
    ROW_CNT       := inttostr(RecordCount);
    stateflag     := cflag;
    PM_CD         := VarArrayCreate([0, RecordCount -1], VarOleStr);
    CHK_RSLT      := VarArrayCreate([0, RecordCount -1], VarOleStr);

    for i := 0 to RecordCount -1 do
      begin
        PM_CD[i]     := FieldByName('PM_CD').AsString;
        CHK_RSLT[i]  := FieldByName('CHK_RSLT').AsString;
        Next;
      end;
  end;

//  rv := gga_t_01_003(EQUIP_MGTNO, CHK_SCHDTE, CHK_DTE, REMK, EDIT_ID,
//                     WKMA_1, WKMA_2, WKMA_3, WKHR_1, WKHR_2, WKHR_3, ROW_CNT, stateflag, PM_CD, CHK_RSLT);
//  RpcCallNoError(Upd, rv, 'gga_t_01_003', RpcErrorMsg);

  if rv = 0 then
     MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0)
  else
    begin
      MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
      cflag := 'E';
    end;
 end;
end;



procedure TGG1040S0.DBGrid3EditButtonClick(Sender: TObject);
begin
   GGDMS.CDSet_PRE.Edit;

   if GGDMS.CDSet_PRE.FieldByName('CHK_RSLT').Asstring = 'N' then
      GGDMS.CDSet_PRE.FieldByName('CHK_RSLT').Asstring := 'Y'
   ELSE
      GGDMS.CDSet_PRE.FieldByName('CHK_RSLT').Asstring := 'N';

   GGDMS.CDSet_PRE.Post;
end;


procedure TGG1040S0.SG1DrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
var
 TW: integer;
 valt: string; //, valt1, a : string;
 i, j : integer;
 Tday : string;
begin
  valt := sg1.cells[acol,arow];
    // 점검예정일은 yellow
  for i := 1 to Cbochk_schdte.Items.Count do
  begin
  Cbochk_schdte.ItemIndex := i - 1;
  valt := sg1.cells[acol,arow];

    IF (valt = inttostr(strtoint(copy(Cbochk_schdte.Text,7,2)))) and (arow = strtoint(copy(Cbochk_schdte.Text,5,2))) then
    with Sender as TstringGrid do
    begin
    sg1.Canvas.Brush.Color := $0079EEFB; //$006C8DEE;  //$00DFE7D3;
    sg1.Canvas.FillRect(rect);
    SG1.Canvas.TextRect(Rect, Rect.Left + 1, Rect.Top + 1,valt);
    //sg1.canvas.Font.Color := clred;
    SG1.Canvas.FrameRect(Rect);
    end;
  end;

    // 점검일은 green
    for i := 1 to Cbochk_dte.Items.Count do
    begin
    Cbochk_dte.ItemIndex := i - 1;
    valt := sg1.cells[acol,arow];
    if (valt = inttostr(strtoint(copy(Cbochk_dte.Text,7,2)))) and (arow = strtoint(copy(Cbochk_dte.Text,5,2))) then
      with Sender as TstringGrid do
      begin
      sg1.Canvas.Brush.Color := $00B8B870; //$00F28285;
      sg1.Canvas.FillRect(rect);
      SG1.Canvas.TextRect(Rect, Rect.Left + 1, Rect.Top + 1,valt);
      //sg1.canvas.Font.Color := clred;
      SG1.Canvas.FrameRect(Rect);
      end;
    end;

  // 오늘날자는 blue
    Tday := datetostr(date);

    if (valt = inttostr(strtoint(copy(Tday, 9,10)))) and (arow = strtoint(copy(Tday, 6,2))) then

      with Sender as TstringGrid do
      begin
      sg1.Canvas.Brush.Color := $00F28285; //$0079EEFB;
      sg1.Canvas.FillRect(rect);
      SG1.Canvas.TextRect(Rect, Rect.Left + 1, Rect.Top + 1,valt);
      //sg1.canvas.Font.Color := clred;
      SG1.Canvas.FrameRect(Rect);
      end;

    // 빈 공백은 회색
    if (acol <> 0) and (valt = '') then
        with Sender as TstringGrid do
        begin
        sg1.Canvas.Brush.Color := $00DADADA;
        sg1.Canvas.FillRect(rect);
        SG1.Canvas.TextRect(Rect, Rect.Left + 1, Rect.Top + 1,valt);
        //sg1.canvas.Font.Color := clred;
        SG1.Canvas.FrameRect(Rect);
        end;

    // 타이틀 빼고 오른쪽정렬
    if arow <> 0 then
    begin
        with SG1.Canvas do
        begin
        FillRect(Rect);
        TW := TextWidth(SG1.Cells[acol, aRow]);
        TextOut(Rect.Right - TW - 2, Rect.Top+2, SG1.Cells[acol,aRow])
        end;
    end;
end;



procedure TGG1040S0.SG1Click(Sender: TObject);
var
rt : Trect;
cl : Tcolor;
begin  //{$00DADADA 회색}
  //IF Cbochk_schdte.Items.IndexOf('19990101') = -1 THEN
  //showmessage('111')
  //else
  //showmessage('222');

  {rt := sg1.CellRect(sg1.col, sg1.row);
  if sg1.Canvas.Pixels[rt.TopLeft.x,rt.TopLeft.y] = $00DADADA then
    showmessage('회색'); }
  //edit1.text := inttostr(sg1.col);
  //edit2.text := inttostr(sg1.row);
  //edit3.text := sg1.cells[strtoint(edit1.text), strtoint(edit2.text)];
end;



procedure TGG1040S0.bbt_Delete2Click(Sender: TObject);
var
sdate, scell : string;
i : integer;
begin
  // color check
  //점검예정일(빨간색) 이 아니면 모두 exit
  scell := sg1.cells[sg1.col, sg1.row];
  if scell = '' then exit;
  sdate := Tyear + formatfloat('00', sg1.row) + formatfloat('00', strtoint(scell));

{  GGDMS.cdset_1040.active := False;
  GGDMS.EP_1040.Parameters.ParamByName('I_EQUIP_MGTNO').value := st_mgtno.Text;
  GGDMS.EP_1040.Parameters.ParamByName('I_CHK_SCHDTE').value := sdate;
  GGDMS.cdset_1040.active := True;
  if GGDMS.cdset_1040.RecordCount = 0 then
  begin
  MessageDlg('(점검예정일)등록된 자료가 없습니다.', mtInformation, [mbOK],0);
  exit;
  end
  else
  begin
    if GGDMS.CDSet_1040.FieldByName('CHK_DTE').Asstring <> '' then
    begin
    MessageDlg('점검을 마친 자료이기 때문에 삭제할 수 없습니다.', mtInformation, [mbOK],0);
    exit;
    end;
  end;

  if MessageDlg('점검예정일 : ' + StrToDate3(sdate) + '을 삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
     GGDMS.CDSET_1040.edit;
     GGDMS.EP_1040.DeleteRPC.Params.ParamByName('I_EQUIP_MGTNO').value := st_mgtno.Text;
     GGDMS.EP_1040.DeleteRPC.Params.ParamByName('I_CHK_SCHDTE').value  := sdate;
     GGDMS.CDSET_1040.Delete;
     rc := GGDMS.CDSET_1040.ApplyUpdates(0);
     if rc <> 0 then
     begin
      GGDMS.CDSET_1040.UndoLastChange(True);
      ShowMessage('삭제중 에러가 발생했습니다.');
      Exit;
     end;
     ShowMessage('삭제되었습니다.');
     /////
     GGDMS.cdset_1040_04.active := False;
     GGDMS.EP_1040_04.Parameters.ParamByName('I_EQUIP_MGTNO').value := GG1040S0.st_mgtno.Text;
     GGDMS.EP_1040_04.Parameters.ParamByName('I_CHK_SCHDTE').value := Tyear + '%';
     GGDMS.cdset_1040_04.active := True;

     Cbochk_schdte.Clear;
     for i := 1 to GGDMS.cdset_1040_04.RecordCount do
     begin
       Cbochk_schdte.Items.Add(GGDMS.cdset_1040_04.FieldByName('chk_schdte').value);
       GGDMS.cdset_1040_04.Next;
     end;
     sg1.Cells[sg1.col, sg1.row] := sg1.Cells[sg1.col, sg1.row];
     ///////
   end;}
end;



procedure TGG1040S0.bbt_Query6Click(Sender: TObject);
var i : integer;
begin
  ShowWait(1);
  Application.ProcessMessages;

  with CDSet_REP1 do
  begin
    Filtered := False;
    Active := False;
    with SQL do begin
    	Clear;
      ADD('select                                                 ');
      ADD('        convert(char, '' '')                   line_no,                  ');
      ADD('        A.EQUIP_MGTNO        EQUIP_MGTNO,              ');
      ADD('        A.REQ_NO             REQ_NO,                   ');
      ADD('        A.REP_REQ_DTETM      REP_REQ_DTETM,            ');
      ADD('        A.REQ_DEPT           REQ_DEPT,                 ');	
      ADD('        A.REQ_CTNT           REQ_CTNT,                 ');
      ADD('        A.REP_REQ_PSN        REP_REQ_PSN,              ');
      ADD('        A.RSN                RSN,                      ');
      ADD('        A.REMK               REMK,                     ');
      ADD('        A.REP_DID            REP_DID,                  ');
      ADD('        D.NM                 NM,                       ');
      ADD('        A.ACPT_DTE           ACPT_DTE,                 ');
      ADD('        A.EDIT_ID            EDIT_ID,                  ');
      ADD('        B.REP_STR_DTE        REP_STR_DTE,              ');
      ADD('        B.REP_END_DTE        REP_END_DTE,              ');
      ADD('        B.AFTER_RK           AFTER_RK,                 ');
      ADD('        C.MODEL_NM           MODEL_NM,                 ');
      ADD('        C.SZ                 SZ,                       ');
      ADD('        C.ASSET_OPER_DEPT    ASSET_OPER_DEPT           ');
      ADD('  from GGRPCOMT A, GGRPDETT B, GCFXASTT C, GAINSAMT D  ');
      ADD('where                                                  ');
      ADD('     A.EQUIP_MGTNO  *= B.EQUIP_MGTNO                   ');	
      ADD(' and A.EQUIP_MGTNO  = C.MGTNO                          ');
      ADD(' and A.REQ_NO       *= B.REQ_NO                        ');
      ADD(' and A.EQUIP_MGTNO  = C.MGTNO                          ');
      ADD(' and A.REP_DID      *= D.ID                            ');
      ADD(' and not(A.ACPT_DTE is null)                           ');
      ADD(' and A.REP_REQ_DTETM between '''+formatdatetime('yyyymmdd',reqdtp_f.Date)+''' and '''+formatdatetime('yyyymmdd',reqdtp_t.Date)+'''     ');
      ADD(' and C.ACCT_CD IN (select ACCT_CD from GGEQDPTT        ');
      ADD('                       where MGTDEPT = '''+s_DeptCd+''')     ');
    end;
    Active := True;
  end;

  if ed_Rep_Did.Text <> '' Then
    begin
    CDSet_REP1.Filtered := False;
    CDSet_REP1.filter   := 'REP_DID = '''+ed_Rep_Did.Text+'''';
    CDSet_REP1.Filtered := True;
    end;
//    CDSet_REP1.IndexFieldNames := 'REP_REQ_DTETM;REQ_DEPT'; // 일자 부서

   // 순번매기기
    i := 0;
    CDSet_REP1.First;
    while not CDSet_REP1.EOF do
      begin
      CDSet_REP1.Edit;
      INC(i);
      CDSet_REP1.FieldByName('line_no').Value := inttostr(i);
      CDSet_REP1.Next;
      end;

  HideWait;
end;



procedure TGG1040S0.ed_Rep_DidKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
//  st_req_psnm.Caption := GetPsNm(ed_Rep_Did.Text);
end;


procedure TGG1040S0.ed_wkma1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = Vk_Return then
//  st_wkma1.Caption := GetPsNm(ed_wkma1.Text);
end;



procedure TGG1040S0.ed_wkma2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = Vk_Return then
 // st_wkma2.Caption := GetPsNm(ed_wkma2.Text);
end;



procedure TGG1040S0.ed_wkma3KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = Vk_Return then
//  st_wkma3.Caption := GetPsNm(ed_wkma3.Text);
end;

procedure TGG1040S0.ed_asdidKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = Vk_Return then
 // pn_AsName.Caption := GetPsNm(ed_asdid.Text);
end;

procedure TGG1040S0.bbt_CancelClick(Sender: TObject);
begin
  // 수리의뢰 테이블에서 수리담당자와 접수일자를 지운다.
{  if not(CDSet_REP1.Active) then exit;
  if CDSet_REP1.RecordCount < 1 then exit;

  if CDSET_REP1.FieldByName('REP_STR_DTE').asstring <> '' then
  begin
  MessageDlg('수리내역이 있습니다. 수리내역을 삭제하고 접수를 취소하기 바랍니다.', mtInformation, [mbOK],0);
  exit;
  end;


  if MessageDlg('접수를 취소하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
  with CDSET_REP1 do
  begin
    //if CDSet_1100.State in [dsEdit] then CDset_1100.Post;
    Edit;
    FieldByName('acpt_dte').value    := '';
    FieldByName('rep_did').value     := '';
    FieldByName('edit_id').value     := '7777';
    rc := ApplyUpdates(0);
    if rc <> 0 then
    begin
      showmessage('접수가 취소되지 못했습니다 !');
      UndoLastChange(True);
      Exit;
    end;
    Delete;
    showmessage('접수가 취소되었습니다.!');
  end;
  end;}

end;

procedure TGG1040S0.ed_UserIdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
//  if key = VK_RETURN then
//  pn_Usernm.Caption := GetPsNm(ed_UserId.Text);
end;

procedure TGG1040S0.RadioGroup1Click(Sender: TObject);
begin
  Panel18.Visible := (RadioGroup1.ItemIndex = 1);
  if Panel18.Visible = False then
  begin
    ed1.Text := '';
    ed2.Text := '';
    ed3.Text := '';
  end
  else
  //ed1.SetFocus;
end;

procedure TGG1040S0.RadioGroup2Click(Sender: TObject);
begin
  //Panel19.Visible := (RadioGroup2.ItemIndex = 1);
  ed_grd.Visible := (RadioGroup2.ItemIndex = 1);
  label19.Visible := (RadioGroup2.ItemIndex = 1);
  if ed_grd.Visible = False then
  ed_grd.Text := ''
  else
  //ed_grd.SetFocus;
end;

procedure TGG1040S0.bbt_Query1Click(Sender: TObject);
begin
   ShowWait(1);
   Application.ProcessMessages;
   
  Case rg_QueryCondition.ItemIndex of
  0 : begin  //장비분류별조회
      DBGrid1.DataSource := DS_Q1;
      CDSET_Q1.Active := False;
      with CDSet_Q1.SQL do begin
      	Clear;
        ADD('  select                                                                       ');
        ADD('     C.EQUIP_MGTNO      EQUIP_MGTNO,                                           ');
        ADD('     A.MODEL_NM         MODEL_NM,                                              ');
        ADD('     A.SZ               SZ,                                                    ');
        ADD('     A.ASSET_OPER_DEPT  ASSET_OPER_DEPT,                                       ');
        ADD('     E.DEPT_NM          DEPT_NM,                                               ');
        ADD('     B.VENDOR_CD        VENDOR_CD,                                             ');
        ADD('     D.VENDOR_NM        VENDOR_NM,                                             ');
        ADD('     A.ACQ_DTE          ACQ_DTE,                                               ');
        ADD('   	A.ACQ_PRC          ACQ_PRC,                                               ');
        ADD('     A.ASSET_FRCT_CD    ASSET_FRCT_CD                                          ');
        ADD('  from GCFXASTT A, GCFXASDT B, GGABASET C, GEVNDIFT D, CCDEPART E              ');
        ADD('  where A.MGTNO      = C.EQUIP_MGTNO                                           ');
        ADD('  and   A.MGTNO      = B.MGTNO                                                 ');
        ADD('  and   B.VENDOR_CD  *= D.VENDOR_CD                                          	');
        ADD('  and   A.ASSET_OPER_DEPT *= E.DEPT_CD                                       	');
        ADD('  and   B.SEQNO      = (SELECT MIN(SEQNO) FROM GCFXASDT WHERE MGTNO = B.MGTNO) ');
        ADD('  and   A.ASSET_FRCT_CD LIKE isnull(:I_ASSET_FRCT_CD, A.ASSET_FRCT_CD)         ');
        ADD('  and   C.AS_DID     = isnull(:I_AS_DID, C.AS_DID)                             ');
        ADD('  and   A.ACCT_CD IN (select ACCT_CD from GGEQDPTT                             ');
        ADD('                       where MGTDEPT = :I_MGTDEPT)                          		');
      end;
      CDSET_Q1.Parameters.ParamByName('I_ASSET_FRCT_CD').value := trim(ed1.text + ed2.text + ed3.text) + '%';
      CDSET_Q1.Parameters.ParamByName('I_AS_DID').value				 := ed_UserId.Text;
      CDSET_Q1.Parameters.ParamByName('I_MGTDEPT').value 			 := s_DeptCd;
      CDSET_Q1.Active := True;
      end;
  1 : begin  //부서별보유조회
      DBGrid1.DataSource := DS_Q2;
      CDSET_Q2.Active := False;
      with CDSET_Q2.SQL do begin
      	Clear;
        ADD('select                                                                       ');
        ADD('   C.EQUIP_MGTNO      EQUIP_MGTNO,                                           ');
        ADD('   A.MODEL_NM         MODEL_NM,                                              ');
        ADD('   A.SZ               SZ,                                                    ');
        ADD('   A.ASSET_OPER_DEPT  ASSET_OPER_DEPT,                                       ');
        ADD('   E.DEPT_NM          DEPT_NM,                                               ');
        ADD('   B.VENDOR_CD        VENDOR_CD,                                             ');
        ADD('   D.VENDOR_NM        VENDOR_NM,                                             ');
        ADD('   A.ACQ_DTE          ACQ_DTE,                                               ');
        ADD(' 	A.ACQ_PRC          ACQ_PRC                                                ');
        ADD('from GCFXASTT A, GCFXASDT B, GGABASET C, GEVNDIFT D, CCDEPART E              ');
        ADD('where A.MGTNO      = C.EQUIP_MGTNO                                           ');
        ADD('and   A.MGTNO      = B.MGTNO                                                 ');
        ADD('and   B.VENDOR_CD  *= D.VENDOR_CD                                            ');
        ADD('and   A.ASSET_OPER_DEPT *= E.DEPT_CD                                         ');
        ADD('and   B.SEQNO      = (SELECT MIN(SEQNO) FROM GCFXASDT WHERE MGTNO = B.MGTNO) ');
        ADD('and   A.ASSET_OPER_DEPT = :I_ASSET_OPER_DEPT                                 ');
        ADD('and   C.AS_DID     = isnull(:I_AS_DID, C.AS_DID)                             ');
        ADD('and   A.ACCT_CD IN (select ACCT_CD from GGEQDPTT                             ');
        ADD('                       where MGTDEPT = :I_MGTDEPT)                           ');
      end;
      CDSET_Q2.Parameters.ParamByName('I_ASSET_OPER_DEPT').value := ed_deptcd.Text;
      CDSET_Q2.Parameters.ParamByName('I_AS_DID').value := ed_UserId.Text;
      CDSET_Q2.Parameters.ParamByName('I_MGTDEPT').value := s_DeptCd;
      CDSET_Q2.Active := True;
      end;
  2 : begin  //등급/부서별조회
      DBGrid1.DataSource := DS_Q3;
      CDSET_Q3.Active := False;
      with CDSET_Q3.SQL do begin
      	Clear;
        ADD('select                                                                         ');
        ADD(' C.EQUIP_MGTNO     EQUIP_MGTNO,                                                ');
        ADD(' C.EQUIP_GRD       EQUIP_GRD,                                                  ');
        ADD(' A.MODEL_NM        MODEL_NM,                                                   ');
        ADD(' A.SZ              SZ,                                                         ');
        ADD(' A.ASSET_OPER_DEPT ASSET_OPER_DEPT,                                            ');
        ADD(' E.DEPT_NM         DEPT_NM,                                                   ');
        ADD(' B.VENDOR_CD       VENDOR_CD,                                                  ');
        ADD(' D.VENDOR_NM       VENDOR_NM,                                                  ');
        ADD(' A.ACQ_DTE         ACQ_DTE,                                                    ');
        ADD(' A.ACQ_PRC       	ACQ_PRC                                                       ');
        ADD('from GCFXASTT A, GCFXASDT B, GGABASET C, GEVNDIFT D, CCDEPART E                ');
        ADD('where A.MGTNO      = C.EQUIP_MGTNO                                             ');
        ADD('and   A.MGTNO      = B.MGTNO                                                   ');
        ADD('and   B.VENDOR_CD  *= D.VENDOR_CD                                            ');
        ADD('and   A.ASSET_OPER_DEPT *= E.DEPT_CD                                         ');
        ADD('and   B.SEQNO      = (SELECT MIN(SEQNO) FROM GCFXASDT WHERE MGTNO = B.MGTNO)   ');
        ADD('and   A.ASSET_OPER_DEPT = :I_ASSET_OPER_DEPT                                   ');
        ADD('and   C.EQUIP_GRD  = isnull(:I_EQUIP_GRD, C.EQUIP_GRD)                         ');
        ADD('and   C.AS_DID     = isnull(:I_AS_DID, C.AS_DID)                               ');
        ADD('and   A.ACCT_CD IN (select ACCT_CD from GGEQDPTT                               ');
        ADD('                       where MGTDEPT = :I_MGTDEPT)                             ');	        
      end;
      CDSET_Q3.Parameters.ParamByName('I_ASSET_OPER_DEPT').value := ed_deptcd.Text;
      CDSET_Q3.Parameters.ParamByName('I_AS_DID').value := ed_UserId.Text;
      CDSET_Q3.Parameters.ParamByName('I_EQUIP_GRD').value := ed_grd.Text;
      CDSET_Q3.Parameters.ParamByName('I_MGTDEPT').value := s_DeptCd;
      CDSET_Q3.Active := True;
      end;
  3 : begin  //점검일조회
      DBGrid1.DataSource := DS_Q4;
      CDSET_Q4.Active := False;
      with CDSET_Q4.SQL do begin
      	Clear;
        ADD('select                                                                       ');
        ADD(' DISTINCT C.EQUIP_MGTNO EQUIP_MGTNO,                                         ');
        ADD(' A.MODEL_NM          MODEL_NM,                                               ');
        ADD(' A.SZ                SZ,                                                     ');
        ADD(' A.ASSET_OPER_DEPT   ASSET_OPER_DEPT,                                        ');
        ADD(' F.DEPT_NM          DEPT_NM,                                                 ');
        ADD(' B.VENDOR_CD         VENDOR_CD,                                              ');
        ADD(' E.VENDOR_NM         VENDOR_NM,                                              ');
        ADD(' A.ACQ_DTE           ACQ_DTE,                                                ');
        ADD(' A.ACQ_PRC           ACQ_PRC                                                 ');
        ADD('from GCFXASTT A, GCFXASDT B, GGABASET C, GGPRCOMT D, GEVNDIFT E, CCDEPART F  ');
        ADD('WHERE A.MGTNO       = C.EQUIP_MGTNO                                          ');
        ADD('AND   A.MGTNO       = B.MGTNO                                                ');
        ADD('AND   C.EQUIP_MGTNO = D.EQUIP_MGTNO                                          ');
        ADD('and   B.VENDOR_CD   *= E.VENDOR_CD                                         ');
        ADD('and   A.ASSET_OPER_DEPT *= F.DEPT_CD                                       ');
        ADD('AND   B.SEQNO       = (SELECT MIN(SEQNO) FROM GCFXASDT WHERE MGTNO = B.MGTNO) ');
        ADD('and   C.AS_DID      = isnull(:I_AS_DID, C.AS_DID)                            ');
        ADD('And   D.CHK_SCHDTE between :I_CHK_SCHDTE_F and :I_CHK_SCHDTE_T               ');
        ADD('and   A.ACCT_CD IN (select ACCT_CD from GGEQDPTT                             ');
      ADD('                       where MGTDEPT = :I_MGTDEPT)                           ');
      end;
      CDSET_Q4.Parameters.ParamByName('I_AS_DID').value := ed_UserId.Text;
      CDSET_Q4.Parameters.ParamByName('I_CHK_SCHDTE_F').value := formatdatetime('yyyymmdd',dtp_StartDate.Date);
      CDSET_Q4.Parameters.ParamByName('I_CHK_SCHDTE_T').value := formatdatetime('yyyymmdd',dtp_EndDate.Date);
      CDSET_Q4.Parameters.ParamByName('I_MGTDEPT').value := s_DeptCd;
      CDSET_Q4.Active := True;
      end;
  end; // case end
  HideWait();

end;

procedure TGG1040S0.ed_deptcdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  {if key = VK_RETURN then
  begin
  ed_deptcd.Text := UpperCase(ed_deptcd.Text);
  Pn_deptnm.Caption := GetDeptNm(ed_deptcd.Text);
  end;}
end;


procedure TGG1040S0.DS_Q4DataChange(Sender: TObject; Field: TField);
begin
{  CDSET_Q5.Active := False;
  EP_Q5.Parameters.ParamByName('I_EQUIP_MGTNO').value  := CDSET_Q4.FieldByName('EQUIP_MGTNO').asstring;
  EP_Q5.Parameters.ParamByName('I_CHK_SCHDTE_F').value := formatdatetime('yyyymmdd',dtp_StartDate.Date);
  EP_Q5.Parameters.ParamByName('I_CHK_SCHDTE_T').value := formatdatetime('yyyymmdd',dtp_EndDate.Date);
  CDSET_Q5.Active := True;}
end;


procedure TGG1040S0.dtp_chkdte1KeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
  begin
    SelectNext(Sender as TWinControl, True, True);
    key := #0;
  end;
end;


procedure TGG1040S0.ed_wkma1Exit(Sender: TObject);
var
i : integer;
begin
  i := 0;
  if ed_wkma1.Text <> '' then
     inc(i);
  if ed_wkma2.Text <> '' then
     inc(i);
  if ed_wkma3.Text <> '' then
     inc(i);
  pn_ChkManSum.Caption := inttostr(i);
end;

procedure TGG1040S0.dtp_InstDateKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
  begin
    SelectNext(Sender as TWinControl, True, True);
    key := #0;
  end;
end;

procedure TGG1040S0.DBLuCboClick(Sender: TObject);
begin
  ed_deptcd.Text := DBLuCbo.KeyValue;
end;

procedure TGG1040S0.ed_deptcdKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if TEdit(Sender) = ed_deptcd then
    begin
      DBLUCbo.KeyValue := ed_deptcd.Text;
    end;
    //PostMessage(TWinControl(Sender).Handle,WM_KeyDown,VK_Tab,VK_Tab);
  end;
end;

procedure TGG1040S0.CDSET_1040NewRecord(DataSet: TDataSet);
begin
  cdset_1040.Edit;
  cdset_1040.FieldByName('EQUIP_MGTNO').value := st_mgtno.Text; //장비관리번호
  cdset_1040.FieldByName('CHK_SCHDTE').value  := newdate;
//  CDSet_CD3.FieldByName('flag').Value      := 'I' ;
end;

procedure TGG1040S0.FormCreate(Sender: TObject);
begin
	mode := 0;
end;

end.

