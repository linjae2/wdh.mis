//--------------------------------------------------------------------------------//
//  Form Id     : GE8103S0
//  Description : 약품코드관리
//  Remark      : 생성: 물품코드정보테이블, 자산관리부재고원장테이블, 물품코드변경이력테이블
//                      선정회사 테이블(조건에 따라서, CDSet_Maker.RecordCount 가 1이상일때만)
//  DATE        : 1999, 6, 3
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE8103T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db, Dialogs,
      StdCtrls, Buttons, Grids, DBGrids, ComCtrls,
  ExtCtrls, NumEdit,     ADODB,Variants;

type
  TGE8103S0 = class(TForm)
    Label29: TLabel;
    Panel7: TPanel;
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    Panel12: TPanel;
    Bbt_Close: TBitBtn;
    Bbt_Insert: TBitBtn;
    Bbt_Save: TBitBtn;
    Bbt_Delete: TBitBtn;
    Panel2: TPanel;
    Label41: TLabel;
    Label42: TLabel;
    Label28: TLabel;
    bbt_MtrQry: TBitBtn;
    ed_Dept: TEdit;
    stx_DeptNm: TStaticText;
    combx_AcctCd: TComboBox;
    combx_MtrFrctCls: TComboBox;
    Label13: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label23: TLabel;
    label_BuyReqYN: TLabel;
    Label6: TLabel;
    Label15: TLabel;
    Label22: TLabel;
    Label16: TLabel;
    Label21: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label24: TLabel;
    combx_CaseUnt: TComboBox;
    ed_ConvQty: TEdit;
    combx_MtrFrctCls_D: TComboBox;
    ckbx_PrcContYN: TCheckBox;
    chbx_BuyReqCls: TCheckBox;
    chbx_InsCls: TCheckBox;
    ed_EDINo: TEdit;
    ed_FeeCd: TEdit;
    chbx_InpListCd: TCheckBox;
    ed_PosiCd: TEdit;
    ed_ReqPersNo: TEdit;
    combx_UseDeptStck: TComboBox;
    Ned_SomeStck: TNumEdit;
    Ned_ProtStck: TNumEdit;
    Label1: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label4: TLabel;
    Label14: TLabel;
    Label19: TLabel;
    Label40: TLabel;
    Label12: TLabel;
    Label11: TLabel;
    Label20: TLabel;
    ed_MtrCd: TEdit;
    ed_MtrSubCd: TEdit;
    combx_AcctCd_D: TComboBox;
    ed_MtrNmKor: TEdit;
    ed_MtrNmEng: TEdit;
    ed_Sz: TEdit;
    combx_VendorCd: TComboBox;
    stx_VendorNm: TStaticText;
    combx_Unt: TComboBox;
    combx_MakerCd: TComboBox;
    stx_MakerNm: TStaticText;
    Ned_LstPrc: TNumEdit;
    Label31: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label9: TLabel;
    combx_DrugMgtCls: TComboBox;
    combx_DrugCls: TComboBox;
    combx_FrmCls: TComboBox;
    ed_PublEft: TEdit;
    ed_SnuhEft: TEdit;
    dbgd_Maker: TDBGrid;
    Label26: TLabel;
    chbx_SelfProdCd: TCheckBox;
    sbt_MakerDelete: TSpeedButton;
    sbt_Go: TSpeedButton;
    dtp_LstContDte: TDateTimePicker;
    dtp_LstContEDte: TDateTimePicker;
    dtp_SugaDte: TDateTimePicker;
    bbt_MtrSearch: TBitBtn;
    sbt_Modify: TSpeedButton;
    stx_MtrFrcCls: TStaticText;
    Label27: TLabel;
    ed_UseConvQty: TEdit;
    Label30: TLabel;
    combx_UseUnt: TComboBox;
    stx_DrugMgtClsNm: TStaticText;
    stx_DrugClsNm: TStaticText;
    CDSet_MtrQry: TADOQuery;
    DS_MtrQry: TDataSource;
    CDSet_MtrDetail: TADOQuery;
    CDSet_MtrCheck: TADOQuery;
    CDSet_Cloned: TADOQuery;
    CDSet_IsMtrValid: TADOQuery;
    CDSet_Maker: TADOQuery;
    CDSet_MakerASSET_CLS: TStringField;
    CDSet_MakerMTR_CD: TStringField;
    CDSet_MakerMTR_SUBCD: TStringField;
    CDSet_MakerMAKER_CD: TStringField;
    CDSet_MakerCHO_DTE: TStringField;
    CDSet_MakerCHO_RANK: TIntegerField;
    CDSet_MakerStateFlag: TStringField;
    CDSet_MakerLuMakerNm: TStringField;
    DS_Maker: TDataSource;
    chbx_PreOrderYn: TCheckBox;
    Label32: TLabel;
    Label36: TLabel;
    ckbx_DelYN: TCheckBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Bbt_CloseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Bbt_InsertClick(Sender: TObject);
    procedure Bbt_DeleteClick(Sender: TObject);
    procedure Bbt_SaveClick(Sender: TObject);
    procedure bbt_MtrQryClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ed_DeptChange(Sender: TObject);
    procedure ed_DeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DS_MtrQryDataChange(Sender: TObject; Field: TField);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormActivate(Sender: TObject);
    procedure ed_ConvQtyKeyPress(Sender: TObject; var Key: Char);
    procedure combx_VendorCdClick(Sender: TObject);
    procedure combx_VendorCdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure combx_MakerCdClick(Sender: TObject);
    procedure combx_MakerCdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure combx_AcctCdClick(Sender: TObject);
    procedure combx_MtrFrctClsChange(Sender: TObject);
    procedure dbgd_MakerColExit(Sender: TObject);
    procedure sbt_MakerDeleteClick(Sender: TObject);
    procedure CDSet_Maker1AfterEdit(DataSet: TDataSet);
    procedure CDSet_Maker1NewRecord(DataSet: TDataSet);
    procedure sbt_GoClick(Sender: TObject);
    procedure bbt_MtrSearchClick(Sender: TObject);
    procedure sbt_ModifyClick(Sender: TObject);
    procedure ed_DeptExit(Sender: TObject);
    procedure combx_MtrFrctCls_DClick(Sender: TObject);
    procedure combx_MtrFrctCls_DKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure combx_DrugMgtClsClick(Sender: TObject);
    procedure combx_DrugMgtClsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure combx_DrugClsClick(Sender: TObject);
    procedure combx_DrugClsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_MtrCdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_MtrSubCdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet_MakerAfterEdit(DataSet: TDataSet);
    procedure CDSet_MakerNewRecord(DataSet: TDataSet);
  private
    { Private declarations }

    ASSET_CLS, MTR_CD, MTR_SUBCD, MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, DRUG_MGT_CLS,
    EDI_NO, INS_CLS, FEECD, SUGA_DTE, FRM_CLS, DRUG_CLS, VENDOR_CD, MAKER_CD,
    MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, USE_UNT, CASE_UNT, CONV_QTY, USE_CONV_QTY,
    DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN, BUY_REQ_YN,
    INP_LIST_CD, SELF_PROD_CD, PUBL_EFT, SNUH_EFT, USE_DEPT_STCK_FLG, EQUIP_MGTNO,
    POSI_CD, CHK_YN, SUGA_CONF_FLAG, SAVE_CLS, REQ_PERS_NO, UPDT_DTE, UPDTPS, PREORDER_YN,// 물품코드정보
    PROT_STCK, SOME_STCK, // 자산관리부재고원장
    MAKER_COUNT,          // 선정회사 갯수
    CHA_DTETM, DEL_YN, DEL_DTE  : String;   // 물품코드변경이력

    CHO_RANK, MAKER_CHO, StateFlag : Variant;   // 선정회사

    UpdateFlag, InsertFlag : Integer; // 조회버튼을 클릭=> for updating, 추가버튼을 클릭=> for inserting
    oldMtrCd, oldMtrSubCd : String; //  조회한후 물품코드를 고쳐 생성시키고자 할때

    function  MtrCheck(AssetCls, MgtDept, Mtr_cd, Mtr_subcd :String) : Boolean;
    function  IsCodeValid : Boolean;
    function  IsMtrDup : Boolean;
    procedure IsMakerChoDup;
    procedure EntryInit;
    procedure FieldAssign;
    procedure ValueAssign;
    procedure EditBox_Clear;

  public
    { Public declarations }
  end;

