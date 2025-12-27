//--------------------------------------------------------------------------------//
//  Form Id     : GE8102S0
//  Description : 물품코드관리
//  Remark      : 생성: 물품코드정보테이블, 자산관리부재고원장테이블, 물품코드변경이력테이블
//                     - 자산관리부서별 물품코드체크
//                     - 영문명만 입력했을때에는 한글명에도 영문명을 입력함
//                     - (중요): 자산구분이 재고자산과 일부 직접비용인 경우에만 재고관리를 함으로 재고원장을 생성시킴
//                               즉, 고정자산,부외자산인 경우는 재고원장테이블을 생성하지 않는다.
//                삭제: 사용자가 36014(채동열)인 경우에만
//                      물품코드정보테이블, 재고원장테이블, 이동평균단가테이블, 월통계테이블 삭제할 수 있도록 함
//                      물품코드정보테이블의 삭제여부, 삭제일칼럼은 무시하도록함.
//                      물품코드변경이력에는 삭제여부, 삭제일 입력 함.
//--------------------------------------------------------------------------------//
unit GE8102T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db, Dialogs,
      StdCtrls, Buttons, Grids, DBGrids, ComCtrls,
  ExtCtrls, NumEdit, Mask, ImgList, Variants, ADODB,
  MemDS, DBAccess;

