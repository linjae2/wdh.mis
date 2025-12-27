unit GB5200T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, DBCtrls, Db, ADODB,
  NumEdit, Grids, DBGrids;

type
  TGB5200S = class(TForm)
    bbt_Exit: TBitBtn;
    bbt_Save: TBitBtn;
    bbt_Delete: TBitBtn;
    Panel1: TPanel;
    grbx_Money: TGroupBox;
    Panel2: TPanel;
    bbt_Query: TBitBtn;
    Label85: TLabel;
    Label6: TLabel;
    dtp_DT: TDateTimePicker;
    GroupBox4: TGroupBox;
    dbed_NM: TDBEdit;
    dbed_SSN: TDBEdit;
    DS1: TDataSource;
    DS2: TDataSource;
    dbed_ZIP: TDBEdit;
    dbed_ADDR: TDBEdit;
    ed_ID: TEdit;
    ed_Town: TEdit;
    dbed_Posrk: TDBEdit;
    dbed_Pystep: TDBEdit;
    dbed_Jobtype: TDBEdit;
    dbed_CostUnt: TDBEdit;
    dbed_Indate: TDBEdit;
    Timer1: TTimer;
    dbed_ADDR2: TDBEdit;
    StatusBar1: TStatusBar;
    sbt_View: TSpeedButton;
    lb_Name1: TLabel;
    ed_Nm: TEdit;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1ADJMT_DT: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1OLD_PYSTEP: TStringField;
    CDSet1CU_DUTY_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1ADDR_ZIP: TStringField;
    CDSet1ADDR2: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1SPSE: TStringField;
    CDSet1DTAX_SPRT: TIntegerField;
    CDSet1SPRT: TIntegerField;
    CDSet1ROLD_SPRT: TIntegerField;
    CDSet1CRIPPLE: TIntegerField;
    CDSet1F_HUSEH: TStringField;
    CDSet1BRNGUP: TStringField;
    CDSet1WOMAN_D_CLS: TStringField;
    CDSet1SPARE_1: TBCDField;
    CDSet1SPARE_2: TBCDField;
    CDSet1NOW_PY_SUM: TBCDField;
    CDSet1NOW_B_SUM: TBCDField;
    CDSet1PRE_PY_SUM: TBCDField;
    CDSet1PRE_B_SUM: TBCDField;
    CDSet1PRE_PY_SUM1: TBCDField;
    CDSet1PRE_B_SUM2: TBCDField;
    CDSet1YMVAC_ALW: TBCDField;
    CDSet1ATT_ALW: TBCDField;
    CDSet1OTH_NTAX: TBCDField;
    CDSet1WKINCM: TBCDField;
    CDSet1INSMONY_D: TBCDField;
    CDSet1MEDMONY_D: TBCDField;
    CDSet1EDUMONY_D: TBCDField;
    CDSet1HOUSE_FUND: TBCDField;
    CDSet1WKINCM_D: TBCDField;
    CDSet1OUTGO_D: TBCDField;
    CDSet1SPARE2_D: TBCDField;
    CDSet1WKINCM_MN: TBCDField;
    CDSet1SUM_ST_D: TBCDField;
    CDSet1SPACE: TBCDField;
    CDSet1BASE_D: TBCDField;
    CDSet1SPSE_D: TBCDField;
    CDSet1FAMILY_D: TBCDField;
    CDSet1HDC_D: TBCDField;
    CDSet1SPACE2: TBCDField;
    CDSet1SPACE3: TBCDField;
    CDSet1ROLD_D: TBCDField;
    CDSet1WOMAN_D: TBCDField;
    CDSet1BRNGUP_D: TBCDField;
    CDSet1RARE_D: TBCDField;
    CDSet1PEN_SVG_D: TBCDField;
    CDSet1GAP_IC_MN: TBCDField;
    CDSet1TAXST_MN: TBCDField;
    CDSet1COMPUT_TAX: TBCDField;
    CDSet1FR_PY_TAX: TBCDField;
    CDSet1WK_TAX_D: TBCDField;
    CDSet1SVG_TAX_DM: TBCDField;
    CDSet1HOUSE_LOAN: TBCDField;
    CDSet1FR_WK_D: TBCDField;
    CDSet1STOSVG_D: TBCDField;
    CDSet1TAX_DCNT: TBCDField;
    CDSet1TAX_S1: TBCDField;
    CDSet1TAX_S2: TBCDField;
    CDSet1OTH_TAX_D: TBCDField;
    CDSet1TAX_D_SUM: TBCDField;
    CDSet1INCM_DCSN: TBCDField;
    CDSet1DC_SPC_TAX: TBCDField;
    CDSet1DC_R_TAX: TBCDField;
    CDSet1NOW_JITAX: TBCDField;
    CDSet1NOW_JSTAX: TBCDField;
    CDSet1NOW_JRTAX: TBCDField;
    CDSet1PRE_JITAX: TBCDField;
    CDSet1PRE_JSTAX: TBCDField;
    CDSet1PRE_JRTAX: TBCDField;
    CDSet1GAP_JITAX: TBCDField;
    CDSet1GAP_JSTAX: TBCDField;
    CDSet1GAP_JRTAX: TBCDField;
    CDSet1LST_SAL: TBCDField;
    CDSet1SPARE1: TBCDField;
    CDSet1SPARE2: TBCDField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1Lu_JikJong: TStringField;
    CDSet1Lu_JikGub: TStringField;
    CDSet1Lu_CostUntNm: TStringField;
    CDset2: TADOQuery;
    CDSet_WK: TADOQuery;
    CDSet_WKID: TStringField;
    StatusBar2: TStatusBar;
    Panel24: TPanel;
    Panel25: TPanel;
    Panel26: TPanel;
    Panel27: TPanel;
    Panel28: TPanel;
    Panel29: TPanel;
    Panel30: TPanel;
    Panel31: TPanel;
    Panel32: TPanel;
    Panel33: TPanel;
    Panel34: TPanel;
    Panel35: TPanel;
    Panel36: TPanel;
    Panel37: TPanel;
    Panel38: TPanel;
    Panel39: TPanel;
    Panel40: TPanel;
    Panel41: TPanel;
    Panel42: TPanel;
    Panel43: TPanel;
    Panel44: TPanel;
    Panel45: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    ne_sMedins: TNumEdit;
    ne_sGoyamt: TNumEdit;
    ne_sEtcins: TNumEdit;
    ne_sHndamt: TNumEdit;
    ne_sMedamt: TNumEdit;
    ne_sOldmed: TNumEdit;
    ne_sHmedin: TNumEdit;
    ne_sEdamt1: TNumEdit;
    ne_sEdamt2: TNumEdit;
    ne_sHsaves: TNumEdit;
    ne_sHgum24: TNumEdit;
    ne_sGibup1: TNumEdit;
    ne_sGibup2: TNumEdit;
    ne_sGibup4: TNumEdit;
    ne_sComamt: TNumEdit;
    ne_sPeramt: TNumEdit;
    ne_sVended: TNumEdit;
    NumEdit1: TNumEdit;
    NumEdit2: TNumEdit;
    NumEdit3: TNumEdit;
    NumEdit4: TNumEdit;
    NumEdit5: TNumEdit;
    NumEdit6: TNumEdit;
    NumEdit7: TNumEdit;
    NumEdit8: TNumEdit;
    Panel9: TPanel;
    Panel10: TPanel;
    Panel11: TPanel;
    Panel12: TPanel;
    Panel13: TPanel;
    Panel14: TPanel;
    Panel15: TPanel;
    Panel16: TPanel;
    Panel17: TPanel;
    Panel18: TPanel;
    Panel19: TPanel;
    NumEdit10: TNumEdit;
    Panel20: TPanel;
    NumEdit11: TNumEdit;
    NumEdit12: TNumEdit;
    NumEdit13: TNumEdit;
    NumEdit14: TNumEdit;
    Panel21: TPanel;
    NumEdit15: TNumEdit;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    Panel22: TPanel;
    ne_sHrepay: TNumEdit;
    CDSet1ROLD_SPRT2: TIntegerField;
    ne_sHusija: TNumEdit;
    Panel52: TPanel;
    Panel53: TPanel;
    DBGrid1: TDBGrid;
    BitBtn1: TBitBtn;
    bbt_update: TBitBtn;
    BitBtn2: TBitBtn;
    bbt_clear: TBitBtn;
    grbx_Human: TPanel;
    dbed_Spse: TDBEdit;
    dbed_Dtax_Sprt: TDBEdit;
    dbed_Rold_Sprt: TDBEdit;
    dbed_Cripple: TDBEdit;
    dbed_F_Huseh: TDBEdit;
    dbed_Brngup: TDBEdit;
    dbed_Woman_D_Cls: TDBEdit;
    Panel3: TPanel;
    Panel23: TPanel;
    Panel46: TPanel;
    Panel47: TPanel;
    Panel48: TPanel;
    Panel49: TPanel;
    Panel50: TPanel;
    Panel51: TPanel;
    StaticText1: TStaticText;
    DBEdit1: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    DSCDSetF: TDataSource;
    CDSetF: TADOQuery;
    CDSetFID: TStringField;
    CDSetFSSN: TStringField;
    CDSetFBRTH: TStringField;
    CDSetFFAMLY_NM: TStringField;
    CDSetFSCHOLAR_CD: TStringField;
    CDSetFJOB_CD: TStringField;
    CDSetFFAMLY_CD: TStringField;
    CDSetFFSPRT_YN: TStringField;
    CDSetFMONY_DSC_YN: TStringField;
    CDSetFCRIPPLE_YN: TStringField;
    CDSetFOLD_SPRT_YN: TStringField;
    CDSetFINS_CRDNO: TStringField;
    CDSetFORGN_CD: TStringField;
    CDSetFEDIT_DTE: TStringField;
    CDSetFEDIT_ID: TStringField;
    CDSetFJOB: TStringField;
    CDSetFLu_FAMLY_CD: TStringField;
    bbt_BUNVK: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    UpdateQuery: TADOQuery;
    bbt_printlist: TBitBtn;
    bbt_BFWK: TBitBtn;
    NumEdit16: TNumEdit;
    NumEdit17: TNumEdit;
    NumEdit18: TNumEdit;
    NumEdit19: TNumEdit;
    Memo1: TMemo;
    Panel54: TPanel;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    Panel55: TPanel;
    Panel56: TPanel;
    DBEdit4: TDBEdit;
    CDSet1CREDIT_D: TBCDField;
    CDSet1EDU_MONY: TBCDField;
    CDSet1EDUMONY2: TBCDField;
    CDSet1SEDAEJU_YN: TStringField;
    CDSet1BAEUJA_YN: TStringField;
    CDSet1STD_D: TBCDField;
    CDSet1LONG_SAVE_D: TBCDField;
    CDSet1NOW_BB_SUM: TBCDField;
    CDSet1PRE_BB_SUM: TBCDField;
    CDSet1PRE_BB_SUM2: TBCDField;
    CDSet1OUTGO2_D: TBCDField;
    CDSet1UNI_CNT: TIntegerField;
    CDSet1MIDDLE_CNT: TIntegerField;
    CDSet1SMALL_CNT: TIntegerField;
    CDSet1HMV_SUM: TBCDField;
    CDSet1BF_COMP2: TStringField;
    CDSet1BF_COMP1: TStringField;
    CDSet1BROTH_CLS: TStringField;
    CDSet1OFC_TEL: TStringField;
    CDSet1HAND_TEL: TStringField;
    CDSet1HOME_TEL: TStringField;
    pn_Save: TPanel;
    Panel57: TPanel;
    CheckBox4: TCheckBox;
    NumEdit9: TNumEdit;
    CheckBox5: TCheckBox;
    DBEdit5: TDBEdit;
    Panel58: TPanel;
    CDSet1GUI_FDT: TStringField;
    CDSet1GUI_TDT: TStringField;
    CDSet1BB_TEL: TStringField;
    Panel59: TPanel;
    NumEdit20: TNumEdit;
    Panel60: TPanel;
    NumEdit21: TNumEdit;
    RQuery1: TADOQuery;
    RQuery2: TADOQuery;
    ListBox1: TListBox;
    BitBtn5: TBitBtn;
    ProgressBar1: TProgressBar;
    Svdlg_File: TSaveDialog;
    ed_SaveFile: TEdit;
    Panel61: TPanel;
    Panel62: TPanel;
    NumEdit22: TNumEdit;
    NumEdit23: TNumEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure ed_IDChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbed_ZIPKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_TownKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_SaveClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_BUNVKClick(Sender: TObject);
    procedure CDSet1SSNChange(Sender: TField);
    procedure sbt_ViewClick(Sender: TObject);
    procedure dbed_SpseKeyPress(Sender: TObject; var Key: Char);
    procedure ed_NmKeyPress(Sender: TObject; var Key: Char);
    procedure dbed_B12KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_updateClick(Sender: TObject);
    procedure CDSetFBeforePost(DataSet: TDataSet);
    procedure DBGrid1Enter(Sender: TObject);
    procedure DBGrid1Exit(Sender: TObject);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure bbt_BFWKClick(Sender: TObject);
    procedure bbt_printlistClick(Sender: TObject);
    procedure DBGrid1ColExit(Sender: TObject);
    procedure CDSetFAfterPost(DataSet: TDataSet);
    procedure CheckBox5Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
  private
    { Private declarations }
    rv : LongInt;
    procedure prEnabled(bYN:Boolean);
    procedure prColor(iCase:Integer);
    procedure CDSet_Comm_Open_Procedure(ID : String);
    procedure CDSetF_Open_Procedure(ID : String);
    procedure Open_CDSet_Procedure;
    procedure GB5201R_Label_Setting1;
    procedure GB5201R_Label_Setting2;
    procedure GB5201R_Label_Setting3;
    procedure Clear_Label;
    procedure CardData_Open_Procedure;
    Function  Return_BirthYear(SSN,ADJMT_DT : String) : String;
    Function  CDSetF_Ownr_Procedure(SSN : String) : String;
    procedure InsertInto_Ownr_Data(ID,NM,SSN,CD_CLS : String);
    Function  Return_BirthYear6(SSN,ADJMT_DT : String) : String;
    procedure GBMOSALT_Open_Data(ID,PY_DT : String);
  public
    { Public declarations }
    aString : String;
  end;

var
  GB5200S: TGB5200S;

  function gba_del_GBYRADJT(ID_i,ADJMT_DT_i:String):Integer;
  function gba_ins_GBYRADJT(ID             : String;
                            ADJMT_DT       : String;
                            JOBTYPE_CD     : String;
                            NM             : String;
                            SSN            : String;
                            JOBTYPE1_CD    : String;
                            POSRK_CD       : String;
                            NEW_PYSTEP     : String;
                            OLD_PYSTEP     : String;
                            CU_DUTY_CD     : String;
                            COST_UNT_CD    : String;
                            ADDR_ZIP       : String;
                            ADDR2          : String;
                            ADDR           : String;
                            IN_HOSPI_DT    : String;
                            SPSE           : String;
                            DTAX_SPRT      : Integer;
                            SPRT           : Integer;
                            ROLD_SPRT      : Integer;
                            CRIPPLE        : Integer;
                            F_HUSEH        : String;
                            BRNGUP         : String;
                            EDIT_ID        : String;
                            WOMAN_D_CLS    : String;
                            ROLD_SPRT2     : Integer;
                            HOME_TEL       : String;
                            HAND_TEL       : String;
                            OFC_TEL        : String;
                            BROTH_CLS      : String;
                            BB_TEL         : String):Integer;

  function gba_del_GBYRGJDT(ID_i,ADJMT_YR_i:String):Integer;
  function gba_ins_GBYRGJDT(ID             : String;
                            ADJMT_YR       : String;         //*정산년도*/
                            JOBTYPE_CD     : String;         //*직종*/
                            NM             : String;         //*성명*/
                            SSN            : String;         //*주민등록번호*/
                            JOBTYPE1_CD    : String;         //*직종구분*/
                            POSRK_CD       : String;         //*직급*/
                            NEW_PYSTEP     : String;         //*호봉*/
                            OLD_PYSTEP     : String;         //*구호봉*/
                            CU_DUTY_CD     : String;         //*직책*/
                            COST_UNT_CD    : String;         //*책임회계*/
                            IN_HOSPI_DT    : String;         //*입사일자*/

                            INS_MONY2        : Real;           //*건강보험료*/         ne_sMedins.Value,
                            INS_MONY3        : Real;           //*고용보험료*/         ne_sGoyamt.Value,
                            INS_MONY4        : Real;           //*기타보장*/           ne_sEtcins.Value,
                            INS_MONY5        : Real;           //*장애인전용보험*/     ne_sHndamt.Value,
                            CARE_COST        : Real;           //*일반의료비*/         ne_sMedamt.Value,
                            CARE_COST2       : Real;           //*경로의료비*/         ne_sOldmed.Value,
                            CARE_COST4       : Real;           //*장애의료비*/         ne_sHmedin.Value,
                            CARE_COST3       : Real;           //*본인교육비*/         ne_sEdamt1.Value,
                            EDU_COST         : Real;           //*유치원교육*/         ne_sHsaves.Value,
                            EDU_COST2        : Real;           //*초중고교육*/         ne_sEdamt2.Value,
                            EDU_COST3        : Real;           //*대학교육*/           ne_sHrepay.Value,
                            EDU_COST4        : Real;           //*법정기부금*/         ne_sHgum24.Value,
                            EDU_COST5        : Real;           //*지정기부금           ne_sHusija.Value,
                            DONAT_MONY       : Real;           //*특례기부금           ne_sGibup1.Value,
                            PRIVT_DONA       : Real;           //*국민연금             ne_sGibup2.Value,
                            ALL_DONA         : Real;           //*신용카드사용         ne_sGibup4.Value,
                            NPEN_INS2        : Real;           //*직불카드             ne_sComamt.Value,
                            CREDITCARD       : Real;           //*지로                 ne_sPeramt.Value,
                            CREDITCARD2      : Real;           //*현금영수증           ne_sVended.Value,
                            CREDITCARD3      : Real;           //*주택마련저축         NumEdit1.Value  ,
                            CREDITCARD4      : Real;           //*주택취득차입금       NumEdit2.Value  ,
                            HOUSE_FUND       : Real;           //*주택임차차입금       NumEdit3.Value  ,
                            HOUSE_FUND2      : Real;           //*주택취득차2003       NumEdit4.Value  ,
                            HOUSE_FUND3      : Real;           //*주택취득차2004       NumEdit11.Value ,
                            HOUSE_FUND4      : Real;           //*연금저축불입액       NumEdit7.Value  ,
                            HOUSE_FUND5      : Real;           //*주택취득차입금       NumEdit6.Value  ,
                            PSN_PEN          : Real;           //*본인의료비           NumEdit10.Value ,
                            PSN_PEN2         : Real;           //*개인연금             NumEdit9.Value  ,
                            MOVE_PSN         : Real;            //*개인연금            NumEdit5.Value  ,
                            VENTURE_FUND2    : Real;            //*투자조합             NumEdit8.Value
                            SMALL_CNT        : String;          //*초중고인원
                            MIDDLE_CNT       : String;          //*중고학비인원
                            UNI_CNT          : String;          //*대학학비인원
                            GOVE_DONA        : Real;             //*정치자금
                            MARRY_CLS        : String;          //*혼인여부
                            HMMV_CLS         : String;          //*이사여부
                            DEAD_CLS         : String;           //*장례여부
                            HOUSE_FUND6      : Real;            //*개인연금            NumEdit5.Value  ,
                            HOUSE_FUND7      : Real             //*투자조합             NumEdit8.Value
                            ): Integer;       //*신용카드*/