var
  GE8103S0: TGE8103S0;

implementation

uses  DBT0, DBT1, GeFunc, ge1_t_04_c,
  GEWait, GE8201T0, GeCommon, GegValue;

{$R *.DFM}

//관리부서별 물품코드를 체크하는 루틴
function TGE8103S0.MtrCheck(AssetCls, MgtDept, Mtr_cd, Mtr_subcd :String) : Boolean;
var
  SameYn : Integer;
begin
  SameYn := 0;
  Result := False;
  with CDSet_IsMtrValid do
  begin
    Active := False;
    SQL.Clear;
    SQL.Text := ' select ASSET_CLS          ,      '
              + '        MGT_DEPT           ,      '
              + '        STR_MTR            ,      '
              + '        LEN(STR_MTR) LENGTH       '
              + '   from GEMGTMFT                  '
              + '  Where ASSET_CLS = :I_ASSET_CLS  '
              + '   And  MGT_DEPT  = :I_MGT_DEPT   ' ;

    Parameters.ParamByName('I_ASSET_CLS').Value := AssetCls;
    Parameters.ParamByName('I_MGT_DEPT').Value := MgtDept;
    Active := True;
    First;
    while not EOF do
    begin
      if FieldByName('STR_MTR').AsString = Copy(Mtr_cd,1,FieldByName('LENGTH').AsInteger) then
      begin
        inc(SameYn);
      end;
      Next;
    end;
    if SameYn = 0 then
    begin
      MessageDlg(stx_DeptNm.Caption+' 에서 관리하지 않는 물품코드입니다.'+#13+#13+'확인 후 다시 입력하십시요',mtWarning,[mbOK],0);
      Result := False;
    end ;

    //사용중지여부체크 되었을경우 현재고량이 존재하면 사용중지 할수 없음.
    if ckbx_DelYN.Checked then
    begin
       getMTR_INFO( CDSet_IsMtrValid,
                    AssetCls,
                    MgtDept,
                    Mtr_cd,
                    Mtr_subcd);

       if (RecordCount > 1 ) then
          if FieldByName('B_M_STCK_QTY').AsFloat <> 0 then
          begin
            MessageDlg('현재고량이 존재합니다. 사용중지 할수 없습니다',mtWarning,[mbOK],0);
            ckbx_DelYN.Checked := False;
            Result := False;
          end;
    end;

      Result := True;
  end;
end;

//사용자가 입력한 코드가 유효한지 여부를 체크하는 함수
function TGE8103S0.IsCodeValid: Boolean;
begin
 Result := False;
// 1.계정과목
  if Trim(combx_AcctCd_D.Text) = '' then
  begin
      ShowMessage('계정과목을  입력하세요!!');
      combx_AcctCd_D.SelectAll;
      combx_AcctCd_D.SetFocus;
      exit;
  end;

  if Trim(combx_AcctCd_D.Text) <> '' then
  begin
    if combx_AcctCd_D.Items.IndexOf(combx_AcctCd_D.Text) = -1 then
    begin
      ShowMessage('존재하지 않는 계정과목입니다. 확인후 다시 입력하세요!!');
      combx_AcctCd_D.SelectAll;
      combx_AcctCd_D.SetFocus;
      exit;
    end;
  end;

// 2.공급처코드
  if combx_VendorCd.Text <> '' then
  begin
    if combx_VendorCd.Items.IndexOf(combx_VendorCd.Text) = -1 then
    begin
      ShowMessage('존재하지 않는 공급처코드입니다. 확인후 다시 입력하세요!!');
      combx_VendorCd.SelectAll;
      combx_VendorCd.SetFocus;
      exit;
    end;
  end;

// 3.제조회사코드
  if combx_MakerCd.Text <> '' then
  begin
    if combx_MakerCd.Items.IndexOf(combx_MakerCd.Text) = -1 then
    begin
      ShowMessage('존재하지 않는 제조회사코드입니다. 확인후 다시 입력하세요!!');
      combx_MakerCd.SelectAll;
      combx_MakerCd.SetFocus;
      exit;
    end;
  end;

// 4.관리단위
  if Trim(combx_Unt.Text) <> '' then
  begin
    if combx_Unt.Items.IndexOf(combx_Unt.Text) = -1 then
    begin
      ShowMessage('존재하지 않는 관리단위입니다. 확인후 다시 입력하세요!!');
      combx_Unt.SelectAll;
      combx_Unt.SetFocus;
      exit;
    end;
  end;

 // 4.재고단위
  if Trim(combx_UseUnt.Text) <> '' then
  begin
    if combx_UseUnt.Items.IndexOf(combx_Unt.Text) = -1 then
    begin
      ShowMessage('존재하지 않는 재고단위입니다. 확인후 다시 입력하세요!!');
      combx_UseUnt.SelectAll;
      combx_UseUnt.SetFocus;
      exit;
    end;
  end;

// 5.포장단위
  if Trim(combx_CaseUnt.Text) <> '' then
  begin
    if combx_CaseUnt.Items.IndexOf(combx_CaseUnt.Text) = -1 then
    begin
      ShowMessage('존재하지 않는 포장단위입니다. 확인후 다시 입력하세요!!');
      combx_CaseUnt.SelectAll;
      combx_CaseUnt.SetFocus;
      exit;
    end;
  end;

// 6.물품분류
  if combx_MtrFrctCls_D.Text <> '' then
  begin
    if combx_MtrFrctCls_D.Items.IndexOf(combx_MtrFrctCls_D.Text) = -1 then
    begin
      ShowMessage('존재하지 않는 물품분류입니다. 확인후 다시 입력하세요!!');
      combx_MtrFrctCls_D.SelectAll;
      combx_MtrFrctCls_D.SetFocus;
      exit;
    end;
  end;

// 7.사용부서재고
  if combx_UseDeptStck.Text <> '' then
  begin
    if combx_UseDeptStck.Items.IndexOf(combx_UseDeptStck.Text) = -1 then
    begin
      ShowMessage('존재하지 않는 사용부서재고 Flag 입니다. 확인후 다시 입력하세요!!');
      combx_UseDeptStck.SelectAll;
      combx_UseDeptStck.SetFocus;
      exit;
    end;
  end;

// 8.약품관리구분
  if combx_DrugMgtCls.Text <> '' then
  begin
    if combx_DrugMgtCls.Items.IndexOf(combx_DrugMgtCls.Text) = -1 then
    begin
      ShowMessage('존재하지 않는 약품관리구분입니다. 확인후 다시 입력하세요!!');
      combx_DrugMgtCls.SelectAll;
      combx_DrugMgtCls.SetFocus;
      exit;
    end;
  end;

// 9.약품구분
  if combx_DrugCls.Text <> '' then
  begin
    if combx_DrugCls.Items.IndexOf(combx_DrugCls.Text) = -1 then
    begin
      ShowMessage('존재하지 않는 약품구분입니다. 확인후 다시 입력하세요!!');
      combx_DrugCls.SelectAll;
      combx_DrugCls.SetFocus;
      exit;
    end;
  end;

// 10.제형구분
  if combx_FrmCls.Text <> '' then
  begin
    if combx_FrmCls.Items.IndexOf(combx_FrmCls.Text) = -1 then
    begin
      ShowMessage('존재하지 않는 제형구분입니다. 확인후 다시 입력하세요!!');
      combx_FrmCls.SelectAll;
      combx_FrmCls.SetFocus;
      exit;
    end;
  end;

// 11. 환산량이 >= 2 인 경우 포장단위는 반드시 입력해야 함
  if ed_ConvQty.Text <> '' then
  begin
    if StrToInt(ed_ConvQty.Text) >= 2 then
    begin
      if combx_CaseUnt.Text = '' then
      begin
        ShowMessage('환산수량이 2 이상이므로 포장단위를 입력하세요!!');
        combx_CaseUnt.SelectAll;
        combx_CaseUnt.SetFocus;
        exit;
      end;
    end;
  end;

 Result := True;
end;

// 입력항목을 초기화하는 루틴
procedure TGE8103S0.EntryInit;
begin
  ed_MtrCd.Text := '';
  ed_MtrSubCd.Text := '01';
  combx_AcctCd_D.Text := '';
  ed_MtrNmKor.Text := '';
  ed_MtrNmEng.Text := '';

  ed_Sz.Text := '';
  Ned_LstPrc.Text := '0';
//  ed_LstContDte.Text  := '';
//  ed_LstContEDte.Text := '';
  dtp_LstContDte.Date  := StrToDate('9999-12-31');
  dtp_LstContEDte.Date := StrToDate('9999-12-31');
  combx_VendorCd.Text := '';
  stx_VendorNm.Caption := '';
  combx_MakerCd.Text := '';
  stx_MakerNm.Caption := '';
  combx_Unt.Text := '';
  combx_UseUnt.Text := '';
  ed_ConvQty.Text := '';
  ed_UseConvQty.Text := '';
  combx_CaseUnt.Text := '';
  combx_MtrFrctCls_D.Text := '';
  stx_MtrFrcCls.Caption := '';
  ckbx_PrcContYN.Checked := False;
  chbx_BuyReqCls.Checked := True;
  Ned_SomeStck.Text := '0';
  Ned_ProtStck.Text := '0';
  chbx_InsCls.Checked := False;
  ed_EDINo.Text := '';
  ed_FeeCd.Text := '';
  combx_DrugMgtCls.Text := '';
//  ed_SugaDte.Text := '';
  dtp_SugaDte.Date := StrToDate('9999-12-31');
  chbx_InpListCd.Checked := False;
  ed_PosiCd.Text := '';
  ed_ReqPersNo.Text := '';
  combx_UseDeptStck.Text := '';
  ed_PublEft.Text := '';
  ed_SnuhEft.Text := '';
  combx_DrugCls.Text := '';
  combx_FrmCls.Text := '';
  chbx_SelfProdCd.Checked := False;
  ckbx_DelYN.Checked := false;  
end;

procedure TGE8103S0.FieldAssign;
begin
  with CDSet_MtrDetail do
  begin
    ed_MtrCd.Text          := FieldByName('MTR_CD').AsString;
    ed_MtrSubCd.Text       := FieldByName('MTR_SUBCD').AsString;
    ckbx_DelYN.Checked     := (FieldByName('DEL_YN').AsString = 'Y');  //2005-01-28
    combx_AcctCd_D.Text    := FieldByName('ACCT_CD').AsString;
    combx_MtrFrctCls_D.Text:= FieldByName('MTR_FRCT_CLS').AsString;
    combx_MtrFrctCls_DClick(combx_MtrFrctCls_D);
    ed_EDINo.Text          := FieldByName('EDI_NO').AsString;
    ed_FeeCd.Text          := FieldByName('FEECD').AsString;
    if FieldByName('SUGA_DTE').AsString <> '' then
      dtp_SugaDte.Date     := StrToDate(FieldByName('SUGA_DTE').AsString);
    combx_VendorCd.Text    := FieldByName('VENDOR_CD').AsString;
    combx_VendorCdClick(combx_VendorCd);
    combx_MakerCd.Text     := FieldByName('MAKER_CD').AsString;
    combx_MakerCdClick(combx_MakerCd);
    ed_MtrNmKor.Text       := FieldByName('MTR_NM_KOR').AsString;
    ed_MtrNmEng.Text       := FieldByName('MTR_NM_ENG2').AsString;

    ed_Sz.Text             := FieldByName('SZ').AsString;
    combx_Unt.Text         := FieldByName('UNT').AsString;
    combx_UseUnt.Text      := FieldByName('USE_UNT').AsString;
    combx_CaseUnt.Text     := FieldByName('CASE_UNT').AsString;
    ed_ConvQty.Text        := FieldByName('CONV_QTY').AsString;
    ed_UseConvQty.Text     := FieldByName('USE_CONV_QTY').AsString;
    Ned_LstPrc.Text        := FieldByName('LST_PRC').AsString;
    if FieldByName('LST_CONT_DTE').AsString <> '' then
      dtp_LstContDte.Date  := StrToDate(FieldByName('LST_CONT_DTE').AsString);
    if FieldByName('LAST_CONT_EDTE').AsString <> '' then
      dtp_LstContEDte.Date := StrToDate(FieldByName('LAST_CONT_EDTE').AsString);
    ckbx_PrcContYN.Checked := Boolean(FieldByName('PRC_CONT_YN').AsString = 'Y');
    chbx_BuyReqCls.Checked := Boolean(FieldByName('BUY_REQ_YN').AsString = 'Y');
    chbx_InpListCd.Checked := Boolean(FieldByName('INP_LIST_CD').AsString = 'Y');
    chbx_InsCls.Checked    := Boolean(FieldByName('INS_CLS').AsString = 'Y');
    chbx_PreOrderYn.Checked:= Boolean(FieldByName('PREORDER_YN').AsString = 'Y');
    combx_UseDeptStck.Text := FieldByName('USE_DEPT_STCK_FLG').AsString;
    ed_PosiCd.Text         := FieldByName('POSI_CD').AsString;
    ed_ReqPersNo.Text      := FieldByName('REQ_PERS_NO').AsString;
    Ned_ProtStck.Text      := FieldByName('PROT_STCK').AsString;
    Ned_SomeStck.Text      := FieldByName('SOME_STCK').AsString;
    combx_DrugMgtCls.Text  := FieldByName('DRUG_MGT_CLS').AsString;
    combx_DrugMgtClsClick(combx_DrugMgtCls);
    combx_DrugCls.Text     := FieldByName('DRUG_CLS').AsString;
    combx_DrugClsClick(combx_DrugCls);
    combx_FrmCls.Text      := FieldByName('FRM_CLS').AsString;
    ed_PublEft.Text        := FieldByName('PUBL_EFT').AsString;
    ed_SnuhEft.Text        := FieldByName('SNUH_EFT').AsString;
  end;
end;

// 물품을 입력할때 중복입력 방지 위한 체크 함수
function TGE8103S0.IsMtrDup : Boolean;
var
  sMtrCd, sSubCd, MTR_CD, MTR_SUBCD : String;
begin
  if not(CDSet_MtrDetail.Active) then // 조회없이 바로 생성시키는 경우
  begin
      CDSet_MtrCheck.Active := False;
      CDSet_MtrCheck.SQL.Clear;
      CDSet_MtrCheck.SQL.Text := ' select ASSET_CLS     ,          '
                               + '        MTR_CD        ,          '
                               + '        MTR_SUBCD                '
                               + ' from GEMTCDIT                   '
                               + ' where ASSET_CLS  = :I_ASSET_CLS '
                               + '   and MTR_CD     = :I_MTR_CD    '
                               + '   and MTR_SUBCD  = :I_MTR_SUBCD '
                               + '   and BUY_REQ_YN = ''Y''        ' ;


      CDSet_MtrCheck.Parameters.ParamByName('I_ASSET_CLS').Value := '1' ;
      CDSet_MtrCheck.Parameters.ParamByName('I_MTR_CD').Value    := ed_MtrCd.Text;
      CDSet_MtrCheck.Parameters.ParamByName('I_MTR_SUBCD').Value := ed_MtrSubCd.text ;

      CDSet_MtrCheck.Active := True;
       
      if CDSet_MtrCheck.RecordCount > 0 then
      begin
         MessageDlg('물품코드가 이미 존재합니다.!!', mtWarning,[mbOK],0);
         ed_MtrCd.SelectAll;
         ed_MtrCd.SetFocus;
         Result := True;
      end
      else
      begin
        Result := False;
        InsertFlag := 1;
      end;
  end
  else
  begin
    if   (ed_MtrCd.Text <> '') and (ed_MtrSubCd.Text <> '') then
    begin

       sMtrCd    := ed_MtrCd.Text;
       sSubCd    := ed_MtrSubCd.text ;

       CDSet_Cloned.Clone(CDSet_MtrDetail);

       if  CDSet_Cloned.Locate('MTR_CD;MTR_SUBCD', VarArrayOf([ sMtrCd,sSubCd]),[]) then
       begin
         MessageDlg('물품코드가 이미 존재합니다.!!', mtWarning,[mbOK],0);
         ed_MtrCd.SelectAll;
         ed_MtrCd.SetFocus;
         Result := True;
       end
       else
       begin
         Result := False;
         InsertFlag := 1;
       end;
    end;
  end;
end;

procedure TGE8103S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.CDSet_Maker_Nm.Close; // lookupfield 용
   DM1.CDSet_VendorNm.Close;
   with DM0 do
   begin
     CDS152.Close;
     CDS181.Close;
     CDS158.Close;
     CDS165.Close;
     CDS166.Close;
   end;
    Action := caFree;
    GE8103S0 := nil;
end;

procedure TGE8103S0.Bbt_CloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE8103S0.FormCreate(Sender: TObject);
begin
  ShowWait(4);
  Application.ProcessMessages;

  UpdateFlag := 0;
  InsertFlag := 0;

  // 거래처 코드
  with DM1.CDSet_VendorNm do
  begin
    Active := False;
    Active := True;
    First;
    while not EOF do
    begin
      combx_VendorCd.Items.Add(FieldbyName('VENDOR_CD').AsString);
      Next;
    end;
  end;

  // 제조회사
  with DM1.CDSet_Maker_Nm do
  begin
    Active := False;
    Active := True;
    First;
    while not EOF do
    begin
      combx_MakerCd.Items.Add(FieldbyName('MAKER_CD').AsString);
      Next;
    end;
  end;
  HideWait;
end;

procedure TGE8103S0.ValueAssign;
var
  i : Integer;
begin
  ASSET_CLS         := '1';
  MTR_CD            := ed_MtrCd.Text;
  MTR_SUBCD         := ed_MtrSubCd.Text;
  MGT_DEPT          := ed_Dept.Text;
  ACCT_CD           := combx_AcctCd_D.Text;
  MTR_FRCT_CLS      := combx_MtrFrctCls_D.Text;
  EDI_NO            := ed_EDINo.Text;
  if chbx_InsCls.Checked then
    INS_CLS         := 'Y'
  else
    INS_CLS         := 'N';
  FEECD             := ed_FeeCd.Text;
//  SUGA_DTE          := ed_SugaDte.Text;
  SUGA_DTE          := DateToStr(dtp_SugaDte.Date);
  VENDOR_CD         := combx_VendorCd.Text;
  MAKER_CD          := combx_MakerCd.Text;

  {영문명만 입력했을때에는 한글명에도 영문명을 입력함 }
  if (ed_MtrNmKor.Text = '') and (ed_MtrNmEng.Text <> '') then
  begin
    MTR_NM_KOR      := ed_MtrNmEng.Text;
    MTR_NM_ENG2     := ed_MtrNmEng.Text;
  end
  else
  begin
    MTR_NM_KOR      := ed_MtrNmKor.Text;
    MTR_NM_ENG2     := ed_MtrNmEng.Text;
  end;
  MTR_NM_ENG1       := MTR_NM_ENG2;   //상품명 삭제하면서 영문명과 동일하게 처리
  SZ                := ed_Sz.Text;
  UNT               := combx_Unt.Text;
  USE_UNT           := combx_UseUnt.Text;
  CASE_UNT          := combx_CaseUnt.Text;
  if ed_ConvQty.Text <> '' then
    CONV_QTY        := ed_ConvQty.Text
  else
    CONV_QTY        := '1'; // default

  if ed_UseConvQty.Text <> '' then
    USE_CONV_QTY    := ed_UseConvQty.Text
  else
    USE_CONV_QTY    := '1'; // default

  DCMAL_YN          := 'N';
  LST_PRC           := Ned_LstPrc.Text;
//  LST_CONT_DTE      := ed_LstContDte.Text;
//  LAST_CONT_EDTE    := ed_LstContEDte.Text;
  LST_CONT_DTE      := DateToStr(dtp_LstContDte.Date);
  LAST_CONT_EDTE    := DateToStr(dtp_LstContEDte.Date);
  if ckbx_PrcContYN.Checked then
     PRC_CONT_YN    := 'Y'
  else
     PRC_CONT_YN    := 'N';
  if chbx_BuyReqCls.Checked then
     BUY_REQ_YN     := 'Y'
  else
     BUY_REQ_YN     := 'N';
  if chbx_InpListCd.Checked then
     INP_LIST_CD    := 'Y'
  else
     INP_LIST_CD    := 'N';
  if chbx_SelfProdCd.Checked then
     SELF_PROD_CD      := 'Y'
  else
     SELF_PROD_CD      := 'N';
  if chbx_PreOrderYn.Checked then
     PREORDER_YN      := 'Y'
  else
     PREORDER_YN      := 'N';     //선납여부 체크
  USE_DEPT_STCK_FLG := combx_UseDeptStck.Text;
  POSI_CD           := ed_PosiCd.Text;
  CHK_YN            := 'N';
  SAVE_CLS          := 'N';
  REQ_PERS_NO       := ed_ReqPersNo.Text ;
  DEL_YN            := 'N';
  if (ckbx_DelYN.Checked) then
     DEL_YN            := 'Y';
  DEL_DTE           := DateToStr(Date);
  UPDT_DTE          := DateToStr(Date);
  UPDTPS            := s_UserId;
  SOME_STCK         := Ned_SomeStck.Text;
  PROT_STCK         := Ned_ProtStck.Text;
  CHA_DTETM         := FormatDateTime('YYYY-MM-DD HH:nn:SS',now);
  DRUG_MGT_CLS      := combx_DrugMgtCls.Text;
  DRUG_CLS          := combx_DrugCls.Text;
  FRM_CLS           := combx_FrmCls.Text;
  PUBL_EFT          := ed_PublEft.Text;
  SNUH_EFT          := ed_SnuhEft.Text;

  with CDSet_Maker do
  begin
    MAKER_COUNT     := IntToStr(RecordCount);   // 0 이면 약품선정회사테이블 no touch.
    CHO_RANK        := VarArrayCreate([0, RecordCount -1], VarOleStr);
    MAKER_CHO       := VarArrayCreate([0, RecordCount -1], VarOleStr);
    StateFlag       := VarArrayCreate([0, RecordCount -1], VarOleStr);
    First;
    i := 0;
    while not EOF do
    begin
      CHO_RANK[i]   := FieldByName('CHO_RANK').AsString;
      MAKER_CHO[i]  := FieldByName('MAKER_CD').AsString;
      StateFlag[i]  := FieldByName('StateFlag').AsString;
      Next;
      inc(i);
    end;
  end;
end;

procedure TGE8103S0.IsMakerChoDup;
var
  sMaker, sMtrCd, MAKER_CD, MTR_CD : String;
begin
  if CDSet_Maker.State = dsBrowse then exit;
  if not(CDSet_Maker.Active) then exit;
  if (dbgd_Maker.Fields[1].Text = '') then exit;

  with CDSet_Maker do
  begin
    sMaker   := dbgd_Maker.Fields[1].Text;
    CDSet_Cloned.Clone(CDSet_Maker);
    if CDSet_Cloned.Locate('MAKER_CD', sMaker,[]) then
    begin
      ShowMessage('선정회사코드가 이미 존재합니다.!!');
      CDSet_Maker.Cancel;
      dbgd_Maker.SelectedIndex := 1;   // 커서의 위치를 맨앞으로 이동
      exit;
   end;
  end;
end;

procedure TGE8103S0.Bbt_InsertClick(Sender: TObject);
begin
  if Bbt_Insert.Caption = '추가(&N)' then
  begin
{2004-09-14
    EntryInit;
    // 선정회사 초기화
    if not(CDSet_Maker.Active) then CDSet_Maker.Open;
    if CDSet_Maker.RecordCount > 0 then
       CDSet_Maker.DeleteRecords(arAll);

}
    if not(CDSet_MtrQry.Active) then CDSet_MtrQry.Open;
    CDSet_MtrQry.Append;
    InsertFlag := 1; // 조회,저장,삭제버튼을 클릭하면 0로 바뀜
    UpdateFlag := 0;
    EditBox_Clear;
    chbx_BuyReqCls.Checked := True;
    ed_MtrCd.SetFocus ;
  end
  else begin
    InsertFlag := 0;
    UpdateFlag := 1;
    Bbt_Insert.Caption := '추가(&N)'
  end;

end;

procedure TGE8103S0.EditBox_Clear;
var
 i : integer;
begin
   for i := 0 to (ComponentCount - 1) do
   begin
      if (Components[i] is TEdit) then
      begin
        if TEdit(Components[i]).Tag = 100 then
         TEdit(Components[i]).Text := '';
      end
      else if (Components[i] is TComboBox) then
      begin
        if TComboBox(Components[i]).Tag = 100 then
         TComboBox(Components[i]).Text := '';
      end
      else if (Components[i] is TStaticText) then
      begin
        if TStaticText(Components[i]).Tag = 100 then
         TStaticText(Components[i]).Caption := '';
      end;
   end;
end;

procedure TGE8103S0.Bbt_DeleteClick(Sender: TObject);
var
  rv : Longint;
begin
   if CDSet_MtrDetail.RecordCount < 1 then
   begin
     MessageDlg('삭제할 물품을 선택하십시요.!!', mtWarning, [mbOK],0);
     exit;
   end;

   ValueAssign;

   if MessageDlg('약품코드를 정말로 삭제하시겠습니까?', mtConfirmation, [mbYes,mbNo],0) = mrYes then
   begin
     rv := ge1_t_04_062(ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM, MGT_DEPT, ACCT_CD,
                        MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO, INS_CLS, FEECD, SUGA_DTE,
                        FRM_CLS, DRUG_CLS, VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2,
                        MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY, DCMAL_YN, LST_PRC,
                        LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN, BUY_REQ_YN, INP_LIST_CD,
                        SELF_PROD_CD, PUBL_EFT, SNUH_EFT, USE_DEPT_STCK_FLG, POSI_CD, CHK_YN,
                        SAVE_CLS, REQ_PERS_NO, DEL_YN, DEL_DTE, UPDT_DTE, UPDTPS, PROT_STCK,
                        SOME_STCK, MAKER_COUNT, CHO_RANK, MAKER_CHO, StateFlag, PREORDER_YN);

    if rv <= 0 then
        MessageDlg('삭제중 에러가 발생했습니다.!!', mtError, [mbOK],0)
     else
     begin
       MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);

        //2005-01-28
        if  (CDSet_MtrQry.Active) and
            (CDSet_MtrQry.RecordCount > 0) then
        begin
           CDSet_MtrQry.Delete;
        end
        else
        begin
           Bbt_InsertClick(Sender);
        end;
     end;
   end;