type
  TGE8102S0 = class(TForm)
    Label29: TLabel;
    Panel7: TPanel;
    DS_MtrQry: TDataSource;
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    Panel12: TPanel;
    Bbt_Close: TBitBtn;
    Bbt_Insert: TBitBtn;
    Bbt_Save: TBitBtn;
    Bbt_Delete: TBitBtn;
    pn_FixAsset: TPanel;
    Label13: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    label_BuyReqYN: TLabel;
    Label6: TLabel;
    Label15: TLabel;
    Label22: TLabel;
    Label16: TLabel;
    Label21: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label24: TLabel;
    pn_EqupNo: TPanel;
    Label9: TLabel;
    pn_FSNC: TPanel;
    Label30: TLabel;
    Label31: TLabel;
    Panel2: TPanel;
    Label41: TLabel;
    Label42: TLabel;
    Label28: TLabel;
    bbt_MtrQry: TBitBtn;
    ed_Dept: TEdit;
    stx_DeptNm: TStaticText;
    combx_AcctCd: TComboBox;
    combx_MtrFrctCls: TComboBox;
    Panel3: TPanel;
    Label1: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label4: TLabel;
    Label14: TLabel;
    Label19: TLabel;
    Label40: TLabel;
    Label25: TLabel;
    Label12: TLabel;
    Label11: TLabel;
    Label20: TLabel;
    combx_EquipNo: TComboBox;
    stx_EquipNm: TStaticText;
    sbt_Go: TSpeedButton;
    ImageList1: TImageList;
    bbt_MtrSearch: TBitBtn;
    Label26: TLabel;
    Label27: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    CDSet_MtrQry: TADOQuery;
    CDSet_MtrDetail: TADOQuery;
    CDSet_MtrCheck: TADOQuery;
    CDSet_IsMtrValid: TADOQuery;
    CDSet_Cloned: TADOQuery;
    Label23: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    ed_ConvQty: TEdit;
    combx_CaseUnt: TComboBox;
    E_UCQ: TEdit;
    CB_UU: TComboBox;
    combx_MtrFrctCls_D: TComboBox;
    stx_MtrFrcCls: TStaticText;
    chbx_BuyReqCls: TCheckBox;
    Ned_SomeStck: TNumEdit;
    Ned_ProtStck: TNumEdit;
    chbx_InsCls: TCheckBox;
    ed_EDINo: TEdit;
    ed_FeeCd: TEdit;
    dtp_SugaDte: TDateTimePicker;
    chbx_InpListCd: TCheckBox;
    ed_PosiCd: TEdit;
    ed_ReqPersNo: TEdit;
    combx_UseDeptStck: TComboBox;
    combx_MgtCls: TComboBox;
    stx_MgtClsNm: TStaticText;
    Ned_GCnv: TNumEdit;
    Ned_GarRat: TNumEdit;
    chbx_SaveCls: TCheckBox;
    chbx_DecCls: TCheckBox;
    Combx_AsstCls: TComboBox;
    stx_AsstCls: TStaticText;
    ed_MtrCd: TEdit;
    ed_MtrSubCd: TEdit;
    combx_AcctCd_D: TComboBox;
    stxAcct_nm: TStaticText;
    ed_MtrNmKor: TEdit;
    ed_MtrNmEng: TEdit;
    ed_Sz: TEdit;
    Ned_LstPrc: TNumEdit;
    ckbx_PrcContYN: TCheckBox;
    dtp_LstContDte: TDateTimePicker;
    dtp_LstContEDte: TDateTimePicker;
    combx_VendorCd: TComboBox;
    stx_VendorNm: TStaticText;
    combx_MakerCd: TComboBox;
    stx_MakerNm: TStaticText;
    combx_Unt: TComboBox;
    sbt_Modify: TBitBtn;
    Label36: TLabel;
    ckbx_DelYN: TCheckBox;
    Panel4: TPanel;
    Label37: TLabel;
    DBGrid2: TDBGrid;
    LOADPLACE: TADOQuery;
    LOADPLACEPLACE: TStringField;
    LOADPLACECOMMENT: TStringField;
    DataSource1: TDataSource;
    Label39: TLabel;
    mo_CMT: TMemo;
    btn_gi: TBitBtn;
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
    procedure Combx_AsstClsChange(Sender: TObject);
    procedure Combx_AsstClsClick(Sender: TObject);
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
    procedure combx_EquipNoClick(Sender: TObject);
    procedure combx_EquipNoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure combx_AcctCdClick(Sender: TObject);
    procedure combx_AcctCdChange(Sender: TObject);
    procedure sbt_GoClick(Sender: TObject);
    procedure sbt_SearchClick(Sender: TObject);
    procedure bbt_MtrSearchClick(Sender: TObject);
    procedure sbt_ModifyClick(Sender: TObject);
    procedure ed_DeptExit(Sender: TObject);
    procedure combx_MtrFrctCls_DClick(Sender: TObject);
    procedure combx_MtrFrctCls_DKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure combx_MgtClsClick(Sender: TObject);
    procedure combx_MgtClsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_MtrCdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_MtrSubCdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure combx_AcctCd_DChange(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btn_giClick(Sender: TObject);
  private
    { Private declarations }

    ASSET_CLS, MTR_CD, MTR_SUBCD, MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, DRUG_MGT_CLS,
    EDI_NO, INS_CLS, FEECD, SUGA_DTE, FRM_CLS, DRUG_CLS, VENDOR_CD, MAKER_CD,
    MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1, SZ, UNT, CASE_UNT, USE_UNT, CONV_QTY, USE_CONV_QTY,
    DCMAL_YN, LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN, BUY_REQ_YN,
    INP_LIST_CD, SELF_PROD_CD, PUBL_EFT, SNUH_EFT, USE_DEPT_STCK_FLG, EQUIP_MGTNO,
    POSI_CD, CHK_YN, SUGA_CONF_FLAG, MGT_CLS, KIND, G_CNV, SAVE_CLS, GAR_RAT,
    REQ_PERS_NO, UPDT_DTE, UPDTPS, // 물품코드정보
    PROT_STCK, SOME_STCK, // 자산관리부재고원장
    CHA_DTETM, DEL_YN, DEL_DTE : String;   // 물품코드변경이력

    UpdateFlag, InsertFlag : Integer; // 조회버튼을 클릭=> for updating, 추가버튼을 클릭=> for inserting
    oldAssetCls, oldMtrCd, oldMtrSubCd : String; //  조회한후 물품코드를 고쳐 생성시키고자 할때

    function  MtrCheck(AssetCls, MgtDept, Mtr_cd, Mtr_subcd :String) : Boolean;
    function  IsCodeValid : Boolean;
    procedure EntryInit;
    procedure FieldAssign;
    function  IsMtrDup : Boolean;
    procedure ValueAssign;

  public
    { Public declarations }
  end;

var
  GE8102S0: TGE8102S0;

implementation

uses DBT0, DBT1, DBT2, GeFunc, ge1_t_04_c, GEWait,GegValue, GE8201T0,
  GE8102TN;     //GE8108T0,

{$R *.DFM}

//관리부서별 물품코드를 체크하는 루틴
function TGE8102S0.MtrCheck(AssetCls, MgtDept, Mtr_cd, Mtr_Subcd :String) : Boolean;
var
  SameYn : Integer;
begin
  SameYn := 0;
  Result := False;
  with CDSet_IsMtrValid do
  begin
    Active := False;
    SQL.Clear;
    SQL.Text := ' SELECT ASSET_CLS          ,      '
              + '        MGT_DEPT           ,      '
              + '        STR_MTR            ,      '
              + '        LEN(STR_MTR) LENGTH       '
              + '   from GEMGTMFT                  '
              + '  Where ASSET_CLS = :I_ASSET_CLS  '
              + '   And  MGT_DEPT  = :I_MGT_DEPT   ' ;

    Parameters.ParamByName('I_ASSET_CLS'      ).Value := AssetCls;
    Parameters.ParamByName('I_MGT_DEPT'       ).Value := MgtDept;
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
      MessageDlg(stx_DeptNm.Caption+' 에서 관리하지 않는 물품코드입니다.'+#13+#13+
      '확인 후 다시 입력하십시요'+#13+#13+
      'GE8116S0 > 재고자산관리 > 공통관리 > 관리부서별 > 관리부서별 시작물품관리'+#13+#13+
      '에서 등록가능합니다.(관리부서또는 전산실로 요청하십시오.)',mtWarning,[mbOK],0);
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
function TGE8102S0.IsCodeValid: Boolean;
begin
  Result := False;

// 1.계정과목

  if Trim(combx_AcctCd_D.Text) = '' then
  begin
      ShowMessage('계정과목을 입력하세요!!');
      combx_AcctCd_D.SelectAll;
      combx_AcctCd_D.SetFocus;
      exit;
  end;

  if combx_AcctCd_D.Text <> '' then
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

// 4.단위
  if (Trim(combx_Unt.Text) <> '') then
  begin
    if combx_Unt.Items.IndexOf(combx_Unt.Text) = -1 then
    begin
      ShowMessage('존재하지 않는 단위입니다. 확인후 다시 입력하세요!!');
      combx_Unt.SelectAll;
      combx_Unt.SetFocus;
      exit;
    end;
  end;


 // 4.재고단위
  if Trim(CB_UU.Text) <> '' then
  begin
    if CB_UU.Items.IndexOf(combx_Unt.Text) = -1 then
    begin
      ShowMessage('존재하지 않는 재고단위입니다. 확인후 다시 입력하세요!!');
      CB_UU.SelectAll;
      CB_UU.SetFocus;
      exit;
    end;
  end;



// 5.포장단위
  if (Trim(combx_CaseUnt.Text) <> '') and (pn_FixAsset.Visible) then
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
  {
  if (combx_MtrFrctCls_D.Text <> '') and (pn_FixAsset.Visible) then
  begin
    if combx_MtrFrctCls_D.Items.IndexOf(combx_MtrFrctCls_D.Text) = -1 then
    begin
      ShowMessage('존재하지 않는 물품분류입니다. 확인후 다시 입력하세요!!');
      combx_MtrFrctCls_D.SelectAll;
      combx_MtrFrctCls_D.SetFocus;
      exit;
    end;
  end;
  }
  
// 7.사용부서재고
  if (combx_UseDeptStck.Text <> '') and (pn_FixAsset.Visible) then
  begin
    if combx_UseDeptStck.Items.IndexOf(combx_UseDeptStck.Text) = -1 then
    begin
      ShowMessage('존재하지 않는 사용부서재고 Flag 입니다. 확인후 다시 입력하세요!!');
      combx_UseDeptStck.SelectAll;
      combx_UseDeptStck.SetFocus;
      exit;
    end;
  end;

// 8.관리군
  if (combx_MgtCls.Text <> '') and (pn_FSNC.Visible) then
  begin
    if combx_MgtCls.Items.IndexOf(combx_MgtCls.Text) = -1 then
    begin
      ShowMessage('존재하지 않는 관리군입니다. 확인후 다시 입력하세요!!');
      combx_MgtCls.SelectAll;
      combx_MgtCls.SetFocus;
      exit;
    end;
  end;

// 9.장비관리번호
  if (combx_EquipNo.Text <> '') and (pn_EqupNo.Visible) then
  begin
    if combx_EquipNo.Items.IndexOf(combx_EquipNo.Text) = -1 then
    begin
      ShowMessage('존재하지 않는 장비관리번호입니다. 확인후 다시 입력하세요!!');
      combx_EquipNo.SelectAll;
      combx_EquipNo.SetFocus;
      exit;
    end;
  end;

// 10. 환산량이 >= 2 인 경우 포장단위는 반드시 입력해야 함
  if (Trim(ed_ConvQty.Text) <> '') and (pn_FixAsset.Visible) then
  begin
    if StrToInt(ed_ConvQty.Text) >= 2 then
    begin
      if Trim(combx_CaseUnt.Text) = '' then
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
procedure TGE8102S0.EntryInit;
begin
  Combx_AsstCls.Text := '1';
  stx_AsstCls.Caption := '';
  ed_MtrCd.Text := '';
  ed_MtrSubCd.Text := '01';
  combx_AcctCd_D.Text := '';
  stxAcct_nm.Caption := '';
  ed_MtrNmKor.Text := '';
  ed_MtrNmEng.Text := '';
  ed_Sz.Text := '';
  Ned_LstPrc.Text := '0';
  dtp_LstContDte.Date  := StrToDate('9999-12-31');
  dtp_LstContEDte.Date := StrToDate('9999-12-31');
  combx_VendorCd.Text := '';
  stx_VendorNm.Caption := '';
  combx_MakerCd.Text := '';
  stx_MakerNm.Caption := '';
  combx_Unt.Text := '';
  ed_ConvQty.Text := '1';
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
  dtp_SugaDte.Date := StrToDate('9999-12-31');
  chbx_InpListCd.Checked := False;
  ed_PosiCd.Text := '';
  ed_ReqPersNo.Text := '';
  combx_UseDeptStck.Text := '';
  combx_MgtCls.Text := '';
  chbx_SaveCls.Checked := False;
  chbx_DecCls.Checked := False;
  Ned_GarRat.Text := '0';
  combx_EquipNo.Text := '';
  stx_EquipNm.Caption := '';
  Ned_GCnv.Text := '1';
  ckbx_DelYN.Checked := false;
//  combx_Kind.Text := '';
end;

procedure TGE8102S0.FieldAssign;
begin
  with CDSet_MtrDetail do
  begin
    Combx_AsstCls.Text     := FieldByName('ASSET_CLS').AsString;
    Combx_AsstClsChange(Combx_AsstCls);
    ed_MtrCd.Text          := FieldByName('MTR_CD').AsString;
    ed_MtrSubCd.Text       := FieldByName('MTR_SUBCD').AsString;
    ckbx_DelYN.Checked     := (FieldByName('DEL_YN').AsString = 'Y');  //2005-01-28    
    combx_AcctCd_D.Text    := FieldByName('ACCT_CD').AsString;
    combx_AcctCd_DChange(nil);   //2004-07-08 계정과목명 표시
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

    combx_CaseUnt.Text     := FieldByName('CASE_UNT').AsString;
    CB_UU.Text             := FieldByName('USE_UNT').AsString;        //2004-07-09 사용부서재고단위

    ed_ConvQty.Text        := FieldByName('CONV_QTY').AsString;
    E_UCQ.Text             := FieldByName('USE_CONV_QTY').AsString;   //2004-07-09 사용부서환산량

    Ned_LstPrc.Text        := FieldByName('LST_PRC').AsString;
    if FieldByName('LST_CONT_DTE').AsString <> '' then
      dtp_LstContDte.Date  := StrToDate(FieldByName('LST_CONT_DTE').AsString);
    if FieldByName('LAST_CONT_EDTE').AsString <> '' then
      dtp_LstContEDte.Date := StrToDate(FieldByName('LAST_CONT_EDTE').AsString);
    ckbx_PrcContYN.Checked := Boolean(FieldByName('PRC_CONT_YN').AsString = 'Y');
    chbx_BuyReqCls.Checked := Boolean(FieldByName('BUY_REQ_YN').AsString = 'Y');
    chbx_InsCls.Checked    := Boolean(FieldByName('INS_CLS').AsString = 'Y');
    chbx_InpListCd.Checked := Boolean(FieldByName('INP_LIST_CD').AsString = 'Y');
    combx_UseDeptStck.Text := FieldByName('USE_DEPT_STCK_FLG').AsString;
    combx_EquipNo.Text     := FieldByName('EQUIP_MGTNO').AsString;
    combx_EquipNoClick(combx_EquipNo);
    ed_PosiCd.Text         := FieldByName('POSI_CD').AsString;
    combx_MgtCls.Text      := FieldByName('MGT_CLS').AsString;
    combx_MgtClsClick(combx_MgtCls);
    chbx_SaveCls.Checked   := Boolean(FieldByName('SAVE_CLS').AsString = '1');
    chbx_DecCls.Checked    := Boolean(FieldByName('DCMAL_YN').AsString = 'Y');
    Ned_GarRat.Text        := FieldByName('GAR_RAT').AsString;
    ed_ReqPersNo.Text      := FieldByName('REQ_PERS_NO').AsString;
    Ned_ProtStck.Text      := FieldByName('PROT_STCK').AsString;
    Ned_SomeStck.Text      := FieldByName('SOME_STCK').AsString;
    Ned_GCnv.Text          := FieldByName('G_CNV').AsString; // G 단위 환산수량
//    combx_Kind.Text        := FieldByName('KIND').AsString;
    mo_CMT.Text            := FieldByName('CMT').AsString; // 비고
  end;
end;

// 물품을 입력할때 중복입력 방지 위한 체크 함수
function TGE8102S0.IsMtrDup : Boolean;
var
  sAssetCls, sMtrCd, sSubCd, ASSET_CLS, MTR_CD, MTR_SUBCD : String;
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


      CDSet_MtrCheck.Parameters.ParamByName('I_ASSET_CLS').Value := Combx_AsstCls.Text ;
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
    if (Combx_AsstCls.Text <> '') and (ed_MtrCd.Text <> '') and (ed_MtrSubCd.Text <> '') then
    begin
       sAssetCls := Combx_AsstCls.Text ;
       sMtrCd    := ed_MtrCd.Text;
       sSubCd    := ed_MtrSubCd.text ;

       CDSet_Cloned.Clone(CDSet_MtrDetail);

       if  CDSet_Cloned.Locate('ASSET_CLS;MTR_CD;MTR_SUBCD', VarArrayOf([sAssetCls,sMtrCd,sSubCd]),[]) then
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

procedure TGE8102S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   with DM0 do
   begin
     CDS152.Close;
     CDS181.Close;
     CDS179.Close;
     CDS153.Close;
   end;
  Action := caFree;

end;

procedure TGE8102S0.Bbt_CloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE8102S0.FormCreate(Sender: TObject);
begin
  ShowWait(4);
  Application.ProcessMessages;

  UpdateFlag := 0;
  InsertFlag := 0;


  // 거래처 코드
  with DM1.CDSet_VendorNm do
  begin
    if not(Active) then Open;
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

  with DM0.CDS152 do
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
         combx_Unt.Items.Add(FieldbyName('CCD').AsString); // 단위
         CB_UU.Items.Add(FieldbyName('CCD').AsString); // 재고단위
         combx_CaseUnt.Items.Add(FieldbyName('CCD').AsString);  // 포장단위
         Next;
       end;
     end;


      with DM0.CDS181 do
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

      with DM0.CDS179 do
      begin
         if not(Active) then
         begin
            Parameters.ParamByName('I_CODEGUBN').Value := '179'; // 관리군 구분
            Open;
         end;
         if combx_MgtCls.Items.Count <= 0 then
         begin
           First;
           while not EOF do
           begin
             combx_MgtCls.Items.Add(FieldbyName('CCD').AsString);
             Next;
           end;
         end;
      end;

      with DM0.CDS153 do
      begin
         if not(Active) then begin
            Parameters.ParamByName('I_CODEGUBN').Value := '153'; // 장비 번호
            Open;
         end;
         if combx_EquipNo.Items.Count <= 0 then
         begin
           First;
           while not EOF do
           begin
             combx_EquipNo.Items.Add(FieldbyName('CCD').AsString);
             Next;
           end;
         end;
      end;
   end; // DM0 ends...
   ed_DeptExit(Sender);  //2004-07-08

   Hidewait;
end;

procedure TGE8102S0.ValueAssign;
begin
  ASSET_CLS         := Combx_AsstCls.Text ;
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
  MTR_NM_ENG1       := '';
  SZ                := ed_Sz.Text;
  UNT               := Trim(combx_Unt.Text);
  CASE_UNT          := Trim(combx_CaseUnt.Text);
  USE_UNT           := Trim(CB_UU.Text);   //2004-07-09  사용부서재고단위추가

  if ed_ConvQty.Text <> '' then
    CONV_QTY        := ed_ConvQty.Text
  else
    CONV_QTY        := '1'; // default

  //2004-07-09 사용부서환산량추가
  if E_UCQ.Text <> '' then USE_CONV_QTY := E_UCQ.Text
                              else USE_CONV_QTY := '1'; // default


  if chbx_DecCls.Checked then // 1999-07-29 김태훈 수정(급식)
     DCMAL_YN       := 'Y'
  else
     DCMAL_YN       := 'N';

  LST_PRC           := Trim(Ned_LstPrc.Text);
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
  SELF_PROD_CD      := 'N';
  USE_DEPT_STCK_FLG := combx_UseDeptStck.Text;
  EQUIP_MGTNO       := combx_EquipNo.Text ;
  POSI_CD           := ed_PosiCd.Text;
  CHK_YN            := 'N';
  if Trim(combx_MgtCls.Text) = '' then
     MGT_CLS := 'N'
  else
     MGT_CLS      := combx_MgtCls.Text;
  if chbx_SaveCls.Checked then
     SAVE_CLS       := '1'
  else
     SAVE_CLS       := '2';
  GAR_RAT           := Trim(Ned_GarRat.Text);
  REQ_PERS_NO       := ed_ReqPersNo.Text ;
  DEL_YN            := 'N';
  if (ckbx_DelYN.Checked) then
     DEL_YN            := 'Y';
  UPDT_DTE          := DateToStr(Date);
  UPDTPS            := s_UserId;
  SOME_STCK         := Trim(Ned_SomeStck.Text);
  PROT_STCK         := Trim(Ned_ProtStck.Text);
  CHA_DTETM         := FormatDateTime('YYYY-MM-DD HH:nn:SS',now);
  G_CNV             := Trim(Ned_GCnv.Text);
  KIND              := '';//combx_Kind.Text;

end;

procedure TGE8102S0.Bbt_InsertClick(Sender: TObject);
begin
     if Bbt_Insert.Caption = '추가(&N)' then begin
        EntryInit;
        InsertFlag := 1; // 조회,저장,삭제버튼을 클릭하면 0로 바뀜
        UpdateFlag := 0;
        chbx_BuyReqCls.Checked := True;
        ed_MtrCd.SetFocus ;
     end

     else begin
          InsertFlag := 0;
          UpdateFlag := 1;
          Bbt_Insert.Caption := '추가(&N)';
     end;
     
     Combx_AsstClsChange(Sender);  //2004-07-07 수정
end;

procedure TGE8102S0.Bbt_DeleteClick(Sender: TObject);
var
  rv : Longint;
begin
   if CDSet_MtrDetail.RecordCount < 1 then
   begin
     MessageDlg('삭제할 물품을 선택하십시요.!!', mtWarning, [mbOK],0);
     exit;
   end;

   ValueAssign;

   if MessageDlg('물품코드를 정말로 삭제하시겠습니까?', mtConfirmation, [mbYes,mbNo],0) = mrYes then
   begin

     rv := ge1_t_04_059(ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM, MGT_DEPT, ACCT_CD,
                        MTR_FRCT_CLS, EDI_NO, INS_CLS, FEECD, SUGA_DTE,
                        VENDOR_CD, MAKER_CD, MTR_NM_KOR, MTR_NM_ENG2,
                        MTR_NM_ENG1, SZ, UNT, CASE_UNT, CONV_QTY, DCMAL_YN, LST_PRC,
                        LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN, BUY_REQ_YN,
                        INP_LIST_CD, SELF_PROD_CD, USE_DEPT_STCK_FLG,
                        EQUIP_MGTNO, POSI_CD, CHK_YN, MGT_CLS, SAVE_CLS, GAR_RAT, REQ_PERS_NO,
                        DEL_YN, DEL_DTE, UPDT_DTE, UPDTPS, PROT_STCK, SOME_STCK, KIND, G_CNV);
     if rv <= 0 then
     begin
        showmessage('에러가 발생했습니다.');
        Exit;
     end;

     showmessage('성공적으로 삭제되었습니다.');
//        bbt_MtrQryClick(bbt_MtrQry);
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

procedure TGE8102S0.Bbt_SaveClick(Sender: TObject);
var
   rv : Longint;
   newAssetCls, newMtrCd, newMtrSubCd : String;
   TempMark : TBookMark;
begin
     if (Trim(ed_ConvQty.Text) <> '') and (StrToInt(ed_ConvQty.Text) < 1) then begin
        MessageDlg('0보다 큰 환산량을 입력하십시요.!!', mtWarning, [mbOK],0);
        //ed_ConvQty.SelectAll;
        //ed_ConvQty.SetFocus;
        Exit;
     end;

     if LOADPLACE.State in [dsEdit, dsInsert] then
        LOADPLACE.Post;

     if not(MtrCheck(Combx_AsstCls.Text, ed_Dept.Text, ed_MtrCd.Text, ed_MtrSubCd.Text)) then begin
        ed_MtrCd.SelectAll;
        ed_MtrCd.SetFocus;
        exit;
     end;

     // 코드유효여부 체크 루틴
     if not(IsCodeValid) then
        exit;

     {Insert .......}

     // 조회버튼을 누른후 기존물품코드를 수정후 생성하는 루틴
     if InsertFlag = 0 then begin
        newAssetCls := Combx_AsstCls.Text;
        newMtrCd    := ed_MtrCd.Text;
        newMtrSubCd := ed_MtrSubCd.Text;

        // 기존의 물품코드를 수정했다면....
        if (oldAssetCls = newAssetCls) and (oldMtrCd = newMtrCd) and (oldMtrSubCd = newMtrSubCd) then begin
           UpdateFlag := 1;
           InsertFlag := 0;
        end
        else begin
             InsertFlag := 1;
             UpdateFlag := 0;
        end;
     end;

     if InsertFlag = 1 then begin
        if IsMtrDup then begin
           Bbt_Insert.Caption := '추가 취소';
           exit;  // 코드 중복여부 체크 함수
        end;

        // 값 할당
        ValueAssign;

        ShowWait(2);
        Application.ProcessMessages;
        
        //2004-07-09 사용부서재고단위, 사용부서 환산수량 추가
        rv := ge1_t_04_057(ASSET_CLS,
                           MTR_CD,
                           MTR_SUBCD,
                           CHA_DTETM,
                           MGT_DEPT,
                           ACCT_CD,
                           MTR_FRCT_CLS,
                           EDI_NO,
                           INS_CLS,
                           FEECD,
                           SUGA_DTE,
                           VENDOR_CD,
                           MAKER_CD,
                           MTR_NM_KOR,
                           MTR_NM_ENG2,
                           MTR_NM_ENG1,
                           SZ,
                           UNT,
                           CASE_UNT,
                           CONV_QTY,
                           DCMAL_YN,
                           LST_PRC,
                           LST_CONT_DTE,
                           LAST_CONT_EDTE,
                           PRC_CONT_YN,
                           BUY_REQ_YN,
                           INP_LIST_CD,
                           SELF_PROD_CD,
                           USE_DEPT_STCK_FLG,
                           EQUIP_MGTNO,
                           POSI_CD,
                           CHK_YN,
                           MGT_CLS,
                           SAVE_CLS,
                           GAR_RAT,
                           REQ_PERS_NO,
                           UPDT_DTE,
                           UPDTPS,
                           PROT_STCK,
                           SOME_STCK,
                           KIND,
                           G_CNV,
                           USE_UNT,
                           USE_CONV_QTY,
                           DEL_YN );
        HideWait;

        if rv <= 0 then begin
           MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0);
           exit;
        end;
     end;

     {Update .......}
     if UpdateFlag = 1 then begin
        ValueAssign;

        ShowWait(2);
        Application.ProcessMessages;
        rv := ge1_t_04_058(ASSET_CLS,
                           MTR_CD,
                           MTR_SUBCD,
                           CHA_DTETM,
                           MGT_DEPT,
                           ACCT_CD,
                           MTR_FRCT_CLS,
                           EDI_NO,
                           INS_CLS,
                           FEECD,
                           SUGA_DTE,
                           VENDOR_CD,
                           MAKER_CD,
                           MTR_NM_KOR,
                           MTR_NM_ENG2,
                           MTR_NM_ENG1,
                           SZ,
                           UNT,
                           CASE_UNT,
                           CONV_QTY,
                           DCMAL_YN,
                           LST_PRC,
                           LST_CONT_DTE,
                           LAST_CONT_EDTE,
                           PRC_CONT_YN,
                           BUY_REQ_YN,
                           INP_LIST_CD,
                           SELF_PROD_CD,
                           USE_DEPT_STCK_FLG,
                           EQUIP_MGTNO,
                           POSI_CD,
                           CHK_YN,
                           MGT_CLS,
                           SAVE_CLS,
                           GAR_RAT,
                           REQ_PERS_NO,
                           UPDT_DTE,
                           UPDTPS,
                           PROT_STCK,
                           SOME_STCK,
                           KIND,
                           G_CNV,
                           USE_UNT,
                           USE_CONV_QTY,
                           DEL_YN);
        HideWait;

        if rv <= 0 then begin
           MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0);
           exit;
        end
        else begin    
             //sbt_Search.Visible := False;
             Bbt_Insert.Caption := '추가(&N)';
        end;
     end;

     //2005-01-28
     ShowWait(2);
     Application.ProcessMessages;
     rv := crtGEMTINIT(FormatDateTime('YYYY-MM',Date), ed_Dept.Text);
     HideWait;
     if rv <> 1 then begin
        MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0);
        exit;
     end;
     MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);

     sbt_ModifyClick(Sender)