implementation

uses GBDMT, mUtils, GB5201T, GB5220T, GB1112T, comfunc, GASPLHT,
  GB5202T, GB5205T, GB5207T, GB5206T, GB5201B;


{$R *.DFM}


procedure TGB5200S.FormShow(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     //dtp_DT.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     dtp_DT.Date := StrToDate2(Return_Year_Larst_Date(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString));
     GBDMS.CDSet_Sysdate.Active := False;
     if GBDMS.CDSet012.Active = False then GBDMS.CDSet012.Active := True;   // 가족관계

  if ( s_UserId = 'Z9999' ) then
  begin
    dtp_DT.Date := StrToDate2( '19991231' );
    dtp_DT.Enabled := False;
  end;

  //if (s_UserId = '51145') or (s_UserId = '02370')  then
  if (s_UserId = 'D0020') or (s_UserId = 'D0012')  then
  begin
    bbt_BFWK.Visible := True;
    dtp_DT.Enabled := True;
  end
  else
  begin
    bbt_BFWK.Visible := False;
    dtp_DT.Enabled := False;
    ed_ID.Enabled := False;
    ed_ID.Text :=  s_UserId;
  end;
  prEnabled(False);
end;

procedure TGB5200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB5200S := nil;
  Action := caFree;
end;

procedure TGB5200S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (CDSet1.State in [dsEdit, dsInsert]) or
     (CDSet2.State in [dsEdit, dsInsert]) then
    case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                    [mbYes,mbNo,mbCancel], 0 ) of
      mrYes : begin
                //rc := CDSet1.ApplyUpdates(0);
                //rc := CDSet2.ApplyUpdates(0);
              end;
      mrCancel : CanClose := False;
    end;
end;

procedure TGB5200S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then
          begin
            ListBox1.Visible := False;
            Memo1.Visible := False;
          end
          else
          begin
            ListBox1.Visible := True;
            Memo1.Visible := True;
          end;
     end;
  if Key = vk_Return Then
  begin
    {Enter를 누르면 다음 입력 장소로 이동 - 특별공제&세액공제용}
    if Not((ActiveControl.Name = 'ed_ID') or (ActiveControl.Name = 'dbed_ZIP') or
           (ActiveControl.Name = 'ed_Town') or (ActiveControl.Name = 'dbed_B12')) Then
        SelectNext(ActiveControl as TWinControl, True, True )
  end
(*
  else if Key = vk_F12 Then
  begin
    {저장}
    if bbt_Save.Enabled = True Then
       bbt_SaveClick(Sender);
  end
*)  
  else if Key = vk_F4 Then
  begin
    {화면 Clear}
    prEnabled(False);
    ed_ID.Text := '';
    ed_ID.SetFocus;
  end
  else if Key = vk_F5 Then
  begin
    {ID입력하는 곳으로}
    ed_ID.SelectAll;
    ed_ID.SetFocus;
  end
  else if Key = vk_F9 Then
  begin
    {연말정산내역 폼}
    sbt_ViewClick(Sender);
  end;
end;

procedure TGB5200S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB5200S.Close;
end;

procedure TGB5200S.bbt_BUNVKClick(Sender: TObject);
var
  i_NTmp1,i_NTmp2,i_NTmp3,i_NTmp4 : Double;
