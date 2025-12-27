//--------------------------------------------------------------------------------//
//  Form Id     : GE9101S0
//  Description : 구매요구 선납납품지시서 관리
//  Remark      : 계약일자는 공통에만 저장함.(채동열) ,
//                물품코드조회시- 단가계약여부 'Y' 인 것만 조회.
//                              - 계약처별로 조회
//                재고자산만 해당(Asset_Cls = 1)
//               (주의) if 납품지시 입고완료여부= 'Y' and 계약수량 = 입고수적수량 then
//                       수정 or delete 불가능.
//               관리부서를 선택하면 그 관리부서코드를 변수로 해서 거래처코드를 조회한다.
//               (주의) 단가 조회 => 이 화면을 사용한다는 것은 이미 단가계약이 이뤄졌다는 것을 의미함(향후 적용)
//                                ~> 일단 단가계약명세테이블에서 조회(조건: 발행일자가 단가계약공통테이블의
//                                                                         FROM, TO 사이에 존재해야 함(EP_MtrQry)) 하고
//                                    만약 존재하지 않으면, 물품코드정보테이블의 최종구입단가를 가지고 옴(EP_MtrQry1)
//               주문수량과 단가는 같은 단위(-> Box 단위, 즉, 환산수량을 곱하지 않은 단위 )
//  DATE        : 1999, 3, 30
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE9101T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, Spin,     DBSumLst, NumEdit,
      ADODB,Variants;