end;

procedure TGE8102S0.bbt_MtrQryClick(Sender: TObject);
begin
  if TBitBtn(Sender).Name = 'bbt_MtrQry' then
  begin
  //   ShowWait(1);
//     Application.ProcessMessages;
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
                           + ' ORDER BY MTR_CD                 ';

    Parameters.ParamByName('I_MGT_DEPT').Value := ed_Dept.Text;
    Active := True;
//    HideWait;
    if (RecordCount < 1) then
    begin

      MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
      exit;
    end;
  end;

  

  InsertFlag := 0; // 1: ready for inserting, 0 : not ready for inserting
  UpdateFlag := 1; // 1: ready for updating, 0 : not ready for updating

end;

procedure TGE8102S0.FormShow(Sender: TObject);
var
   wKey : Word;
begin
     // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
     ed_Dept.Text := GetDept(s_UserId);
     wKey := VK_RETURN;
     ed_DeptKeyDown(Sender, wKey, []);

     Bbt_Delete.Visible := True;
     //Bbt_Delete.Visible := (s_UserId = gsAdmin); // 관리자만 삭제 버튼 사용가능
end;


procedure TGE8102S0.ed_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
     ed_DeptExit(Sender);     //2004-07-07 물품분류안나오는오류 수정
  end;
end;