end;

procedure TGE8103S0.Bbt_SaveClick(Sender: TObject);
var
  rv : Longint;
  newMtrCd, newMtrSubCd : String;
  sAssetCls : String;
  TempMark : TBookMark;
begin
   if StrToIntDef(ed_ConvQty.Text, 1) < 1 then
   begin
     MessageDlg('0보다 큰 환산량을 입력하십시요.!!', mtWarning, [mbOK],0);
     ed_ConvQty.SelectAll;
     ed_ConvQty.SetFocus;
     Exit;
   end;

   if CDSet_Maker.State in [dsEdit, dsInsert] then CDSet_Maker.Post;
   
   sAssetCls := '1';
   if not(MtrCheck(sAssetCls, ed_Dept.Text, ed_MtrCd.Text, ed_MtrSubcd.Text)) then
   begin
     ed_MtrCd.SelectAll;
     ed_MtrCd.SetFocus;
     exit;
   end;

   if not(IsCodeValid) then exit;  // 코드유효여부 체크 루틴

   {Insert .......}

   if InsertFlag = 0 then  // 조회버튼을 누른후 기존물품코드를 수정후 생성하는 루틴
   begin
     newMtrCd    := ed_MtrCd.Text;
     newMtrSubCd := ed_MtrSubCd.Text;

     // 기존의 물품코드를 수정여부....
     if (oldMtrCd = newMtrCd) and (oldMtrSubCd = newMtrSubCd) then
     begin
        UpdateFlag := 1;
        InsertFlag := 0;
     end
     else
     begin
        InsertFlag := 1;
        UpdateFlag := 0;
     end;

   end;

   if InsertFlag = 1 then
   begin
     if IsMtrDup then
     begin