type
  TGE9101S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    bbt_Delete: TBitBtn;
    dbgd_SendOrder: TDBGrid;
    Label12: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    cbx_SeqDelete: TCheckBox;
    Bbt_Preview: TBitBtn;
    Label7: TLabel;
    Label3: TLabel;
    BitBtn8: TBitBtn;
    Panel2: TPanel;
    Label1: TLabel;
    Label13: TLabel;
    Label8: TLabel;
    Label5: TLabel;
    combx_MgtDept: TComboBox;
    dtp_SendDte: TDateTimePicker;
    dtp_ConDte: TDateTimePicker;
    stx_MtrCnt: TStaticText;
    stx_MgtDeptNm: TStaticText;
    Label4: TLabel;
    combx_Vendor: TComboBox;
    DBNavigator1: TDBNavigator;
    Panel3: TPanel;
    Label9: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    stxt_Cls: TStaticText;
    ed_Seq: TEdit;
    ed_Yr: TEdit;
    Bbt_Search: TBitBtn;
    stx_VendorNm: TStaticText;
    DS_SendOrder: TDataSource;
    DS_MtrQry: TDataSource;
    bbt_Insert: TBitBtn;
    DBSumList_Mony: TDBSumList;
    ed_YrDelete: TEdit;
    StaticText1: TStaticText;
    Label2: TLabel;
    Label10: TLabel;
    stx_Dept: TStaticText;
    ed_Dept: TEdit;
    ed_DeptDelete: TEdit;
    ned_FromSeq: TNumEdit;
    ned_ToSeq: TNumEdit;
    CDSet_Cloned: TADOQuery;
    CDSet_SendOrder: TADOQuery;
    CDSet_MtrQry: TADOQuery;
    CDSet_GetCurrQty: TADOQuery;
    CDSet_SendOrderA_DEPT_CD: TStringField;
    CDSet_SendOrderA_LINE_NO: TIntegerField;
    CDSet_SendOrderA_ASSET_CLS: TStringField;
    CDSet_SendOrderA_MTR_CD: TStringField;
    CDSet_SendOrderA_MTR_SUBCD: TStringField;
    CDSet_SendOrderCASE_UNT: TStringField;
    CDSet_SendOrderC_MTR_NM_KOR: TStringField;
    CDSet_SendOrderC_SZ: TStringField;
    CDSet_SendOrderC_UNT: TStringField;
    CDSet_SendOrderC_ACCT_CD: TStringField;
    CDSet_SendOrderC_MAKER_CD: TStringField;
    CDSet_SendOrderA_PRC: TBCDField;
    CDSet_SendOrderD_SOME_STCK: TBCDField;
    CDSet_SendOrderD_MON_AVR_USE: TBCDField;
    CDSet_SendOrderA_CONT_POINT_QTY: TBCDField;
    CDSet_SendOrderA_CONV_QTY: TBCDField;
    CDSet_SendOrderNON_IN_QTY: TBCDField;
    CDSet_SendOrderPUTIN_SUM_QTY: TBCDField;
    CDSet_SendOrderA_PUTIN_END_YN: TStringField;
    CDSet_SendOrderA_MONY: TBCDField;
    CDSet_SendOrderB_VENDOR_CD: TStringField;
    CDSet_SendOrderB_MTR_CNT: TIntegerField;
    CDSet_SendOrderB_CONT_DTE: TStringField;
    CDSet_SendOrderB_CONT_EDTE: TStringField;
    CDSet_SendOrderStateFlag: TStringField;
    CDSet_MtrQryA_ASSET_CLS: TStringField;
    CDSet_MtrQryA_MTR_CD: TStringField;
    CDSet_MtrQryA_MTR_SUBCD: TStringField;
    CDSet_MtrQryA_MTR_NM_KOR: TStringField;
    CDSet_MtrQryA_SZ: TStringField;
    CDSet_MtrQryA_UNT: TStringField;
    CDSet_MtrQryCASE_UNT: TStringField;
    CDSet_MtrQryA_MAKER_CD: TStringField;
    CDSet_MtrQryA_ACCT_CD: TStringField;
    CDSet_MtrQryPRC: TBCDField;
    CDSet_MtrQryA_CONV_QTY: TBCDField;
    CDSet_MtrQryB_SOME_STCK: TBCDField;
    CDSet_MtrQryB_MON_AVR_USE: TBCDField;
    CDSet_MtrQryB_CURR_STCK_QTY: TBCDField;
    CDSet_SendOrderD_CURR_STCK_QTY: TBCDField;
    Bbt_Transmit: TBitBtn;
    Bbt_Cancle: TBitBtn;
    Label11: TLabel;
    ed_Trans_Result: TStaticText;
    mmCOMMENTS: TMemo;
    CDSet_SendOrderCOMMENTS: TStringField;
    combx_vendornm: TComboBox;
    CDSet_SendOrdercaPRE_NON_IN_QTY: TFloatField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyPress(Sender: TObject; var Key: Char);
    procedure combx_VendorClick(Sender: TObject);
    procedure combx_VendorKeyPress(Sender: TObject; var Key: Char);
    procedure Bbt_SearchClick(Sender: TObject);
    procedure dbgd_SendOrderColExit(Sender: TObject);
    procedure bbt_InsertClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure BitBtn8Click(Sender: TObject);
    procedure dtp_SendDteChange(Sender: TObject);
    procedure dtp_ConDteChange(Sender: TObject);
    procedure DBSumList_MonySumListChanged(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbgd_SendOrderKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_SeqKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_DeptChange(Sender: TObject);
    procedure CDSet_SendOrder1BeforeCancel(DataSet: TDataSet);
    procedure CDSet_SendOrder1AfterDelete(DataSet: TDataSet);
    procedure CDSet_SendOrderAfterOpen(DataSet: TDataSet);
    procedure CDSet_SendOrderAfterEdit(DataSet: TDataSet);
    procedure CDSet_SendOrderAfterDelete(DataSet: TDataSet);
    procedure CDSet_SendOrderBeforeCancel(DataSet: TDataSet);
    procedure CDSet_SendOrderBeforeDelete(DataSet: TDataSet);
    procedure CDSet_SendOrderBeforeInsert(DataSet: TDataSet);
    procedure CDSet_SendOrderNewRecord(DataSet: TDataSet);
    procedure Bbt_TransmitClick(Sender: TObject);
    procedure Bbt_CancleClick(Sender: TObject);
    procedure combx_vendornmClick(Sender: TObject);
    procedure combx_vendornmKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet_SendOrderCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    procedure SetMoney;
    procedure GetCurrQty;
    procedure getMtrQry(sMtrCd,sSubCd : String);
    function PutSumQtyCheck(sMtrCd: String): Boolean; {입고가 발생했는지 계납/테이블 입고누적수량이 0보다 큰지로 체크}
  public
     sVendor, sAssetCls,  sSubCd, sConDate, sSendDate, sConNewDte, sSendNewDte, sConOldDte, sSendOldDte : String;  // insert시 생기는 공백을 채우기위한 변수선언
     iRecCount : Integer;      // line_no 증가 위한 변수
     dCONT_SEND_CD, dDEPT_CD, dYR, dSEQ, dLINE_NO, dBUD_DTE, dStateFlag,dBUY_REQ_NO, dMONY, dID, dUSER_DATE : String;  // delete 함수를 위한 변수
     CONT_EDTE, CONT_DTE : Variant; // 납품일자, 발행일자를 담기위한 변수
    { Public declarations }
  end;

var
  GE9101S0: TGE9101S0;

implementation

uses  DBT1, DBT0, ge1_t_01_c, GeFunc, GEWait, GE2203T0, ge1_ez_module; //, DModule3,
//  GE2202B0 ,GE2203T0, GE2203B0;

{$R *.DFM}
{2004-04-13 LCN}
procedure TGE9101S0.SetMoney;
begin
  with CDSet_SendOrder do begin
    DisableControls;
    if not Active then exit;
    First;
    while not EOF do begin
      Edit;
      FieldByName('A_MONY').AsFloat := Round(FieldByName('A_CONT_POINT_QTY').AsFloat * FieldByName('A_PRC').AsFloat);
      Post;
      Next;
    end;
    EnableControls;
  end;
end;

(*2004-04-13 LCN추가*)
procedure TGE9101S0.getMtrQry(sMtrCd,sSubCd : String) ;
begin
   with CDSet_MtrQry do
   begin
       Active := False;                                                                                          
      {단가 계약 명세 테이블에서 단가를 조회해온다. }
      SQL.Clear;

      SQL.Text := ' select                                          '
                + '        A.ASSET_CLS             A_ASSET_CLS    , '
                + '        A.MTR_CD                A_MTR_CD       , '
                + '        A.MTR_SUBCD             A_MTR_SUBCD    , '
                + '        A.MTR_NM_KOR            A_MTR_NM_KOR   , '
                + '        A.SZ                    A_SZ           , '
                + '        A.UNT                   A_UNT          , '
                + '        A.CASE_UNT              CASE_UNT       , '
                + '        A.ACCT_CD               A_ACCT_CD      , '
                + '        A.MAKER_CD              A_MAKER_CD     , '
                + '        D.PRC                   PRC            , '
                + '        A.CONV_QTY              A_CONV_QTY     , '
                + '        isnull(C.SOME_STCK,0)   B_SOME_STCK    , '
                + '        isnull(C.MON_AVR_USE,0) B_MON_AVR_USE  , '
                + '        B.B_M_STCK_QTY          B_CURR_STCK_QTY  '
                + ' from   GEMTCDIT A, GEMTSTDT B,               '
                + '        GEMDPSRT C, GEUNCNDT D,               '
                + '        GEUNCNCT E                            '
                + ' Where  A.ASSET_CLS    = B.ASSET_CLS          '                  
                + '   And  A.MTR_CD       = B.MTR_CD             '
                + '   And  A.MTR_SUBCD    = B.MTR_SUBCD          '                  
                + '   And  A.ASSET_CLS    = ''1''                '
                + '   And  A.MTR_CD       = :I_MTR_CD            '
                + '   And  A.MTR_SUBCD    = :I_MTR_SUBCD         '
                + '   And  A.VENDOR_CD    = :I_VENDOR_CD         '
                + '   And  A.PRC_CONT_YN  = ''Y''                '
                + '   And  A.BUY_REQ_YN   = ''Y''                '                  
                + '   And  B.ASSET_CLS    = C.ASSET_CLS          '
                + '   And  B.MTR_CD       = C.MTR_CD             '                  
                + '   And  B.MTR_SUBCD    = C.MTR_SUBCD          '
                + '   And  D.PRC_CONT_CLS = E.PRC_CONT_CLS       '                  
                + '   And  D.DEPT_CD      = E.DEPT_CD            '
                + '   And  D.YR           = E.YR                 '                  
                + '   And  D.SEQ          = E.SEQ                '
                + '   And  A.ASSET_CLS    = D.ASSET_CLS          '                  
                + '   And  A.MTR_CD       = D.MTR_CD             '
                + '   And  A.MTR_SUBCD    = D.MTR_SUBCD          '                  
                + '   And  E.CONT_SDTE    <= :I_CONT_SDTE        '
                + '   And  E.CONT_EDTE    >= :I_CONT_EDTE        '
                + '   And  B.DTE           = (Select max(AA.DTE) '
                + '                            from  GEMTSTDT AA '
                + '                           where  AA.ASSET_CLS = A.ASSET_CLS   '
                + '                             And  AA.MTR_CD    = A.MTR_CD      '
                + '                             And  AA.MTR_SUBCD = A.MTR_SUBCD   '
                + '                             And  AA.DTE      <= :I_DTE      ) ';
      Parameters.ParamByName('I_MTR_CD').value    := sMtrCd;
      Parameters.ParamByName('I_MTR_SUBCD').value := sSubCd;
      Parameters.ParamByName('I_VENDOR_CD').value := Combx_Vendor.Text;
      Parameters.ParamByName('I_CONT_SDTE').value := FormatDateTime('YYYY-MM-DD',dtp_ConDte.Date);
      Parameters.ParamByName('I_CONT_EDTE').value := FormatDateTime('YYYY-MM-DD',dtp_ConDte.Date);
      Parameters.ParamByName('I_DTE').value       := FormatDateTime('YYYY-MM-DD',dtp_ConDte.Date);

      Active := True;
      if RecordCount > 0 then Exit;
                                                                                              

      {단가 계약 명세 테이블에서 단가가 없다면 물품코드정보에서 최종구입단가, 일통계에서 현재고량을 조회해온다. }            

      Active := False;  
      SQL.Clear;

      SQL.Text  := ' select  A.ASSET_CLS               A_ASSET_CLS    , '
                 + '         A.MTR_CD                  A_MTR_CD       , '
                 + '         A.MTR_SUBCD               A_MTR_SUBCD    , '
                 + '         A.MTR_NM_KOR              A_MTR_NM_KOR   , '
                 + '         A.SZ                      A_SZ           , '
                 + '         A.UNT                     A_UNT          , '
                 + '         A.CASE_UNT                CASE_UNT       , '
                 + '         A.MAKER_CD                A_MAKER_CD     , '
                 + '         A.ACCT_CD                 A_ACCT_CD      , '
                 + '         A.LST_PRC                 PRC            , '
                 + '         A.CONV_QTY                A_CONV_QTY     , '
                 + '         isnull(C.SOME_STCK,0)     B_SOME_STCK    , '
                 + '         isnull(C.MON_AVR_USE,0)   B_MON_AVR_USE  , '
                 + '         B.B_M_STCK_QTY            B_CURR_STCK_QTY  '
                 + ' From    GEMTCDIT A, GEMTSTDT B, GEMDPSRT C         '
                 + ' Where   A.ASSET_CLS = B.ASSET_CLS                  '
                 + '   And A.MTR_CD       = B.MTR_CD                    '
                 + '   And A.MTR_SUBCD    = B.MTR_SUBCD                 '
                 + '   And B.ASSET_CLS    = C.ASSET_CLS                 '
                 + '   And B.MTR_CD       = C.MTR_CD                    '
                 + '   And B.MTR_SUBCD    = C.MTR_SUBCD                 '
                 + '   And A.ASSET_CLS    = ''1''                       '
                 + '   And A.MTR_CD       = :I_MTR_CD                   '
                 + '   And A.MTR_SUBCD    = :I_MTR_SUBCD                '
                 + '   And A.VENDOR_CD    = :I_VENDOR_CD                '
                 + '   And A.PRC_CONT_YN  = ''Y''                       '
                 + '   And A.BUY_REQ_YN   = ''Y''                       '
                 + '   And B.DTE          = (Select max(AA.DTE)                '
                 + '                           from GEMTSTDT AA                '
                 + '                          where AA.ASSET_CLS = A.ASSET_CLS '
                 + '                            And AA.MTR_CD    = A.MTR_CD    '
                 + '                            And AA.MTR_SUBCD = A.MTR_SUBCD '
                 + '                            And AA.DTE       <= :I_DTE   ) ';
      Parameters.ParamByName('I_VENDOR_CD').value := Combx_Vendor.Text;
      Parameters.ParamByName('I_DTE').value       := FormatDateTime('YYYY-MM-DD',dtp_ConDte.Date);
      Parameters.ParamByName('I_MTR_CD').value    := sMtrCd;
      Parameters.ParamByName('I_MTR_SUBCD').value := sSubCd;
      Active := True;
      if RecordCount > 0 then Exit;
      
      {물품코드가 일통계에 존재하지 않을 경우 ... from 물품코드정보 }                                                        
      Active := False;
      SQL.Clear;

      SQL.Text := ' select A.ASSET_CLS             A_ASSET_CLS    , '
                + '        A.MTR_CD                A_MTR_CD       , '
                + '        A.MTR_SUBCD             A_MTR_SUBCD    , '
                + '        A.MTR_NM_KOR            A_MTR_NM_KOR   , '
                + '        A.SZ                    A_SZ           , '
                + '        A.UNT                   A_UNT          , '
                + '        A.ACCT_CD               A_ACCT_CD      , '
                + '        A.MAKER_CD              A_MAKER_CD     , '
                + '        A.CASE_UNT              CASE_UNT       , '
                + '        A.LST_PRC               PRC            , '
                + '        isnull(A.CONV_QTY,0)    A_CONV_QTY     , '
                + '        0.0                     B_CURR_STCK_QTY, '
                + '        isnull(B.SOME_STCK,0)   B_SOME_STCK    , '
                + '        isnull(B.MON_AVR_USE,0) B_MON_AVR_USE    '
                + '   from GEMTCDIT A, GEMDPSRT B                   '
                + '  Where A.ASSET_CLS    = B.ASSET_CLS             '
                + '   And  A.MTR_CD       = B.MTR_CD                '
                + '   And  A.MTR_SUBCD    = B.MTR_SUBCD             '
                + '   And  A.BUY_REQ_YN   = ''Y''                   '
                + '   And  A.PRC_CONT_YN  = ''Y''                   '
                + '   And  A.VENDOR_CD    = :I_VENDOR_CD            '
                + '   And  A.ASSET_CLS    = ''1''                   '
                + '   And  A.MTR_CD       = :I_MTR_CD               '
                + '   And  A.MTR_SUBCD    = :I_MTR_SUBCD            ';


      Parameters.ParamByName('I_VENDOR_CD').value := Combx_Vendor.Text;
      Parameters.ParamByName('I_MTR_CD').value    := sMtrCd;
      Parameters.ParamByName('I_MTR_SUBCD').value := sSubCd;                                                                            
      Active := True;
   end;
end;

{입고가 발생했는지 계납/테이블 입고누적수량이 0보다 큰지로 체크}
function TGE9101S0.PutSumQtyCheck(sMtrCd: String): Boolean;
begin
  Result := False;
  if not(CDSet_SendOrder.Active) or (sMtrCd = '' ) then Exit;
  Result := (CDSet_SendOrder.FieldByName('PUTIN_SUM_QTY').Value > 0)
end;

procedure TGE9101S0.GetCurrQty;
var
  TempMark : TBookMark;
begin
   with CDSet_SendOrder do
   begin
     if not Active then exit;
     Screen.Cursor := crHourGlass;
     TempMark := GetBookMark;
     First;
     while not EOF do
     begin

       {특정시점의 현재고량 조회}
       CDSet_GetCurrQty.Active := False;
       CDSet_GetCurrQty.SQL.Clear;
       CDSet_GetCurrQty.SQL.Text := ' Select isnull(A.B_M_STCK_QTY,0) CURR_STCK_QTY            '
                                  + '  From GEMTSTDT A                                         '
                                  + ' Where A.ASSET_CLS = :I_ASSET_CLS                         '
                                  + '   And A.MTR_CD    = :I_MTR_CD                            '
                                  + '   And A.MTR_SUBCD = :I_MTR_SUBCD                         '
                                  + '   And A.DTE       = (select Max(AA.DTE)                  '
                                  + '                        from GEMTSTDT AA                  '
                                  + '                       Where  AA.ASSET_CLS  = A.ASSET_CLS '
                                  + '                         And  AA.MTR_CD     = A.MTR_CD    '
                                  + '                         And  AA.MTR_SUBCD  = A.MTR_SUBCD '
                                  + '                         And  AA.DTE       <= :I_DTE  )   ';



       CDSet_GetCurrQty.Parameters.ParamByName('I_ASSET_CLS').Value := CDSet_SendOrder.FieldByName('A_ASSET_CLS').Value;
       CDSet_GetCurrQty.Parameters.ParamByName('I_MTR_CD').Value    := CDSet_SendOrder.FieldByName('A_MTR_CD').Value;
       CDSet_GetCurrQty.Parameters.ParamByName('I_MTR_SUBCD').Value := CDSet_SendOrder.FieldByName('A_MTR_SUBCD').Value;
       CDSet_GetCurrQty.Parameters.ParamByName('I_DTE').Value       := FormatDateTime('YYYY-MM-DD',dtp_ConDte.Date);

       CDSet_GetCurrQty.Active := True;

       if Not(CDSet_SendOrder.State in [dsInsert, dsEdit]) then
          CDSet_SendOrder.Edit;

       CDSet_SendOrder.FieldByName('D_CURR_STCK_QTY').AsFloat  := CDSet_GetCurrQty.FieldByName('CURR_STCK_QTY').AsFloat ; // 현재고량

       CDSet_SendOrder.Next;

     end;
     GotoBookmark(TempMark);
     FreeBookmark(TempMark);
     Screen.Cursor := crdefault;
   end;
end;

procedure TGE9101S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.CDSet_OnlyMgtDept.Close;
   Action := caFree;
   GE9101S0 := nil;
end;

procedure TGE9101S0.BitBtn1Click(Sender: TObject);
begin
  close;
end;

procedure TGE9101S0.Bbt_PreviewClick(Sender: TObject);
begin
    if (Trim(ed_Seq.Text) = '') or (ed_Dept.Text= '')  then
    begin
     MessageDlg('납품지시번호를 입력하십시요.!!', mtWarning, [mbOK],0);
     exit;
    end;

   GE2203S0 := TGE2203S0.Create(Application);
   with GE2203S0 do
   begin
     stxType.Caption := stxt_Cls.Caption;
     edtOut.Text := ed_Dept.Text;
     SE1.Text    := ed_Yr.Text;
     edtSeqF.Text := ed_Seq.Text;
     edtSeqT.Text := ed_Seq.Text;
     BB_FindClick(Sender);
   end;

end;

procedure TGE9101S0.FormCreate(Sender: TObject);
begin
  ShowWait(4);
  Application.ProcessMessages;

  // 관리부서 코드  from  관리부서별 계정과목
  with DM1.CDSet_OnlyMgtDept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
      Next;
    end;
  end;

  // 거래처 코드
  with DM1.CDSet_VendorNm do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_Vendor.Items.Add(FieldbyName('VENDOR_CD').AsString);
      Next;
    end;
  end;


//LCN  CDSet_SendOrder.Open;
  Bbt_SearchClick(sender);   //조회버튼 클릭후
  CDSet_SendOrder.Insert;    //최초입력모드로
  HideWait;
end;

procedure TGE9101S0.combx_MgtDeptClick(Sender: TObject);
var
  AdoQuery9 : TADOQuery;
begin
  if combx_MgtDept.Text = '' then exit;
  with DM1 do
  begin
    CDSet_Eqal.Active := False;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
    CDSet_Eqal.Active := True;
    stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;
  ed_Dept.Text := Combx_MgtDept.Text;
  Combx_Vendor.Text := '';
  stx_VendorNm.Caption := '';


   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
     // 관리부서를 선택하고나면, 그 관리부서를 변수로 해서 선택된 관리부서가 관리하는 거래처 코드를 조회
      Active := False;
      SQL.Clear;
      SQL.Text := ' select distinct A.VENDOR_CD, B.VENDOR_NM        '
                + '   from GEMTCDIT A, GEVNDIFT B                   '
                + '  Where A.VENDOR_CD    = B.VENDOR_CD             '
                + '   And  A.MGT_DEPT     = :I_MGT_DEPT             '
                + '   And  A.ASSET_CLS    = ''1''                   '
                + '   And  A.BUY_REQ_YN   = ''Y''                   '
                + '   And  A.PRC_CONT_YN  = ''Y''                   '
                + '   And  isnull(A.LAST_CONT_EDTE,''9999-99-99'') >= ''' + FormatDateTime('YYYY-MM-DD', dtp_ConDte.Date) + ''''
                + ' order by A.VENDOR_CD                            ';
                //2004-09-23 계약만료일이 발행일 이후인것들

      Parameters.ParamByName('I_MGT_DEPT').Value  := combx_MgtDept.Text;
      Active := True;

      if RecordCount < 1 then Exit;
      First;

      Combx_Vendor.Items.Clear;
      Combx_Vendornm.Items.Clear;
      while not EOF do
      begin
        Combx_Vendor.Items.Add(FieldbyName('VENDOR_CD').AsString);
        Combx_Vendornm.Items.Add(FieldbyName('VENDOR_NM').AsString);
        Next;
      end;
  end;

end;

procedure TGE9101S0.combx_MgtDeptKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
   Combx_MgtDeptClick(Sender);
end;

procedure TGE9101S0.combx_VendorClick(Sender: TObject);
begin
  if Combx_Vendor.Text = '' then exit;
  with DM1 do
  begin
    CDSet_VndrCdNm.Active := False;
    CDSet_VndrCdNm.Parameters.ParamByName('I_VENDOR_CD').value := Combx_Vendor.Text;
    CDSet_VndrCdNm.Active := True;
    stx_VendorNm.Caption := CDSet_VndrCdNm.FieldByName('VENDOR_NM').AsString;
  end;

end;

procedure TGE9101S0.combx_VendorKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then  combx_VendorClick(Sender);
end;

procedure TGE9101S0.Bbt_SearchClick(Sender: TObject);
var
    kind : String;
begin

   if TBitBtn(Sender).Name = 'Bbt_Search' then
   begin
      ShowWait(1);
      Application.ProcessMessages;
      //stx_SumMony.Caption := '0';
   end;

   mmCOMMENTS.Clear ;  //2004-07-22비고추가
   with CDSet_SendOrder do
   begin
     try
        DisableControls;
        Active := False;
        SQL.Clear;
        SQL.Text  := ' select                                                      '
                   + '        A.DEPT_CD                    A_DEPT_CD             , '
                   + '        A.LINE_NO                    A_LINE_NO             , '
                   + '        A.ASSET_CLS                  A_ASSET_CLS           , '
                   + '        A.MTR_CD                     A_MTR_CD              , '
                   + '        A.MTR_SUBCD                  A_MTR_SUBCD           , '
                   + '        A.CASE_UNT                   CASE_UNT              , '
                   + '        C.MTR_NM_KOR                 C_MTR_NM_KOR          , '
                   + '        C.SZ                         C_SZ                  , '
                   + '        C.UNT                        C_UNT                 , '
                   + '        C.ACCT_CD                    C_ACCT_CD             , '
                   + '        C.MAKER_CD                   C_MAKER_CD            , '
                   + '        isnull(A.PRC ,0)             A_PRC                 , '
                   + '        CONVERT(numeric(12,2), 0.0)  D_CURR_STCK_QTY       , '
                   + '        isnull(D.SOME_STCK ,0)       D_SOME_STCK           , '
                   + '        isnull(D.MON_AVR_USE ,0)     D_MON_AVR_USE         , '
                   + '        isnull(A.CONT_POINT_QTY ,0)  A_CONT_POINT_QTY      , '
                   + '        isnull(A.CONV_QTY ,0)        A_CONV_QTY            , '
                   + '        (A.CONT_POINT_QTY-A.PUTIN_SUM_QTY) NON_IN_QTY      , '
                   + '        isnull(A.PUTIN_SUM_QTY ,0)         PUTIN_SUM_QTY   , '
                   + '        A.PUTIN_END_YN                     A_PUTIN_END_YN  , '
                   + '        isnull(A.MONY, 0)                  A_MONY          , '
                   + '        B.VENDOR_CD                        B_VENDOR_CD     , '
                   + '        B.MTR_CNT                          B_MTR_CNT       , '
                   + '        B.CONT_DTE                         B_CONT_DTE      , '
                   + '        B.CONT_EDTE                        B_CONT_EDTE     , '
                   + '        B.COMMENTS                         COMMENTS        , '   //2004-07-22비고추가                   
                   + '        '' ''                              StateFlag         '
                   + '   from GECDDETT A,GECDCMNT B, GEMTCDIT C, GEMDPSRT D        '
                   + '  Where A.CONT_SEND_CD = B.CONT_SEND_CD                      '
                   + '   And  A.DEPT_CD      = B.DEPT_CD                           '
                   + '   And  A.YR           = B.YR                                '
                   + '   And  A.SEQ          = B.SEQ                               '
                   + '   And  A.ASSET_CLS    = C.ASSET_CLS                         '
                   + '   And  A.MTR_CD       = C.MTR_CD                            '
                   + '   And  A.MTR_SUBCD    = C.MTR_SUBCD                         '
                   + '   And  A.ASSET_CLS    = D.ASSET_CLS                         '
                   + '   And  A.MTR_CD       = D.MTR_CD                            '
                   + '   And  A.MTR_SUBCD    = D.MTR_SUBCD                         '
                   + '   And  C.PRC_CONT_YN  = ''Y''                               '
                   + '   And  C.BUY_REQ_YN   = ''Y''                               '
                   + '   And  A.CONT_SEND_CD = ''H''                               '
                   + '   And  A.DEPT_CD      = :I_DEPT_CD                          '
                   + '   And  A.YR           = :I_YR                               '
                   + '   And  A.SEQ          = :I_SEQ                              ';

        if ed_Dept.Text = '' then
           Parameters.ParamByName('I_DEPT_CD').value := '%'
        else
           Parameters.ParamByName('I_DEPT_CD').value := ed_Dept.Text;

        Parameters.ParamByName('I_YR').value      := ed_Yr.Text;
        Parameters.ParamByName('I_SEQ').value     := StrToIntDef(ed_Seq.Text, 0);

        Active := True;
        mmCOMMENTS.Lines.Text := FieldByName('COMMENTS').AsString;  //2004-07-22비고추가
        if TBitBtn(Sender).Name = 'Bbt_Search' then
           HideWait;

        iRecCount := 0;
        if (RecordCount < 1)and (TBitBtn(Sender).Name = 'Bbt_Search') then
        begin
          if TBitBtn(Sender).Name = 'Bbt_Search' then
             MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
          ed_Seq.SelectAll;
          ed_Seq.SetFocus;
          exit;
        end;


        if FieldByName('A_DEPT_CD').AsString <> '' then
        begin
           Combx_MgtDept.Text := FieldByName('A_DEPT_CD').AsString;
           combx_MgtDeptClick(combx_MgtDept);
        end;
        if FieldByName('B_VENDOR_CD').AsString <> '' then
        begin
           Combx_Vendor.Text  := FieldByName('B_VENDOR_CD').AsString;
           combx_VendorClick(combx_Vendor);
        end;
        if RecordCount > 0 then
        begin
          GetCurrQty;  {특정시점의 현재고량 조회}  //2004-04-13 LCN
          Last;
          iRecCount := FieldByName('A_LINE_NO').AsInteger;
        end;

        //ez전송 성공여부
        //전송CHECK
        kind := ge1_ez_module_Storage_Check('H', ed_Dept.Text, ed_Yr.Text, ed_Seq.Text, FormatDateTime('YYYYMMDD',dtp_ConDte.Date));
        if kind = 'I' then
        begin
            ed_Trans_Result.Caption := '전송';
            Bbt_Transmit.Enabled := False;
            Bbt_Cancle.Enabled := True;
        end
        else if kind = 'D' then
        begin
            ed_Trans_Result.Caption := '미전송';
            Bbt_Transmit.Enabled := True;
            Bbt_Cancle.Enabled := False;
        end
        else
        begin
            ed_Trans_Result.Caption := ' ';
            Bbt_Transmit.Enabled := True;
            Bbt_Cancle.Enabled := True;
        end;


     finally
        EnableControls;
     end;
  end;
end;


procedure TGE9101S0.dbgd_SendOrderColExit(Sender: TObject);
var
 sAssetCls, sMtrCd, A_ASSET_CLS,A_MTR_CD,A_MTR_SUBCD : String;
 i : Integer;
begin
      // tab을 누르면 물품코드로 조회 및 금액계산하는 루틴...
    if CDSet_SendOrder.State = dsBrowse then
    begin
      if dbgd_SendOrder.SelectedIndex = 11 then
      begin
        if not(CDSet_SendOrder.EOF) then
        begin
          SendMessage(dbgd_SendOrder.handle, WM_KEYDOWN, VK_HOME,1);
        end
        else Abort;
      end;
      exit;
    end;

    case dbgd_SendOrder.SelectedIndex of
    0 .. 11 : begin // 입력한 자료(물품코드)의 Duplication을 방지/감지하는 Routine ....
        with CDSet_SendOrder do
        begin
          if (dbgd_SendOrder.SelectedField = FieldbyName('A_MTR_CD')) or
             (dbgd_SendOrder.SelectedField = FieldbyName('A_MTR_SUBCD')) then begin
              if (Trim(FieldbyName('A_MTR_CD').AsString) = '') then begin
                  MessageDlg('물품코드를 입력하십시요.!!', mtWarning, [mbOK], 0);
                  CDSet_SendOrder.Cancel;
                  Abort;
              end;

            sAssetCls := '1';

            sMtrCd := FieldbyName('A_MTR_CD').AsString;

            if FieldbyName('A_MTR_SUBCD').AsString = ''
                         then sSubCd := '01'
                         else sSubCd := FieldbyName('A_MTR_SUBCD').AsString;

            if Not(State in [dsInsert, dsEdit]) then Edit;

            FieldbyName('A_MTR_SUBCD').AsString := sSubCd;

            CDSet_Cloned.Clone(CDSet_SendOrder);
            if CDSet_Cloned.Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD', VarArrayOf([sAssetCls, sMtrCd, sSubCd]), []) then
            begin
              MessageDlg('물품코드가 이미 존재합니다.!!', mtWarning, [mbOK], 0);
              Abort;
            end;

            getMtrQry(sMtrCd,sSubCd);
            if CDSet_MtrQry.RecordCount < 1 then
            begin
               MessageDlg('해당 거래처에 물품코드가 존재하지 않습니다' +#13+#13+' 확인 후 다시 입력하십시요.!!', mtWarning, [mbOK],0);
               CDSet_SendOrder.Cancel;              // record를 삭제
               dbgd_SendOrder.SelectedIndex := 0;   // 커서의 위치를 맨앞으로 이동
               exit;
            end;

            //선납인 물품인지 체크

            if OneCodeResult('GEMTCDIT', 'PREORDER_YN', 'ASSET_CLS||MTR_CD||MTR_SUBCD',
                              FieldbyName('A_ASSET_CLS').AsString +
                              FieldbyName('A_MTR_CD').AsString +
                              FieldbyName('A_MTR_SUBCD').AsString) <> 'Y' then
            begin
               MessageDlg('해당물품은 선납 물품이 아닙니다. ' +#13+#13+' 확인 후 다시 입력하십시요.!!', mtWarning, [mbOK],0);
               CDSet_SendOrder.Cancel;              // record를 삭제
               dbgd_SendOrder.SelectedIndex := 0;   // 커서의 위치를 맨앞으로 이동
               exit;
            end;

            if Not(State in [dsInsert, dsEdit]) then Edit;
            FieldByName('C_MTR_NM_KOR').AsString   := CDSet_MtrQry.FieldByName('A_MTR_NM_KOR').AsString;
            FieldByName('C_SZ').AsString           := CDSet_MtrQry.FieldByName('A_SZ').AsString;
            FieldByName('C_UNT').AsString          := CDSet_MtrQry.FieldByName('A_UNT').AsString;
            FieldByName('D_CURR_STCK_QTY').AsFloat := CDSet_MtrQry.FieldByName('B_CURR_STCK_QTY').AsFloat;
            FieldByName('D_SOME_STCK').AsFloat     := CDSet_MtrQry.FieldByName('B_SOME_STCK').AsFloat;
            FieldByName('D_MON_AVR_USE').AsFloat   := CDSet_MtrQry.FieldByName('B_MON_AVR_USE').AsFloat;
            FieldByName('A_PRC').AsFloat           := CDSet_MtrQry.FieldByName('PRC').AsFloat;
            FieldByName('C_ACCT_CD').AsString      := CDSet_MtrQry.FieldByName('A_ACCT_CD').AsString;
            FieldByName('C_MAKER_CD').AsString     := CDSet_MtrQry.FieldByName('A_MAKER_CD').AsString;
            FieldByName('A_CONV_QTY').AsFloat      := CDSet_MtrQry.FieldByName('A_CONV_QTY').AsFloat;

            if dbgd_SendOrder.SelectedField = FieldByName('A_MTR_SUBCD') then  //2001-04-06이창남 추가..
              dbgd_SendOrder.SelectedField := FieldByName('A_CONT_POINT_QTY');

          end
          else if dbgd_SendOrder.SelectedField = FieldByName('A_CONT_POINT_QTY') then
          begin
            if (FieldByName('A_CONT_POINT_QTY').IsNull) or (FieldByName('A_CONT_POINT_QTY').AsFloat <= 0) then
            begin
              MessageDlg('''' + '0' + '''' + ' 이 아닌 수량를 입력하세요.!!',  mtWarning, [mbOK], 0);
              Abort;
            end;

            FieldByName('A_MONY').AsFloat := Round(FieldByName('A_CONT_POINT_QTY').AsFloat * FieldByName('A_PRC').AsFloat);
          end;  //end-if
        end; // end-with
     end;  // 1 end
    end; // case ends....
end;

procedure TGE9101S0.bbt_InsertClick(Sender: TObject);
begin
   ed_Seq.Text := '';
   Bbt_SearchClick(bbt_Insert);
   stx_VendorNm.Caption := '';
   combx_Vendor.Text := '';
   dtp_ConDte.Date := Date;
   dtp_SendDte.Date := dtp_ConDte.Date + 10;
   CDSet_SendOrder.Insert;
end;

procedure TGE9101S0.bbt_DeleteClick(Sender: TObject);
var
   CONT_SEND_CD, DEPT_CD, YR, SEQ, ROW_CNT, BUD_DTE, BUY_REQ_NO : string;
   vSEQ, vBUY_REQ_NO  : Variant;
   rv, i, fromSeq, toSeq, nDel : integer;
begin
    nDel := 0;
    if EndDayCheck(EndDay(ed_Dept.Text,FormatDateTime('YYYY-MM-DD',Date)), dtp_ConDte.Date) then exit; // 마감일 채크

    CONT_SEND_CD  := 'H';
    DEPT_CD       := ed_Dept.Text;
    YR            := ed_Yr.Text;
    SEQ           := ed_Seq.Text;
    BUD_DTE       := DateToStr2(dtp_ConDte.Date);
    fromSeq       := StrToInt(ned_FromSeq.Text);
    toSeq         := StrToInt(ned_ToSeq.Text);
    ROW_CNT       := IntToStr((toSeq - fromSeq)+1);
    BUY_REQ_NO    := CONT_SEND_CD + DEPT_CD + YR + SEQ;
    vSEQ          := VarArrayCreate([0, (toSeq - fromSeq)], VarOleStr);  // fromSEQ과 toSEQ의 차이수+1 만큼 variant array를 생성
    vBUY_REQ_NO   := VarArrayCreate([0, (toSeq - fromSeq)], VarOleStr);

    if cbx_SeqDelete.Checked then  { from - to  삭제  }
    begin
      if (Trim(ned_FromSeq.Text) = '0') or (Trim(ned_ToSeq.Text) = '0') then
      begin
        MessageDlg('삭제할 납품지시번호를 입력하십시요.!!', mtWarning, [mbOK],0);
        exit;
      end;
      DEPT_CD       := ed_DeptDelete.Text;
      YR            := ed_YrDelete.Text;

      if (toSeq - fromSeq) < 0 then
      begin
       MessageDlg('시작SEQ와 끝SEQ을 확인하세요.!!', mtWarning, [mbOK],0);
       exit;
      end;
      for i := 0 to (toSeq - fromSeq) do
      begin
        vSEQ[i]        := IntToStr(fromSeq + i) ;
        vBUY_REQ_NO[i] := CONT_SEND_CD + DEPT_CD + YR + vSEQ[i];
      end;

      //EZ메디컴으로 전송된 자료가 있는 경우 전송취소를 한다.
      if ed_Trans_Result.Caption = '전송' then
      begin
          MessageDlg('이미 전송된 자료가 있습니다. 전송취소를 먼저 해주세요.!!', mtWarning, [mbOK],0);
          Abort;
      end;

      if MessageDlg(concat('납품지시번호 ',format('%s',[ned_FromSeq.Text])+' 에서',
                                           format('%s',[ned_ToSeq.Text]),' 까지를 정말로 삭제하시겠습니까?'),
                                           mtConfirmation, [mbYes,mbNo],0) = mrYes then
      begin
        rv := ge1_t_01_021(ROW_CNT, CONT_SEND_CD, DEPT_CD, YR, vSEQ, vBUY_REQ_NO);

        if rv <= 0 then
          MessageDlg('삭제중 에러가 발생했습니다.!!', mtError, [mbOK],0)
        else
        begin
          MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
          ed_Seq.Text := '';
          Bbt_SearchClick(Sender);
        end;
      end;
    end
    else begin { 납품지시번호 삭제 }
      if Trim(ed_Seq.Text) = '' then
      begin
        MessageDlg('삭제할 납품지시번호를 입력하십시요.!!', mtWarning, [mbOK],0);
        exit;
      end;

     // 한번이라도 입고가 발생할 경우 삭제 금지 루틴
      with CDSet_SendOrder do
      begin
        First;
        DisableControls;
        while not(EOF) do
        begin
          if (PutSumQtyCheck(FieldByName('A_MTR_CD').AsString)) then inc(nDel);
          Next;
        end;
        EnableControls;
        if nDel > 0 then
        begin
           MessageDlg('입고가 이미 발생한 물품이 존재하기에 삭제가 불가능합니다.!!', mtWarning, [mbOK],0);
           Exit;
        end;
      end;

      // 입고완료(즉, 완료여부가 Y이고 미입고수량이 0)인 경우는 삭제 불가능
      CDSet_Cloned.Clone(CDSet_SendOrder);
      if  CDSet_Cloned.Locate('A_PUTIN_END_YN;NON_IN_QTY', VarArrayOf(['Y','0']),[]) then
      begin
       MessageDlg('입고완료된 물품이 존재하기때문에 납품지시번호를 삭제할 수 없습니다.!!', mtWarning, [mbOK],0);
       exit;
      end;

      //EZ메디컴으로 전송된 자료가 있는 경우 전송취소를 한다.
      if ed_Trans_Result.Caption = '전송' then
      begin
          MessageDlg('이미 전송된 자료가 있습니다. 전송취소를 먼저 해주세요.!!', mtWarning, [mbOK],0);
          exit;
      end;

      //SEQ 한개씩 삭제여부를 재확인한다.
      if MessageDlg('납품지시번호를 정말로 삭제하시겠습니까?', mtConfirmation, [mbYes,mbNo],0) = mrYes then
      begin
        rv := ge1_t_01_018(CONT_SEND_CD, DEPT_CD, YR, SEQ, BUD_DTE, BUY_REQ_NO);

        if rv <= 0 then
          MessageDlg('삭제가 되지 않았습니다.!!', mtError, [mbOK],0)
        else begin
          MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
          Bbt_SearchClick(Sender);
        end;
      end;
    end; // checked ... ends
end;

procedure TGE9101S0.BitBtn8Click(Sender: TObject);
var
 ROW_CNT, CONT_SEND_CD, DEPT_CD, YR, SEQ, CONT_DTE, VENDOR_CD, CONT_EDTE, CONT_MONY,
   MTR_CNT, ID, USER_DATE, I_SLP_CLS, I_DEPT_CD, I_YR, FIS_YR, FIS_MONTH,
   AGRE_STEP, COST_UNT, BUD_SEQ_NO, BUD_DTE, REGDTE , OCC_CD : string;
   COMMENTS : String; //2004-07-22비고추가
 LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, CASE_UNT, ACCT_CD, CONT_POINT_QTY,CONV_QTY, PRC, MONY, MAKER_CD, StateFlag : Variant;
 rv, i : integer;
begin
  SetMoney;  //2004-04-13 LCN
  if EndDayCheck(EndDay(ed_Dept.Text,FormatDateTime('YYYY-MM-DD',Date)), dtp_ConDte.Date) then exit; // 마감일 채크

  {발행일자 <= 납품일자이어야 함}
  if dtp_ConDte.Date - dtp_SendDte.Date > 0 then
  begin
    MessageDlg('발행일자는 납품일자보다 이전이어야 합니다.!!', mtWarning, [mbOK],0);
    Exit;
  end;

  if (Combx_MgtDept.Text = '') or (Combx_Vendor.Text = '') then
  begin
    MessageDlg('관리부서 또는 거래처를 입력하세요.!!', mtWarning, [mbOK],0);
    exit;
  end
  else
  begin
    with CDSet_SendOrder do
    begin
      if RecordCount < 1 then
      begin
        MessageDlg('납품지시할 물품을 입력하십시요.!!', mtWarning, [mbOK],0);
        exit;
      end;
      First;
      Edit;
      Post;

      ROW_CNT       := IntToStr(RecordCount) ;
      CONT_SEND_CD  := 'H';
      DEPT_CD       := ed_Dept.Text;
      YR            := ed_Yr.Text;

      I_SLP_CLS     := 'H';
      I_DEPT_CD     := ed_Dept.Text;
      I_YR          := ed_Yr.Text;
      if I_SLP_CLS = 'R' then OCC_CD := '2'
      else if I_SLP_CLS = 'H' then OCC_CD := '3';

      SEQ            := ed_Seq.Text;
      LINE_NO        := VarArrayCreate([0, RecordCount -1], VarOleStr);
      ASSET_CLS      := VarArrayCreate([0, RecordCount -1], VarOleStr);
      MTR_CD         := VarArrayCreate([0, RecordCount -1], VarOleStr);
      MTR_SUBCD      := VarArrayCreate([0, RecordCount -1], VarOleStr);
      ACCT_CD        := VarArrayCreate([0, RecordCount -1], VarOleStr);
      CONT_POINT_QTY := VarArrayCreate([0, RecordCount -1], VarOleStr);
      CASE_UNT       := VarArrayCreate([0, RecordCount -1], VarOleStr);
      CONV_QTY       := VarArrayCreate([0, RecordCount -1], VarOleStr);
      PRC            := VarArrayCreate([0, RecordCount -1], VarOleStr);
      MONY           := VarArrayCreate([0, RecordCount -1], VarOleStr);
      MAKER_CD       := VarArrayCreate([0, RecordCount -1], VarOleStr);
      StateFlag      := VarArrayCreate([0, RecordCount -1], VarOleStr);

      CONT_DTE      := DateToStr(dtp_ConDte.Date); // 발행일자
      CONT_EDTE     := DateToStr(dtp_SendDte.Date); // 납품일자
      CONT_MONY     := ''; //선납인경우 금액은 안넘김 CurrToStr(DBSumList_Mony.SumCollection.items[0].SumValue);
      MTR_CNT       := IntToStr(RecordCount);
      VENDOR_CD     := Combx_Vendor.Text;
      ID            := s_UserId;
      USER_DATE     := DateToStr(Date);
      // 예산추산지출 Table Insert 변수
      BUD_DTE       := copy(CONT_DTE,1,4)+copy(CONT_DTE,6,2)+copy(CONT_DTE,9,2);       // 1999-12-31(string)을 19991231로 바꿈.
      REGDTE        := copy(USER_DATE,1,4)+copy(USER_DATE,6,2)+copy(USER_DATE,9,2);       // 1999-12-31(string)을 19991231로 바꿈.
      FIS_YR        := Copy(USER_DATE,1,4);
      COST_UNT      := ed_Dept.Text;
      FIS_MONTH     := Copy(USER_DATE,6,2);
      AGRE_STEP     := '6';
      BUD_SEQ_NO    := '0' ; // 예산항목번호- 재고자산인 경우 default로 셋팅
      COMMENTS      := mmCOMMENTS.Lines.Text; //2004-07-22비고추가

      for i := 0 to RecordCount -1 do
      begin
        LINE_NO[i]        := FieldByName('A_LINE_NO').AsString;
        ASSET_CLS[i]      := '1';
        MTR_CD[i]         := FieldByName('A_MTR_CD').AsString;
        MTR_SUBCD[i]      := FieldByName('A_MTR_SUBCD').AsString;
        CASE_UNT[i]       := FieldByName('CASE_UNT').AsString;
        ACCT_CD[i]        := FieldByName('C_ACCT_CD').AsString;
        CONT_POINT_QTY[i] := FieldByName('A_CONT_POINT_QTY').AsString;
        CONV_QTY[i]       := FieldByName('A_CONV_QTY').AsString;
        PRC[i]            := ''; //선납인경우 단가는 안넙김...FieldByName('A_PRC').AsString;
        MONY[i]           := ''; //선납인경우 금액은 안넘김...FieldByName('A_MONY').AsString;
        MAKER_CD[i]       := FieldByName('C_MAKER_CD').AsString;
        StateFlag[i]      := FieldByName('StateFlag').AsString;
        Next;
      end;

    end; // with cdset end...

   // 기존 SEQ 수정, 삭제, 업데이트...
    if ed_Seq.Text <> '' then
    begin
      ShowWait(2);
      Application.ProcessMessages;
      rv := ge1_t_01_020(ROW_CNT, CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD,
                      MTR_SUBCD, CASE_UNT, ACCT_CD, CONT_POINT_QTY, CONV_QTY, PRC, MONY, MAKER_CD,
                      CONT_DTE, VENDOR_CD, CONT_EDTE, CONT_MONY, MTR_CNT, ID,
                      USER_DATE, COMMENTS, StateFlag, FIS_YR, FIS_MONTH,
                      AGRE_STEP, COST_UNT, BUD_SEQ_NO, BUD_DTE, REGDTE  );
      HideWait;

     if rv <= 0 then
        MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0)
      else
      begin
        MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
        Bbt_SearchClick(Sender);
      end;
    end
    else  // 새로생성되는 SEQ....
    begin
      ShowWait(2);
      Application.ProcessMessages;
      rv := ge1_t_01_019(ROW_CNT, CONT_SEND_CD, DEPT_CD, YR, LINE_NO, ASSET_CLS, MTR_CD,
                         MTR_SUBCD, CASE_UNT, ACCT_CD, CONT_POINT_QTY, CONV_QTY, PRC, MONY, MAKER_CD,
                         CONT_DTE, VENDOR_CD, CONT_EDTE, CONT_MONY, MTR_CNT, ID,
                         USER_DATE, COMMENTS, StateFlag, I_SLP_CLS, I_DEPT_CD, I_YR, FIS_YR, FIS_MONTH,
                         AGRE_STEP, COST_UNT, BUD_SEQ_NO, BUD_DTE, REGDTE, OCC_CD );

      HideWait;
      if rv <= 0 then
        MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0)
      else
      begin
        MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
        ed_Seq.Text := IntToStr(rv); // 새로운 Seq 부여
        Bbt_SearchClick(Sender);
      end;
    end;
  end;


end;

procedure TGE9101S0.dtp_SendDteChange(Sender: TObject);
var
 TempMark : TBookMark;
begin
    // 요청날짜가 변경되면 모든레코드에 적용하는 루틴.
     sSendNewDte := DateToStr(dtp_SendDte.Date);
     if sSendOldDte <> sSendNewDte then           // sSendOldDte := 처음 조회해서 가져온 납품날짜
     begin
       with CDSet_SendOrder do
       begin
         if not(Active) then exit;

         TempMark := GetBookmark;
         First;
         DisableControls;
         while not EOF do
         begin
           Edit;
           if FieldByName('StateFlag').AsString <> 'I' then // 삽입되는 레코드는 삽입상태로 유지..
             FieldByName('StateFlag').AsString := 'E';
           CONT_EDTE := sSendNewDte;   // 납품일자 (저장할때의 변수로 사용)
           Post;
           Next;
         end;
         EnableControls;
         GotoBookmark(TempMark);
         FreeBookmark(TempMark);
       end;
     end;
end;

procedure TGE9101S0.dtp_ConDteChange(Sender: TObject);
var
 TempMark : TBookMark;
begin
    // 요청날짜가 변경되면 모든레코드에 적용하는 루틴.
     sConNewDte := DateToStr(dtp_ConDte.Date);
     if sConOldDte <> sConNewDte then           // sSonOldDte := 처음 조회해서 가져온 발행일자
     begin
       with CDSet_SendOrder do
       begin
         if not(Active) then exit;

         TempMark := GetBookmark;
         First;
         DisableControls;
         while not EOF do
         begin
           Edit;
           if FieldByName('StateFlag').AsString <> 'I' then // 삽입되는 레코드는 삽입상태로 유지..
             FieldByName('StateFlag').AsString := 'E';
           CONT_DTE := sSendNewDte; // 발행일자  (저장할때의 변수로 사용)
           Post;
           Next;
         end;
         EnableControls;
         GotoBookmark(TempMark);
         FreeBookmark(TempMark);
       end;
     end;
     GetCurrQty;
end;

procedure TGE9101S0.DBSumList_MonySumListChanged(Sender: TObject);
begin
  if not(CDSet_SendOrder.Active) then exit;

  //stx_SumMony.Caption := format('%m',[DBSumList_Mony.SumCollection.items[0].SumValue]);  // 합계금액
  stx_MtrCnt.Caption  := IntToStr(CDSet_SendOrder.RecordCount);

end;

procedure TGE9101S0.FormShow(Sender: TObject);
var WK_GRD : String;
begin
  // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
  ed_Dept.Text := GetDept(s_UserId);
  combx_MgtDeptClick(SEnder);
  dtp_ConDte.Date := Date;
  dtp_SendDte.Date := dtp_ConDte.Date + 10;
  ed_DeptDelete.Text := GetDept(s_UserId);
  ed_Yr.Text := Copy(DateToStr(dtp_ConDte.Date),1,4);
end;

procedure TGE9101S0.dbgd_SendOrderKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_ESCAPE then CDSet_SendOrder.Cancel;
  if key = VK_RETURN then SendMessage(dbgd_SendOrder.handle, WM_KEYDOWN, VK_TAB,0);
end;

procedure TGE9101S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if ActiveControl is TDBGrid then exit;
    SelectNext(ActiveControl as TWinControl, True,True);
  end;
end;

procedure TGE9101S0.ed_SeqKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then Bbt_SearchClick(Bbt_Search);
end;

procedure TGE9101S0.ed_DeptChange(Sender: TObject);
begin
  Combx_MgtDept.Text := ed_Dept.Text;
  ed_DeptDelete.Text := ed_Dept.Text;
  stx_MgtDeptNm.Caption := GetDeptNm(ed_Dept.Text);
end;

procedure TGE9101S0.CDSet_SendOrder1BeforeCancel(DataSet: TDataSet);
begin
  if CDSet_SendOrder.State = dsInsert then  dec(iRecCount);
end;

procedure TGE9101S0.CDSet_SendOrder1AfterDelete(DataSet: TDataSet);
begin
     Bbt_SearchClick(Bbt_Search);
end;

procedure TGE9101S0.CDSet_SendOrderAfterOpen(DataSet: TDataSet);
begin
 if CDSet_SendOrder.RecordCount  <= 0 then
    exit;

 // 처음에 date 를 가져올때...
  if CDSet_SendOrder.FieldByName('B_CONT_EDTE').AsString <> '' then    // 납품일자
    dtp_SendDte.Date := StrToDate(CDSet_SendOrder.FieldByName('B_CONT_EDTE').AsString);

  if CDSet_SendOrder.FieldByName('B_CONT_DTE').AsString <> '' then    // 발행일자
    dtp_ConDte.Date := StrToDate(CDSet_SendOrder.FieldByName('B_CONT_DTE').AsString);

   sConOldDte  := DateToStr(dtp_ConDte.Date);  // 발행일자의 변경유무를 확인하기위해 먼저 변수에 넣어둠.
   sSendOldDte := DateToStr(dtp_SendDte.Date); // 납품일자의 변경유무를 확인하기위해 먼저 변수에 넣어둠.
end;

procedure TGE9101S0.CDSet_SendOrderAfterEdit(DataSet: TDataSet);
begin
  with CDSet_SendOrder do
  begin
    if FieldByName('StateFlag').Value <>  'I' then
       FieldByName('StateFlag').Value := 'E' ;
  end;

end;

procedure TGE9101S0.CDSet_SendOrderAfterDelete(DataSet: TDataSet);
begin
//2004-07-08    Bbt_SearchClick(Bbt_Search);
   DBSumList_MonySumListChanged(nil);
end;

procedure TGE9101S0.CDSet_SendOrderBeforeCancel(DataSet: TDataSet);
begin
  if CDSet_SendOrder.State = dsInsert then  dec(iRecCount);
end;

procedure TGE9101S0.CDSet_SendOrderBeforeDelete(DataSet: TDataSet);
var
  rv : longint;
begin
  if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(Date)), dtp_ConDte.Date) then Abort; // 마감일 채크

  with CDSet_SendOrder do
  begin
    if FieldByName('StateFlag').AsString = 'I' then Exit;   //행추가한것은 그냥 디비삭제 없이 그리드만 Delete하면 된다. 2004-07-08

    if (FieldByName('A_PUTIN_END_YN').AsString = 'Y') and (FieldByName('NON_IN_QTY').Value = 0) then
    begin
      MessageDlg('입고가 끝난 물품이기에 삭제가 불가능합니다.!!', mtWarning, [mbOK],0);
      Abort;
    end;

    if (PutSumQtyCheck(FieldByName('A_MTR_CD').AsString)) then
    begin
      MessageDlg('입고가 이미 발생한 물품이기에 삭제가 불가능합니다.!!', mtWarning, [mbOK],0);
      Abort;
    end;

    dCONT_SEND_CD  := 'H';
    dDEPT_CD       := ed_Dept.Text;
    dYR            := ed_Yr.Text;
    dSEQ           := ed_Seq.Text;
    dLINE_NO       := FieldByName('A_LINE_NO').AsString;
    dBUD_DTE       := DateToStr2(dtp_ConDte.Date);      // 예산추가지출 테이블 삭제 위한 변수 정의
    dMONY          := FieldByName('A_MONY').AsString;
    dID            := s_UserId;
    dUSER_DATE     := DateToStr(Date);
    dBUY_REQ_NO    := dCONT_SEND_CD + dDEPT_CD + dYR + dSEQ ; // 예산추산지출
  end;

  //EZ메디컴으로 전송된 자료가 있는 경우 전송취소를 한다.
  if ed_Trans_Result.Caption = '전송' then
  begin
      MessageDlg('이미 전송된 자료가 있습니다. 전송취소를 먼저 해주세요.!!', mtWarning, [mbOK],0);
      Abort;
  end;

  if MessageDlg('물품코드 '+ ''''+dbgd_SendOrder.Fields[0].Text+''''+' 의 납품지시를 취소하시겠습니까?', mtWarning,[mbYES, mbNO],0)= mrYes then
  begin
    rv := ge1_t_01_017(dCONT_SEND_CD, dDEPT_CD, dYR, dSEQ, dLINE_NO, dBUD_DTE, dBUY_REQ_NO, dMONY, dID, dUSER_DATE);

    if rv <= 0 then
    begin
      MessageDlg('삭제중 에러가 발생했습니다.!!', mtError, [mbOK],0);
      Abort;
    end
    else begin
      MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
    end;
  end;
end;

procedure TGE9101S0.CDSet_SendOrderBeforeInsert(DataSet: TDataSet);
begin

// 거래처와 관리부서는 변함없이 그대로 보여주자.
  if CDSet_SendOrder.RecordCount <= 0 then  // null 이 들어가는 것 방지  (line_no 누락 방지)
     ed_Seq.Text := '' ;
  if ed_Seq.Text <> ''  then
  begin
    // Query 후 line 추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 1
    CDSet_SendOrder.First;
    sAssetCls  := '1';
    sVendor    := CDSet_SendOrder.FieldByName('B_VENDOR_CD').Value ;
    sConDate   := CDSet_SendOrder.FieldByName('B_CONT_DTE').Value ;
    sSendDate  := CDSet_SendOrder.FieldByName('B_CONT_EDTE').Value ;
             //  line_no 입력
  end
  else // Query 하지 않고 막바로 추가 버튼 클릭하여 SEQ 생성할때... 루틴 1'
  begin
    CDSet_SendOrder.First;
    sAssetCls  := '1';
    sVendor    := Combx_Vendor.Text;
    sConDate   := DateToStr(dtp_ConDte.Date);
    sSendDate  := DateToStr(dtp_SendDte.Date);
  end;

   sConOldDte  := DateToStr(dtp_ConDte.Date);  // 발행일자의 변경유무를 확인하기위해 먼저 변수에 넣어둠.
   sSendOldDte := DateToStr(dtp_SendDte.Date); // 납품일자의 변경유무를 확인하기위해 먼저 변수에 넣어둠.
   SendMessage(dbgd_SendOrder.Handle, WM_KEYDOWN, VK_HOME,1);
end;

procedure TGE9101S0.CDSet_SendOrderNewRecord(DataSet: TDataSet);
begin
// 거래처와 관리부서는 변함없이 그대로 보여주자.
  with CDSet_SendOrder do
  begin
    //Edit;

    if ed_Seq.Text <> '' then
    begin
          //추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 2
      FieldByName('A_ASSET_CLS').Value := '1';
      FieldByName('B_CONT_EDTE').Value := sSendDate;
      FieldByName('B_CONT_DTE').Value  := sConDate;
    end
    else // SEQ를 신규로 생성하는 경우.
    begin
      FieldByName('A_ASSET_CLS').Value := '1';
      dtp_SendDte.Date := StrToDate(sSendDate);
      dtp_ConDte.Date := StrToDate(sConDate);
    end;
    FieldByName('StateFlag').Value := 'I' ; // insert 될때 Flag 을 삽입...

    inc(iRecCount);
    CDSet_SendOrder.FieldByName('A_LINE_NO').Value := iRecCount;

       //Home키가 눌린 것처럼 message를 보낸다.
    SendMessage(dbgd_SendOrder.Handle, WM_KEYDOWN, VK_HOME,1);
   end;

end;



procedure TGE9101S0.Bbt_TransmitClick(Sender: TObject);
var
    TR_KIND, SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE : String;
    rv : Integer;
    kind : String;
begin
    TR_KIND := 'I';
    SLIP_CLS := 'H';
    DEPT := ed_Dept.Text;
    YEAR := ed_Yr.Text;
    SEQ := ed_Seq.Text;
    CONT_DTE := FormatDateTime('YYYYMMDD',dtp_ConDte.Date);

    //전송CHECK
    kind := ge1_ez_module_Storage_Check(SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE);
    if kind = 'I' then
    begin
        MessageDlg('기전송된 자료가 있습니다. 전송취소를 먼저 해주시기 바랍니다. !!', mtError, [mbOK],0);
        exit;
    end;

    if MessageDlg('자료를 전송하시겠습니까? ',  mtConfirmation, [mbYes,mbNo],0) = mrYes then
    begin
        //EZ전송
        ShowWait(10);
        Application.ProcessMessages;
        rv := ge1_ez_module_Storage (TR_KIND, SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE);
        HideWait;

        if rv <= 0 then
            MessageDlg('전송중 에러가 발생했습니다.!!', mtError, [mbOK],0)
        else
        begin
            MessageDlg('전송이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
            Bbt_SearchClick(Sender);
        end;
    end;
end;

procedure TGE9101S0.Bbt_CancleClick(Sender: TObject);
var
    TR_KIND, SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE : String;
    kind : String;
    rv : Integer;
begin
    TR_KIND := 'D';
    SLIP_CLS := 'H';
    DEPT := ed_Dept.Text;
    YEAR := ed_Yr.Text;
    SEQ := ed_Seq.Text;
    CONT_DTE := FormatDateTime('YYYYMMDD',dtp_ConDte.Date);

    //전송CHECK
    kind := ge1_ez_module_Storage_Check(SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE);
    if kind = 'D' then
    begin
        MessageDlg('기전송된 자료가 없습니다. 전송을 먼저 해주시기 바랍니다. !!', mtError, [mbOK],0);
        exit;
    end;

    if MessageDlg('자료를 전송취소하시겠습니까? ',  mtConfirmation, [mbYes,mbNo],0) = mrYes then
    begin
        //EZ전송
        ShowWait(10);
        Application.ProcessMessages;
        rv := ge1_ez_module_Storage (TR_KIND, SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE);
        HideWait;

        if rv <= 0 then
            MessageDlg('전송취소중 에러가 발생했습니다.!!', mtError, [mbOK],0)
        else
        begin
            MessageDlg('전송취소가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
            Bbt_SearchClick(Sender);
        end;
    end;
end;

procedure TGE9101S0.combx_vendornmClick(Sender: TObject);
begin
  combx_Vendor.ItemIndex   := combx_VendorNm.Items.IndexOf(combx_VendorNm.Text);
end;

procedure TGE9101S0.combx_vendornmKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   //2004-08-31
   if Key <> VK_RETURN then Exit;
   combx_vendornmClick(Sender);
end;

procedure TGE9101S0.CDSet_SendOrderCalcFields(DataSet: TDataSet);
var
   SelQuery : TADOQuery;
begin
   SelQuery := TADOQuery.Create(Application);
   SelQuery.Connection := DM0.ADOConnection1;

   with SelQuery do
   begin

      CDSet_SendOrder.FieldByName('caPRE_NON_IN_QTY').AsFloat := 0;
      SQL.Clear;
      SQL.Text := SQL.Text
                + ' select SUM(B.CONT_POINT_QTY  - isnull(PUTIN_SUM_QTY,0))  PRE_NON_IN_QTY                  '
                + '   from GECDCMNT  A, GECDDETT B                                                           '
                + '  where B.CONT_SEND_CD = A.CONT_SEND_CD                                                   '
                + '    and B.DEPT_CD      = A.DEPT_CD                                                        '
                + '    and B.YR           = A.YR                                                             '
                + '    and B.SEQ          = A.SEQ                                                            '
                + '    and A.CONT_DTE   between ''' + FormatDateTime('YYYY-MM',IncMonth(dtp_ConDte.Date, -1)) + FormatDateTime('-DD',dtp_ConDte.Date) + ''' '
                + '                         and ''' + FormatDateTime('YYYY-MM-DD',dtp_ConDte.Date) + '''     '                 
                + '    and A.DEPT_CD      = ''' + ed_Dept.Text + '''                                         '
                + '    and A.CONT_SEND_CD = ''H''                                                            '
                + '    and B.ASSET_CLS    = ''' + CDSet_SendOrder.FieldByName('A_ASSET_CLS').AsString + '''  '
                + '    and B.MTR_CD       = ''' + CDSet_SendOrder.FieldByName('A_MTR_CD').AsString    + '''  '
                + '    and B.MTR_SUBCD    = ''' + CDSet_SendOrder.FieldByName('A_MTR_SUBCD').AsString + '''  '
                + ' GROUP BY B.ASSET_CLS, B.MTR_CD, B.MTR_SUBCD                                              ';
      Open;
      if RecordCount > 0 then
         CDSet_SendOrder.FieldByName('caPRE_NON_IN_QTY').AsFloat := FieldByName('PRE_NON_IN_QTY').AsFloat;


   end;
end;

end.