procedure TGE8102S0.ed_DeptChange(Sender: TObject);
var
   wKey : Word;
begin
     if ed_Dept.Text = 'FSNC' then begin 
        pn_FSNC.Visible := True;
        Label13.Caption := '식 단  단 위';
     end
     else begin
          pn_FSNC.Visible := False;
          Label13.Caption := '포 장  단 위';
          if ed_Dept.Text = 'BE' then
             pn_EqupNo.Visible := True
          else pn_EqupNo.Visible := False;
   end;
end;

procedure TGE8102S0.DS_MtrQryDataChange(Sender: TObject; Field: TField);
begin
  if CDSet_MtrQry.RecordCount = 0 then Exit;

  Combx_AsstCls.Text := CDSet_MtrQry.FieldByName('ASSET_CLS').Value;
  ed_MtrCd.Text      := CDSet_MtrQry.FieldByName('MTR_CD').Value  ;
  ed_MtrSubCd.Text   := CDSet_MtrQry.FieldByName('MTR_SUBCD').Value  ;

  sbt_ModifyClick(Sender); //2005-01-28
 

end;

procedure TGE8102S0.Combx_AsstClsChange(Sender: TObject);
begin
     if Combx_AsstCls.Text = '' then
        exit;

     case StrToInt(Combx_AsstCls.Text) of
          1 : begin
              stx_AsstCls.Caption := '재고자산';
              pn_FixAsset.Visible := True;
              // GE8102S0.Height := 622;
              end;
          2 : begin
              stx_AsstCls.Caption := '유형자산';
              pn_FixAsset.Visible := False;
              //  GE8102S0.Height := 398;
              end;
          3 : begin
              stx_AsstCls.Caption := '부외자산';
              pn_FixAsset.Visible := False;
              //  GE8102S0.Height := 398;
              end;
          4 : begin
              stx_AsstCls.Caption := '직접비용';
              pn_FixAsset.Visible := False;
              //  GE8102S0.Height := 398;
              end;
     end;