//       InsertFlag := 0;
       Bbt_Insert.Caption := '추가 취소';
       exit;  // 코드 중복여부 체크 함수
     end;

     ValueAssign;

     ShowWait(2);
     Application.ProcessMessages;
     rv := ge1_t_04_060(ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM, MGT_DEPT, ACCT_CD,
                        MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO, INS_CLS, FEECD, SUGA_DTE,
                        FRM_CLS, DRUG_CLS, VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2,
                        MTR_NM_ENG1, SZ, UNT, USE_UNT, CASE_UNT, CONV_QTY, USE_CONV_QTY, DCMAL_YN, LST_PRC,
                        LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN, BUY_REQ_YN, INP_LIST_CD,
                        SELF_PROD_CD, PUBL_EFT, SNUH_EFT, USE_DEPT_STCK_FLG, POSI_CD, CHK_YN,
                        SAVE_CLS, REQ_PERS_NO, UPDT_DTE, UPDTPS, PROT_STCK,
                        SOME_STCK, MAKER_COUNT, CHO_RANK, MAKER_CHO, StateFlag, PREORDER_YN,DEL_YN);
     HideWait;

     if rv <= 0 then
     begin
        MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0);
        exit;

     end;
   end;

   {Update .......}
   if UpdateFlag = 1 then
   begin
     ValueAssign;
     ShowWait(2);
     Application.ProcessMessages;
     rv := ge1_t_04_061(ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM, MGT_DEPT, ACCT_CD,
                        MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO, INS_CLS, FEECD, SUGA_DTE,
                        FRM_CLS, DRUG_CLS, VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2,
                        MTR_NM_ENG1, SZ, UNT, USE_UNT, CASE_UNT, CONV_QTY, USE_CONV_QTY, DCMAL_YN, LST_PRC,
                        LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN, BUY_REQ_YN, INP_LIST_CD,
                        SELF_PROD_CD, PUBL_EFT, SNUH_EFT, USE_DEPT_STCK_FLG, POSI_CD, CHK_YN,
                        SAVE_CLS, REQ_PERS_NO, UPDT_DTE, UPDTPS, PROT_STCK,
                        SOME_STCK, MAKER_COUNT, CHO_RANK, MAKER_CHO, StateFlag, PREORDER_YN,DEL_YN);
    HideWait;

    if rv <= 0 then
     begin
        MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0);
        exit;
     end
     else
     begin
           //2005-01-28
        ShowWait(2);
        Application.ProcessMessages;
        rv := crtGEMTINIT(FormatDateTime('YYYY-MM',Date), ed_Dept.Text);
        HideWait;
        if rv <> 1 then
        begin
          MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0);
          exit;
        end       ;


        Bbt_Insert.Caption := '추가(&N)';
     end;
   end;

   //2005-01-28
   ShowWait(2);
   Application.ProcessMessages;
   rv := crtGEMTINIT(FormatDateTime('YYYY-MM',Date), ed_Dept.Text);
   HideWait;
   if rv <> 1 then
   begin
     MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0);
     exit;
   end       ;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);   

  sbt_ModifyClick(Sender)