begin
  {전근무지 관리 폼 출력}
  i_NTmp1 := 0;
  i_NTmp2 := 0;
  i_NTmp3 := 0;
  i_NTmp4 := 0;
  if GB5205S = nil Then
  begin
    GB5205S := TGB5205S.Create(Application);
    GB5205S.ShowModal;
  end;
  with UpdateQuery do
  begin
    Sql.Clear;
    Sql.Add(' SELECT A.ID,B.FAMLY_CD,J_MONEY J_MONEY,FSPRT_YN,CRIPPLE_YN,OLD_SPRT_YN FROM GBYRMEDI B,GAFAMLYT A ');
    Sql.Add(' where A.ID = ' + '''' + Trim(ed_ID.text) + ''' ');
    Sql.Add(' AND A.SSN = B.SSN    ');
    Open;
      First;
      While Not Eof do
      begin
        if (FieldByName('FSPRT_YN').AsString = 'Y') or (FieldByName('OLD_SPRT_YN').AsString = 'Y') then /// 경로우대..
        begin
          i_NTmp1 := i_NTmp1 + FieldByName('J_MONEY').AsFloat;
        end
        else if FieldByName('CRIPPLE_YN').AsString = 'Y' then /// 장애
        begin
          i_NTmp2 := i_NTmp2 + FieldByName('J_MONEY').AsFloat;
        end
        else if FieldByName('FAMLY_CD').AsString = '01' then /// 본인
        begin
          i_NTmp3 := i_NTmp3 + FieldByName('J_MONEY').AsFloat;
        end
        else
          i_NTmp4 := i_NTmp4 + FieldByName('J_MONEY').AsFloat;
        Next;
      end;
      Sql.Clear;
      Sql.Add(' UPDATE GBYRGJDT SET ');
      Sql.Add(' CARE_COST = ' + FloatToStr(i_NTmp3) +  ', ');  ///본인의료비
      Sql.Add(' CARE_COST2 = ' + FloatToStr(i_NTmp4) + ', ');  ///일반의료비
      Sql.Add(' CARE_COST4 = ' + FloatToStr(i_NTmp1) + ', ');  ///경로의료비
      Sql.Add(' CARE_COST3 = ' + FloatToStr(i_NTmp2) + '  ');  ///장애의료비
      Sql.Add(' WHERE ID = ' + '''' + Trim(ed_ID.text) + ''' ');
      Sql.Add('   AND ADJMT_YR = ' + '''' + Copy(Trim(DateToStr2(dtp_DT.Date)),1,4) + ''' ');
      ExecSql;
    bbt_QueryClick(NIL);
  end;
end;

procedure TGB5200S.bbt_QueryClick(Sender: TObject);
var
  sID,sADJMT_YR,sDate,sJUST : String;
  nCase : Byte;
begin
  if Length(ed_id.Text) <> 5 then
  begin
    ShowMessage('개인번호를 제대로 입력하여 주십시요!');
    ed_ID.SelectAll;
    ed_ID.SetFocus;
    exit;
  end;

  sDate := DateToStr2(dtp_DT.DateTime);
  Try
          GASPLHS := TGASPLHS.Create(Application);
          GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          With CDset1 do
          begin
              Active := False;
              Sql.Clear;


              Sql.Add('SELECT  A.*                                                                             ');
(*
              Sql.Add('        A.ID            ID,                                                             ');       //*개인번호*/
              Sql.Add('        A.ADJMT_DT      ADJMT_DT,                                                       ');       //*정산일자*/
              Sql.Add('        A.JOBTYPE_CD    JOBTYPE_CD,                                                     ');       //*직종코드*/
              Sql.Add('        A.NM            NM,                                                             ');       //*성명*/
              Sql.Add('        A.SSN           SSN,                                                            ');       //*주민등록번호*/
              Sql.Add('        A.JOBTYPE1_CD   JOBTYPE1_CD,                                                    ');       //*직종구분*/
              Sql.Add('        A.POSRK_CD      POSRK_CD,                                                       ');       //*직급코드*/
              Sql.Add('        A.NEW_PYSTEP    NEW_PYSTEP,                                                     ');       //*최신호봉*/
              Sql.Add('        A.OLD_PYSTEP    OLD_PYSTEP,                                                     ');       //*구호봉*/
              Sql.Add('        A.CU_DUTY_CD    CU_DUTY_CD,                                                     ');       //*현재직책코드*/
              Sql.Add('        A.COST_UNT_CD   COST_UNT_CD,                                                    ');       //*책임회계단위코드*/
              Sql.Add('        A.ADDR_ZIP      ADDR_ZIP,                                                       ');       //*주소우편번호*/
              Sql.Add('        A.ADDR2         ADDR2,                                                          ');       //*주소시구동*/
              Sql.Add('        A.ADDR          ADDR,                                                           ');       //*주소번지*/
              Sql.Add('        A.IN_HOSPI_DT   IN_HOSPI_DT,                                                    ');       //*입사일자*/
              Sql.Add('        A.SPSE          SPSE,                                                           ');       //*배우자*/
              Sql.Add('        A.DTAX_SPRT     DTAX_SPRT,                                                      ');       //*세공제부양가족*/
              Sql.Add('        A.SPRT          SPRT,                                                           ');       //*부양가족*/
              Sql.Add('        A.ROLD_SPRT     ROLD_SPRT,                                                      ');       //*경로부양 70이하*/
              Sql.Add('        A.ROLD_SPRT2    ROLD_SPRT2,                                                      ');      //*경로부양 70이상*/
              Sql.Add('        A.CRIPPLE       CRIPPLE,                                                        ');       //*장애자*/
              Sql.Add('        A.F_HUSEH       F_HUSEH,                                                        ');       //*여자세대주*/
              Sql.Add('        A.BRNGUP        BRNGUP,                                                         ');       //*자녀양육*/
              Sql.Add('        A.WOMAN_D_CLS   WOMAN_D_CLS,                                                    ');       //*부녀자공제*/
              Sql.Add('        A.SPARE_1       SPARE_1,                                                        ');       //*예비1*/
              Sql.Add('        A.SPARE_2       SPARE_2,                                                        ');       //*예비2*/
              Sql.Add('        A.NOW_PY_SUM    NOW_PY_SUM,                                                     ');       //*현근무지급여총액*/
              Sql.Add('        A.NOW_B_SUM     NOW_B_SUM,                                                      ');       //*현근무지상여총액*/
              Sql.Add('        A.PRE_PY_SUM    PRE_PY_SUM,                                                     ');       //*전근무지급여총액*/
              Sql.Add('        A.PRE_B_SUM     PRE_B_SUM,                                                      ');       //*전근무지상여총액*/
              Sql.Add('        A.PRE_PY_SUM1   PRE_PY_SUM1,                                                    ');       //*전근무지급여총액*/
              Sql.Add('        A.PRE_B_SUM2    PRE_B_SUM2,                                                     ');       //*전근무지상여총액*/
              Sql.Add('        A.YMVAC_ALW     YMVAC_ALW,                                                      ');       //*년월차및휴일수당*/
              Sql.Add('        A.ATT_ALW       ATT_ALW,                                                        ');       //*정근수당*/
              Sql.Add('        A.OTH_NTAX      OTH_NTAX,                                                       ');       //*기타비과세*/
              Sql.Add('        A.WKINCM        WKINCM,                                                         ');       //*근로소득*/
              Sql.Add('        A.INSMONY_D     INSMONY_D,                                                      ');       //*보험료공제액*/
              Sql.Add('        A.MEDMONY_D     MEDMONY_D,                                                      ');       //*의료비공제액*/
              Sql.Add('        A.EDUMONY_D     EDUMONY_D,                                                      ');       //*교육비공제액*/
              Sql.Add('        A.HOUSE_FUND    HOUSE_FUND,                                                     ');       //*주택자금*/
              Sql.Add('        A.WKINCM_D      WKINCM_D,                                                       ');       //*근로소득공제*/
              Sql.Add('        A.OUTGO_D       OUTGO_D,                                                        ');       //*기부금*/
              Sql.Add('        A.SPARE2_D      SPARE2_D,                                                       ');       //*경비예비2*/
              Sql.Add('        A.WKINCM_MN     WKINCM_MN,                                                      ');       //*근로소득금액*/
              Sql.Add('        A.SUM_ST_D      SUM_ST_D,                                                       ');       //*계표준공제*/
              Sql.Add('        A.SPACE         SPACE,                                                          ');       //*공란*/
              Sql.Add('        A.BASE_D        BASE_D,                                                         ');       //*기초공제*/
              Sql.Add('        A.SPSE_D        SPSE_D,                                                         ');       //*배우자공제*/
              Sql.Add('        A.FAMILY_D      FAMILY_D,                                                       ');       //*부양가족공제*/
              Sql.Add('        A.HDC_D         HDC_D,                                                          ');       //*장애자공제*/
              Sql.Add('        A.SPACE2        SPACE2,                                                         ');       //*공란2*/
              Sql.Add('        A.SPACE3        SPACE3,                                                         ');       //*공란3*/
              Sql.Add('        A.ROLD_D        ROLD_D,                                                         ');       //*경로우대공제*/
              Sql.Add('        A.WOMAN_D       WOMAN_D,                                                        ');       //*부녀자공제*/
              Sql.Add('        A.BRNGUP_D      BRNGUP_D,                                                       ');       //*자녀양육공제*/
              Sql.Add('        A.RARE_D        RARE_D,                                                         ');       //*소수공제*/
              Sql.Add('        A.PEN_SVG_D     PEN_SVG_D,                                                      ');       //*연금저축소득공제*/
              Sql.Add('        A.GAP_IC_MN     GAP_IC_MN,                                                      ');       //*차감소득금액*/
              Sql.Add('        A.TAXST_MN      TAXST_MN,                                                       ');       //*과세표준금액*/
              Sql.Add('        A.COMPUT_TAX    COMPUT_TAX,                                                     ');       //*산출세액*/
              Sql.Add('        A.FR_PY_TAX     FR_PY_TAX,                                                      ');       //*외국납부세액*/
              Sql.Add('        A.WK_TAX_D      WK_TAX_D,                                                       ');       //*근로소득세액공제*/
              Sql.Add('        A.SVG_TAX_DM    SVG_TAX_DM,                                                     ');       //*저축세액공제기금*/
              Sql.Add('        A.HOUSE_LOAN    HOUSE_LOAN,                                                     ');       //*주택차입금미분양*/
              Sql.Add('        A.FR_WK_D       FR_WK_D,                                                        ');       //*국외근로소득공제*/
              Sql.Add('        A.STOSVG_D      STOSVG_D,                                                       ');       //*주식저축공제*/
              Sql.Add('        A.TAX_DCNT      TAX_DCNT,                                                       ');       //*세액감면*/
              Sql.Add('        A.TAX_S1        TAX_S1,                                                         ');       //*세액공제예비１*/
              Sql.Add('        A.TAX_S2        TAX_S2,                                                         ');       //*세액공제예비２*/
              Sql.Add('        A.OTH_TAX_D     OTH_TAX_D,                                                      ');       //*기타세액공제*/
              Sql.Add('        A.TAX_D_SUM     TAX_D_SUM,                                                      ');       //*세액공제및감면계*/
              Sql.Add('        A.INCM_DCSN     INCM_DCSN,                                                      ');       //*소득결정세액*/
              Sql.Add('        A.DC_SPC_TAX    DC_SPC_TAX,                                                     ');       //*결정농어촌특별세*/
              Sql.Add('        A.DC_R_TAX      DC_R_TAX,                                                       ');       //*결정주민세*/
              Sql.Add('        A.NOW_JITAX     NOW_JITAX,                                                      ');       //*현근무지징수소득세*/
              Sql.Add('        A.NOW_JSTAX     NOW_JSTAX,                                                      ');       //*현근무지징수농어촌특별세*/
              Sql.Add('        A.NOW_JRTAX     NOW_JRTAX,                                                      ');       //*현근무지징수주민세*/
              Sql.Add('        A.PRE_JITAX     PRE_JITAX,                                                      ');       //*전근무지징수소득세*/
              Sql.Add('        A.PRE_JSTAX     PRE_JSTAX,                                                      ');       //*전근무지징수농어촌특별세*/
              Sql.Add('        A.PRE_JRTAX     PRE_JRTAX,                                                      ');       //*전근무지징수주민세*/
              Sql.Add('        A.GAP_JITAX     GAP_JITAX,                                                      ');       //*차감징수소득세*/
              Sql.Add('        A.GAP_JSTAX     GAP_JSTAX,                                                      ');       //*차감징수농어촌특별세*/
              Sql.Add('        A.GAP_JRTAX     GAP_JRTAX,                                                      ');       //*차감징수주민세*/
              Sql.Add('        A.LST_SAL       LST_SAL,                                                        ');       //*최종월정급여*/
              Sql.Add('        A.SPARE1        SPARE1,                                                         ');       //*예비1*/
              Sql.Add('        A.SPARE2        SPARE2,                                                         ');       //*예비2*/
              Sql.Add('        A.EDIT_DT       EDIT_DT,                                                        ');       //*수정일*/
              Sql.Add('        A.EDIT_ID       EDIT_ID                                                         ');
*)              
              Sql.Add(' from GBYRADJT A,                                                                       ');
              //*조회일자 이전에서 가장 최신의 정산일자 가져오기*/
              Sql.Add('        (select                                                                          ');
              Sql.Add('                                ID,                                                     ');
              Sql.Add('                max(ADJMT_DT)   ADJMT_DT                                                ');
              Sql.Add('         from GBYRADJT                                                                  ');
              Sql.Add('        where ID = isnull(ltrim(rtrim('''+ed_id.Text+''')),ID)                          ');
              Sql.Add('          and ADJMT_DT >= case ltrim(rtrim('''+sDate+''')) when null then ADJMT_DT                 ');
              Sql.Add('          else convert(char(4),convert(numeric,substring('''+sDate+''',1,4)) - 1) || ''0101'' end    ');
              Sql.Add('          and ADJMT_DT <= isnull(ltrim(rtrim('''+sDate+''')),ADJMT_DT)                             ');
              Sql.Add('        group by ID) B                                                                  ');
              Sql.Add('where A.ID = B.ID                                                                       ');
              Sql.Add('  and A.ADJMT_DT = B.ADJMT_DT                                                           ');
              Sql.Add('order by A.ADJMT_DT, A.ID                                                               ');
              Memo1.Text := Sql.text;
              Open;
          end;
    Finally
          GASPLHS.Hide;
          GASPLHS.Free;
    end;

    // 정산일자에 맞는 자료인지 판단
    if CDSet1.RecordCount < 1 then
    begin
      nCase := 3;
      //prColor(3);
    end
    else
    begin
      if CDSet1ADJMT_DT.AsString = sDate Then
      begin
        nCase := 1;
        //prColor(1);
      end
      else
      begin
        nCase := 2;
        //prColor(2);
      end;
    end;

    // bRecord = False이면 마스터테이블에서 기본 자료를 가져온다
    if nCase in [2, 3] then
    begin
      {인사&급여마스터 데이터 확인}
      CDSet_Comm_Open_Procedure(Trim(ed_Id.Text));


      if GBDMS.CDSet_Comm.RecordCount < 1 then {인사&급여마스터에 데이터가 없다면}
      begin
        MessageDlg('개인번호'+ed_Id.Text+'는 인사&급여 기본 정보에 자료가 없습니다.'
                   +#13+'확인하십시요!',
                   mtInformation, [mbOK],0);
        prEnabled(False);
        ed_ID.SelectAll;
        ed_ID.SetFocus;
        exit;
      end;

      if nCase = 2 Then
        CDSet1.Edit
      else
        CDSet1.Append;

      CDSet1NM.Value := GBDMS.CDSet_CommNM.Value; {성명}
      CDSet1SSN.Value := GBDMS.CDSet_CommSSN.Value; {주민번호}
      CDSet1JOBTYPE_CD.Value := GBDMS.CDSet_CommJOBTYPE_CD.Value; {직종}
      CDSet1JOBTYPE1_CD.Value := GBDMS.CDSet_CommJOBTYPE1_CD.Value; {직종구분}
      CDSet1POSRK_CD.Value := GBDMS.CDSet_CommPOSRK_CD.Value; {직급}
      CDSet1NEW_PYSTEP.Value := GBDMS.CDSet_CommNEW_PYSTEP.Value; {호봉}
      CDSet1OLD_PYSTEP.Value := GBDMS.CDSet_CommOLD_PYSTEP.Value; {구호봉}
      CDSet1CU_DUTY_CD.Value := GBDMS.CDSet_CommCU_DUTY_CD.Value; {직책}
      CDSet1COST_UNT_CD.Value := GBDMS.CDSet_CommCOST_UNT_CD.Value; {책임회계}
      CDSet1IN_HOSPI_DT.Value := GBDMS.CDSet_CommIN_HOSPI_DT.Value; {입사일자}

      if nCase = 3 Then
      begin
        CDSet1ADDR_ZIP.Value := GBDMS.CDSet_CommADDR_ZIP.Value; {우편번호}
        CDSet1ADDR2.Value := GBDMS.CDSet_CommADDR2.Value; {주소(시구동)}
        CDSet1ADDR.Value := GBDMS.CDSet_CommADDR.Value; {주소(번지)}


        with RQuery2 do
        begin
            Sql.Clear;
            Sql.Add('SELECT  SUM(CASE FAMLY_CD WHEN ''02'' THEN 0 WHEN ''07'' THEN 0 WHEN ''01'' THEN 0 ELSE (CASE MONY_DSC_YN WHEN ''Y'' THEN 1 ELSE 0 END) END) MONY_DSC_YN, ');
            Sql.Add('SUM(CASE FSPRT_YN    WHEN ''Y'' THEN 1 ELSE 0 END) FSPRT_YN,  ');
            Sql.Add('SUM(CASE OLD_SPRT_YN WHEN ''Y'' THEN 1 ELSE 0 END) OLD_SPRT_YN,  ');
            Sql.Add('SUM(CASE CRIPPLE_YN  WHEN ''Y'' THEN 1 ELSE 0 END) CRIPPLE_YN,      ');
            Sql.Add('SUM(CASE INS_CRDNO   WHEN ''Y'' THEN 1 ELSE 0 END) INS_CRDNO ,    ');
            Sql.Add('SUM(CASE MONY_DSC_YN WHEN ''Y'' THEN (CASE FAMLY_CD WHEN ''02'' THEN 1 WHEN ''07'' THEN 1 ELSE 0 END) ELSE 0 END) SPSE ');
            Sql.Add('FROM GAFAMLYT                                            ');
            Sql.Add('WHERE ID = ' + '''' + Trim(ed_Id.Text) + '''      ');
            Open;
            CDSet1DTAX_SPRT.Value  := Fields[0].AsInteger;
            CDSet1ROLD_SPRT.Value  := Fields[1].AsInteger;
            CDSet1ROLD_SPRT2.Value := Fields[2].AsInteger;
            CDSet1CRIPPLE.Value    := Fields[3].AsInteger;
            CDSet1BRNGUP.Value     := IntToStr(Fields[4].AsInteger);
            if Fields[5].AsInteger > 0 then
                CDSet1SPSE.Value  := '1'
            else
                CDSet1SPSE.Value  := '0';
        end;
        //CDSet1SPSE.Value := GBDMS.CDSet_CommSPSE.Value; {배우자}
        //CDSet1DTAX_SPRT.Value := GBDMS.CDSet_CommDTAX_SPRT.Value; {세공제부양가족}
        //CDSet1SPRT.Value := GBDMS.CDSet_CommSPRT.Value; {부양가족}
        //CDSet1ROLD_SPRT.Value := GBDMS.CDSet_CommROLD_SPRT.Value; {경로부양}
        //CDSet1ROLD_SPRT2.Value := 0;
        //CDSet1CRIPPLE.Value := GBDMS.CDSet_CommCRIPPLE.Value; {장애자}
        CDSet1F_HUSEH.Value := GBDMS.CDSet_CommF_HUSEH.Value; {여자세대주}
        //CDSet1BRNGUP.Value := GBDMS.CDSet_CommNO_HOUSE.Value; {자녀양육 <- (급여기본:무주택)}

        CDSet1WOMAN_D_CLS.Value := GBDMS.CDSet_CommDINCME_D.Value; {부녀자공제 <- (급여기본:맞벌이)}
        
      end;
  end;

  {공제내역 가져오기}
  With CDset2 do
  begin
    Active := False;
    Sql.Clear;

    if nCase in [1, 2] Then
    begin
      {Table의 년말정산년도와 입력한 정산년도가 같아야만 공제내역을 가져옴}
      if Copy(CDSet1ADJMT_DT.AsString,1,4) = Copy(sDate,1,4) Then
      begin
        sId := ed_id.Text;
        sADJMT_YR := Copy(sDate,1,4);
      end
      else
      begin
        sId := 'x';
        sADJMT_YR := 'x';
      end;
    end
    else
    begin
      sId := 'x';
      sADJMT_YR := 'x';
    end;

    Sql.Add(' SELECT * FROM  GBYRGJDT          ');
    Sql.Add('WHERE ID = ISNULL(LTRIM(RTRIM(''' + Trim(sID) + ''')),ID)      ');
    Sql.Add(' AND  ADJMT_YR = '''+sADJMT_YR+'''                         ');

    Active := True;
    Open_CDSet_Procedure;
    
    GBMOSALT_Open_Data(Trim(ed_Id.Text),Copy(sDate,1,4));
    ne_sMedins.Value :=  UpdateQuery.Fields[1].AsFloat;
    ne_sGoyamt.Value :=  UpdateQuery.Fields[2].AsFloat;
    ne_sGibup2.Value :=  UpdateQuery.Fields[0].AsFloat;

    if CDSetF_Ownr_Procedure(Trim(dbed_SSN.Text)) = '' then
    begin
      InsertInto_Ownr_Data(ed_ID.Text, dbed_NM.Text,dbed_SSN.Text,'01');
    end;
    CDSetF_Open_Procedure(Trim(ed_id.Text));
  end;
  Screen.Cursor := crArrow;
  
  if CDSet1.FieldByName('BROTH_CLS').AsString   = '1' then
      CheckBox4.Checked := True
  else
      CheckBox4.Checked := False;
  if CDSet1.FieldByName('F_HUSEH').AsString     = '1' then
      CheckBox5.Checked := True
  ELSE
      CheckBox5.Checked := False;

  CardData_Open_Procedure;

  {우편번호가 입력되어 있지 않으면 우편번호 입력하는 곳으로,
   있으면 공제 입력하는 곳으로}
  if (Length(CDSet1ADDR_ZIP.AsString) = 0) or (Length(CDSet1ADDR2.AsString) = 0) Then
    dbed_ZIP.SetFocus
  else
    SelectNext(grbx_Human as TWinControl, True, True);
end;




procedure TGB5200S.InsertInto_Ownr_Data(ID,NM,SSN,CD_CLS : String);
begin
  with UpdateQuery do
  begin
    Sql.Clear;
    Sql.Add('INSERT INTO GAFAMLYT (ID,SSN,FAMLY_NM,FAMLY_CD,EDIT_DTE,EDIT_ID) VALUES (');
    Sql.Add(' '  + '''' + Trim(ID) + ''', ');
    Sql.Add(' '  + '''' + Trim(SSN) + ''', ');
    Sql.Add(' '  + '''' + Trim(NM) + ''', ');
    Sql.Add(' '  + '''' + Trim(CD_CLS) + ''', ');
    Sql.Add(' convert(char(8),getdate(),112),   ');
    Sql.Add(' ''' + s_UserId +''')              ');
    ExecSql;
  end;
end;


procedure TGB5200S.bbt_DeleteClick(Sender: TObject);
begin
  if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
  begin
    {년말정산 자료 삭제}
    rv := gba_del_GBYRADJT(ed_ID.Text,DateToStr2(dtp_DT.DateTime));
    {공제내역 자료 삭제}
    rv := gba_del_GBYRGJDT(ed_ID.Text,Copy(DateToStr2(dtp_DT.DateTime),1,4));
    {신용카드 자료 삭제}
    //rv := gba_del_GBYCREDT(DateToStr2(dtp_DT.DateTime),ed_ID.Text);

    prEnabled(False);
    ed_ID.Text := '';

    ed_ID.SetFocus;
  end;
end;

procedure TGB5200S.bbt_SaveClick(Sender: TObject);
var
  Marr_Value,Moving_Value,Dead_Value,Other_Value,MOther_Value : String;
begin
  if ( Length( CDSet1ADDR_ZIP.Value ) = 0 ) then
  begin
    if MessageDlg('우편번호를 입력하지 않았습니다. 저장하시겠습니까?',
                   mtWarning, [mbYes,mbNo], 0 ) = mrNo then
      Exit;
  end;

  if MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,[mbYes,mbNo],0) = mrYes Then
  begin
    Screen.Cursor := crSQLWait;
    Marr_Value := '0';
    Moving_Value := '0';
    Dead_Value  := '0';
    Other_Value := '0';
    MOther_Value:= '0';
    if CheckBox1.Checked then Marr_Value := '1';
    if CheckBox2.Checked then Moving_Value := '1';
    if CheckBox3.Checked then Dead_Value := '1';
    if CheckBox4.Checked then Other_Value := '1';
    if CDSet1.State in [DsEdit,DsInsert] then CDSet1.Post;
(*
    if CheckBox5.Checked then
    begin
      CDSet1.Edit;
      CDSet1.FieldByName('F_HUSEH').AsString := '1';
      CDSet1.Post;
    end
    else
    begin
      CDSet1.Edit;
      CDSet1.FieldByName('F_HUSEH').AsString := '0';
      CDSet1.Post;
    end;
*)

    {년말정산 기존자료 삭제 후 저장}
    rv := gba_del_GBYRADJT(ed_ID.Text,DateToStr2(dtp_DT.DateTime));
    rv := gba_ins_GBYRADJT(ed_ID.Text,DateToStr2(dtp_DT.DateTime),CDSet1JOBTYPE_CD.Value,
                           CDSet1NM.Value,CDSet1SSN.Value,CDSet1JOBTYPE1_CD.Value,
                           CDSet1POSRK_CD.Value,CDSet1NEW_PYSTEP.Value,CDSet1OLD_PYSTEP.Value,
                           CDSet1CU_DUTY_CD.Value,CDSet1COST_UNT_CD.Value,CDSet1ADDR_ZIP.Value,
                           CDSet1ADDR2.Value,CDSet1ADDR.Value,CDSet1IN_HOSPI_DT.Value,
                           CDSet1SPSE.Value,CDSet1DTAX_SPRT.Value,CDSet1SPRT.Value,
                           CDSet1ROLD_SPRT.Value,CDSet1CRIPPLE.Value,CDSet1F_HUSEH.Value,
                           CDSet1BRNGUP.Value,s_UserId,CDSet1WOMAN_D_CLS.Value,CDSet1ROLD_SPRT2.Value,
                           CDSet1HOME_TEL.Value,CDSet1HAND_TEL.Value,CDSet1OFC_TEL.Value,Other_Value,CDSet1BB_TEL.Value);


    {공제내역 기존자료 삭제 후 저장}
    rv := gba_del_GBYRGJDT(ed_ID.Text,Copy(DateToStr2(dtp_DT.DateTime),1,4));
    rv := gba_ins_GBYRGJDT(ed_ID.Text,
                           Copy(DateToStr2(dtp_DT.DateTime),1,4),
                           CDSet1JOBTYPE_CD.Value,
                           CDSet1NM.Value,
                           CDSet1SSN.Value,
                           CDSet1JOBTYPE1_CD.Value,
                           CDSet1POSRK_CD.Value,
                           CDSet1NEW_PYSTEP.Value,
                           CDSet1OLD_PYSTEP.Value,
                           CDSet1CU_DUTY_CD.Value,
                           CDSet1COST_UNT_CD.Value,
                           CDSet1IN_HOSPI_DT.Value,

                           ne_sMedins.Value,           //INS_MONY2
                           ne_sGoyamt.Value,           //INS_MONY3    
                           ne_sEtcins.Value,           //INS_MONY4    
                           ne_sHndamt.Value,           //INS_MONY5    
                           NumEdit10.Value,            //CARE_COST    
                           ne_sMedamt.Value,           //CARE_COST2   
                           ne_sOldmed.Value,           //CARE_COST4   
                           ne_sHmedin.Value,           //CARE_COST3   
                           ne_sEdamt1.Value,           //EDU_COST     
                           ne_sHsaves.Value,           //EDU_COST2    
                           ne_sEdamt2.Value,           //EDU_COST3    
                           ne_sHrepay.Value  ,         //EDU_COST4    
                           NumEdit9.Value,             //EDU_COST5    
                           ne_sHgum24.Value,           //DONAT_MONY   
                           ne_sHusija.Value,           //PRIVT_DONA   
                           ne_sGibup1.Value,           //ALL_DONA     
                           ne_sGibup2.Value,           //NPEN_INS2    
                           ne_sGibup4.Value,           //CREDITCARD   
                           ne_sComamt.Value,           //CREDITCARD2  
                           ne_sPeramt.Value,           //CREDITCARD3  
                           ne_sVended.Value  ,         //CREDITCARD4  
                           NumEdit20.Value  ,          //HOUSE_FUND
                           NumEdit21.Value  ,          //HOUSE_FUND2
                           NumEdit1.Value  ,           //HOUSE_FUND3
                           NumEdit4.Value ,            //HOUSE_FUND4
                           NumEdit2.Value  ,           //HOUSE_FUND5
                           NumEdit5.Value  ,           //PSN_PEN
                           NumEdit7.Value ,            //PSN_PEN2
                           NumEdit6.Value  ,           //MOVE_PSN     
                           NumEdit8.Value ,            //VENTURE_FUND2
                           NumEdit12.Text ,            //SMALL_CNT    
                           NumEdit13.Text ,            //MIDDLE_CNT   
                           NumEdit14.Text ,            //UNI_CNT      
                           NumEdit15.Value ,           //GOVE_DONA    
                           Marr_Value     ,            //MARRY_CLS    
                           Moving_Value   ,            //HMMV_CLS     
                           Dead_Value     ,            //DEAD_CLS     
                           NumEdit22.Value ,           //HOUSE_FUND6
                           NumEdit23.Value             //HOUSE_FUND7  
                            );

(*
    QRLabel169.Caption := FormatFloat('###,###',NumEdit20.Value);
    QRLabel170.Caption := FormatFloat('###,###',NumEdit21.Value);
    QRLabel171.Caption := FormatFloat('###,###',NumEdit1.Value);
    QRLabel172.Caption := FormatFloat('###,###',NumEdit4.Value);
    QRLabel173.Caption := FormatFloat('###,###',NumEdit2.Value);
    QRLabel174.Caption := FormatFloat('###,###',NumEdit22.Value);
    QRLabel175.Caption := FormatFloat('###,###',NumEdit23.Value);

    rv := gba_ins_GBYRGJDT(ed_ID.Text,Copy(DateToStr2(dtp_DT.DateTime),1,4),CDSet1JOBTYPE_CD.Value,
                           CDSet1NM.Value,CDSet1SSN.Value,CDSet1JOBTYPE1_CD.Value,
                           CDSet1POSRK_CD.Value,CDSet1NEW_PYSTEP.Value,CDSet1OLD_PYSTEP.Value,
                           CDSet1CU_DUTY_CD.Value,CDSet1COST_UNT_CD.Value,CDSet1IN_HOSPI_DT.Value,
                           CDSet2INS_MONY.Value,CDSet2CARE_COST.Value,CDSet2ROLD_CARE.Value,
                           CDSet2EDU_COST.Value,CDSet2HOUSE_FUND.Value,CDSet2DONAT_MONY.Value,
                           CDSet2PRIVT_DONA.Value,CDSet2ALL_DONA.Value,CDSet2PSN_PEN.Value,
                           CDSet2FUND_OUTGO.Value,CDSet2STOCK_SVG.Value,CDSet2NOTSLD_HSE.Value,
                           s_UserId, CDSet2CREDITCARD.Value);
*)
    //memo1.Text := aa;
    Screen.Cursor := crArrow;
    Timer1.Enabled := True;
    {저장된 내역을 다시 읽어옴}
    bbt_QueryClick(Sender);
  end;

  ed_ID.SelectAll;
  ed_ID.SetFocus;
end;

procedure TGB5200S.sbt_ViewClick(Sender: TObject);
begin
  GB5202S := TGB5202S.Create(Application);
  GB5202S.ShowModal;
//  if Length(ed_ID.Text) = 5 Then
//    bbt_QueryClick(Sender);
end;

procedure TGB5200S.ed_IDChange(Sender: TObject);
begin
  prEnabled(False);
end;

procedure TGB5200S.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
    bbt_QueryClick(Sender);
end;

procedure TGB5200S.dbed_ZIPKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
  begin
    CDSet1.Edit;

    if (Length(dbed_ZIP.Text) > 0) and (Length(dbed_ZIP.Text) < 6) Then
    begin
      ShowMessage('우편번호를 정확히 입력하여 주십시요!');
      CDSet1ADDR2.Value := '';
      dbed_ZIP.SelectAll;
      dbed_ZIP.SetFocus;
      exit;
    end;

    {아무것도 입력하지 않았으면 이름으로 검색하는 곳으로}
    if Length(dbed_ZIP.Text) = 0 Then
    begin
      SelectNext(ActiveControl as TWinControl, True, True );
      exit;
    end;
    GBDMS.ZipCode_Open_Procedure('',Trim(dbed_ZIP.Text));

    if GBDMS.CDSet_Zip.RecordCount < 1 Then
    begin
      ShowMessage('해당 우편번호가 존재하지 않습니다!');
      CDSet1ADDR2.Value := '';
      dbed_ZIP.SelectAll;
      dbed_ZIP.SetFocus;
      exit;
    end;

    CDSet1ADDR_ZIP.Value := GBDMS.CDSet_ZipZIPCODE.Value;
    CDSet1ADDR2.Value := GBDMS.CDSet_ZipZIPNM.Value;

    dbed_ADDR.SetFocus;
  end;
end;

procedure TGB5200S.ed_TownKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
  begin
    if Length(ed_Town.Text) = 0 Then
      SelectNext(ActiveControl as TWinControl, True, True)
    else
    begin
      GBDMS.ZipCode_Open_Procedure(Trim(ed_Town.Text), '');
      {우편번호 및 주소 가져오기 - Form 실행}
      GB5201S := TGB5201S.Create(Application);
      GB5201S.ShowModal;

      if GBDMS.CDSet_Zip.Active = True Then
      begin
        CDSet1.Edit;
        CDSet1ADDR_ZIP.Value := GBDMS.CDSet_ZipZIPCODE.Value;
        CDSet1ADDR2.Value := GBDMS.CDSet_ZipZIPNM.Value;

        ed_Town.Text := '';
        dbed_ADDR.SetFocus;
      end;
    end;
  end;
end;

procedure TGB5200S.Timer1Timer(Sender: TObject);
begin
  pn_Save.Visible := True;

  if Timer1.Interval = 1000 Then
  begin
    pn_Save.Visible := False;
    Timer1.Enabled := False;
    Timer1.Interval := 1;
  end
  else
    Timer1.Interval := 1000;
end;

procedure TGB5200S.CDSet1SSNChange(Sender: TField);
begin
  if Length(CDSet1SSN.AsString) <> 13 Then
  begin
    ShowMessage('주민등록번호를 정확히 입력하여 주십시요!');
    dbed_SSN.SelectAll;
    dbed_SSN.SetFocus;
  end;
end;

procedure TGB5200S.prEnabled(bYN:Boolean);
begin
  if bYN = True Then
  begin
    if CDSet1.Active = False Then CDSet1.Active := True;
    if CDSet2.Active = False Then CDSet2.Active := True;
    if CDSetF.Active = False Then CDSetF.Active := True;
    bbt_Delete.Enabled := True;
    bbt_Save.Enabled := True;
    ed_Town.Enabled := True;
  end
  else
  begin
    CDSet1.Active := False;
    CDSet2.Active := False;
    CDSetF.Active := False;
    CDSet_WK.Active := False;
    //bbt_Delete.Enabled := False;
    //bbt_Save.Enabled := False;
    ed_Town.Text := '';
    //ed_Town.Enabled := False;
  end;
end;

procedure TGB5200S.prColor(iCase:Integer);
var
  iColor : Integer;
begin
  case iCase of
    1 : iColor := clBlack;
    2 : iColor := clPurple;
    3 : iColor := clNavy;
  end;

  dbed_ZIP.Font.Color         := iColor;    {우편번호}
  dbed_ADDR.Font.Color        := iColor;   {주소(번지)}
  dbed_Spse.Font.Color        := iColor;     {인적공제}
  dbed_Dtax_Sprt.Font.Color   := iColor;     {.}
  dbed_Rold_Sprt.Font.Color   := iColor;     {.}
  dbed_Cripple.Font.Color     := iColor;     {.}
  dbed_F_Huseh.Font.Color     := iColor;     {.}
  dbed_Woman_D_Cls.Font.Color := iColor;     {.}
  dbed_Brngup.Font.Color      := iColor;     {.}
end;

procedure TGB5200S.dbed_SpseKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key >= '0') and (Key <= '9') Then
  begin
    CDSet1.Edit;
    (Sender as TDBEdit).Text := Key;
    SelectNext(ActiveControl as TWinControl, True, True );
  end;
end;

procedure TGB5200S.ed_NmKeyPress(Sender: TObject; var Key: Char);
begin
 if (Key = #13) and (Length(Trim(ed_NM.Text)) > 0) then
  begin
    GB1112S := TGB1112S.Create(Self);
    Try
         GASPLHS := TGASPLHS.create(Application);
         GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
         GASPLHS.Show;
         GASPLHS.Refresh;
         GB1112S := TGB1112S.Create(Application);
         with GB1112S.CDSetnm do
         begin
               Sql.Clear;
               Sql.Add(' SELECT * FROM GAINSAMT ');
               Sql.Add(' WHERE NM LIKE ' + '''' + Trim(ed_Nm.Text) + '%'' ');
               Open;
         end;
    finally
         GASPLHS.Hide;
         GASPLHS.Free;
    end;

    if GB1112S.CDSetnm.IsEmpty then
    begin
      ShowMessage('조회하고자 하는 직원명과 같은 이름의 자료가 '+#13+
                  '인사마스터에 없습니다 !');
      GB1112S.Free;
      Exit;
    end;

    // 동명이인이 없고 한명뿐이라면 바로 화면에 띄운다.
    if ( GB1112S.CDSetnm.RecordCount = 1 ) then
    begin
      ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
      ed_Nm.Text := GB1112S.CDSetnmNM.Value;
      bbt_QueryClick(Sender);
      GB1112S.Free;
      Exit;
    end;

    //동명이인이 있을 경우 화면을 띄운다
    if GB1112S.ShowModal = mrOk then
    begin
      ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
      ed_Nm.Text := GB1112S.CDSetnmNM.Value;
      bbt_QueryClick(Sender);
    end;
    GB1112S.Free;
  end;
end;

procedure TGB5200S.dbed_B12KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
  begin
    SelectNext(ActiveControl as TWinControl, True, True );
    bbt_SaveClick(Sender);
  end;
end;

function gba_del_GBYRADJT(ID_i,ADJMT_DT_i:String):Integer;
var
  wADOQuery : TADOQuery;
  wRc : Integer;
begin

  wADOQuery := TADOQuery.Create(Application);
  wADOQuery.Connection := GBDMS.ADOConnection1;
  wRc := begin_work(wADOQuery);

  With wADOQuery do
  begin
    try
      Close;
      Sql.Clear;
      Sql.Add('DELETE GBYRADJT                    ');
      Sql.Add('WHERE ID     = ''' + Trim(ID_i) + '''        ');
      Sql.Add('  AND ADJMT_DT = ''' +Trim(ADJMT_DT_i) + ''' ');
      ExecSql;
    except
        on E: Exception do
        begin
           wRc := rollback_work(wADOQuery);
           wADOQuery.Destroy;
           ShowMessage('GBYRADJT DELETE ERROR' +#13#10+ '[' + E.Message + ']');
           Exit;
        end;
    end;
    wRc := commit_work(wADOQuery);
    wADOQuery.Destroy;
  end;
end;

function gba_ins_GBYRADJT(ID             : String;
                          ADJMT_DT       : String;
                          JOBTYPE_CD     : String;
                          NM             : String;
                          SSN            : String;
                          JOBTYPE1_CD    : String;
                          POSRK_CD       : String;
                          NEW_PYSTEP     : String;
                          OLD_PYSTEP     : String;
                          CU_DUTY_CD     : String;
                          COST_UNT_CD    : String;
                          ADDR_ZIP       : String;
                          ADDR2          : String;
                          ADDR           : String;
                          IN_HOSPI_DT    : String;
                          SPSE           : String;
                          DTAX_SPRT      : Integer;
                          SPRT           : Integer;
                          ROLD_SPRT      : Integer;
                          CRIPPLE        : Integer;
                          F_HUSEH        : String;
                          BRNGUP         : String;
                          EDIT_ID        : String;
                          WOMAN_D_CLS    : String;
                          ROLD_SPRT2     : Integer;
                          HOME_TEL       : String;
                          HAND_TEL       : String;
                          OFC_TEL        : String;
                          BROTH_CLS      : String;
                          BB_TEL         : String):Integer;
var
  wADOQuery : TADOQuery;
  wRc : Integer;
begin

  wADOQuery := TADOQuery.Create(Application);
  wADOQuery.Connection := GBDMS.ADOConnection1;
  wRc := begin_work(wADOQuery);

  With wADOQuery do
  begin
    try
      Close;
      Sql.Clear;

      Sql.Add('insert into GBYRADJT                           ');
      Sql.Add('                (                              ');
      Sql.Add('                ID,                            ');
      Sql.Add('                ADJMT_DT,                      ');
      Sql.Add('                JOBTYPE_CD,                    ');
      Sql.Add('                NM,                            ');
      Sql.Add('                SSN,                           ');
      Sql.Add('                JOBTYPE1_CD,                   ');
      Sql.Add('                POSRK_CD,                      ');
      Sql.Add('                NEW_PYSTEP,                    ');
      Sql.Add('                OLD_PYSTEP,                    ');
      Sql.Add('                CU_DUTY_CD,                    ');
      Sql.Add('                COST_UNT_CD,                   ');
      Sql.Add('                ADDR_ZIP,                      ');
      Sql.Add('                ADDR2,                         ');
      Sql.Add('                ADDR,                          ');
      Sql.Add('                IN_HOSPI_DT,                   ');
      Sql.Add('                SPSE,                          ');
      Sql.Add('                DTAX_SPRT,                     ');
      Sql.Add('                SPRT,                          ');
      Sql.Add('                ROLD_SPRT,                     ');
      Sql.Add('                ROLD_SPRT2,                    ');
      Sql.Add('                CRIPPLE,                       ');
      Sql.Add('                F_HUSEH,                       ');
      Sql.Add('                BRNGUP,                        ');
      Sql.Add('                WOMAN_D_CLS,                   ');
      Sql.Add('                HOME_TEL,                      ');
      Sql.Add('                HAND_TEL,                      ');
      Sql.Add('                OFC_TEL,                       ');
      Sql.Add('                BB_TEL,                        ');
      Sql.Add('                BROTH_CLS,                     ');
      Sql.Add('                EDIT_DT,                       ');
      Sql.Add('                EDIT_ID)                       ');
      Sql.Add('        values  (                              ');
      Sql.Add('                '''+ID                 +''',   ');       //*개인번호*/
      Sql.Add('                '''+ADJMT_DT           +''',   ');       //*정산일자*/
      Sql.Add('                '''+JOBTYPE_CD         +''',   ');       //*직종*/
      Sql.Add('                '''+NM                 +''',   ');       //*성명*/
      Sql.Add('                '''+SSN                +''',   ');       //*주민등록번호*/
      Sql.Add('                '''+JOBTYPE1_CD        +''',   ');       //*직종구분*/
      Sql.Add('                '''+POSRK_CD           +''',   ');       //*직급*/
      Sql.Add('                '''+NEW_PYSTEP         +''',   ');       //*호봉*/
      Sql.Add('                '''+OLD_PYSTEP         +''',   ');       //*구호봉*/
      Sql.Add('                '''+CU_DUTY_CD         +''',   ');       //*직책*/
      Sql.Add('                '''+COST_UNT_CD        +''',   ');       //*책임회계*/
      Sql.Add('                '''+ADDR_ZIP           +''',   ');       //*우편번호*/
      Sql.Add('                '''+ADDR2              +''',   ');       //*시구동*/
      Sql.Add('                '''+ADDR               +''',   ');       //*번지*/
      Sql.Add('                '''+IN_HOSPI_DT        +''',   ');       //*입사일자*/
      Sql.Add('                '''+SPSE               +''',   ');       //*배우자*/
      Sql.Add('                '+IntToStr(DTAX_SPRT)  +'  ,   ');       //*세공제부양가족*/
      Sql.Add('                '+IntToStr(SPRT)       +'  ,   ');       //*부양가족*/
      Sql.Add('                '+IntToStr(ROLD_SPRT)  +'  ,   ');       //*경로부양70이하*/
      Sql.Add('                '+IntToStr(ROLD_SPRT2) +'  ,   ');      //*경로부양 70이상*/
      Sql.Add('                '+IntToStr(CRIPPLE)    +'  ,   ');       //*장애자*/
      Sql.Add('                '''+F_HUSEH            +''',   ');       //*여자세대주(맞벌이)*/
      Sql.Add('                '''+BRNGUP             +''',   ');       //*자녀양육*/
      Sql.Add('                '''+WOMAN_D_CLS        +''',   ');       //*부녀자공제*/
      Sql.Add('                '''+HOME_TEL           +''',   ');       //*여자세대주(맞벌이)*/
      Sql.Add('                '''+HAND_TEL           +''',   ');       //*자녀양육*/
      Sql.Add('                '''+OFC_TEL            +''',   ');       //*부녀자공제*/
      Sql.Add('                '''+BB_TEL             +''',   ');       //*부녀자공제*/
      Sql.Add('                '''+BROTH_CLS          +''',   ');       //*부녀자공제*/
      Sql.Add('                convert(char(8),getdate(),112),   ');
      Sql.Add('                '''+EDIT_ID        +''')              ');
      ExecSql;
    except
        on E: Exception do
        begin
           wRc := rollback_work(wADOQuery);
           wADOQuery.Destroy;
           ShowMessage('GBYRADJT INSERT ERROR' +#13#10+ '[' + E.Message + ']');
           Exit;
        end;
    end;
    wRc := commit_work(wADOQuery);
    wADOQuery.Destroy;
  end;
end;

function gba_del_GBYRGJDT(ID_i,ADJMT_YR_i:String):Integer;
var
  wADOQuery : TADOQuery;
  wRc : Integer;
begin

  wADOQuery := TADOQuery.Create(Application);
  wADOQuery.Connection := GBDMS.ADOConnection1;
  wRc := begin_work(wADOQuery);

  With wADOQuery do
  begin
    try
      Close;
      Sql.Clear;
      Sql.Add('DELETE GBYRGJDT                    ');
      Sql.Add('WHERE ID       = ''' + Trim(ID_i) + '''        ');
      Sql.Add('  AND ADJMT_YR = ''' + Trim(ADJMT_YR_i) + ''' ');
      ExecSql;
    except
        on E: Exception do
        begin
           wRc := rollback_work(wADOQuery);
           wADOQuery.Destroy;
           ShowMessage('GBYRGJDT DELETE ERROR' +#13#10+ '[' + E.Message + ']');
           Exit;
        end;
    end;
    wRc := commit_work(wADOQuery);
    wADOQuery.Destroy;
  end;
end;

function gba_ins_GBYRGJDT(ID             : String;
                          ADJMT_YR       : String;         //*정산년도*/
                          JOBTYPE_CD     : String;         //*직종*/
                          NM             : String;         //*성명*/
                          SSN            : String;         //*주민등록번호*/
                          JOBTYPE1_CD    : String;         //*직종구분*/
                          POSRK_CD       : String;         //*직급*/
                          NEW_PYSTEP     : String;         //*호봉*/
                          OLD_PYSTEP     : String;         //*구호봉*/
                          CU_DUTY_CD     : String;         //*직책*/
                          COST_UNT_CD    : String;         //*책임회계*/
                          IN_HOSPI_DT    : String;         //*입사일자*/

                          INS_MONY2        : Real;           //*건강보험료*/         ne_sMedins.Value,
                          INS_MONY3        : Real;           //*고용보험료*/         ne_sGoyamt.Value,
                          INS_MONY4        : Real;           //*기타보장*/           ne_sEtcins.Value,
                          INS_MONY5        : Real;           //*장애인전용보험*/     ne_sHndamt.Value,
                          CARE_COST        : Real;           //*일반의료비*/         ne_sMedamt.Value,
                          CARE_COST2       : Real;           //*경로의료비*/         ne_sOldmed.Value,
                          CARE_COST4       : Real;           //*장애의료비*/         ne_sHmedin.Value,
                          CARE_COST3       : Real;           //*본인교육비*/         ne_sEdamt1.Value,
                          EDU_COST         : Real;           //*유치원교육*/         ne_sHsaves.Value,
                          EDU_COST2        : Real;           //*초중고교육*/         ne_sEdamt2.Value,
                          EDU_COST3        : Real;           //*대학교육*/           ne_sHrepay.Value,
                          EDU_COST4        : Real;           //*법정기부금*/         ne_sHgum24.Value,
                          EDU_COST5        : Real;           //*지정기부금           ne_sHusija.Value,
                          DONAT_MONY       : Real;           //*특례기부금           ne_sGibup1.Value,
                          PRIVT_DONA       : Real;           //*국민연금             ne_sGibup2.Value,
                          ALL_DONA         : Real;           //*신용카드사용         ne_sGibup4.Value,
                          NPEN_INS2        : Real;           //*직불카드             ne_sComamt.Value,
                          CREDITCARD       : Real;           //*지로                 ne_sPeramt.Value,
                          CREDITCARD2      : Real;           //*현금영수증           ne_sVended.Value,
                          CREDITCARD3      : Real;           //*주택마련저축         NumEdit1.Value  ,
                          CREDITCARD4      : Real;           //*주택취득차입금       NumEdit2.Value  ,
                          HOUSE_FUND       : Real;           //*주택임차차입금       NumEdit3.Value  ,
                          HOUSE_FUND2      : Real;           //*주택취득차2003       NumEdit4.Value  ,
                          HOUSE_FUND3      : Real;           //*주택취득차2004       NumEdit11.Value ,
                          HOUSE_FUND4      : Real;           //*연금저축불입액       NumEdit7.Value  ,
                          HOUSE_FUND5      : Real;           //*주택취득차입금       NumEdit6.Value  ,
                          PSN_PEN          : Real;           //*본인의료비           NumEdit10.Value ,
                          PSN_PEN2         : Real;           //*개인연금             NumEdit9.Value  ,
                          MOVE_PSN         : Real;            //*개인연금            NumEdit5.Value  ,
                          VENTURE_FUND2    : Real;            //*투자조합             NumEdit8.Value
                          SMALL_CNT        : String;          //*초중고인원
                          MIDDLE_CNT       : String;          //*중고학비인원
                          UNI_CNT          : String;          //*대학학비인원
                          GOVE_DONA        : Real;             //*정치자금
                          MARRY_CLS        : String;          //*혼인여부
                          HMMV_CLS         : String;          //*이사여부
                          DEAD_CLS         : String;           //*장례여부
                          HOUSE_FUND6      : Real;            //*개인연금            NumEdit5.Value  ,
                          HOUSE_FUND7      : Real             //*투자조합             NumEdit8.Value
                          ) :Integer;       //*신용카드*/

var
  wADOQuery : TADOQuery;
  wRc : Integer;
begin

  wADOQuery := TADOQuery.Create(Application);
  wADOQuery.Connection := GBDMS.ADOConnection1;
  wRc := begin_work(wADOQuery);

  With wADOQuery do
  begin
    try
      Close;
      Sql.Clear;

      Sql.Add('insert into GBYRGJDT        ');
      Sql.Add('(ID             ,  ');     //*개인번호*/
      Sql.Add('     ADJMT_YR       ,  ');     //*정산년도*/
      Sql.Add('     JOBTYPE_CD     ,  ');     //*직종*/
      Sql.Add('     NM             ,  ');     //*성명*/
      Sql.Add('     SSN            ,  ');     //*주민등록번호*/
      Sql.Add('     JOBTYPE1_CD    ,  ');     //*직종구분*/
      Sql.Add('     POSRK_CD       ,  ');     //*직급*/
      Sql.Add('     NEW_PYSTEP     ,  ');     //*호봉*/
      Sql.Add('     OLD_PYSTEP     ,  ');     //*구호봉*/
      Sql.Add('     CU_DUTY_CD     ,  ');     //*직책*/
      Sql.Add('     COST_UNT_CD    ,  ');     //*책임회계*/
      Sql.Add('     IN_HOSPI_DT    ,  ');     //*입사일자*/
                    
      Sql.Add('     INS_MONY2    ,  ');     //*보험료*/                 
      Sql.Add('     INS_MONY3    ,  ');     //*의료비*/                 
      Sql.Add('     INS_MONY4    ,  ');     //*경로의료비*/             
      Sql.Add('     INS_MONY5    ,  ');     //*교육비*/                 
      Sql.Add('     CARE_COST    ,  ');                                 
      Sql.Add('     CARE_COST2   ,  ');     //*주택자금*/               
      Sql.Add('     CARE_COST4   ,  ');     //*기부금*/                 
      Sql.Add('     CARE_COST3   ,  ');     //*사립기부금*/             
      Sql.Add('     EDU_COST     ,  ');     //*전액기부금*/             
      Sql.Add('     EDU_COST2    ,  ');     //*개인연금*/               
      Sql.Add('     EDU_COST3    ,  ');     //*기금출연금*/             
      Sql.Add('     EDU_COST4    ,  ');     //*주식저축*/               
      Sql.Add('     EDU_COST5    ,  ');     //*주식저축*/               
      Sql.Add('     DONAT_MONY   ,  ');
      Sql.Add('     PRIVT_DONA   ,  ');     //*신용카드*/
      Sql.Add('     ALL_DONA     ,  ');     //*신용카드*/               
      Sql.Add('     NPEN_INS2    ,  ');     //*신용카드*/               
      Sql.Add('     CREDITCARD   ,  ');     //*신용카드*/               
      Sql.Add('     CREDITCARD2  ,  ');     //*신용카드*/               
      Sql.Add('     CREDITCARD3  ,  ');     //*신용카드*/               
      Sql.Add('     CREDITCARD4  ,  ');     //*신용카드*/               
      Sql.Add('     HOUSE_FUND   ,  ');     //*신용카드*/               
      Sql.Add('     HOUSE_FUND2  ,  ');     //*신용카드*/               
      Sql.Add('     HOUSE_FUND3  ,  ');     //*신용카드*/
      Sql.Add('     HOUSE_FUND4  ,  ');     //*신용카드*/
      Sql.Add('     HOUSE_FUND5  ,  ');

      Sql.Add('     PSN_PEN      ,  ');     //*주식저축*/
      Sql.Add('     PSN_PEN2     ,  ');     //*신용카드*/
      Sql.Add('     MOVE_PSN     ,  ');     //*신용카드*/
      Sql.Add('     VENTURE_FUND2   ,  ');     //*주식저축*/
      Sql.Add('     SMALL_CNT       ,  ');     //*주식저축*/
      Sql.Add('     MIDDLE_CNT      ,  ');     //*주식저축*/
      Sql.Add('     UNI_CNT         ,  ');     //*주식저축*/
      Sql.Add('     GOVE_DONA       ,  ');  //정치자금
      Sql.Add('     MARRY_CLS       ,  ');     //*주식저축*/
      Sql.Add('     HMMV_CLS        ,  ');     //*주식저축*/
      Sql.Add('     DEAD_CLS        ,  ');  //정치자금
      Sql.Add('     HOUSE_FUND6     ,  ');     //*신용카드*/
      Sql.Add('     HOUSE_FUND7     ,  ');

      Sql.Add('     EDIT_DT         ,  ');
      Sql.Add('     EDIT_ID         )  ');     //*신용카드*/

      Sql.Add('        values  (                                 ');
      Sql.Add('                '''+ID         +''' ,           ');           //*개인번호*/
      Sql.Add('                '''+ADJMT_YR   +''' ,           ');           //*정산년도*/
      Sql.Add('                '''+JOBTYPE_CD +''' ,           ');           //*직종*/
      Sql.Add('                '''+NM         +''' ,           ');           //*성명*/
      Sql.Add('                '''+SSN        +''' ,           ');           //*주민등록번호*/
      Sql.Add('                '''+JOBTYPE1_CD+''' ,           ');           //*직종구분*/
      Sql.Add('                '''+POSRK_CD   +''' ,           ');           //*직급*/
      Sql.Add('                '''+NEW_PYSTEP +''' ,           ');           //*호봉*/
      Sql.Add('                '''+OLD_PYSTEP +''' ,           ');           //*구호봉*/
      Sql.Add('                '''+CU_DUTY_CD +''' ,           ');           //*직책*/
      Sql.Add('                '''+COST_UNT_CD+''' ,           ');           //*책임회계*/
      Sql.Add('                '''+IN_HOSPI_DT+''' ,           ');           //*입사일자*/

      Sql.Add('                '+FloatToStr(INS_MONY2  )+',       ');           //*보험료*/
      Sql.Add('                '+FloatToStr(INS_MONY3  )+',       ');           //*의료비*/
      Sql.Add('                '+FloatToStr(INS_MONY4  )+',       ');           //*경로의료비*/
      Sql.Add('                '+FloatToStr(INS_MONY5  )+',       ');           //*교육비*/
      Sql.Add('                '+FloatToStr(CARE_COST  )+',       ');           //*주택자금*/
      Sql.Add('                '+FloatToStr(CARE_COST2 )+',       ');           //*기부금*/
      Sql.Add('                '+FloatToStr(CARE_COST4 )+',       ');           //*사립기부금*/
      Sql.Add('                '+FloatToStr(CARE_COST3 )+',       ');           //*전액기부금*/
      Sql.Add('                '+FloatToStr(EDU_COST   )+',       ');           //*개인연금*/
      Sql.Add('                '+FloatToStr(EDU_COST2  )+',       ');           //*기금출연금*/
      Sql.Add('                '+FloatToStr(EDU_COST3  )+',       ');           //*주식저축*/
      Sql.Add('                '+FloatToStr(EDU_COST4  )+',       ');           //*미분양주택*/
      Sql.Add('                '+FloatToStr(EDU_COST5  )+',       ');           //*경로의료비*/
      Sql.Add('                '+FloatToStr(DONAT_MONY )+',       ');           //*교육비*/
      Sql.Add('                '+FloatToStr(PRIVT_DONA )+',       ');           //*주택자금*/
      Sql.Add('                '+FloatToStr(ALL_DONA   )+',       ');           //*기부금*/
      Sql.Add('                '+FloatToStr(NPEN_INS2  )+',       ');           //*사립기부금*/
      Sql.Add('                '+FloatToStr(CREDITCARD )+',       ');           //*전액기부금*/
      Sql.Add('                '+FloatToStr(CREDITCARD2)+',       ');           //*개인연금*/
      Sql.Add('                '+FloatToStr(CREDITCARD3)+',       ');           //*기금출연금*/
      Sql.Add('                '+FloatToStr(CREDITCARD4)+',       ');           //*주식저축*/
      Sql.Add('                '+FloatToStr(HOUSE_FUND   )+',       ');           //*미분양주택*/
      Sql.Add('                '+FloatToStr(HOUSE_FUND2  )+',       ');           //*미분양주택*/
      Sql.Add('                '+FloatToStr(HOUSE_FUND3  )+',       ');           //*주식저축*/
      Sql.Add('                '+FloatToStr(HOUSE_FUND4  )+',       ');           //*미분양주택*/
      Sql.Add('                '+FloatToStr(HOUSE_FUND5  )+',       ');           //*미분양주택*/
      Sql.Add('                '+FloatToStr(PSN_PEN      )+',       ');           //*미분양주택*/
      Sql.Add('                '+FloatToStr(PSN_PEN2     )+',       ');           //*개인연금
      Sql.Add('                '+FloatToStr(MOVE_PSN     )+',       ');           //*개인연금
      Sql.Add('                '+FloatToStr(VENTURE_FUND2)+',       ');           //*개인연금
      Sql.Add('                '+SMALL_CNT             +',       ');           //*개인연금
      Sql.Add('                '+MIDDLE_CNT            +',       ');           //*개인연금
      Sql.Add('                '+UNI_CNT               +',       ');           //*개인연금
      Sql.Add('                '+FloatToStr(GOVE_DONA)+',       ');           //*정치자금
      Sql.Add('                '+MARRY_CLS            +',       ');           //*혼인여부
      Sql.Add('                '+HMMV_CLS             +',       ');           //*이사여부
      Sql.Add('                '+DEAD_CLS             +',       ');           //*장례여부
      Sql.Add('                '+FloatToStr(HOUSE_FUND6)+',       ');           //*개인연금
      Sql.Add('                '+FloatToStr(HOUSE_FUND7)+',       ');           //*개인연금
      Sql.Add('                convert(char(8),getdate(),112),   ');
      Sql.Add('                '''+s_UserId    +''' )            ');
      ExecSql;
    except
        on E: Exception do
        begin
           wRc := rollback_work(wADOQuery);
           wADOQuery.Destroy;
           ShowMessage('GBYRGJDT INSERT ERROR' +#13#10+ '[' + E.Message + ']');
           Exit;
        end;
    end;
    wRc := commit_work(wADOQuery);
    wADOQuery.Destroy;
  end;
end;



procedure TGB5200S.CDSet_Comm_Open_Procedure(ID : String);
begin
  with GBDMS.CDSet_Comm do
  begin
    Close;
    Sql.Clear;
    Sql.Add(' SELECT                                               ');
    Sql.Add(' 		/*개인번호        */	A.ID		ID,                ');
    Sql.Add(' 		/*직종코드        */	A.JOBTYPE_CD	JOBTYPE_CD,  ');
    Sql.Add(' 		/*성명            */	B.NM		NM,                ');
    Sql.Add(' 		/*성명(영문)      */	B.ENG_NM	ENG_NM,          ');
    Sql.Add(' 		/*주민등록번호    */	B.SSN		SSN,               ');
    Sql.Add(' 		/*직종구분        */	A.JOBTYPE1_CD	JOBTYPE1_CD, ');
    Sql.Add(' 		/*직급코드        */	A.POSRK_CD	POSRK_CD,      ');
    Sql.Add(' 		/*최신호봉        */	A.NEW_PYSTEP	NEW_PYSTEP,  ');
    Sql.Add(' 		/*구호봉          */	A.OLD_PYSTEP	OLD_PYSTEP,  ');
    Sql.Add(' 		/*현재직책코드    */	A.CU_DUTY_CD	CU_DUTY_CD,  ');
    Sql.Add(' 		/*책임회계단위코드*/	A.COST_UNT_CD	COST_UNT_CD, ');
    Sql.Add(' 		/*입사일자        */	A.IN_HOSPI_DT	IN_HOSPI_DT, ');
    Sql.Add(' 		/*퇴직일자        */	A.RET_DT	RET_DT,          ');
    Sql.Add(' 		/*배우자          */	ISNULL(A.SPSE,''0'')		  SPSE,            ');
    Sql.Add(' 	  /*세공제부양가족  */	ISNULL(A.DTAX_SPRT,0)	    DTAX_SPRT,     ');
    Sql.Add(' 	  /*부양가족        */	A.SPRT		SPRT,            ');
    Sql.Add(' 	  /*경로부양        */	A.ROLD_SPRT	ROLD_SPRT,     ');
    Sql.Add(' 	  /*장애자          */	A.CRIPPLE	CRIPPLE,         ');
    Sql.Add(' 		/*여자세대주      */	ISNULL(A.F_HUSEH,''0'')	  F_HUSEH,         ');
    Sql.Add(' 		/*무주택          */	ISNULL(A.NO_HOUSE,''0'')	NO_HOUSE,      ');
    Sql.Add(' 		/*맞벌이          */	ISNULL(A.DINCME_D,''0'')	DINCME_D,      ');
    Sql.Add(' 		/*은행코드1       */	A.PY_BNK_CD1	PY_BNK_CD1,  ');
    Sql.Add(' 		/*통장번호1       */	A.PY_BOOK_1	PY_BOOK_1,     ');
    Sql.Add(' 		/*우편번호        */	B.ADDR_ZIP	ADDR_ZIP,      ');
    Sql.Add(' 		/*주소(시구동)    */	C.ZIPNM		ADDR2,           ');
    Sql.Add(' 		/*주소(번지)      */	B.ADDR		ADDR             ');
    Sql.Add('  FROM GBSALBCT A, GAINSAMT B, GAZIPNOT C             ');
    Sql.Add(' WHERE A.ID       = ' + '''' + Trim(ID) + '''     ');
    Sql.Add('   AND A.ID       *= B.ID      ');
    Sql.Add('   AND B.ADDR_ZIP *= C.ZIPCODE ');
    Open;
  end;
end;



(* 개인별 정산내역 화면상에 뿌려불자,,,  *)
procedure TGB5200S.Open_CDSet_Procedure;
begin
  CheckBox1.Checked := False;
  CheckBox2.Checked := False;
  CheckBox3.Checked := False;
  with CDSet2 do
  begin
    ne_sMedins.Value := FieldByName('INS_MONY2').AsFloat;  //국민건강
    ne_sGoyamt.Value := FieldByName('INS_MONY3').AsFloat;  //고용보험
    ne_sGibup2.Value := FieldByName('NPEN_INS2').AsFloat;  //국민연금
    ne_sEtcins.Value := FieldByName('INS_MONY4').AsFloat;  //보장성보험료
    ne_sHndamt.Value := FieldByName('INS_MONY5').AsFloat;  //장애인보험료
    ne_sMedamt.Value := FieldByName('CARE_COST2').AsFloat;  //일반의료비
    ne_sOldmed.Value := FieldByName('CARE_COST4').AsFloat;  //경로의료비
    ne_sHmedin.Value := FieldByName('CARE_COST3').AsFloat;  //장애의료비
    ne_sEdamt1.Value := FieldByName('EDU_COST').AsFloat;  //본인교육비
    ne_sHsaves.Value := FieldByName('EDU_COST2').AsFloat;  //우아
    ne_sEdamt2.Value := FieldByName('EDU_COST3').AsFloat;  //초중
    ne_sHrepay.Value := FieldByName('EDU_COST4').AsFloat;  //대학생교육비
    NumEdit9.Value   := FieldByName('EDU_COST5').AsFloat;  //장애특수


    ne_sHgum24.Value := FieldByName('DONAT_MONY').AsFloat;  //법정기부금
    ne_sHusija.Value := FieldByName('PRIVT_DONA').AsFloat;  //지정기부금    
    ne_sGibup1.Value := FieldByName('ALL_DONA').AsFloat;  //지정기부금
    NumEdit15.Value  := FieldByName('GOVE_DONA').AsFloat;  //정치자금


    ne_sGibup4.Value := FieldByName('CREDITCARD').AsFloat;  //신용카드
    ne_sComamt.Value := FieldByName('CREDITCARD2').AsFloat;  //직불(선불)카드
    ne_sPeramt.Value := FieldByName('CREDITCARD3').AsFloat;  //지로납부
    ne_sVended.Value := FieldByName('CREDITCARD4').AsFloat;  //현금영수증



    NumEdit20.Value   := FieldByName('HOUSE_FUND').AsFloat;   //주택마련저축액
    NumEdit21.Value   := FieldByName('HOUSE_FUND2').AsFloat;   //주택취득차입금
    NumEdit1.Value   := FieldByName('HOUSE_FUND3').AsFloat;   //주택임차차입금
    NumEdit4.Value   := FieldByName('HOUSE_FUND4').AsFloat;   //장기차입이자(2003)
    NumEdit2.Value  := FieldByName('HOUSE_FUND5').AsFloat;   //장기차입이자(2004)
    NumEdit22.Value  := FieldByName('HOUSE_FUND6').AsFloat;   //장기차입이자(2003)
    NumEdit23.Value  := FieldByName('HOUSE_FUND7').AsFloat;   //장기차입이자(2004)

    NumEdit5.Value   := FieldByName('PSN_PEN').AsFloat;   //개인연금불입액
    NumEdit7.Value   := FieldByName('PSN_PEN2').AsFloat;   //연금저축불입액
    NumEdit6.Value   := FieldByName('MOVE_PSN').AsFloat;   //이사및 장례비용
    NumEdit10.Value  := FieldByName('CARE_COST').AsFloat;   //본인의료비
    NumEdit8.Value   := FieldByName('VENTURE_FUND2').AsFloat;   //본인의료비

    NumEdit12.Value   := FieldByName('SMALL_CNT').AsFloat;   //이사및 장례비용
    NumEdit13.Value   := FieldByName('MIDDLE_CNT').AsFloat;   //본인의료비
    NumEdit14.Value   := FieldByName('UNI_CNT').AsFloat;   //본인의료비
    if FieldByName('MARRY_CLS').AsInteger  = 1 then  CheckBox1.Checked := True;
    if FieldByName('HMMV_CLS').AsInteger   = 1 then  CheckBox2.Checked := True;
    if FieldByName('DEAD_CLS').AsInteger   = 1 then  CheckBox3.Checked := True;
  end;
end;


Function TGB5200S.CDSetF_Ownr_Procedure(SSN : String) : String;
begin
  with CDSetF do
  begin
    Sql.Clear;
    Sql.Add('SELECT * FROM GAFAMLYT ');
    Sql.Add('WHERE SSN = ' + '''' + Trim(SSN) + ''' ');
    Open;
    Result := FieldByName('SSN').AsString;
  end;
end;


procedure TGB5200S.CDSetF_Open_Procedure(ID : String);
begin
  with CDSetF do
  begin
    Sql.Clear;
    Sql.Add('SELECT * FROM GAFAMLYT ');
    Sql.Add('WHERE ID = ' + '''' + Trim(ID) + ''' ');
    Sql.Add('ORDER BY FAMLY_CD ');
    Open;
  end;
end;


procedure TGB5200S.BitBtn1Click(Sender: TObject);
begin
  if CDSetF.Active = False then exit;
  CDSetF.Append;
  DBGrid1.SelectedIndex := 0;
  DBGrid1.SetFocus;
end;

procedure TGB5200S.bbt_updateClick(Sender: TObject);
begin
  if CDSetF.State in [DsEdit,DsInsert] then
  begin
    CDSetF.Post;
  end;
end;

procedure TGB5200S.CDSetFBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('ID').AsString := Trim(ed_ID.Text);
end;

procedure TGB5200S.DBGrid1Enter(Sender: TObject);
begin
  GB5200S.KeyPreview := False;
end;

procedure TGB5200S.DBGrid1Exit(Sender: TObject);
begin
  GB5200S.KeyPreview := True;
end;

procedure TGB5200S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 Then
  begin
      SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0 );
  END;
end;

procedure TGB5200S.BitBtn2Click(Sender: TObject);
begin
  if CDSetF.Active = False then exit;
  if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
  begin
    CDSetF.Delete;
    if CDSetF.RecordCount < 1 then
    begin
      bbt_Delete.Enabled := False;
    end
  end;
end;

procedure TGB5200S.BitBtn4Click(Sender: TObject);
var
  i_NTmp1,i_NTmp2,i_NTmp3,i_NTmp4,i_NTmp5,i_NTmp6 : Double;
begin
  {전근무지 관리 폼 출력}
  i_NTmp1 := 0;
  i_NTmp2 := 0;
  i_NTmp3 := 0;
  i_NTmp4 := 0;
  i_NTmp5 := 0;
  i_NTmp6 := 0;
  if GB5207S = nil Then
  begin
    GB5207S := TGB5207S.Create(Application);
    GB5207S.ShowModal;
  end;
  with UpdateQuery do
  begin
    Sql.Clear;
    Sql.Add(' SELECT FAMLY_CD,SUM(CARDSIN_G) CARDSIN_G,SUM(CARDJIK_G) CARDJIK_G,SUM(CARDSUN_G) CARDSUN_G,SUM(CARDJIRO_G) CARDJIRO_G FROM GBYRCARD ');
    Sql.Add(' where ID = ' + '''' + Trim(ed_ID.text) + ''' ');
    Sql.Add('   AND YEAR_DT = ' + '''' + Copy(Trim(DateToStr2(dtp_DT.Date)),1,4) + ''' ');
    Sql.Add(' GROUP BY  FAMLY_CD ');
    Open;
      First;
      While Not Eof do
      begin
        if FieldByName('FAMLY_CD').AsString = '01' then /// 법정기부
          i_NTmp1 := i_NTmp1 + FieldByName('CARDSIN_G').AsFloat + FieldByName('CARDJIK_G').AsFloat  + FieldByName('CARDSUN_G').AsFloat
        else
          i_NTmp2 := i_NTmp2 + FieldByName('CARDSIN_G').AsFloat + FieldByName('CARDJIK_G').AsFloat  + FieldByName('CARDSUN_G').AsFloat;

          i_NTmp3 := i_NTmp3 + FieldByName('CARDJIRO_G').AsFloat;
          i_NTmp5 := i_NTmp5 + FieldByName('CARDSIN_G').AsFloat ;
          i_NTmp6 := i_NTmp6 + FieldByName('CARDJIK_G').AsFloat;
          i_NTmp4 := i_NTmp4 + FieldByName('CARDSUN_G').AsFloat;
        Next;
      end;
      NumEdit16.Value := i_NTmp1;
      NumEdit17.Value := i_NTmp2;
      Sql.Clear;
      Sql.Add(' UPDATE GBYRGJDT SET ');
      Sql.Add(' CREDITCARD3 = ' + FloatToStr(i_NTmp3) + ', ');  ///지로
      Sql.Add(' CREDITCARD  = ' + FloatToStr(i_NTmp5) + ', ');  ///신용카드
      Sql.Add(' CREDITCARD2 = ' + FloatToStr(i_NTmp6) + '  ');  ///직불카드
      //Sql.Add(' CREDITCARD = ' + FloatToStr(i_NTmp4) + '  ');  ///장애의료비
      Sql.Add(' WHERE ID = ' + '''' + Trim(ed_ID.text) + ''' ');
      Sql.Add('   AND ADJMT_YR = ' + '''' + Copy(Trim(DateToStr2(dtp_DT.Date)),1,4) + ''' ');
      ExecSql;
    bbt_QueryClick(NIL);
  end;  
end;

procedure TGB5200S.BitBtn3Click(Sender: TObject);
var
  i_NTmp1,i_NTmp2,i_NTmp3,i_NTmp4,i_NTmp5 : Double;
begin
  {전근무지 관리 폼 출력}
  i_NTmp1 := 0;
  i_NTmp2 := 0;
  i_NTmp3 := 0;
  i_NTmp4 := 0;
  i_NTmp5 := 0;
  if GB5206S = nil Then
  begin
    GB5206S := TGB5206S.Create(Application);
    GB5206S.ShowModal;
  end;
  with UpdateQuery do
  begin
      Sql.Clear;
      Sql.Add(' SELECT GIBU_TYPE,GIBU_DATE,SUM(GIBU_MONEY) GIBU_MONEY FROM GBYRGIBU ');
      Sql.Add(' where ID = ' + '''' + Trim(ed_ID.text) + ''' ');
      Sql.Add('   AND YEAR_DT = ' + '''' + Copy(Trim(DateToStr2(dtp_DT.Date)),1,4) + ''' ');
      Sql.Add(' GROUP BY GIBU_TYPE,GIBU_DATE ');
      Open;
      First;
      While Not Eof do
      begin
        if FieldByName('GIBU_TYPE').AsString = 'A' then /// 법정기부
          i_NTmp1 := i_NTmp1 + FieldByName('GIBU_MONEY').AsFloat
        else if FieldByName('GIBU_TYPE').AsString = 'B' then /// 조특
          i_NTmp2 := i_NTmp2 + FieldByName('GIBU_MONEY').AsFloat
        else if FieldByName('GIBU_TYPE').AsString = 'C' then /// 정치자금
        begin
          if FieldByName('GIBU_DATE').AsString >= '20040312' then
          begin
            if FieldByName('GIBU_MONEY').AsFloat >= 1000000 then
            begin
              i_NTmp3 := i_NTmp3 +  FieldByName('GIBU_MONEY').AsFloat - 100000;
              NumEdit18.Value := 100000;
            end
            else
            begin
              i_NTmp3 := i_NTmp3 + FieldByName('GIBU_MONEY').AsFloat;
              NumEdit18.Value := 0;
            end;
          end
          else
             i_NTmp3 := i_NTmp3 + FieldByName('GIBU_MONEY').AsFloat;
        end
        else if FieldByName('GIBU_TYPE').AsString = 'F' then /// 우리사주
          i_NTmp4 := i_NTmp4 + FieldByName('GIBU_MONEY').AsFloat
        else if (FieldByName('GIBU_TYPE').AsString = 'D') OR (FieldByName('GIBU_TYPE').AsString = 'E') then /// 지정
          i_NTmp5 := i_NTmp5 + FieldByName('GIBU_MONEY').AsFloat;
        Next;
      end;
      Sql.Clear;
      Sql.Add(' UPDATE GBYRGJDT SET ');
      Sql.Add(' DONAT_MONY = ' + FloatToStr(i_NTmp1) + ', ');  ///법정
      Sql.Add(' PRIVT_DONA = ' + FloatToStr(i_NTmp2) + ', ');  ///조특
      Sql.Add(' ALL_DONA   = ' + FloatToStr(i_NTmp5) + ', ');  ///10%
      Sql.Add(' GOVE_DONA  = ' + FloatToStr(i_NTmp3) + '  ');  ///정치자금
      Sql.Add(' WHERE ID = ' + '''' + Trim(ed_ID.text) + ''' ');
      Sql.Add('   AND ADJMT_YR = ' + '''' + Copy(Trim(DateToStr2(dtp_DT.Date)),1,4) + ''' ');
      ExecSql;
    bbt_QueryClick(NIL);
  end;
end;


procedure TGB5200S.bbt_BFWKClick(Sender: TObject);
begin
  {전근무지 관리 폼 출력}
  if GB5220S = nil Then
  begin
    GB5220S := TGB5220S.Create(Application);
    GB5220S.Show;
  end
  else
  begin
    GB5220S.WindowState := wsNormal;
    GB5220S.Show;
  end;

  GB5220S.dtp_Adj_Dt.Date := dtp_DT.Date;
  GB5220S.ed_ID.Text := ed_ID.Text;
  GB5220S.bbt_QueryClick(Sender);
end;

procedure TGB5200S.bbt_printlistClick(Sender: TObject);
var
   nC : Integer;
begin
    nC := 0;
    if (Trim(DBEdit2.Text) <> '') then nC := nC + 1;
    if (Trim(DBEdit3.Text) <> '')  then nC := nC + 1;
    if (Trim(DBEdit4.Text) <> '')  then nC := nC + 1;
    if nC < 2 then 
    begin
      ShowMessage('기본입력자료가 입력되지 않았습니다.!!' + #13#13 + '자택/핸드폰/원내 자료를 확인하시기 바랍니다.');
      Exit;
    end;
    GB5201R := TGB5201R.Create(Application);
    GB5201R.QuickRep1.PreviewInitialState := wsMaximized;
    with GB5201R do
    begin
      GBDMS.CDSet_Sysdate.Active := True;
      QRLabel3.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString + ' 년 ' + '  ' +
                          GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString + ' 월 ' + '  ' +
                          GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString + ' 일';
      GBDMS.CDSet_Sysdate.Active := False;
      Clear_Label;
      GB5201R_Label_Setting1;
      GB5201R_Label_Setting2;
      GB5201R_Label_Setting3;
    end;
    GB5201R.QuickRep1.Preview;
    GB5201R.Close;
end;


procedure TGB5200S.GB5201R_Label_Setting1;
var
  i : Integer;
begin
    with GB5201R do
    begin
      QRLabel_id.Caption :=  ed_ID.Text;
      QRLabel_NM.Caption :=  dbed_NM.Text;
      QRLabel_NM2.Caption :=  dbed_NM.Text;
      QRLabel135.Caption :=  dbed_NM.Text;
      QRLabel_SSN.Caption :=  Copy(dbed_SSN.Text,1,6) + '-' + Copy(dbed_SSN.Text,7,8);
      QRLabel127.Caption :=  Copy(dbed_SSN.Text,1,6) + '-' + Copy(dbed_SSN.Text,7,8);;  //주민등록번호
      QRLabel204.Caption := DBEdit2.Text;
      QRLabel205.Caption := DBEdit4.Text;
      QRLabel206.Caption := DBEdit3.Text;
      QRLabel210.Caption := DBEdit5.Text;

      QRLabel218.Caption :=  dbed_Spse.Text;
      QRLabel220.Caption :=  dbed_Dtax_Sprt.Text;
      QRLabel229.Caption :=  dbed_Cripple.Text;
      QRLabel222.Caption :=  dbed_Rold_Sprt.Text;
      QRLabel223.Caption :=  DBEdit1.Text;
      QRLabel226.Caption :=  dbed_F_Huseh.Text ;
      QRLabel228.Caption :=  dbed_Brngup.Text;
    end;
end;

procedure TGB5200S.Clear_Label;
begin
    GB5201R.QRLabel144.Caption := '';
    GB5201R.QRLabel_FNM.Caption := '';
    GB5201R.QRLabel128.Caption := '';

    GB5201R.QRLabel130.Caption := '';
    GB5201R.QRLabel129.Caption := '';
    GB5201R.QRLabel134.Caption := '';
    GB5201R.QRLabel133.Caption := '';
    GB5201R.QRLabel132.Caption := '';
    GB5201R.QRLabel131.Caption := '';
    GB5201R.QRLabel145.Caption := '';
    GB5201R.QRLabel137.Caption := '';
    GB5201R.QRLabel146.Caption := '';
    GB5201R.QRLabel138.Caption := '';
    GB5201R.QRLabel147.Caption := '';
    GB5201R.QRLabel147.Caption := '';
    GB5201R.QRLabel148.Caption := '';
    GB5201R.QRLabel149.Caption := '';
    GB5201R.QRLabel150.Caption := '';
    GB5201R.QRLabel138.Caption := '';
    GB5201R.QRLabel139.Caption := '';
    GB5201R.QRLabel140.Caption := '';
    GB5201R.QRLabel141.Caption := '';
    GB5201R.QRLabel142.Caption := '';
    GB5201R.QRLabel144.Caption := '';

    //
    GB5201R.QRLabel151.Caption := '';
    GB5201R.QRLabel152.Caption := '';
    GB5201R.QRLabel153.Caption := '';
    GB5201R.QRLabel154.Caption := '';
    GB5201R.QRLabel155.Caption := '';
    GB5201R.QRLabel156.Caption := '';
    GB5201R.QRLabel157.Caption := '';
    GB5201R.QRLabel158.Caption := '';

    GB5201R.QRLabel159.Caption := '';
    GB5201R.QRLabel160.Caption := '';
    GB5201R.QRLabel161.Caption := '';
    GB5201R.QRLabel162.Caption := '';
    GB5201R.QRLabel163.Caption := '';
    GB5201R.QRLabel164.Caption := '';
    GB5201R.QRLabel165.Caption := '';
    GB5201R.QRLabel166.Caption := '';
    GB5201R.QRLabel167.Caption := '';
    GB5201R.QRLabel168.Caption := '';
    GB5201R.QRLabel169.Caption := '';
    GB5201R.QRLabel170.Caption := '';

    GB5201R.QRLabel171.Caption := '';
    GB5201R.QRLabel172.Caption := '';
    GB5201R.QRLabel173.Caption := '';
    GB5201R.QRLabel174.Caption := '';
    GB5201R.QRLabel175.Caption := '';
    GB5201R.QRLabel176.Caption := '';
    GB5201R.QRLabel177.Caption := '';
    GB5201R.QRLabel178.Caption := '';
    GB5201R.QRLabel179.Caption := '';
    GB5201R.QRLabel180.Caption := '';
    GB5201R.QRLabel181.Caption := '';
    GB5201R.QRLabel182.Caption := '';
    GB5201R.QRLabel183.Caption := '';
    GB5201R.QRLabel184.Caption := '';
    GB5201R.QRLabel185.Caption := '';
    GB5201R.QRLabel186.Caption := '';
    GB5201R.QRLabel187.Caption := '';
    GB5201R.QRLabel188.Caption := '';
    GB5201R.QRLabel189.Caption := '';
    GB5201R.QRLabel190.Caption := '';
    GB5201R.QRLabel191.Caption := '';


    GB5201R.QRLabel197.Caption := '';
    GB5201R.QRLabel198.Caption := '';
    GB5201R.QRLabel199.Caption := '';
    GB5201R.QRLabel200.Caption := '';
    GB5201R.QRLabel201.Caption := '';
    GB5201R.QRLabel202.Caption := '';
    GB5201R.QRLabel203.Caption := '';

    GB5201R.QRLabel204.Caption := '';
    GB5201R.QRLabel205.Caption := '';
    GB5201R.QRLabel206.Caption := '';
    GB5201R.QRLabel209.Caption := '';
    GB5201R.QRLabel197.Caption := '';
    GB5201R.QRLabel127.Caption := '';
    GB5201R.QRLabel207.Caption := '';

    GB5201R.QRLabel211.Caption := '';
    GB5201R.QRLabel212.Caption := '';
    GB5201R.QRLabel213.Caption := '';
    GB5201R.QRLabel214.Caption := '';
    GB5201R.QRLabel215.Caption := '';
    GB5201R.QRLabel216.Caption := '';
end;


procedure TGB5200S.GB5201R_Label_Setting2;
var
  i : Integer;
begin

    with CDSetF do
    begin
      First;
      i := 0;
      While Not Eof do
      begin
          if (FieldByName('FAMLY_CD').AsString = '01')  then
          begin
                GB5201R.QRLabel_NM2.Caption :=  dbed_NM.Text;
                GB5201R.QRLabel127.Caption :=  Copy(dbed_SSN.Text,1,6) + '-' + Copy(dbed_SSN.Text,7,8);;  //주민등록번호
                if (FieldByName('FSPRT_YN').AsString = 'Y') or (FieldByName('OLD_SPRT_YN').AsString = 'Y') then   GB5201R.QRLabel197.Caption := 'O';
                if (FieldByName('CRIPPLE_YN').AsString = 'Y') then   GB5201R.QRLabel151.Caption := 'O';
                if CheckBox5.Checked then GB5201R.QRLabel209.Caption := 'O';
                GB5201R.QRLabel208.Caption :=  dbed_ADDR2.Text + '   ' + dbed_ADDR.Text;
          end
          //else if (FieldByName('FAMLY_CD').AsString <> '01') and (FieldByName('MONY_DSC_YN').AsString = 'Y') then
          else if (FieldByName('FAMLY_CD').AsString <> '01')  then
          begin
            if (FieldByName('FAMLY_CD').AsString = '02') or (FieldByName('FAMLY_CD').AsString = '07') then
            begin
              if FieldByName('MONY_DSC_YN').AsString = 'Y' then
              begin
                  GB5201R.QRLabel144.Caption  := FieldByName('Lu_FAMLY_CD').AsString;
                  GB5201R.QRLabel_FNM.Caption := FieldByName('FAMLY_NM').AsString;
                  GB5201R.QRLabel128.Caption  := Copy(FieldByName('SSN').AsString,1,6) + '-' + Copy(FieldByName('SSN').AsString,7,8);
                  if (FieldByName('CRIPPLE_YN').AsString = 'Y') then   GB5201R.QRLabel152.Caption := 'O';
                  if (FieldByName('FSPRT_YN').AsString = 'Y') or (FieldByName('OLD_SPRT_YN').AsString = 'Y') then   GB5201R.QRLabel197.Caption := 'O';
              end;
            end
            else  if  (FieldByName('MONY_DSC_YN').AsString = 'Y') then
            begin
              if i = 0 then
              begin
                GB5201R.QRLabel145.Caption  := FieldByName('Lu_FAMLY_CD').AsString;
                GB5201R.QRLabel137.Caption := FieldByName('FAMLY_NM').AsString;
                GB5201R.QRLabel130.Caption  := Copy(FieldByName('SSN').AsString,1,6) + '-' + Copy(FieldByName('SSN').AsString,7,8);
                if (FieldByName('CRIPPLE_YN').AsString = 'Y') then   GB5201R.QRLabel153.Caption := 'O';
                if (FieldByName('FSPRT_YN').AsString = 'Y') or (FieldByName('OLD_SPRT_YN').AsString = 'Y')then   GB5201R.QRLabel198.Caption := 'O';
                if ((FieldByName('INS_CRDNO').AsString = 'Y') and (Return_BirthYear6(Trim(FieldByName('SSN').AsString),DateToStr2(dtp_DT.DateTime)) <  '7'))  then GB5201R.QRLabel211.Caption := 'O';
              end
              else if i = 1 then
              begin
                GB5201R.QRLabel146.Caption  := FieldByName('Lu_FAMLY_CD').AsString;
                GB5201R.QRLabel138.Caption := FieldByName('FAMLY_NM').AsString;
                GB5201R.QRLabel129.Caption  := Copy(FieldByName('SSN').AsString,1,6) + '-' + Copy(FieldByName('SSN').AsString,7,8);
                if (FieldByName('CRIPPLE_YN').AsString = 'Y') then   GB5201R.QRLabel154.Caption := 'O';
                if (FieldByName('FSPRT_YN').AsString = 'Y') or (FieldByName('OLD_SPRT_YN').AsString = 'Y') then   GB5201R.QRLabel199.Caption := 'O';
                if ((FieldByName('INS_CRDNO').AsString = 'Y') and (Return_BirthYear6(Trim(FieldByName('SSN').AsString),DateToStr2(dtp_DT.DateTime)) <  '7'))  then GB5201R.QRLabel212.Caption := 'O';
              end
              else if i = 2 then
              begin
                GB5201R.QRLabel147.Caption  := FieldByName('Lu_FAMLY_CD').AsString;
                GB5201R.QRLabel139.Caption := FieldByName('FAMLY_NM').AsString;
                GB5201R.QRLabel134.Caption  := Copy(FieldByName('SSN').AsString,1,6) + '-' + Copy(FieldByName('SSN').AsString,7,8);
                if (FieldByName('CRIPPLE_YN').AsString = 'Y') then   GB5201R.QRLabel155.Caption := 'O';
                if (FieldByName('FSPRT_YN').AsString = 'Y') or (FieldByName('OLD_SPRT_YN').AsString = 'Y')then   GB5201R.QRLabel200.Caption := 'O';
                if ((FieldByName('INS_CRDNO').AsString = 'Y') and (Return_BirthYear6(Trim(FieldByName('SSN').AsString),DateToStr2(dtp_DT.DateTime)) <  '7'))  then GB5201R.QRLabel213.Caption := 'O';
              end
              else if i = 3 then
              begin
                GB5201R.QRLabel148.Caption  := FieldByName('Lu_FAMLY_CD').AsString;
                GB5201R.QRLabel140.Caption := FieldByName('FAMLY_NM').AsString;
                GB5201R.QRLabel133.Caption  := Copy(FieldByName('SSN').AsString,1,6) + '-' + Copy(FieldByName('SSN').AsString,7,8);
                if (FieldByName('CRIPPLE_YN').AsString = 'Y') then   GB5201R.QRLabel156.Caption := 'O';
                if (FieldByName('FSPRT_YN').AsString = 'Y') or (FieldByName('OLD_SPRT_YN').AsString = 'Y')then   GB5201R.QRLabel201.Caption := 'O';
                if ((FieldByName('INS_CRDNO').AsString = 'Y') and (Return_BirthYear6(Trim(FieldByName('SSN').AsString),DateToStr2(dtp_DT.DateTime)) <  '7'))   then GB5201R.QRLabel214.Caption := 'O';
              end
              else if i = 4 then
              begin
                GB5201R.QRLabel149.Caption  := FieldByName('Lu_FAMLY_CD').AsString;
                GB5201R.QRLabel141.Caption := FieldByName('FAMLY_NM').AsString;
                GB5201R.QRLabel132.Caption  := Copy(FieldByName('SSN').AsString,1,6) + '-' + Copy(FieldByName('SSN').AsString,7,8);
                if (FieldByName('CRIPPLE_YN').AsString = 'Y') then   GB5201R.QRLabel157.Caption := 'O';
                if (FieldByName('FSPRT_YN').AsString = 'Y') or (FieldByName('OLD_SPRT_YN').AsString = 'Y') then   GB5201R.QRLabel202.Caption := 'O';
                if ((FieldByName('INS_CRDNO').AsString = 'Y') and (Return_BirthYear6(Trim(FieldByName('SSN').AsString),DateToStr2(dtp_DT.DateTime)) <  '7'))   then GB5201R.QRLabel215.Caption := 'O';
              end
              else if i = 5 then
              begin
                GB5201R.QRLabel150.Caption  := FieldByName('Lu_FAMLY_CD').AsString;
                GB5201R.QRLabel142.Caption := FieldByName('FAMLY_NM').AsString;
                GB5201R.QRLabel131.Caption  := Copy(FieldByName('SSN').AsString,1,6) + '-' + Copy(FieldByName('SSN').AsString,7,8);
                if (FieldByName('CRIPPLE_YN').AsString = 'Y') then   GB5201R.QRLabel158.Caption := 'O';
                if (FieldByName('FSPRT_YN').AsString = 'Y') or (FieldByName('OLD_SPRT_YN').AsString = 'Y')then   GB5201R.QRLabel203.Caption := 'O';
                if ((FieldByName('INS_CRDNO').AsString = 'Y') and (Return_BirthYear6(Trim(FieldByName('SSN').AsString),DateToStr2(dtp_DT.DateTime)) <  '7'))  then GB5201R.QRLabel216.Caption := 'O';
              end;
              INC(i);
            end;
          end;
          Next;
      end;
    end;
end;

procedure TGB5200S.CardData_Open_Procedure;
var
  i_NTmp1,i_NTmp2,i_NTmp3,i_NTmp4,i_NTmp5,i_NTmp6 : Double;
begin
  i_NTmp1 := 0;
  i_NTmp2 := 0;
  i_NTmp3 := 0;
  i_NTmp4 := 0;
  i_NTmp5 := 0;
  i_NTmp6 := 0;
  with UpdateQuery do
  begin
    Sql.Clear;
    Sql.Add(' SELECT FAMLY_CD,SUM(CARDSIN_G) CARDSIN_G,SUM(CARDJIK_G) CARDJIK_G,SUM(CARDSUN_G) CARDSUN_G,SUM(CARDJIRO_G) CARDJIRO_G FROM GBYRCARD ');
    Sql.Add(' where ID = ' + '''' + Trim(ed_ID.text) + ''' ');
    Sql.Add('   AND YEAR_DT = ' + '''' + Copy(Trim(DateToStr2(dtp_DT.Date)),1,4) + ''' ');
    Sql.Add(' GROUP BY  FAMLY_CD ');
    Open;
    if RecordCount > 0 then
    begin
      First;
      While Not Eof do
      begin
        if FieldByName('FAMLY_CD').AsString = '01' then /// 법정기부
          i_NTmp1 := i_NTmp1 + FieldByName('CARDSIN_G').AsFloat + FieldByName('CARDJIK_G').AsFloat  + FieldByName('CARDSUN_G').AsFloat
        else
          i_NTmp2 := i_NTmp2 + FieldByName('CARDSIN_G').AsFloat + FieldByName('CARDJIK_G').AsFloat  + FieldByName('CARDSUN_G').AsFloat;
        Next;
      end;
      NumEdit16.Value := i_NTmp1;
      NumEdit17.Value := i_NTmp2;
    end;
  end;
end;

procedure TGB5200S.GB5201R_Label_Setting3;
begin
  with  GB5201R do
  begin
    QRLabel159.Caption := FormatFloat('###,###',ne_sEtcins.Value);
    QRLabel189.Caption := FormatFloat('###,###',NumEdit18.Value);
    QRLabel191.Caption := FormatFloat('###,###',NumEdit15.Value);
    QRLabel187.Caption := FormatFloat('###,###',ne_sVended.Value);
    QRLabel186.Caption := FormatFloat('###,###',ne_sPeramt.Value);
    QRLabel185.Caption := FormatFloat('###,###',NumEdit17.Value);
    QRLabel184.Caption := FormatFloat('###,###',NumEdit16.Value);
    QRLabel183.Caption := FormatFloat('###,###',NumEdit8.Value);

    QRLabel181.Caption := FormatFloat('###,###',NumEdit7.Value);
    QRLabel182.Caption := FormatFloat('###,###',NumEdit5.Value);

    QRLabel180.Caption := FormatFloat('###,###',NumEdit6.Value);
    QRLabel179.Caption := FormatFloat('###,###',ne_sGibup1.Value);
    QRLabel178.Caption := FormatFloat('###,###',0);
    QRLabel177.Caption := FormatFloat('###,###',ne_sHusija.Value);
    QRLabel176.Caption := FormatFloat('###,###',ne_sHgum24.Value);
    QRLabel168.Caption := FormatFloat('###,###',NumEdit9.Value);
    QRLabel167.Caption := FormatFloat('###,###',ne_sHrepay.Value);
    QRLabel166.Caption := FormatFloat('###,###',ne_sEdamt2.Value);
    QRLabel165.Caption := FormatFloat('###,###',ne_sHsaves.Value);
    QRLabel164.Caption := FormatFloat('###,###',ne_sEdamt1.Value);
    QRLabel161.Caption := FormatFloat('###,###',ne_sMedamt.Value);
    QRLabel162.Caption := FormatFloat('###,###',NumEdit10.Value + ne_sOldmed.Value + ne_sHmedin.Value);
    QRLabel163.Caption := FormatFloat('###,###',ne_sMedamt.Value + NumEdit10.Value + ne_sOldmed.Value + ne_sHmedin.Value);
    QRLabel160.Caption := FormatFloat('###,###',ne_sHndamt.Value);
    QRLabel159.Caption := FormatFloat('###,###',ne_sEtcins.Value);
    QRLabel196.Caption := FormatFloat('###,###',NumEdit12.Value);
    QRLabel193.Caption := FormatFloat('###,###',NumEdit13.Value);
    QRLabel192.Caption := FormatFloat('###,###',NumEdit13.Value);
    QRLabel136.Caption := FormatFloat('###,###',StrToInt(dbed_Cripple.Text));


(*
    NumEdit1.Value   := FieldByName('HOUSE_FUND').AsFloat;   //주택마련저축액
    NumEdit2.Value   := FieldByName('HOUSE_FUND2').AsFloat;   //주택취득차입금
    NumEdit3.Value   := FieldByName('HOUSE_FUND3').AsFloat;   //주택임차차입금
    NumEdit4.Value   := FieldByName('HOUSE_FUND4').AsFloat;   //장기차입이자(2003)
    NumEdit11.Value  := FieldByName('HOUSE_FUND5').AsFloat;   //장기차입이자(2004)

    NumEdit20.Value  := FieldByName('HOUSE_FUND6').AsFloat;   //장기차입이자(2003)
    NumEdit21.Value  := FieldByName('HOUSE_FUND7').AsFloat;   //장기차입이자(2004)
*)
    QRLabel169.Caption := FormatFloat('###,###',NumEdit20.Value);
    QRLabel170.Caption := FormatFloat('###,###',NumEdit21.Value);
    QRLabel171.Caption := FormatFloat('###,###',NumEdit1.Value);
    QRLabel172.Caption := FormatFloat('###,###',NumEdit4.Value);
    QRLabel173.Caption := FormatFloat('###,###',NumEdit2.Value);
    QRLabel174.Caption := FormatFloat('###,###',NumEdit22.Value);
    QRLabel175.Caption := FormatFloat('###,###',NumEdit23.Value);


    if CheckBox4.Checked = False then  QRLabel11.Caption := '다른형제 소득공제    [X]받음  [ ]받지 않음'
    else QRLabel11.Caption := '다른형제 소득공제    [ ]받음  [X]받지 않음';
  end;
end;


procedure TGB5200S.DBGrid1ColExit(Sender: TObject);
var
  sYear : String;
begin
    sYear := '';
    if CDSetF.State in [DsEdit,Dsinsert] then
    begin
        Case DBGrid1.SelectedIndex of
          1 :
              begin
                  sYear := Return_BirthYear(DBGrid1.Fields[1].AsString,DateToStr2(dtp_DT.DateTime));
                  if (DBGrid1.Fields[8].AsString = '01') then
                  begin
                    DBGrid1.Fields[3].AsString := 'N';
                    exit;
                  end;
                  if Trim(sYear) <> '' then
                  begin
                    if (StrToInt(sYear) >= 65) and (StrToInt(sYear) < 70) then
                        DBGrid1.Fields[4].AsString := 'Y'
                    else
                        DBGrid1.Fields[4].AsString := 'N';

                    if (StrToInt(sYear) >= 70)  then
                        DBGrid1.Fields[5].AsString := 'Y'
                    else
                        DBGrid1.Fields[5].AsString := 'N';
                    if StrToInt(sYear) < 7 then
                        DBGrid1.Fields[7].AsString := 'Y'
                    else
                        DBGrid1.Fields[7].AsString := 'N';
                  end;
                  DBGrid1.Fields[3].AsString := 'Y';
              end;
          3 :
              begin
                  //if (CDSetF.FieldByname('FAMLY_CD').AsString = '01') or (CDSetF.FieldByname('FAMLY_CD').AsString = '02') then
                  if (DBGrid1.Fields[8].AsString = '07') or (DBGrid1.Fields[8].AsString = '02') then
                  begin
                      if (DBGrid1.Fields[3].AsString = 'Y') then
                      begin
                          CDSet1.Edit;
                          CDSet1.FieldByName('SPSE').AsInteger  := 1;
                      end
                      else
                      begin
                          CDSet1.Edit;
                          CDSet1.FieldByName('SPSE').AsInteger  := 0;
                      end;
                  end;
              end;              
        end;
    end;
end;


Function TGB5200S.Return_BirthYear(SSN,ADJMT_DT : String) : String;
var
  Year_String,iResult : String;
begin
    iResult := '';
    if (Copy(SSN,7,1) <> '1') and (Copy(SSN,7,1) <> '2') then
        Year_String := '20' + Copy(SSN,1,6)
    else
        Year_String := '19' + Copy(SSN,1,6);

    with UpdateQuery do
    begin
      Sql.Clear;
      Sql.Add('SELECT DATEDIFF(YY,CONVERT(DATETIME, ' + '''' + Trim(Year_String) + '''), CONVERT(DATETIME, ' + '''' + Trim(ADJMT_DT) + '''))');
      Memo1.Text := Sql.Text;
      Open;
      if Fields[0].AsInteger <> 0 then
        iResult := IntToStr(Fields[0].AsInteger);
    end;
    Result := iResult;
end;


Function TGB5200S.Return_BirthYear6(SSN,ADJMT_DT : String) : String;
var
  Year_String,iResult : String;
begin
    iResult := '0';
    if (Copy(SSN,7,1) <> '1') and (Copy(SSN,7,1) <> '2') then
        Year_String := '20' + Copy(SSN,1,6)
    else
        Year_String := '19' + Copy(SSN,1,6);
    with UpdateQuery do
    begin
      Sql.Clear;
      Sql.Add('SELECT DATEDIFF(YY,CONVERT(DATETIME, ' + '''' + Trim(Year_String) + '''), CONVERT(DATETIME, ' + '''' + Trim(ADJMT_DT) + '''))');
      Memo1.Text := Sql.Text;
      Open;
      if Fields[0].AsInteger <> 0 then
        iResult := IntToStr(Fields[0].AsInteger);
    end;
    Result := iResult;
end;


procedure TGB5200S.GBMOSALT_Open_Data(ID,PY_DT : String);
begin
      with UpdateQuery do
      begin
          Sql.Clear;
          Sql.Add('SELECT SUM(NPEN_MONY),SUM(CAREINS_MN),SUM(EMP_INS) FROM GBMOSALT ');
          Sql.Add('WHERE PY_DT LIKE ' + '''' + Trim(PY_DT) + '%'' ');
          Sql.Add('  AND    ID = ' + '''' + Trim(ID) + ''' ');
          Open;
      end;
end;

procedure TGB5200S.CDSetFAfterPost(DataSet: TDataSet);
var
  iCnt : Integer;
begin
  with UpdateQuery do
  begin
    Sql.Clear;
    Sql.Add('SELECT  SUM(CASE FAMLY_CD WHEN ''02'' THEN 0 WHEN ''07'' THEN 0 WHEN ''01'' THEN 0 ELSE (CASE MONY_DSC_YN WHEN ''Y'' THEN 1 ELSE 0 END) END) MONY_DSC_YN, ');
    Sql.Add('SUM(CASE FSPRT_YN    WHEN ''Y'' THEN 1 ELSE 0 END) FSPRT_YN,  ');
    Sql.Add('SUM(CASE OLD_SPRT_YN WHEN ''Y'' THEN 1 ELSE 0 END) OLD_SPRT_YN,  ');
    Sql.Add('SUM(CASE CRIPPLE_YN  WHEN ''Y'' THEN 1 ELSE 0 END) CRIPPLE_YN,      ');
    Sql.Add('SUM(CASE INS_CRDNO   WHEN ''Y'' THEN 1 ELSE 0 END) INS_CRDNO ,    ');
    Sql.Add('SUM(CASE MONY_DSC_YN WHEN ''Y'' THEN (CASE FAMLY_CD WHEN ''02'' THEN 1 WHEN ''07'' THEN 1 ELSE 0 END) ELSE 0 END) SPSE ');
    Sql.Add('FROM GAFAMLYT                                            ');
    Sql.Add('where ID = ' + '''' + Trim(ed_ID.Text) + '''      ');
    Open;
    CDSet1.Edit;
    CDSet1.FieldByName('DTAX_SPRT').AsInteger  := Fields[0].AsInteger;
    CDSet1.FieldByName('ROLD_SPRT').AsInteger  := Fields[1].AsInteger;
    CDSet1.FieldByName('ROLD_SPRT2').AsInteger := Fields[2].AsInteger;
    CDSet1.FieldByName('CRIPPLE').AsInteger    := Fields[3].AsInteger;
    CDSet1.FieldByName('BRNGUP').AsInteger     := Fields[4].AsInteger;
    if Fields[5].AsInteger > 0 then
        CDSet1.FieldByName('SPSE').AsInteger  := 1
    else
        CDSet1.FieldByName('SPSE').AsInteger  := 0;
  end;
end;

procedure TGB5200S.CheckBox5Click(Sender: TObject);
begin
    if CheckBox5.Checked then
    begin
      CDSet1.Edit;
      CDSet1.FieldByName('F_HUSEH').AsString := '1';
    end
    else
    begin
      CDSet1.Edit;
      CDSet1.FieldByName('F_HUSEH').AsString := '0';
    end;
end;

procedure TGB5200S.BitBtn5Click(Sender: TObject);
var
      n_DTAX_SPRT,n_ROLD_SPRT,n_ROLD_SPRT2,n_CRIPPLE,n_BRNGUP,n_SPSE : Integer;
      slText : TStringList;
begin
    Svdlg_File.Execute;
    ed_SaveFile.Text := ( Svdlg_File.FileName );
    {만약 저장할 화일명을 선택하지 않았다면}
    if Length(ed_SaveFile.Text) = 0 then
    begin
         ShowMessage('결과값을 저장할 FILE명을 선택하십시요.'+#13+
                     '인사특근 이관작업을 취소합니다.');
         Exit;
    end;

    with RQuery1 do
    begin
        Sql.Clear;
        Sql.Add('SELECT DISTINCT ID FROM GBYRADJT ');
        Sql.Add('WHERE  ADJMT_DT = ' + '''' + Trim(DateToStr2(dtp_DT.DateTime)) + '''      ');
        Open;
        First;
        ListBox1.Clear;
        ProgressBar1.Visible := True;
        ProgressBar1.Position := 0;
        ProgressBar1.Max := RQuery1.RecordCount;
        While Not Eof do
        begin
            n_DTAX_SPRT  := 0;
            n_ROLD_SPRT  := 0;
            n_ROLD_SPRT2 := 0;
            n_CRIPPLE    := 0;
            n_BRNGUP     := 0;
            n_SPSE       := 0;
            with RQuery2 do
            begin
                Sql.Clear;
                Sql.Add('SELECT  SUM(CASE FAMLY_CD WHEN ''02'' THEN 0 WHEN ''07'' THEN 0 WHEN ''01'' THEN 0 ELSE (CASE MONY_DSC_YN WHEN ''Y'' THEN 1 ELSE 0 END) END) MONY_DSC_YN, ');
                Sql.Add('SUM(CASE FSPRT_YN    WHEN ''Y'' THEN 1 ELSE 0 END) FSPRT_YN,  ');
                Sql.Add('SUM(CASE OLD_SPRT_YN WHEN ''Y'' THEN 1 ELSE 0 END) OLD_SPRT_YN,  ');
                Sql.Add('SUM(CASE CRIPPLE_YN  WHEN ''Y'' THEN 1 ELSE 0 END) CRIPPLE_YN,      ');
                Sql.Add('SUM(CASE INS_CRDNO   WHEN ''Y'' THEN 1 ELSE 0 END) INS_CRDNO ,    ');
                Sql.Add('SUM(CASE MONY_DSC_YN WHEN ''Y'' THEN (CASE FAMLY_CD WHEN ''02'' THEN 1 WHEN ''07'' THEN 1 ELSE 0 END) ELSE 0 END) SPSE ');
                Sql.Add('FROM GAFAMLYT                                            ');
                Sql.Add('WHERE ID = ' + '''' + Trim(RQuery1.FieldByName('ID').AsString) + '''      ');
                Open;
                n_DTAX_SPRT  := Fields[0].AsInteger;
                n_ROLD_SPRT  := Fields[1].AsInteger;
                n_ROLD_SPRT2 := Fields[2].AsInteger;
                n_CRIPPLE    := Fields[3].AsInteger;
                n_BRNGUP     := Fields[4].AsInteger;
                if Fields[5].AsInteger > 0 then
                    n_SPSE  := 1
                else
                    n_SPSE  := 0;

                Try
                    with UpdateQuery do
                    begin
                      Sql.Clear;
                      Sql.Add(' UPDATE GBYRADJT SET ');
                      Sql.Add('   DTAX_SPRT = ' + IntToStr(n_DTAX_SPRT)  + ', ');
                      Sql.Add('   ROLD_SPRT = ' + IntToStr(n_ROLD_SPRT)  + ', ');
                      Sql.Add('   ROLD_SPRT2= ' + IntToStr(n_ROLD_SPRT2) + ', ');
                      Sql.Add('   CRIPPLE   = ' + IntToStr(n_CRIPPLE  )  + ', ');
                      Sql.Add('   BRNGUP    = ' + '''' + IntToStr(n_BRNGUP  )   + ''', ');
                      Sql.Add('   SPSE      = ' + '''' + IntToStr(n_SPSE  )     + '''  ');
                      Sql.Add('WHERE ID = ' + '''' + Trim(RQuery1.FieldByName('ID').AsString) + '''      ');
                      Sql.Add(  'AND ADJMT_DT = ' + '''' + Trim(DateToStr2(dtp_DT.DateTime)) + '''      ');
                      ExecSql;
                    end;
                    ListBox1.Items.Add('< ' + Trim(RQuery1.FieldByName('ID').AsString) + '>  배우자 : ' + IntToStr(n_SPSE) + '  부양가족 : ' + IntToStr(n_DTAX_SPRT) + '  장애인 : ' + IntToStr(n_CRIPPLE) +
                                       '  경로우대(70이하) : ' + IntToStr(n_ROLD_SPRT) + '  경로우대(70이상) : ' + IntToStr(n_ROLD_SPRT2) + '  자녀양육 : ' + IntToStr(n_BRNGUP) + '');
                Except
                    ListBox1.Items.Add('< ' + Trim(RQuery1.FieldByName('ID').AsString) + '> 업데이트 에러... ');
                end;
            end;
            ProgressBar1.Position :=  ProgressBar1.Position + 1;
            ListBox1.Refresh;
          Next;
        end;
    end;
   slText :=  TStringList.Create;
   slText.Add(ListBox1.Items.Text);
   slText.SaveToFile(ed_SaveFile.Text);
   ShowMessage('완료되었습니다.');
   ProgressBar1.Visible := False;
end;


end.