end;

procedure TGE8102S0.Combx_AsstClsClick(Sender: TObject);
begin
  Combx_AsstClsChange(Sender);
end;

procedure TGE8102S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if ActiveControl is TDBGrid then exit;
    SelectNext(ActiveControl as TWinControl, True,True);
  end;
end;

procedure TGE8102S0.FormActivate(Sender: TObject);
var
   i, nPos : Integer;
   sSubCD, sAsset, sCD : String;
begin

   if ed_Dept.Text = 'BE' then pn_EqupNo.Visible := True;

   if ed_Dept.Text = 'FSNC' then
   begin // 1999/07/29 김태훈 수정
      pn_FSNC.Visible := True;
      Label13.Caption := '식 단 단 위';
   end
   else
   begin
      pn_FSNC.Visible := False;
      Label13.Caption := '포 장 단 위';
   end;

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
         Combx_AsstCls.Text := sAsset;
         ed_MtrCd.Text    := sCD;
         ed_MtrSubCd.Text := sSubCD;
         sbt_ModifyClick(sbt_Modify);
//         if (State = dsInsert) then Post;
//      end;
   end;
end;

procedure TGE8102S0.ed_ConvQtyKeyPress(Sender: TObject; var Key: Char);
begin
   // 숫자만 받아들이도록 하는 루틴
  if (Sender = ed_ConvQty) and (not (Key in ['0'..'9',#8])) then Key := #0;
end;

procedure TGE8102S0.combx_VendorCdClick(Sender: TObject);
begin
  if combx_VendorCd.Text = '' then exit;
  with DM1 do
  begin
    CDSet_VndrCdNm.Active := False;
    CDSet_VndrCdNm.Parameters.ParamByName('I_VENDOR_CD').Value := combx_VendorCd.Text;
    CDSet_VndrCdNm.Active := True;
    stx_VendorNm.Caption := CDSet_VndrCdNm.FieldByName('VENDOR_NM').AsString ;
  end;

end;

procedure TGE8102S0.combx_VendorCdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then combx_VendorCdClick(Sender);
end;

procedure TGE8102S0.combx_MakerCdClick(Sender: TObject);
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

procedure TGE8102S0.combx_MakerCdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then combx_MakerCdClick(Sender);
end;

procedure TGE8102S0.combx_EquipNoClick(Sender: TObject);
begin
  if combx_EquipNo.Text = '' then exit;
  with DM1.CDSet_CdQry do
  begin
    Active := False;
    Parameters.ParamByName('I_CODEGUBN').Value := '153';
    Parameters.ParamByName('I_CCD').Value := GE8102S0.combx_EquipNo.Text;
    Active := True;
    if RecordCount = 0  then Exit;
    stx_EquipNm.Caption := FieldByName('CODNAME').Value;
  end;
end;

procedure TGE8102S0.combx_EquipNoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then combx_EquipNoClick(Sender);
end;

procedure TGE8102S0.combx_AcctCdClick(Sender: TObject);
begin
  combx_AcctCd_D.Text := combx_AcctCd.Text;
end;

procedure TGE8102S0.combx_AcctCdChange(Sender: TObject);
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

procedure TGE8102S0.sbt_GoClick(Sender: TObject);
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
     ShowMessage(ed_MtrCd.Text + ' 이란 물품코드가 존재하지 않습니다.');

end;

procedure TGE8102S0.sbt_SearchClick(Sender: TObject);
begin
  with CDSet_MtrDetail do
  begin
    Active := False;
    with Parameters do
    begin
      ParamByName('I_ASSET_CLS').Value := Combx_AsstCls.Text;
      ParamByName('I_MTR_CD').Value    := ed_MtrCd.Text;
      ParamByName('I_MTR_SUBCD').Value := ed_MtrSubCd.Text;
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
  EntryInit;
  FieldAssign;

end;

procedure TGE8102S0.bbt_MtrSearchClick(Sender: TObject);
begin
   if (GE8201S0 = nil) then Application.CreateForm(TGE8201S0, GE8201S0)
                       else BringWindowToTop(GE8201S0.Handle);

   GE8201S0.hCallForm := Self.Handle;
end;

procedure TGE8102S0.sbt_ModifyClick(Sender: TObject);
begin
  if (Combx_AsstCls.Text = '') or (ed_MtrCd.Text= '') or (ed_MtrSubCd.Text = '') then
  begin
    MessageDlg('자산구분, 물품코드, 부코드를 입력하십시요.!!', mtWarning, [mbOK],0);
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
              + '        A.DEL_YN              DEL_YN            , '  //2005-01-28사용중지여부
              + '        A.CMT                 CMT               , '  //2009-04-15 비고
              + '        A.PRC_CONT_DTE        PRC_CONT_DTE        '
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
      ParamByName('I_ASSET_CLS').Value := Combx_AsstCls.Text;
      ParamByName('I_MTR_CD').Value    := ed_MtrCd.Text;
      ParamByName('I_MTR_SUBCD').Value := ed_MtrSubCd.Text;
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
  EntryInit;
  FieldAssign;
  UpdateFlag := 1;
  InsertFlag := 0;
  oldAssetCls := Combx_AsstCls.Text;
  oldMtrCd    := ed_MtrCd.Text;
  oldMtrSubCd := ed_MtrSubCd.Text;

  // 2009.04.07 LOADPLACE
  with LOADPLACE do
  begin
    Active := False;
    SQL.Clear;
    SQL.Text := ' SELECT PLACE,COMMENT '
              + '   FROM LOADPLACE            '
              + '  WHERE MTR_CD = :MTR_CD     ';

    with Parameters do
    begin
      ParamByName('MTR_CD').Value := ed_MtrCd.Text;
    end;
    Active := True;
    if RecordCount < 1 then
    begin
      //MessageDlg('존재하지 않는 물품코드입니다.',mtWarning,[mbOK],0);
      //ed_MtrCd.SelectAll;
      //ed_MtrCd.SetFocus;
      //exit;
    end;
  end;

end;

procedure TGE8102S0.ed_DeptExit(Sender: TObject);
var
   liInx : Integer;

begin
    liInx := 0;
    stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
    combx_AcctCd.Items.Clear;
    combx_AcctCd_D.Items.Clear;
    combx_MtrFrctCls.Items.Clear ;
    combx_MtrFrctCls_D.Items.Clear ;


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
//        combx_AcctCd_D.Items.Add(FieldByName('ACCT_CD').AsString);
        //계정과목명을 TLabel로 오브젝트추가//2004-07-08
        addCombo_COde(combx_AcctCd_D,FieldByName('ACCT_CD').AsString,FieldByName('ACCT_NM').AsString);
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

procedure TGE8102S0.combx_MtrFrctCls_DClick(Sender: TObject);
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

procedure TGE8102S0.combx_MtrFrctCls_DKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = Vk_Return then combx_MtrFrctCls_DClick(Sender);
end;

procedure TGE8102S0.combx_MgtClsClick(Sender: TObject);
begin
  if combx_MgtCls.Text = '' then exit;
  with DM1 do
  begin
    CDSet_CdQry.Active := False;
    CDSet_CdQry.Parameters.ParamByName('I_CODEGUBN').Value := '179'; // 관리군
    CDSet_CdQry.Parameters.ParamByName('I_CCD').Value := combx_MgtCls.Text;
    CDSet_CdQry.Active := True;
    stx_MgtClsNm.Caption := CDSet_CdQry.FieldByName('CODNAME').AsString;
  end;
end;

procedure TGE8102S0.combx_MgtClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then combx_MgtClsClick(Sender);
end;

procedure TGE8102S0.ed_MtrCdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Shift = [ssShift]) and (Key = Vk_Return) then
       sbt_ModifyClick(sbt_Modify);
end;

procedure TGE8102S0.ed_MtrSubCdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Shift = [ssShift]) and (Key = Vk_Return) then
       sbt_ModifyClick(sbt_Modify);
end;

procedure TGE8102S0.combx_AcctCd_DChange(Sender: TObject);
var
  liIdx : Integer;
begin

   stxAcct_nm.Caption := getCombo_CODE(combx_AcctCd_D);
end;

procedure TGE8102S0.FormDestroy(Sender: TObject);
begin
  GE8102S0 := nil;
end;

procedure TGE8102S0.btn_giClick(Sender: TObject);
begin
  if GE8102SN = nil then
  begin
     GE8102SN := TGE8102SN.create(Application);
     GE8102SN.show
  end
  else
  begin
     GE8102SN.WindowState := wsNormal;
     GE8102SN.Show;
  end;

end;

end.