end;


procedure TGE8103S0.bbt_MtrQryClick(Sender: TObject);
begin
{LCN
  if ed_Dept.Text <> 'PHM' then
  begin
    ShowMessage('작업권한이 없습니다.');
    exit;
  end;
}
  if TBitBtn(Sender).Name = 'bbt_MtrQry' then
  begin
     ShowWait(1);
     Application.ProcessMessages;
  end;

  with CDSet_MtrQry do
  begin
    Active := False;
    CDSet_MtrQry.SQL.Clear;
    CDSet_MtrQry.SQL.Text := ' SELECT ASSET_CLS      ,         '
                           + '       MTR_CD         ,          '
                           + '       MTR_SUBCD      ,          '
                           + '       MGT_DEPT       ,          '
                           + '       ACCT_CD        ,          '
                           + '       MTR_FRCT_CLS   ,          '
                           + '       MTR_NM_KOR     ,          '                           
                           + '       AFTER_MTR_YN              '
                           + '  FROM GEMTCDIT                  '
                           + ' WHERE MGT_DEPT    = :I_MGT_DEPT '
                           + '   AND BUY_REQ_YN  = ''Y''       '
                           + '   AND ASSET_CLS   = ''1''       '                           
                           + ' ORDER BY MTR_CD                 ';

    Parameters.ParamByName('I_MGT_DEPT').Value := ed_Dept.Text;
    Active := True;
    HideWait;
    if (RecordCount < 1) then
    begin

      MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
      exit;
    end;
  end;

  InsertFlag := 0; // 1: ready for inserting, 0 : not ready for inserting
  UpdateFlag := 1; // 1: ready for updating, 0 : not ready for updating

end;

procedure TGE8103S0.FormShow(Sender: TObject);
var
   wKey : Word;
begin
  // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
  ed_Dept.Text := GetDept(s_UserId);
  wKey := VK_RETURN;
  ed_DeptKeyDown(Sender, wKey, []);
  Bbt_Delete.Visible := (s_UserId = gsAdmin); // 관리자만 삭제 버튼 사용가능2005-01-28
end;


procedure TGE8103S0.ed_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin

     ed_DeptExit(Sender);  //2004-07-07 물품분류안나오는오류 수정
  end;
end;

procedure TGE8103S0.ed_DeptChange(Sender: TObject);
var
   wKey : Word;
begin
   stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
//   wKey := VK_RETURN;
//   ed_DeptKeyDown(Sender, wKey, []);
end;

procedure TGE8103S0.DS_MtrQryDataChange(Sender: TObject; Field: TField);
begin
  if (CDSet_MtrQry.RecordCount = 0 ) and (CDSet_MtrQry.State <> dsInsert) then Exit;



  ed_MtrCd.Text      := CDSet_MtrQry.FieldByName('MTR_CD').AsString  ;
  ed_MtrSubCd.Text   := CDSet_MtrQry.FieldByName('MTR_SUBCD').AsString;

  sbt_ModifyClick(Sender); //2005-01-28

end;

procedure TGE8103S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if ActiveControl is TDBGrid then exit;
    SelectNext(ActiveControl as TWinControl, True,True);
  end;
end;

procedure TGE8103S0.FormActivate(Sender: TObject);
var
   i, nPos : Integer;
   sSubCD, sAsset, sCD : String;
begin
  
   with DM0 do
   begin
      with CDS152 do
      begin
         if not(Active) then
         begin
            Parameters.ParamByName('I_CODEGUBN').Value := '152';
            Open;
         end;
         if combx_Unt.Items.Count <= 0 then
         begin
           First;
           while not EOF do
           begin
             combx_Unt.Items.Add(FieldbyName('CCD').AsString); // 관리단위
             combx_UseUnt.Items.Add(FieldbyName('CCD').AsString); // 재고단위
             combx_CaseUnt.Items.Add(FieldbyName('CCD').AsString); // 포장단위
             Next;
           end;
         end;
      end;

      with CDS181 do
      begin
         if not(Active) then
         begin
            Parameters.ParamByName('I_CODEGUBN').Value := '181'; // 사용부서재고 Flag
            Open;
         end;
         if combx_UseDeptStck.Items.Count <= 0 then
         begin
           First;
           while not EOF do
           begin
             combx_UseDeptStck.Items.Add(FieldbyName('CCD').AsString);
             Next;
           end;
         end;
      end;

      with CDS158 do
      begin
         if not(Active) then
         begin
            Parameters.ParamByName('I_CODEGUBN').Value := '158'; // 제형 구분
            Open;
         end;
         if combx_FrmCls.Items.Count <= 0 then
         begin
           First;
           while not EOF do
           begin
             combx_FrmCls.Items.Add(FieldbyName('CCD').AsString);
             Next;
           end;
         end;
      end;

      with CDS165 do
      begin
         if not(Active) then begin
            Parameters.ParamByName('I_CODEGUBN').Value := '165'; // 약품구분
            Open;
         end;
         if combx_DrugCls.Items.Count <= 0 then
         begin
           First;
           while not EOF do
           begin
             combx_DrugCls.Items.Add(FieldbyName('CCD').AsString);
             Next;
           end;
         end;
      end;

      with CDS166 do
      begin
         if not(Active) then begin
            Parameters.ParamByName('I_CODEGUBN').Value := '166'; // 약품 관리구분
            Open;
         end;
         if combx_DrugMgtCls.Items.Count <= 0 then
         begin
           First;
           while not EOF do
           begin
             combx_DrugMgtCls.Items.Add(FieldbyName('CCD').AsString);
             Next;
           end;
         end;
      end;
   end;
   DM1.CDSet_Maker_Nm.Active := False; // lookupfield 용
   DM1.CDSet_Maker_Nm.Active := True;  // lookupfield 용

   if (GE8201S0 = nil) or (Self.Handle <> GE8201S0.hCallForm) then Exit;

   for i := 0 to (GE8201S0.slMarkItem.Count - 1) do begin    // 담아온 내용을 수행
      sSubCD := GE8201S0.slMarkItem.Strings[i];              // 자산구분을 가져온다.
      nPos   := Pos(':', sSubCD);
      sAsset := Copy(sSubCD, 1, (nPos - 1));
      Delete(sSubCD, 1, nPos);

      nPos   := Pos(':', sSubCD);               // 물품코드 7자리
      sCD    := Copy(sSubCD, 1, (nPos - 1));
      Delete(sSubcd, 1, nPos);
      // 0:0:0 이므로 나머지는 자동으로 부코드로 들어간다.

//      with CDSet_MtrDetail do begin
         EntryInit;
         InsertFlag := 1; // 조회,저장,삭제버튼을 클릭하면 0로 바뀜
         UpdateFlag := 0;
//         Combx_AsstCls.Text := sAsset;
         ed_MtrCd.Text    := sCD;
         ed_MtrSubCd.Text := sSubCD;
         sbt_ModifyClick(sbt_Modify);
//         if (State = dsInsert) then Post;
//      end;
   end;

end;

procedure TGE8103S0.ed_ConvQtyKeyPress(Sender: TObject; var Key: Char);
begin
   // 숫자만 받아들이도록 하는 루틴
  if (Sender = ed_ConvQty) and (not (Key in ['0'..'9',#8])) then Key := #0;
end;

procedure TGE8103S0.combx_VendorCdClick(Sender: TObject);
begin
  if combx_VendorCd.Text = '' then exit;
  with DM1 do
  begin
    CDSet_VndrCdNm.Active := False;
    CDSet_VndrCDNm.Parameters.ParamByName('I_VENDOR_CD').Value := combx_VendorCd.Text;
    CDSet_VndrCdNm.Active := True;
    stx_VendorNm.Caption := CDSet_VndrCdNm.FieldByName('VENDOR_NM').AsString ;
  end;

end;

procedure TGE8103S0.combx_VendorCdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then combx_VendorCdClick(Sender);
end;

procedure TGE8103S0.combx_MakerCdClick(Sender: TObject);
begin
  if combx_MakerCd.Text = '' then exit;
  with DM1 do
  begin
    CDSet_MakerNmQry.Active := False;
    CDSet_MakerNmQry.Parameters.ParamByName('I_MAKER_CD').Value := combx_MakerCd.Text;
    CDSet_MakerNmQry.Active := True;
    stx_MakerNm.Caption := CDSet_MakerNmQry.FieldByName('MAKER_NM').AsString ;
  end;

end;

procedure TGE8103S0.combx_MakerCdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then combx_MakerCdClick(Sender);
end;

procedure TGE8103S0.combx_AcctCdClick(Sender: TObject);
begin
  combx_AcctCd_D.Text := combx_AcctCd.Text;
end;

procedure TGE8103S0.combx_MtrFrctClsChange(Sender: TObject);
var
   sAnd : String;
begin
   
   CDSet_MtrQry.Filtered := False;
   sAnd := '';
   CDSet_MtrQry.Filter := '';

   if (combx_AcctCd.Text <> '') then
   begin
      CDSet_MtrQry.Filter := 'ACCT_CD = '''+ combx_AcctCd.Text+ '''';
      sAnd := ' and ';
   end;

   if (combx_MtrFrctCls.Text <> '') then
   begin
      CDSet_MtrQry.Filter := CDSet_MtrQry.Filter + sAnd + 'MTR_FRCT_CLS = ''' + combx_MtrFrctCls.Text+ '''';
   end;
   CDSet_MtrQry.Filtered := True;

end;

procedure TGE8103S0.dbgd_MakerColExit(Sender: TObject);
begin
  if dbgd_Maker.SelectedIndex = 1 then
     IsMakerChoDup;
end;

procedure TGE8103S0.sbt_MakerDeleteClick(Sender: TObject);
var
   lQuery : TADOQuery;
   llRc   : Integer;
begin

   if (CDSet_Maker.RecordCount = 0) then exit;

   if MessageDlg('선정회사를 삭제하시겠습니까?', mtConfirmation, [mbYes,mbNo],0) = mrNo then Exit;

   CDSet_Maker.Edit;
   CDSet_Maker.FieldByName('ASSET_CLS').Value := '1';
   CDSet_Maker.FieldByName('MTR_CD').Value := ed_MtrCd.Text;
   CDSet_Maker.FieldByName('MTR_SUBCD').Value := ed_MtrSubCd.Text;
   if CDSet_Maker.FieldByName('StateFlag').AsString <> 'I' then
   begin
      lQuery := TADOQuery.Create(Application);
      lQuery.Connection := DM0.ADOConnection1 ;
      llRc := begin_work(lQuery);
      try

         lQuery.SQL.Clear ;
         lQuery.SQL.Text := ' delete                            '
                          + '  from  GEDRGCPT                   '
                          + ' where  ASSET_CLS     =:ASSET_CLS  '
                          + '   and  MTR_CD        =:MTR_CD     '
                          + '   and  MTR_SUBCD     =:MTR_SUBCD  '
                          + '   and  MAKER_CD      =:MAKER_CD   ';

         lQuery.Parameters.ParamByName('ASSET_CLS').Value := CDSet_Maker.FieldByName('ASSET_CLS').AsString;
         lQuery.Parameters.ParamByName('MTR_CD').Value    := CDSet_Maker.FieldByName('MTR_CD').AsString;
         lQuery.Parameters.ParamByName('MTR_SUBCD').Value := CDSet_Maker.FieldByName('MTR_SUBCD').AsString;
         lQuery.Parameters.ParamByName('MAKER_CD').Value := CDSet_Maker.FieldByName('MAKER_CD').AsString;
         lQuery.ExecSQL ;

      except
         on E: Exception do
         begin
            llRc := rollback_work(lQuery );
            ShowMessage('삭제중 에러가 발생했습니다.!!'+#13#10+ E.Message);
            lQuery.Destroy ;
            Exit;
         end;
      end;
      llRc := commit_work(lQuery );
      lQuery.Destroy ;
   end;


   CDSet_Maker.Delete;
   MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);

end;

procedure TGE8103S0.CDSet_Maker1AfterEdit(DataSet: TDataSet);
begin
  with CDSet_Maker do
  begin
    if FieldByName('StateFlag').Value <>  'I' then
       FieldByName('StateFlag').Value := 'E' ;
  end;

end;

procedure TGE8103S0.CDSet_Maker1NewRecord(DataSet: TDataSet);
begin
   CDSet_Maker.FieldByName('StateFlag').Value := 'I' ;
end;

procedure TGE8103S0.sbt_GoClick(Sender: TObject);
begin
    if not(CDSet_MtrQry.Active) then
    begin
      MessageDlg('조회버튼을 먼저 누른후 작업하십시요.!!', mtWarning, [mbOK],0);
      exit;
    end;
    if ed_MtrCd.Text = '' then
    begin
      MessageDlg('물품코드를 입력하십시요.!!', mtWarning, [mbOK],0);
      exit;
    end;
    if not(CDSet_MtrQry.Locate('MTR_CD',ed_MtrCd.Text,[loPartialKey])) then
     ShowMessage(ed_MtrCd.Text + ' 이란 약품코드가 존재하지 않습니다.');

end;

procedure TGE8103S0.bbt_MtrSearchClick(Sender: TObject);
begin
   if (GE8201S0 = nil) then Application.CreateForm(TGE8201S0, GE8201S0)
                       else BringWindowToTop(GE8201S0.Handle);
   GE8201S0.hCallForm := Self.Handle;

end;

procedure TGE8103S0.sbt_ModifyClick(Sender: TObject);
begin
  if CDSet_MtrQry.State in [DsEdit,DsInsert] then Exit;
  if (ed_MtrCd.Text= '') or (ed_MtrSubCd.Text = '') then
  begin
    MessageDlg('물품코드, 부코드를 입력하십시요.!!', mtWarning, [mbOK],0);
    exit;
  end;
  if (ed_Dept.Text = '')then
  begin
    MessageDlg('관리부서를 입력하십시요.!!', mtWarning, [mbOK],0);
    exit;
  end;

  with CDSet_MtrDetail do
  begin
    Active := False;
    SQL.Clear;
    SQL.Text := ' SELECT A.ASSET_CLS           ASSET_CLS         , '
              + '        A.MTR_CD              MTR_CD            , '
              + '        A.MTR_SUBCD           MTR_SUBCD         , '
              + '        A.MGT_DEPT            MGT_DEPT          , '
              + '        A.ACCT_CD             ACCT_CD           , '
              + '        A.MTR_FRCT_CLS        MTR_FRCT_CLS      , '
              + '        A.DRUG_MGT_CLS        DRUG_MGT_CLS      , '
              + '        A.EDI_NO              EDI_NO            , '
              + '        A.INS_CLS             INS_CLS           , '
              + '        A.FEECD               FEECD             , '
              + '        A.SUGA_DTE            SUGA_DTE          , '
              + '        A.FRM_CLS             FRM_CLS           , '
              + '        A.DRUG_CLS            DRUG_CLS          , '
              + '        A.VENDOR_CD           VENDOR_CD         , '
              + '        A.MAKER_CD            MAKER_CD          , '
              + '        A.MTR_NM_KOR          MTR_NM_KOR        , '
              + '        A.MTR_NM_ENG2         MTR_NM_ENG2       , '
              + '        A.MTR_NM_ENG1         MTR_NM_ENG1       , '
              + '        A.SZ                  SZ                , '
              + '        A.UNT                 UNT               , '
              + '        B.USE_UNT             USE_UNT           , '
              + '        A.CASE_UNT            CASE_UNT          , '
              + '        isnull(A.CONV_QTY,1)     CONV_QTY       , '
              + '        isnull(B.USE_CONV_QTY,1) USE_CONV_QTY   , '
              + '        A.DCMAL_YN            DCMAL_YN          , '
              + '        isnull(A.LST_PRC,0)   LST_PRC           , '
              + '        A.LST_CONT_DTE        LST_CONT_DTE      , '
              + '        A.LAST_CONT_EDTE      LAST_CONT_EDTE    , '
              + '        A.PRC_CONT_YN         PRC_CONT_YN       , '
              + '        A.BUY_REQ_YN          BUY_REQ_YN        , '
              + '        A.INP_LIST_CD         INP_LIST_CD       , '
              + '        A.SELF_PROD_CD        SELF_PROD_CD      , '
              + '        A.PUBL_EFT            PUBL_EFT          , '
              + '        A.SNUH_EFT            SNUH_EFT          , '
              + '        A.USE_DEPT_STCK_FLG   USE_DEPT_STCK_FLG , '
              + '        A.EQUIP_MGTNO         EQUIP_MGTNO       , '
              + '        A.POSI_CD             POSI_CD           , '
              + '        A.CHK_YN              CHK_YN            , '
              + '        A.SUGA_CONF_FLAG      SUGA_CONF_FLAG    , '
              + '        A.MGT_CLS             MGT_CLS           , '
              + '        A.KIND                KIND              , '
              + '        A.SAVE_CLS            SAVE_CLS          , '
              + '        isnull(A.GAR_RAT,0)   GAR_RAT           , '
              + '        A.REQ_PERS_NO         REQ_PERS_NO       , '
              + '        isnull(B.PROT_STCK,0) PROT_STCK         , '
              + '        isnull(B.SOME_STCK,0) SOME_STCK         , '
              + '        isnull(A.G_CNV,1)     G_CNV             , '
              + '        A.AFTER_MTR_YN        AFTER_MTR_YN      , '
              + '        A.PRC_CONT_DTE        PRC_CONT_DTE      , '
              + '        A.DEL_YN              DEL_YN            , '  //2005-01-28사용중지여부              
              + '        A.PREORDER_YN         PREORDER_YN         '
              + '   FROM GEMTCDIT A  ,                             '
              + '        GEMDPSRT B                                '
              + '  WHERE A.ASSET_CLS   *= B.ASSET_CLS              '
              + '    AND A.MTR_CD      *= B.MTR_CD                 '
              + '    AND A.MTR_SUBCD   *= B.MTR_SUBCD              '
              + '    AND A.BUY_REQ_YN   = ''Y''                    '
              + '    AND A.ASSET_CLS    = :I_ASSET_CLS             '
              + '    AND A.MTR_CD       = :I_MTR_CD                '
              + '    AND A.MTR_SUBCD    = :I_MTR_SUBCD             ';

    with Parameters do
    begin
      Parameters.ParamByName('I_ASSET_CLS').Value := '1';
      Parameters.ParamByName('I_MTR_CD').Value    := ed_MtrCd.Text;
      Parameters.ParamByName('I_MTR_SUBCD').Value := ed_MtrSubCd.Text;
    end;
    Active := True;
    if RecordCount < 1 then
    begin
      MessageDlg('존재하지 않는 물품코드입니다.',mtWarning,[mbOK],0);
      ed_MtrCd.SelectAll;
      ed_MtrCd.SetFocus;
      exit;
    end;
  end;

  // 선정회사
  with CDSet_Maker do
  begin
    Active := False;
    SQL.Text := ' select ASSET_CLS                     , '
                  + '        MTR_CD                        , '
                  + '        MTR_SUBCD                     , '
                  + '        MAKER_CD                      , '
                  + '        CHO_DTE                       , '
                  + '        isnull(CHO_RANK, 0) CHO_RANK  , '
                  + '        '' ''                StateFlag  '
                  + '   from GEDRGCPT                        '
                  + '  Where CHO_YN        = ''Y''           '
                  + '   And  CHO_RANK      <= 5              '
             (*     + '   And  MAKER_SUP_YN  = ''Y''           '  *)
                  + '   And  ASSET_CLS     = :I_ASSET_CLS    '
                  + '   And  MTR_CD        = :I_MTR_CD       '
                  + '   And  MTR_SUBCD     = :I_MTR_SUBCD    '
                  + '  Order by CHO_RANK                     ';

    Parameters.ParamByName('I_ASSET_CLS').Value := '1';
    Parameters.ParamByName('I_MTR_CD').Value    := ed_MtrCd.Text;
    Parameters.ParamByName('I_MTR_SUBCD').Value := ed_MtrSubCd.Text;

    Active := True;
  end;

  EntryInit;
  FieldAssign;
  UpdateFlag := 1;
  InsertFlag := 0;
  oldMtrCd    := ed_MtrCd.Text;
  oldMtrSubCd := ed_MtrSubCd.Text;

end;

procedure TGE8103S0.ed_DeptExit(Sender: TObject);
begin
    stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
    combx_AcctCd.Items.Clear;
    combx_AcctCd_D.Items.Clear;
    combx_MtrFrctCls.Items.Clear;
    combx_MtrFrctCls_D.Items.Clear;   

    // 관리부서에 따른 계정과목을 조회한다.
    with DM1.CDSet_ACCT_CD do
    begin
      Active := False;
      Parameters.ParamByName('I_MGT_DEPT_CD').value := ed_Dept.Text;
      Parameters.ParamByName('I_ASSET_CLS').value   := '';  //2005-02-14            
      Active := True;
      if RecordCount <= 0 then exit;
      First;
      while not EOF do
      begin
        combx_AcctCd.Items.Add(FieldByName('ACCT_CD').AsString);
        combx_AcctCd_D.Items.Add(FieldByName('ACCT_CD').AsString);
        Next;
      end;
    end;

    //2004-07-07 물품분류안나오는오류 수정
    // 관리부서에 따른 물품분류을 조회한다.
    with DM1.CDSet_FrctCls do
    begin
      Active := False;
      Parameters.ParamByName('I_MGT_DEPT').value := ed_Dept.Text;
      Active := True;
      if RecordCount <= 0 then exit;
      First;
      while not EOF do
      begin
        combx_MtrFrctCls.Items.Add(FieldByName('MTR_FRCT_CLS').AsString);
        combx_MtrFrctCls_D.Items.Add(FieldByName('MTR_FRCT_CLS').AsString);
        Next;
      end;
    end;
end;

procedure TGE8103S0.combx_MtrFrctCls_DClick(Sender: TObject);
begin
  if combx_MtrFrctCls_D.Text = '' then exit;
  with DM1 do
  begin
    CDSet_FrcClsNm.Active := False;
    CDSet_FrcClsNm.Parameters.ParamByName('I_MTR_FRCT_CLS').Value := combx_MtrFrctCls_D.Text;
    CDSet_FrcClsNm.Active := True;
    stx_MtrFrcCls.Caption := CDSet_FrcClsNm.FieldByName('MTR_FRCT_NM').AsString;
  end;

end;

procedure TGE8103S0.combx_MtrFrctCls_DKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = Vk_Return then combx_MtrFrctCls_DClick(Sender);
end;

procedure TGE8103S0.combx_DrugMgtClsClick(Sender: TObject);
begin
  if combx_DrugMgtCls.Text = '' then Exit;
  with DM1.CDSet_CdQry do
  begin
    Active := False;
    Parameters.ParamByName('I_CODEGUBN').Value := '166';
    Parameters.ParamByName('I_CCD').Value := combx_DrugMgtCls.Text;
    Active := True;
    stx_DrugMgtClsNm.Caption := FieldByName('CODNAME').AsString;
  end;

end;

procedure TGE8103S0.combx_DrugMgtClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then combx_DrugMgtClsClick(Sender);
end;

procedure TGE8103S0.combx_DrugClsClick(Sender: TObject);
begin
  if combx_DrugMgtCls.Text = '' then Exit;
  with DM1.CDSet_CdQry do
  begin
    Active := False;
    Parameters.ParamByName('I_CODEGUBN').Value := '165';
    Parameters.ParamByName('I_CCD').Value := combx_DrugCls.Text;
    Active := True;
    stx_DrugClsNm.Caption := FieldByName('CODNAME').AsString;
  end;

end;

procedure TGE8103S0.combx_DrugClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then combx_DrugClsClick(Sender);
end;

procedure TGE8103S0.ed_MtrCdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Shift = [ssShift]) and (Key = Vk_Return) then
    sbt_ModifyClick(sbt_Modify);
end;

procedure TGE8103S0.ed_MtrSubCdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Shift = [ssShift]) and (Key = Vk_Return) then
    sbt_ModifyClick(sbt_Modify);
end;

procedure TGE8103S0.CDSet_MakerAfterEdit(DataSet: TDataSet);
begin
  with CDSet_Maker do
  begin
    if FieldByName('StateFlag').Value <>  'I' then
       FieldByName('StateFlag').Value := 'E' ;
  end;
end;

procedure TGE8103S0.CDSet_MakerNewRecord(DataSet: TDataSet);
begin
   CDSet_Maker.FieldByName('StateFlag').Value := 'I' ;
end;

end.
