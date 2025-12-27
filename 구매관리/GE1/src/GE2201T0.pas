//--------------------------------------------------------------------------------//
//  Form Id     : GE2201S0
//  Description : 구매요구 납품지시서 관리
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
unit GE2201T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs
, StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables,
   ExtCtrls,
   Buttons,
   Mask,
   Spin,
   DBSumLst,
   NumEdit,
   ADODB,
   Variants,
   Ora;

type
   TGE2201S0 = class(TForm)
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
      Label6: TLabel;
      Label5: TLabel;
      combx_MgtDept: TComboBox;
      dtp_SendDte: TDateTimePicker;
      dtp_ConDte: TDateTimePicker;
      stx_MtrCnt: TStaticText;
      stx_SumMony: TStaticText;
      stx_MgtDeptNm: TStaticText;
      Label4: TLabel;
      combx_Vendor: TComboBox;
      DBNavigator1: TDBNavigator;
      Panel3: TPanel;
      Label9: TLabel;
      Label23: TLabel;
      Label24: TLabel;
      Label25: TLabel;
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
      CDSet_SendOrderD_CURR_STCK_QTY: TBCDField;
      Bbt_Transmit: TBitBtn;
      Bbt_Cancle: TBitBtn;
      Label11: TLabel;
      ed_Trans_Result: TStaticText;
      bbt_allMtrcd: TBitBtn;
      CDSet_SendOrderCOMMENTS: TStringField;
      mmCOMMENTS: TMemo;
      combx_vendornm: TComboBox;
      Combx_AsstCls: TComboBox;
      stx_AsstCls: TStaticText;
      Label17: TLabel;
      CDSet_SendOrdercaPRE_NON_IN_QTY: TFloatField;
      CDSet_SendOrderEZTRAN: TStringField;
      Splitter1: TSplitter;
      CDSet_SendOrderBUD_Money: TFloatField;
      Panel4: TPanel;
      BitBtn2: TBitBtn;
    stxt_Cls: TLabel;
    pnlComments: TPanel;
    Label18: TLabel;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtn1Click(Sender: TObject);
      procedure Bbt_PreviewClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure combx_MgtDeptClick(Sender: TObject);
      procedure combx_MgtDeptKeyPress(Sender: TObject; var Key: Char);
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
      procedure dbgd_SendOrderKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
      procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
      procedure ed_SeqKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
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
      procedure bbt_allMtrcdClick(Sender: TObject);
      procedure combx_vendornmClick(Sender: TObject);
      procedure combx_vendornmKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
      procedure combx_VendorExit(Sender: TObject);
      procedure dbgd_SendOrderEnter(Sender: TObject);
      procedure Combx_AsstClsExit(Sender: TObject);
      procedure Combx_AsstClsChange(Sender: TObject);
      procedure CDSet_SendOrderBeforePost(DataSet: TDataSet);
      procedure combx_VendorEnter(Sender: TObject);
      procedure CDSet_SendOrderCalcFields(DataSet: TDataSet);
      procedure dbgd_SendOrderEditButtonClick(Sender: TObject);
   private
      { Private declarations }
///// 2008-12-23 (+)
      fDept: String;
      fYr:   String;
      fSeq:  String;
      procedure SetDeliveryNo(aDept, aYr, aSeq: String);
      function  GetDeliveryNo: String;
      function  IsSameDeliveryNo(aDept, aYr, aSeq: String): Boolean;
      function  DispMsg(aKeyStr: String): Boolean;
/////////////

      procedure SetMoney;
      procedure GetCurrQty;
      procedure getMtrQry(sMtrCd, sSubCd: string);

      function PutSumQtyCheck(sMtrCd: string): Boolean; {입고가 발생했는지 계납/테이블 입고누적수량이 0보다 큰지로 체크}

////// 2007-08-09 (+)
      function IsPRC_CONT(sASSET_CLS, sMTRCD, sMTRSUBCD: String): Integer;  // 단가계약 물품인지 확인
////////////////////
   public
      sVendor, sAssetCls, sSubCd, sConDate, sSendDate, sConNewDte, sSendNewDte, sConOldDte, sSendOldDte: string; // insert시 생기는 공백을 채우기위한 변수선언
      iRecCount: Integer;                         // line_no 증가 위한 변수
      dCONT_SEND_CD, dDEPT_CD, dYR, dSEQ, dLINE_NO, dBUD_DTE, dStateFlag, dBUY_REQ_NO, dMONY, dID, dUSER_DATE: string; // delete 함수를 위한 변수
      CONT_EDTE, CONT_DTE: Variant;               // 납품일자, 발행일자를 담기위한 변수
      { Public declarations }
   end;

var
   GE2201S0: TGE2201S0;

implementation

uses DBT1,
   DBT0,
   GeCommon,
   ge1_t_01_c,
   GeFunc,
   GEWait,
   GE2203T0,
   GE2203B0,
   ge1_ez_module,
   GEgValue,
   DateUtils
, DebugPrint, uLoggerConst, uLogger;
//  GE2202B0 ,GE2203T0, GE2203B0;

{$R *.DFM}
{2004-04-13 LCN}

procedure TGE2201S0.SetMoney;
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

procedure TGE2201S0.getMtrQry(sMtrCd, sSubCd: string);
var
   SelQuery: TADOQuery;
begin
   SelQuery := TADOQuery.Create(Application);
   SelQuery.Connection := CDSet_MtrQry.Connection;

   //물품정보 조회
   getMTR_INFO(CDSet_MtrQry,
      Combx_AsstCls.Text,
      sMtrCd,
      sSubCd,
      ed_Dept.Text,
      FormatDateTime('YYYY-MM-DD', dtp_ConDte.Date),
      Combx_Vendor.Text);

   with SelQuery do
   begin
      Active := False;
      {단가 계약 명세 테이블에서 단가를 조회해온다.      }
      SQL.Clear;

        // EZ 메디컴 계약기간 중복 인서트로 인해 단가 셀렉트 시 이중으로 발생!!
        // 쿼리 수정 : 현재 USER_DATE 가 EZ 메디검(김진만) 정렬할수 있는 유일한 방법으로 판단 됨.
        // 2007-10-10 EZ 메디컴 김진만 씨와 통화 후 USER_DATE 로 정렬하기로 결정함 !!      

      SQL.Text := ' select                                       '
         + '        A.PRC                   LST_PRC       '
         + '       ,A.EZTRAN                EZTRAN        '
         + ' from   GEUNCNDT A,                           '
         + '        GEUNCNCT B,                           '
         + '(SELECT MAX(E.USER_DATE)        USER_DATE     '
         + '        FROM GEUNCNDT D,                      '
         + '        GEUNCNCT E                            '
         + ' Where  D.ASSET_CLS    = ''' + Combx_AsstCls.Text + ''' ' //2004-10-01 선택하도록 수정
         + '   And  D.MTR_CD       = :I_MTR_CD1           '
         + '   And  D.MTR_SUBCD    = :I_MTR_SUBCD1        '
         + '   And  E.VENDOR_CD    = :I_VENDOR_CD1        '
         + '   And  D.PRC_CONT_CLS = E.PRC_CONT_CLS       '
         + '   And  D.DEPT_CD      = E.DEPT_CD            '
         + '   And  D.YR           = E.YR                 '
         + '   And  D.SEQ          = E.SEQ                '
         + '   And  E.CONT_SDTE    <= :I_CONT_SDTE1       '
         + '   And  ISNULL(RTRIM(LTRIM(E.EXT_EDTE)),E.CONT_EDTE)    >= :I_CONT_EDTE1 ) F    '
         + ' Where  A.ASSET_CLS    = ''' + Combx_AsstCls.Text + ''' ' //2004-10-01 선택하도록 수정
         + '   And  A.MTR_CD       = :I_MTR_CD            '
         + '   And  A.MTR_SUBCD    = :I_MTR_SUBCD         '
         + '   And  B.VENDOR_CD    = :I_VENDOR_CD         '
         + '   And  A.PRC_CONT_CLS = B.PRC_CONT_CLS       '
         + '   And  A.DEPT_CD      = B.DEPT_CD            '
         + '   And  A.YR           = B.YR                 '
         + '   And  A.SEQ          = B.SEQ                '
         + '   AND  B.USER_DATE    = F.USER_DATE          '
         + '   And  B.CONT_SDTE    <= :I_CONT_SDTE        '
         + '   And  ISNULL(RTRIM(LTRIM(B.EXT_EDTE)),B.CONT_EDTE)    >= :I_CONT_EDTE    ';

{
      SQL.Text := ' select                                       '
         + '        D.PRC                   LST_PRC       '
         + '       ,D.EZTRAN                EZTRAN        '
         + ' from   GEUNCNDT D,                           '
         + '        GEUNCNCT E                            '
         + ' Where  D.ASSET_CLS    = ''' + Combx_AsstCls.Text + ''' ' //2004-10-01 선택하도록 수정
      + '   And  D.MTR_CD       = :I_MTR_CD            '
         + '   And  D.MTR_SUBCD    = :I_MTR_SUBCD         '
         + '   And  E.VENDOR_CD    = :I_VENDOR_CD         '
         + '   And  D.PRC_CONT_CLS = E.PRC_CONT_CLS       '
         + '   And  D.DEPT_CD      = E.DEPT_CD        '
         + '   And  D.YR           = E.YR                 '
         + '   And  D.SEQ          = E.SEQ                '
         + '   And  E.CONT_SDTE    <= :I_CONT_SDTE        '
         + '   And  ISNULL(RTRIM(LTRIM(E.EXT_EDTE)),E.CONT_EDTE)    >= :I_CONT_EDTE        ';
}
      Parameters.ParamByName('I_MTR_CD').value := sMtrCd;
      Parameters.ParamByName('I_MTR_SUBCD').value := sSubCd;
      Parameters.ParamByName('I_VENDOR_CD').value := Combx_Vendor.Text;
      Parameters.ParamByName('I_CONT_SDTE').value := FormatDateTime('YYYY-MM-DD', dtp_ConDte.Date);
      Parameters.ParamByName('I_CONT_EDTE').value := FormatDateTime('YYYY-MM-DD', dtp_ConDte.Date);

      Parameters.ParamByName('I_MTR_CD1').value := sMtrCd;
      Parameters.ParamByName('I_MTR_SUBCD1').value := sSubCd;
      Parameters.ParamByName('I_VENDOR_CD1').value := Combx_Vendor.Text;
      Parameters.ParamByName('I_CONT_SDTE1').value := FormatDateTime('YYYY-MM-DD', dtp_ConDte.Date);
      Parameters.ParamByName('I_CONT_EDTE1').value := FormatDateTime('YYYY-MM-DD', dtp_ConDte.Date);

      Active := True;
      if RecordCount > 0 then
      begin
         CDSet_MtrQry.Edit;
         CDSet_MtrQry.FieldByName('LST_PRC').AsFloat := SelQuery.FieldByName('LST_PRC').AsFloat;
         CDSet_MtrQry.FieldByName('EZTRAN').AsString := SelQuery.FieldByName('EZTRAN').AsString;
      end;
   end;
end;

{입고가 발생했는지 계납/테이블 입고누적수량이 0보다 큰지로 체크}

function TGE2201S0.PutSumQtyCheck(sMtrCd: string): Boolean;
begin
   Result := False;
   if not (CDSet_SendOrder.Active) or (sMtrCd = '') then
      Exit;
   Result := (CDSet_SendOrder.FieldByName('PUTIN_SUM_QTY').Value > 0)
end;

procedure TGE2201S0.GetCurrQty;
var
   TempMark: TBookMark;
begin
   with CDSet_SendOrder do
   begin
      if not Active then
         exit;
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
         CDSet_GetCurrQty.Parameters.ParamByName('I_MTR_CD').Value := CDSet_SendOrder.FieldByName('A_MTR_CD').Value;
         CDSet_GetCurrQty.Parameters.ParamByName('I_MTR_SUBCD').Value := CDSet_SendOrder.FieldByName('A_MTR_SUBCD').Value;
         CDSet_GetCurrQty.Parameters.ParamByName('I_DTE').Value := FormatDateTime('YYYY-MM-DD', dtp_ConDte.Date);

         CDSet_GetCurrQty.Active := True;

         if not (CDSet_SendOrder.State in [dsInsert, dsEdit]) then
            CDSet_SendOrder.Edit;

         CDSet_SendOrder.FieldByName('D_CURR_STCK_QTY').AsFloat := CDSet_GetCurrQty.FieldByName('CURR_STCK_QTY').AsFloat; // 현재고량

         CDSet_SendOrder.Next;

      end;
      GotoBookmark(TempMark);
      FreeBookmark(TempMark);
      Screen.Cursor := crdefault;
   end;
end;

procedure TGE2201S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.CDSet_OnlyMgtDept.Close;
   Action := caFree;
   GE2201S0 := nil;
end;

procedure TGE2201S0.BitBtn1Click(Sender: TObject);
begin
   close;
end;

procedure TGE2201S0.Bbt_PreviewClick(Sender: TObject);
begin
   {2004-07-03 납품지시서에서 바로 출력되게 수정
       if (Trim(ed_Seq.Text) = '') or (ed_Dept.Text= '')  then
       begin
        MessageDlg('납품지시번호를 입력하십시요.!!', mtWarning, [mbOK],0);
        exit;
       end;

      GE2203S0 := TGE2203S0.Create(Application);
      with GE2203S0 do
      begin
        edtOut.Text := ed_Dept.Text;
        SE1.Text    := ed_Yr.Text;
        edtSeqF.Text := ed_Seq.Text;
        edtSeqT.Text := ed_Seq.Text;
        BB_FindClick(Sender);
      end;
   }

   GE2203R0 := TGE2203R0.Create(Application);

   with GE2203R0 do
   begin
      with CDSet_ContSend do
      begin
         Active := False;
         SQL.Clear;
         SQL.Text := ' Select                                                      '
            + '     A.ACCT_CD                            A_ACCT_CD       ,  '
            + '     A.CONT_SEND_CD                       A_CONT_SEND_CD  ,  '
            + '     A.DEPT_CD                            A_DEPT_CD       ,  '
            + '     G.DEPT_NM                            C_DEPT_NM       ,  ' //2004-07-12
         + '     A.YR                                 A_YR            ,  '
            + '     A.SEQ                                A_SEQ           ,  '
            + '     A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||CONVERT(VARCHAR,A.SEQ)   ContSendNo, '
            + '     A.LINE_NO                            A_LINE_NO       ,  '
            + '     A.ASSET_CLS                          A_ASSET_CLS     ,  '
            + '     A.MTR_CD                             A_MTR_CD        ,  '
            + '     A.MTR_SUBCD                          A_MTR_SUBCD     ,  '
            + '     C.CASE_UNT                           A_CASE_UNT      ,  '
            + '     isnull(A.CONV_QTY,1)                 A_CONV_QTY      ,  '
            + '     A.CONT_POINT_QTY                     A_CONT_POINT_QTY,  '
            + '     A.PRC                                A_PRC           ,  '
            + '     A.MONY                               A_MONY          ,  '
            + '     E.CONT_MONY                          TOT_MONY        ,  '
            + '     B.MAKER_NM                           B_MAKER_NM      ,  '
            + '     C.MTR_NM_KOR                         C_MTR_NM_KOR    ,  '
            + '     isnull(C.MTR_NM_ENG2,C.MTR_NM_KOR)   C_MTR_NM_ENG2   ,  '
            + '     C.SZ                                 C_SZ            ,  '
            + '     C.UNT                                C_UNT           ,  '
            + '     E.VENDOR_CD                          E_VENDOR_CD     ,  '
            + '     F.VENDOR_NM || '' '' ||E.VENDOR_CD   F_VENDOR_NM     ,  '
            + '     E.CONT_DTE                           E_CONT_DTE      ,  '
            + '     E.CONT_SDTE                          E_CONT_SDTE     ,  '
            + '     E.CONT_EDTE                          E_CONT_EDTE     ,  '
            + '     E.COMMENTS                           COMMENTS        ,  ' //2004-07-22비고추가
            + '     D.ACCT_NM                            D_ACCT_NM          '
            + ' from                                                        '
            + '     GECDDETT A, GEMANCOT B, GEMTCDIT C,                     '
            + '     GCCACCTT D, GECDCMNT E, GEVNDIFT F, CCDEPART G          ' //2004-07-12
         + ' Where                                                       '
            + '     D.ACCT_CD          = A.ACCT_CD                          '
            + '     And A.MAKER_CD    *= B.MAKER_CD                         '
            + '     And A.ASSET_CLS    = C.ASSET_CLS                        '
            + '     And A.MTR_CD       = C.MTR_CD                           '
            + '     And A.MTR_SUBCD    = C.MTR_SUBCD                        '
            + '     and C.BUY_REQ_YN   = ''Y''                              '
            + '     And A.CONT_SEND_CD = E.CONT_SEND_CD                     '
            + '     And A.DEPT_CD      = E.DEPT_CD                          '
            + '     And A.YR           = E.YR                               '
            + '     And A.SEQ          = E.SEQ                              '
            + '     And E.VENDOR_CD   *= F.VENDOR_CD                        '
            + '     And G.DEPT_CD      = A.DEPT_CD                          ' //2004-07-12
            + '     And C.PRC_CONT_YN  = ''Y''                              '
            + '     And A.CONT_SEND_CD = :I_CONT_SEND_CD                    '
            + '     And A.DEPT_CD      = :I_DEPT_CD                         '
            + '     And A.YR           = :I_YR                              '
            + '     And A.SEQ     between :I_SEQ_F                          '
            + '                       and :I_SEQ_T                          ';

         SQL.Add(' order by A.SEQ, A.ACCT_CD');
         QRDBText1.DataField := 'C_MTR_NM_KOR';   // 한글

///// 2008-12-23 (+)
         if not IsSameDeliveryNo(Trim(ed_Dept.Text), Trim(ed_Yr.Text), Trim(ed_Seq.Text)) then
         begin
            if not DispMsg((Sender as TBitBtn).Caption) then exit;
         end;
/////////

         Parameters.ParamByName('I_CONT_SEND_CD').Value := 'R';
         Parameters.ParamByName('I_DEPT_CD').Value := ed_Dept.Text;
         Parameters.ParamByName('I_YR').Value := ed_Yr.Text;
         Parameters.ParamByName('I_SEQ_F').Value := StrToIntDef(ed_Seq.Text, 0);
         Parameters.ParamByName('I_SEQ_T').Value := StrToIntDef(ed_Seq.Text, 0);

         Active := True;

      end;
      if (TBitBtn(Sender).Name = 'BitBtn2') then
         GE2203R0.QuickRep1.PreviewModal
      else
      begin
         //2014.09.11 한장씩 출력되도록 수정
         //GE2203R0.QuickRep1.PrinterSettings.Copies := 2; (*두장씩출력하도록 수정*)
         GE2203R0.QuickRep1.Print;
      end;
      GE2203R0.Close;
   end;

   //   GE2203R0.QuickRep1.PrinterSettings.Copies := 2; (*두장씩출력하도록 수정*)
   //   GE2203R0.QuickRep1.print
end;

procedure TGE2201S0.FormCreate(Sender: TObject);
begin
   ShowWait(4);
   Application.ProcessMessages;
   Combx_MgtDept.Clear;
   // 관리부서 코드  from  관리부서별 계정과목
   with DM1.CDSet_OnlyMgtDept do
   begin
      if not (Active) then
         Open;
      First;
      while not EOF do
      begin
         Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
         Next;
      end;
   end;

   Combx_AsstClsChange(Sender);

   HideWait;
end;

procedure TGE2201S0.combx_MgtDeptClick(Sender: TObject);
var
   AdoQuery9: TADOQuery;
begin
   if combx_MgtDept.Text = '' then
      exit;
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
      SQL.Text := ' SELECT DISTINCT A.VENDOR_CD, B.VENDOR_NM        '
         + '   FROM GEMTCDIT A, GEVNDIFT B                   '
         + '  WHERE A.VENDOR_CD    = B.VENDOR_CD             '
         + '    AND  A.MGT_DEPT     = :I_MGT_DEPT             '
         + '    AND  A.ASSET_CLS    = ''' + Trim(Combx_AsstCls.Text) + ''' '
         + '    AND  A.BUY_REQ_YN   = ''Y''                   '
         + '    AND  A.PRC_CONT_YN  = ''Y''                   '
         + '    AND ISNULL(RTRIM(B.VALID),''Y'') = ''Y''      '   // 2008-02-01 거래처 유효여부 체크(유효여부 체크되어 있지 않으면 제외)
         //2005-02-01    + '   And  isnull(A.LAST_CONT_EDTE,''9999-99-99'') >= ''' + FormatDateTime('YYYY-MM-DD', dtp_ConDte.Date) + ''''
         + ' ORDER BY A.VENDOR_CD                            ';
      //2004-09-23 계약만료일이 발행일 이후인것들
      Parameters.ParamByName('I_MGT_DEPT').Value := combx_MgtDept.Text;
      Active := True;
      Combx_Vendor.Items.Clear;
      Combx_Vendornm.Items.Clear;
      if RecordCount < 1 then
         Exit;
      First;
      while not EOF do
      begin
         Combx_Vendor.Items.Add(FieldbyName('VENDOR_CD').AsString);
         //Combx_Vendornm.Items.Add(FieldbyName('VENDOR_NM').AsString);
         Next;
      end;

      First;
      while not EOF do
      begin
         //Combx_Vendor.Items.Add(FieldbyName('VENDOR_CD').AsString);
         Combx_Vendornm.Items.Add(FieldbyName('VENDOR_NM').AsString);
         Next;
      end;
   end;

end;

procedure TGE2201S0.combx_MgtDeptKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then
      Combx_MgtDeptClick(Sender);
end;

procedure TGE2201S0.combx_VendorKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then
   begin
      //2004-09-23  combx_VendorExit(Sender);
      dbgd_SendOrder.SetFocus;
   end;
end;

procedure TGE2201S0.Bbt_SearchClick(Sender: TObject);
var
   kind: string;
begin
//// 2008-12-23 (+)
   SetDeliveryNo(Trim(ed_Dept.Text), Trim(ed_Yr.Text), Trim(ed_Seq.Text));
///////////   
   if TBitBtn(Sender).Name = 'Bbt_Search' then
   begin
      ShowWait(1);
      Application.ProcessMessages;
      stx_SumMony.Caption := '0';
   end;
   mmCOMMENTS.Clear;                              //2004-07-22비고추가
   with CDSet_SendOrder do
   begin
      try
         DisableControls;
         Active := False;
         SQL.Clear;
         SQL.Text := ' select                                               ' + #13
            + '        A.DEPT_CD                    A_DEPT_CD             , ' + #13
            + '        A.LINE_NO                    A_LINE_NO             , ' + #13
            + '        A.ASSET_CLS                  A_ASSET_CLS           , ' + #13
            + '        A.MTR_CD                     A_MTR_CD              , ' + #13
            + '        A.MTR_SUBCD                  A_MTR_SUBCD           , ' + #13
            + '        A.CASE_UNT                   CASE_UNT              , ' + #13
            + '        C.MTR_NM_KOR                 C_MTR_NM_KOR          , ' + #13
            + '        C.SZ                         C_SZ                  , ' + #13
            + '        C.UNT                        C_UNT                 , ' + #13
            + '        C.ACCT_CD                    C_ACCT_CD             , ' + #13
            + '        C.MAKER_CD                   C_MAKER_CD            , ' + #13
            + '        isnull(A.PRC ,0)             A_PRC                 , ' + #13
            + '        CONVERT(numeric(12,2), 0.0)  D_CURR_STCK_QTY       , ' + #13
            + '        isnull(D.SOME_STCK ,0)       D_SOME_STCK           , ' + #13
            + '        isnull(D.MON_AVR_USE ,0)     D_MON_AVR_USE         , ' + #13
            + '        isnull(A.CONT_POINT_QTY ,0)  A_CONT_POINT_QTY      , ' + #13
            + '        isnull(A.CONV_QTY ,0)        A_CONV_QTY            , ' + #13
            + '        (A.CONT_POINT_QTY-A.PUTIN_SUM_QTY) NON_IN_QTY      , ' + #13
            + '        isnull(A.PUTIN_SUM_QTY ,0)         PUTIN_SUM_QTY   , ' + #13
            + '        A.PUTIN_END_YN                     A_PUTIN_END_YN  , ' + #13
            + '        isnull(A.MONY, 0)                  A_MONY          , ' + #13
            + '        B.VENDOR_CD                        B_VENDOR_CD     , ' + #13
            + '        B.MTR_CNT                          B_MTR_CNT       , ' + #13
            + '        B.CONT_DTE                         B_CONT_DTE      , ' + #13
            + '        B.CONT_EDTE                        B_CONT_EDTE     , ' + #13
            + '        B.COMMENTS                         COMMENTS        , ' + #13
            + '        '' ''                              StateFlag,        ' + #13
            + '        ISNULL(A.EZTRAN,''N'')             EZTRAN            ' + #13
            + '   from GECDDETT A,GECDCMNT B, GEMTCDIT C, GEMDPSRT D        ' + #13
            + '  Where A.CONT_SEND_CD = B.CONT_SEND_CD                      ' + #13
            + '   And  A.DEPT_CD      = B.DEPT_CD                           ' + #13
            + '   And  A.YR           = B.YR                                ' + #13
            + '   And  A.SEQ          = B.SEQ                               ' + #13
            + '   And  A.ASSET_CLS    = C.ASSET_CLS                         ' + #13
            + '   And  A.MTR_CD       = C.MTR_CD                            ' + #13
            + '   And  A.MTR_SUBCD    = C.MTR_SUBCD                         ' + #13
            + '   And  A.ASSET_CLS    = D.ASSET_CLS                         ' + #13
            + '   And  A.MTR_CD       = D.MTR_CD                            ' + #13
            + '   And  A.MTR_SUBCD    = D.MTR_SUBCD                         ' + #13
            + '   And  C.PRC_CONT_YN  = ''Y''                               ' + #13
            + '   And  C.BUY_REQ_YN   = ''Y''                               ' + #13
            + '   And  A.CONT_SEND_CD = ''R''                               ' + #13
            + '   And  A.DEPT_CD      = :I_DEPT_CD                          ' + #13
            + '   And  A.YR           = :I_YR                               ' + #13
            + '   And  A.SEQ          = :I_SEQ                              ' + #13;

         if ed_Dept.Text = '' then
            Parameters.ParamByName('I_DEPT_CD').value := '%'
         else
            Parameters.ParamByName('I_DEPT_CD').value := ed_Dept.Text;

         Parameters.ParamByName('I_YR').value := ed_Yr.Text;
         Parameters.ParamByName('I_SEQ').value := StrToIntDef(ed_Seq.Text, 0);

         SQLWriter(CDSet_SendOrder);

         Active := True;

         mmCOMMENTS.Lines.Text := FieldByName('COMMENTS').AsString; //2004-07-22비고추가
         if TBitBtn(Sender).Name = 'Bbt_Search' then
            HideWait;

         iRecCount := 0;
         if (RecordCount < 1) and (TBitBtn(Sender).Name = 'Bbt_Search') then
         begin
            if TBitBtn(Sender).Name = 'Bbt_Search' then
               MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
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
            combx_Vendor.Text := FieldByName('B_VENDOR_CD').AsString;
            //Combx_AsstCls.Text := FieldByName('B_VENDOR_CD').AsString;
            combx_VendorExit(combx_Vendor);
         end;

         if FieldByName('A_ASSET_CLS').AsString <> '' then
         begin
            Combx_AsstCls.Text := FieldByName('A_ASSET_CLS').AsString;
            Combx_AsstClsChange(Combx_AsstCls);
         end;

         if RecordCount > 0 then
         begin
            GetCurrQty; {특정시점의 현재고량 조회} //2004-04-13 LCN
            Last;
            iRecCount := FieldByName('A_LINE_NO').AsInteger;
         end;

         //ez전송 성공여부
         //전송CHECK
         kind := ge1_ez_module_Storage_Check('R', ed_Dept.Text, ed_Yr.Text, ed_Seq.Text, FormatDateTime('YYYYMMDD', dtp_ConDte.Date));
         if kind = 'I' then
         begin
            ed_Trans_Result.Caption := '전송';
            Bbt_Transmit.Enabled := False;
            Bbt_Cancle.Enabled := True;
         end
         else
            if kind = 'D' then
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

procedure TGE2201S0.dbgd_SendOrderColExit(Sender: TObject);
var
   sAssetCls, sMtrCd, A_ASSET_CLS, A_MTR_CD, A_MTR_SUBCD: string;
   i: Integer;

///// 2007-08-09 (+)
   iChkPrc: Integer;
   sMsg: String;
//////////////////
begin
   // tab을 누르면 물품코드로 조회 및 금액계산하는 루틴...
   if CDSet_SendOrder.State = dsBrowse then
   begin
      if dbgd_SendOrder.SelectedIndex = 11 then
      begin
         if not (CDSet_SendOrder.EOF) then
         begin
            SendMessage(dbgd_SendOrder.handle, WM_KEYDOWN, VK_HOME, 1);
         end
         else
            Abort;
      end;
      exit;
   end;

   case dbgd_SendOrder.SelectedIndex of
      0..11:
         begin                                    // 입력한 자료(물품코드)의 Duplication을 방지/감지하는 Routine ....
            with CDSet_SendOrder do
            begin
               if (dbgd_SendOrder.SelectedField = FieldbyName('A_MTR_CD')) or
                  (dbgd_SendOrder.SelectedField = FieldbyName('A_MTR_SUBCD')) then
               begin
                  if (Trim(FieldbyName('A_MTR_CD').AsString) = '') then
                  begin
                     MessageDlg('물품코드를 입력하십시요.!!', mtWarning, [mbOK], 0);
                     CDSet_SendOrder.Cancel;
                     Abort;
                  end;

                  sAssetCls := '1';

                  sMtrCd := FieldbyName('A_MTR_CD').AsString;

                  if FieldbyName('A_MTR_SUBCD').AsString = '' then
                     sSubCd := '01'
                  else
                     sSubCd := FieldbyName('A_MTR_SUBCD').AsString;

                  if not (State in [dsInsert, dsEdit]) then
                     Edit;

                  FieldbyName('A_MTR_SUBCD').AsString := sSubCd;

/////////////// 2007-08-09 (+)
                  iChkPRC := IsPRC_CONT(sAssetCls, sMtrCd, sSubCd);

                  if  iChkPrc < 1 then
                  begin
                     case iChkPrc of
                        0: sMsg := '단가계약 품목이 아닙니다.!!' +  #13#10 +
                                    'EZ 메디컴에 단가계약이 된 물품인지 확인하세요.' ;
                       -1: sMsg := '해당 계약기간에 물품에 대한 계약이 존재하지 않습니다.';
                     end;

                     MessageDlg(sMsg, mtWarning, [mbOK], 0);
                     CDSet_SendOrder.Cancel;
                     Abort;
                  end;
///////////////////////////////////

                  CDSet_Cloned.Clone(CDSet_SendOrder);
                  if CDSet_Cloned.Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD', VarArrayOf([sAssetCls, sMtrCd, sSubCd]), []) then
                  begin
                     MessageDlg('물품코드가 이미 존재합니다.!!', mtWarning, [mbOK], 0);
                     Abort;
                  end;

                  getMtrQry(sMtrCd, sSubCd);
                  if CDSet_MtrQry.RecordCount < 1 then
                  begin
                     MessageDlg('해당 거래처에 물품코드가 존재하지 않습니다' + #13 + #13 + ' 확인 후 다시 입력하십시요.!!', mtWarning, [mbOK], 0);
                     CDSet_SendOrder.Cancel;      // record를 삭제
                     dbgd_SendOrder.SelectedIndex := 0; // 커서의 위치를 맨앞으로 이동
                     exit;
                  end;

                  if not (State in [dsInsert, dsEdit]) then
                     Edit;
                  FieldByName('C_MTR_NM_KOR').AsString := CDSet_MtrQry.FieldByName('MTR_NM_KOR').AsString;
                  FieldByName('C_SZ').AsString := CDSet_MtrQry.FieldByName('SZ').AsString;
                  FieldByName('C_UNT').AsString := CDSet_MtrQry.FieldByName('UNT').AsString;
                  FieldByName('D_CURR_STCK_QTY').AsFloat := CDSet_MtrQry.FieldByName('B_M_STCK_QTY').AsFloat;
                  FieldByName('D_SOME_STCK').AsFloat := CDSet_MtrQry.FieldByName('SOME_STCK').AsFloat;
                  FieldByName('D_MON_AVR_USE').AsFloat := CDSet_MtrQry.FieldByName('MON_AVR_USE').AsFloat;
                  FieldByName('A_PRC').AsFloat := CDSet_MtrQry.FieldByName('LST_PRC').AsFloat;
                  FieldByName('C_ACCT_CD').AsString := CDSet_MtrQry.FieldByName('ACCT_CD').AsString;
                  FieldByName('C_MAKER_CD').AsString := CDSet_MtrQry.FieldByName('MAKER_CD').AsString;
                  FieldByName('A_CONV_QTY').AsFloat := CDSet_MtrQry.FieldByName('CONV_QTY').AsFloat;
                  FieldByName('EZTRAN').AsString := CDSet_MtrQry.FieldByName('EZTRAN').AsString;

                  if dbgd_SendOrder.SelectedField = FieldByName('A_MTR_SUBCD') then //2001-04-06이창남 추가..
                     dbgd_SendOrder.SelectedField := FieldByName('A_CONT_POINT_QTY');

               end
               else
                  if (dbgd_SendOrder.SelectedField = FieldByName('A_CONT_POINT_QTY')) or
                     (dbgd_SendOrder.SelectedField = FieldByName('A_PRC')) then
               begin
                  if (FieldByName('A_CONT_POINT_QTY').IsNull) or (FieldByName('A_CONT_POINT_QTY').AsFloat <= 0) then
                  begin
                     MessageDlg('''' + '0' + '''' + ' 이 아닌 수량를 입력하세요.!!', mtWarning, [mbOK], 0);
                     dbgd_SendOrder.SelectedField := FieldByName('A_CONT_POINT_QTY');
                     Abort;
                  end;
                  if not (State in [dsInsert, dsEdit]) then
                     Edit;
                  FieldByName('A_MONY').AsFloat := Round(FieldByName('A_CONT_POINT_QTY').AsFloat * FieldByName('A_PRC').AsFloat);
               end;                               //end-if
            end;                                  // end-with
         end;                                     // 1 end
   end;                                           // case ends....
end;

procedure TGE2201S0.bbt_InsertClick(Sender: TObject);
begin
   ed_Seq.Text := '';
   Bbt_SearchClick(bbt_Insert);
   stx_VendorNm.Caption := '';
   combx_Vendor.Text := '';
   combx_vendornm.Text := '';
   dtp_ConDte.Date := Date;
   dtp_SendDte.Date := dtp_ConDte.Date + 7;       //2004-09-09
   CDSet_SendOrder.Append;
   combx_Vendor.Enabled := True;
   combx_VendorNm.Enabled := True;
end;

procedure TGE2201S0.bbt_DeleteClick(Sender: TObject);
var
   CONT_SEND_CD, DEPT_CD, YR, SEQ, ROW_CNT, BUD_DTE, BUY_REQ_NO: string;
   vSEQ, vBUY_REQ_NO: Variant;
   rv, i, fromSeq, toSeq, nDel: integer;
begin
   nDel := 0;
//// 2008-12-23 (+)
   if not cbx_SeqDelete.Checked then
   begin
      if not IsSameDeliveryNo(Trim(ed_Dept.Text), Trim(ed_Yr.Text), Trim(ed_Seq.Text)) then
      begin
         if not DispMsg((Sender as TBitBtn).Caption) then exit;
      end;
   end;
//////////////////

   if EndDayCheck(EndDay(ed_Dept.Text, FormatDateTime('YYYY-MM-DD', Date)), dtp_ConDte.Date) then
      exit;                                       // 마감일 채크

   CONT_SEND_CD := 'R';
   DEPT_CD := ed_Dept.Text;
   YR := ed_Yr.Text;
   SEQ := ed_Seq.Text;
   BUD_DTE := DateToStr2(dtp_ConDte.Date);
   fromSeq := StrToInt(ned_FromSeq.Text);
   toSeq := StrToInt(ned_ToSeq.Text);
   ROW_CNT := IntToStr((toSeq - fromSeq) + 1);
   BUY_REQ_NO := CONT_SEND_CD + DEPT_CD + YR + SEQ;
   vSEQ := VarArrayCreate([0, (toSeq - fromSeq)], VarOleStr); // fromSEQ과 toSEQ의 차이수+1 만큼 variant array를 생성
   vBUY_REQ_NO := VarArrayCreate([0, (toSeq - fromSeq)], VarOleStr);

   if cbx_SeqDelete.Checked then                  { from - to  삭제  }
   begin
      if (Trim(ned_FromSeq.Text) = '0') or (Trim(ned_ToSeq.Text) = '0') then
      begin
         MessageDlg('삭제할 납품지시번호를 입력하십시요.!!', mtWarning, [mbOK], 0);
         exit;
      end;
      DEPT_CD := ed_DeptDelete.Text;
      YR := ed_YrDelete.Text;

      if (toSeq - fromSeq) < 0 then
      begin
         MessageDlg('시작SEQ와 끝SEQ을 확인하세요.!!', mtWarning, [mbOK], 0);
         exit;
      end;
      for i := 0 to (toSeq - fromSeq) do
      begin
         vSEQ[i] := IntToStr(fromSeq + i);
         vBUY_REQ_NO[i] := CONT_SEND_CD + DEPT_CD + YR + vSEQ[i];
      end;

      if MessageDlg(concat('납품지시번호 ', format('%5s', [ned_FromSeq.Text]) + ' 에서',
         format('%5s', [ned_ToSeq.Text]), ' 까지를 정말로 삭제하시겠습니까?' + #13#10#13#10 +
         '[기입고된 납품지시나 EZ전송완료된것은 제외됩니다.]'),
         mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      begin
         rv := ge1_t_01_021(ROW_CNT, CONT_SEND_CD, DEPT_CD, YR, vSEQ, vBUY_REQ_NO);
         if rv > 0 then
         begin
            MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
            Bbt_SearchClick(Sender);
         end;
      end;
   end
   else
   begin                                          { 납품지시번호 삭제 }
      if Trim(ed_Seq.Text) = '' then
      begin
         MessageDlg('삭제할 납품지시번호를 입력하십시요.!!', mtWarning, [mbOK], 0);
         exit;
      end;

      // 한번이라도 입고가 발생할 경우 삭제 금지 루틴
      with CDSet_SendOrder do
      begin
         First;
         DisableControls;
         while not (EOF) do
         begin
            if (PutSumQtyCheck(FieldByName('A_MTR_CD').AsString)) then
               inc(nDel);
            Next;
         end;
         EnableControls;
         if nDel > 0 then
         begin
            MessageDlg('입고가 이미 발생한 물품이 존재하기에 삭제가 불가능합니다.!!', mtWarning, [mbOK], 0);
            Exit;
         end;
      end;

      // 입고완료(즉, 완료여부가 Y이고 미입고수량이 0)인 경우는 삭제 불가능
      CDSet_Cloned.Clone(CDSet_SendOrder);
      if CDSet_Cloned.Locate('A_PUTIN_END_YN;NON_IN_QTY', VarArrayOf(['Y', '0']), []) then
      begin
         MessageDlg('입고완료된 물품이 존재하기때문에 납품지시번호를 삭제할 수 없습니다.!!', mtWarning, [mbOK], 0);
         exit;
      end;

      //EZ메디컴으로 전송된 자료가 있는 경우 전송취소를 한다.
      if ed_Trans_Result.Caption = '전송' then
      begin
         MessageDlg('이미 전송된 자료가 있습니다. 전송취소를 먼저 해주세요.!!', mtWarning, [mbOK], 0);
         exit;
      end;

      //SEQ 한개씩 삭제여부를 재확인한다.
      if MessageDlg('납품지시번호를 정말로 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      begin
         rv := ge1_t_01_018(CONT_SEND_CD, DEPT_CD, YR, SEQ, BUD_DTE, BUY_REQ_NO);

         if rv > 0 then
         begin
            MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
            Bbt_SearchClick(Sender);
         end;
      end;
   end;                                           // checked ... ends
end;

procedure TGE2201S0.BitBtn8Click(Sender: TObject);
var
   ROW_CNT, CONT_SEND_CD, DEPT_CD, YR, SEQ, CONT_DTE, VENDOR_CD, CONT_EDTE, CONT_MONY,
      MTR_CNT, ID, USER_DATE, I_SLP_CLS, I_DEPT_CD, I_YR, FIS_YR, FIS_MONTH,
      AGRE_STEP, COST_UNT, BUD_SEQ_NO, BUD_DTE, REGDTE, OCC_CD: string;
   COMMENTS: string;                              //2004-07-22비고추가
   LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, CASE_UNT, ACCT_CD, CONT_POINT_QTY, CONV_QTY, PRC, MONY, MAKER_CD, StateFlag: Variant;
   rv, i: integer;
   lbQtyCheck: Boolean;
begin
  ///// 2008-12-23 (+)
  if not IsSameDeliveryNo(Trim(ed_Dept.Text), Trim(ed_Yr.Text), Trim(ed_Seq.Text)) then begin
    if not DispMsg((Sender as TBitBtn).Caption) then exit;
  end;
/////////

   try
      lbQtyCheck := False;
      CDSet_SendOrder.DisableControls;

      SetMoney;                                   //2004-04-13 LCN
      if EndDayCheck(EndDay(ed_Dept.Text, FormatDateTime('YYYY-MM-DD', Date)), dtp_ConDte.Date) then
         exit;                                    // 마감일 채크

      {발행일자 <= 납품일자이어야 함}
      if dtp_ConDte.Date - dtp_SendDte.Date > 0 then
      begin
         MessageDlg('발행일자는 납품일자보다 이전이어야 합니다.!!', mtWarning, [mbOK], 0);
         Exit;
      end;

      if (Combx_MgtDept.Text = '') or (Combx_Vendor.Text = '') then
      begin
         MessageDlg('관리부서 또는 거래처를 입력하세요.!!', mtWarning, [mbOK], 0);
         exit;
      end
      else
      begin
         with CDSet_SendOrder do
         begin
            if RecordCount < 1 then
            begin
               MessageDlg('납품지시할 물품을 입력하십시요.!!', mtWarning, [mbOK], 0);
               exit;
            end;
            First;
            Edit;
            Post;

            ROW_CNT := IntToStr(RecordCount);
            CONT_SEND_CD := 'R';
            DEPT_CD := ed_Dept.Text;
            YR := ed_Yr.Text;

            I_SLP_CLS := 'R';
            I_DEPT_CD := ed_Dept.Text;
            I_YR := ed_Yr.Text;
            if I_SLP_CLS = 'R' then
               OCC_CD := '2'                      //수시
            else
               if I_SLP_CLS = 'H' then
               OCC_CD := '3';                     //선납

            SEQ             := ed_Seq.Text;
            LINE_NO         := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            ASSET_CLS       := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            MTR_CD          := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            MTR_SUBCD       := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            ACCT_CD         := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            CONT_POINT_QTY  := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            CASE_UNT        := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            CONV_QTY        := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            PRC             := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            MONY            := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            MAKER_CD        := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            StateFlag       := VarArrayCreate([0, RecordCount - 1], VarOleStr);

            CONT_DTE := DateToStr(dtp_ConDte.Date); // 발행일자
            CONT_EDTE := DateToStr(dtp_SendDte.Date); // 납품일자
            CONT_MONY := CurrToStr(DBSumList_Mony.SumCollection.items[0].SumValue);
            MTR_CNT := IntToStr(RecordCount);
            VENDOR_CD := Combx_Vendor.Text;
            ID := s_UserId;
            USER_DATE := DateToStr(Date);
            // 예산추산지출 Table Insert 변수
            BUD_DTE := copy(CONT_DTE, 1, 4) + copy(CONT_DTE, 6, 2) + copy(CONT_DTE, 9, 2); // 1999-12-31(string)을 19991231로 바꿈.
            REGDTE := copy(USER_DATE, 1, 4) + copy(USER_DATE, 6, 2) + copy(USER_DATE, 9, 2); // 1999-12-31(string)을 19991231로 바꿈.
            FIS_YR := Copy(USER_DATE, 1, 4);
            COST_UNT := ed_Dept.Text;
            FIS_MONTH := Copy(USER_DATE, 6, 2);
            AGRE_STEP := '6';
            BUD_SEQ_NO := '0';                    // 예산항목번호- 재고자산인 경우 default로 셋팅
            COMMENTS := mmCOMMENTS.Lines.Text;    //2004-07-22비고추가

            for i := 0 to RecordCount - 1 do
            begin
               if FieldByName('A_CONT_POINT_QTY').AsFloat <> 0 then
               begin
                  lbQtyCheck := True;             //주문수량 모두 입력했는지 체크
               end;

               LINE_NO[i] := FieldByName('A_LINE_NO').AsString;
               ASSET_CLS[i] := Combx_AsstCls.Text; //2004-10-01 선택하도록 수정
               MTR_CD[i] := FieldByName('A_MTR_CD').AsString;
               MTR_SUBCD[i] := FieldByName('A_MTR_SUBCD').AsString;
               CASE_UNT[i] := FieldByName('CASE_UNT').AsString;
               ACCT_CD[i] := FieldByName('C_ACCT_CD').AsString;
               CONT_POINT_QTY[i] := FieldByName('A_CONT_POINT_QTY').AsString;
               CONV_QTY[i] := FieldByName('A_CONV_QTY').AsString;
               PRC[i] := FieldByName('A_PRC').AsString;
               MONY[i] := FieldByName('A_MONY').AsString;
               MAKER_CD[i] := FieldByName('C_MAKER_CD').AsString;
               StateFlag[i] := FieldByName('StateFlag').AsString;
               Next;
            end;

         end;                                     // with cdset end...

         if lbQtyCheck = False then
         begin                                    //2005-01-31
            Showmessage('주문수량을 입력해 주십시오');
            dbgd_SendOrder.SetFocus;
            dbgd_SendOrder.SelectedField := CDSet_SendOrder.FieldByName('A_CONT_POINT_QTY');
            exit;
         end;

         // 기존 SEQ 수정, 삭제, 업데이트...
         if ed_Seq.Text <> '' then begin
            ShowWait(2);
            Application.ProcessMessages;
            rv := ge1_t_01_020(ROW_CNT, CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD,
               MTR_SUBCD, CASE_UNT, ACCT_CD, CONT_POINT_QTY, CONV_QTY, PRC, MONY, MAKER_CD,
               CONT_DTE, VENDOR_CD, CONT_EDTE, CONT_MONY, MTR_CNT, ID,
               USER_DATE, COMMENTS, StateFlag, FIS_YR, FIS_MONTH,
               AGRE_STEP, COST_UNT, BUD_SEQ_NO, BUD_DTE, REGDTE);
            HideWait;

            if rv <= 0 then
               MessageDlg('납품지시서 변경사항 반영중 오류가 발생하였습니다.', mtError, [mbOK], 0)
            else
            begin
               MessageDlg('납품지시서 변경사항이 정상적으로 반영되었습니다.', mtInformation, [mbOK], 0);
               Bbt_SearchClick(Sender);
            end;
         end
         else begin                                    // 새로생성되는 SEQ....
            ShowWait(2);
            Application.ProcessMessages;
            rv := ge1_t_01_019(ROW_CNT, CONT_SEND_CD, DEPT_CD, YR, LINE_NO, ASSET_CLS, MTR_CD,
               MTR_SUBCD, CASE_UNT, ACCT_CD, CONT_POINT_QTY, CONV_QTY, PRC, MONY, MAKER_CD,
               CONT_DTE, VENDOR_CD, CONT_EDTE, CONT_MONY, MTR_CNT, ID,
               USER_DATE, COMMENTS, StateFlag, I_SLP_CLS, I_DEPT_CD, I_YR, FIS_YR, FIS_MONTH,
               AGRE_STEP, COST_UNT, BUD_SEQ_NO, BUD_DTE, REGDTE, OCC_CD);

            HideWait;
            if rv <= 0 then
               MessageDlg('납품지시서가 생성중 오류가 발생하였습니다.', mtError, [mbOK], 0)
            else
            begin
               MessageDlg('납품지시서가 정상적으로 생성되었습니다.', mtInformation, [mbOK], 0);
               ed_Seq.Text := IntToStr(rv);       // 새로운 Seq 부여
               Bbt_SearchClick(Sender);
            end;
         end;
      end;

   finally
      CDSet_SendOrder.EnableControls;
   end;
end;

procedure TGE2201S0.dtp_SendDteChange(Sender: TObject);
var
   TempMark: TBookMark;
begin
   // 요청날짜가 변경되면 모든레코드에 적용하는 루틴.
   sSendNewDte := DateToStr(dtp_SendDte.Date);
   if sSendOldDte <> sSendNewDte then             // sSendOldDte := 처음 조회해서 가져온 납품날짜
   begin
      with CDSet_SendOrder do
      begin
         if not (Active) then
            exit;

         TempMark := GetBookmark;
         First;
         DisableControls;
         while not EOF do
         begin
            Edit;
            if FieldByName('StateFlag').AsString <> 'I' then // 삽입되는 레코드는 삽입상태로 유지..
               FieldByName('StateFlag').AsString := 'E';
            CONT_EDTE := sSendNewDte;             // 납품일자 (저장할때의 변수로 사용)
            Post;
            Next;
         end;
         EnableControls;
         GotoBookmark(TempMark);
         FreeBookmark(TempMark);
      end;
   end;
end;

procedure TGE2201S0.dtp_ConDteChange(Sender: TObject);
var
   TempMark: TBookMark;
begin
   // 요청날짜가 변경되면 모든레코드에 적용하는 루틴.
   sConNewDte := DateToStr(dtp_ConDte.Date);
   if sConOldDte <> sConNewDte then               // sSonOldDte := 처음 조회해서 가져온 발행일자
   begin
      with CDSet_SendOrder do
      begin
         if not (Active) then
            exit;

         TempMark := GetBookmark;
         First;
         DisableControls;
         while not EOF do
         begin
            Edit;
            if FieldByName('StateFlag').AsString <> 'I' then // 삽입되는 레코드는 삽입상태로 유지..
               FieldByName('StateFlag').AsString := 'E';
            CONT_DTE := sSendNewDte;              // 발행일자  (저장할때의 변수로 사용)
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

procedure TGE2201S0.DBSumList_MonySumListChanged(Sender: TObject);
begin
   if not (CDSet_SendOrder.Active) then
      exit;

   stx_SumMony.Caption := format('%m', [DBSumList_Mony.SumCollection.items[0].SumValue]); // 합계금액
   stx_MtrCnt.Caption := IntToStr(CDSet_SendOrder.RecordCount);

end;

procedure TGE2201S0.FormShow(Sender: TObject);
var
   WK_GRD: string;
begin
   // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
   ed_Dept.Text := GetDept(s_UserId);
   combx_MgtDeptClick(Sender);                    //2004-08-31. 해당부서의 거래처만 설정함.
   //  ed_Dept.Text := GetDept(s_UserId, WK_GRD);
   dtp_ConDte.Date := Date;
   dtp_SendDte.Date := dtp_ConDte.Date + 7;
   ed_DeptDelete.Text := GetDept(s_UserId);
   ed_Yr.Text := Copy(DateToStr(dtp_ConDte.Date), 1, 4);
   ed_YrDelete.Text := Copy(DateToStr(dtp_ConDte.Date), 1, 4);
end;

procedure TGE2201S0.dbgd_SendOrderKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = VK_ESCAPE then
      CDSet_SendOrder.Cancel;
   if key = VK_RETURN then
      SendMessage(dbgd_SendOrder.handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGE2201S0.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
   begin
      if ActiveControl is TDBGrid then
         exit;
      SelectNext(ActiveControl as TWinControl, True, True);
   end;
end;

procedure TGE2201S0.ed_SeqKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      Bbt_SearchClick(Bbt_Search);
end;

procedure TGE2201S0.ed_DeptChange(Sender: TObject);
begin
   Combx_MgtDept.Text := ed_Dept.Text;
   ed_DeptDelete.Text := ed_Dept.Text;
   stx_MgtDeptNm.Caption := GetDeptNm(ed_Dept.Text);
end;

procedure TGE2201S0.CDSet_SendOrder1BeforeCancel(DataSet: TDataSet);
begin
   if CDSet_SendOrder.State = dsInsert then
      dec(iRecCount);
end;

procedure TGE2201S0.CDSet_SendOrder1AfterDelete(DataSet: TDataSet);
begin
   Bbt_SearchClick(Bbt_Search);
end;

procedure TGE2201S0.CDSet_SendOrderAfterOpen(DataSet: TDataSet);
begin
   if CDSet_SendOrder.RecordCount <= 0 then
      exit;

   // 처음에 date 를 가져올때...
   if CDSet_SendOrder.FieldByName('B_CONT_EDTE').AsString <> '' then // 납품일자
      dtp_SendDte.Date := StrToDate(CDSet_SendOrder.FieldByName('B_CONT_EDTE').AsString);

   if CDSet_SendOrder.FieldByName('B_CONT_DTE').AsString <> '' then // 발행일자
      dtp_ConDte.Date := StrToDate(CDSet_SendOrder.FieldByName('B_CONT_DTE').AsString);

   sConOldDte := DateToStr(dtp_ConDte.Date);      // 발행일자의 변경유무를 확인하기위해 먼저 변수에 넣어둠.
   sSendOldDte := DateToStr(dtp_SendDte.Date);    // 납품일자의 변경유무를 확인하기위해 먼저 변수에 넣어둠.
end;

procedure TGE2201S0.CDSet_SendOrderAfterEdit(DataSet: TDataSet);
begin
   with CDSet_SendOrder do
   begin
      if FieldByName('StateFlag').Value <> 'I' then
         FieldByName('StateFlag').Value := 'E';
   end;

end;

procedure TGE2201S0.CDSet_SendOrderAfterDelete(DataSet: TDataSet);
begin
   //2004-07-08   Bbt_SearchClick(Bbt_Search);
   DBSumList_MonySumListChanged(nil);
end;

procedure TGE2201S0.CDSet_SendOrderBeforeCancel(DataSet: TDataSet);
begin
   if CDSet_SendOrder.State = dsInsert then
      dec(iRecCount);
end;

procedure TGE2201S0.CDSet_SendOrderBeforeDelete(DataSet: TDataSet);
var
   rv: longint;
begin
   if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(Date)), dtp_ConDte.Date) then
      Abort;                                      // 마감일 채크

   with CDSet_SendOrder do
   begin
      if FieldByName('StateFlag').AsString = 'I' then
         Exit;                                    //행추가한것은 그냥 디비삭제 없이 그리드만 Delete하면 된다. 2004-07-08

      if (FieldByName('A_PUTIN_END_YN').AsString = 'Y') and (FieldByName('NON_IN_QTY').Value = 0) then
      begin
         MessageDlg('입고가 끝난 물품이기에 삭제가 불가능합니다.!!', mtWarning, [mbOK], 0);
         Abort;
      end;

      if (PutSumQtyCheck(FieldByName('A_MTR_CD').AsString)) then
      begin
         MessageDlg('입고가 이미 발생한 물품이기에 삭제가 불가능합니다.!!', mtWarning, [mbOK], 0);
         Abort;
      end;

      dCONT_SEND_CD := 'R';
      dDEPT_CD := ed_Dept.Text;
      dYR := ed_Yr.Text;
      dSEQ := ed_Seq.Text;
      dLINE_NO := FieldByName('A_LINE_NO').AsString;
      dBUD_DTE := DateToStr2(dtp_ConDte.Date);    // 예산추가지출 테이블 삭제 위한 변수 정의
      dMONY := FieldByName('A_MONY').AsString;
      dID := s_UserId;
      dUSER_DATE := DateToStr(Date);
      dBUY_REQ_NO := dCONT_SEND_CD + dDEPT_CD + dYR + dSEQ; // 예산추산지출
   end;

   //EZ메디컴으로 전송된 자료가 있는 경우 전송취소를 한다.
   if ed_Trans_Result.Caption = '전송' then
   begin
      MessageDlg('이미 전송된 자료가 있습니다. 전송취소를 먼저 해주세요.!!', mtWarning, [mbOK], 0);
      Abort;
   end;

   if MessageDlg('물품코드 ' + '''' + dbgd_SendOrder.Fields[0].Text + '''' + ' 의 납품지시를 취소하시겠습니까?', mtWarning, [mbYES, mbNO], 0) = mrYes then
   begin
      rv := ge1_t_01_017(dCONT_SEND_CD, dDEPT_CD, dYR, dSEQ, dLINE_NO, dBUD_DTE, dBUY_REQ_NO, dMONY, dID, dUSER_DATE);

      if rv <= 0 then
      begin
         MessageDlg('삭제중 에러가 발생했습니다.!!', mtError, [mbOK], 0);
         Abort;
      end
      else
      begin
         MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
      end;
   end;
end;

procedure TGE2201S0.CDSet_SendOrderBeforeInsert(DataSet: TDataSet);
begin

   // 거래처와 관리부서는 변함없이 그대로 보여주자.
   if CDSet_SendOrder.RecordCount <= 0 then       // null 이 들어가는 것 방지  (line_no 누락 방지)
      ed_Seq.Text := '';
   if ed_Seq.Text <> '' then
   begin
      // Query 후 line 추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 1
      CDSet_SendOrder.First;
      sAssetCls := '1';
      sVendor := CDSet_SendOrder.FieldByName('B_VENDOR_CD').Value;
      sConDate := CDSet_SendOrder.FieldByName('B_CONT_DTE').Value;
      sSendDate := CDSet_SendOrder.FieldByName('B_CONT_EDTE').Value;
      //  line_no 입력
   end
   else                                           // Query 하지 않고 막바로 추가 버튼 클릭하여 SEQ 생성할때... 루틴 1'
   begin
      CDSet_SendOrder.First;
      sAssetCls := '1';
      sVendor := Combx_Vendor.Text;
      sConDate := DateToStr(dtp_ConDte.Date);
      sSendDate := DateToStr(dtp_SendDte.Date);
   end;

   sConOldDte := DateToStr(dtp_ConDte.Date);      // 발행일자의 변경유무를 확인하기위해 먼저 변수에 넣어둠.
   sSendOldDte := DateToStr(dtp_SendDte.Date);    // 납품일자의 변경유무를 확인하기위해 먼저 변수에 넣어둠.
   SendMessage(dbgd_SendOrder.Handle, WM_KEYDOWN, VK_HOME, 1);
end;

procedure TGE2201S0.CDSet_SendOrderNewRecord(DataSet: TDataSet);
begin
   // 거래처와 관리부서는 변함없이 그대로 보여주자.
   with CDSet_SendOrder do
   begin
      //Edit;

      if ed_Seq.Text <> '' then
      begin
         //추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 2
         FieldByName('A_ASSET_CLS').Value := Combx_AsstCls.Text; //2004-10-01 선택하도록 수정
         FieldByName('B_CONT_EDTE').Value := sSendDate;
         FieldByName('B_CONT_DTE').Value := sConDate;
      end
      else                                        // SEQ를 신규로 생성하는 경우.
      begin
         FieldByName('A_ASSET_CLS').Value := Combx_AsstCls.Text; //2004-10-01 선택하도록 수정
         dtp_SendDte.Date := StrToDate(sSendDate);
         dtp_ConDte.Date := StrToDate(sConDate);
      end;
      FieldByName('StateFlag').Value := 'I';      // insert 될때 Flag 을 삽입...

      inc(iRecCount);
      CDSet_SendOrder.FieldByName('A_LINE_NO').Value := iRecCount;
      CDSet_SendOrder.FieldByName('B_VENDOR_CD').Value := combx_Vendor.Text; //2005-02-01

      //Home키가 눌린 것처럼 message를 보낸다.
      SendMessage(dbgd_SendOrder.Handle, WM_KEYDOWN, VK_HOME, 1);
   end;

end;

procedure TGE2201S0.Bbt_TransmitClick(Sender: TObject);
var
   TR_KIND, SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE: string;
   rv: Integer;
   kind: string;
   OraQuery1: TOraQuery;
begin

///// 2008-12-23 (+)
   if not IsSameDeliveryNo(Trim(ed_Dept.Text), Trim(ed_Yr.Text), Trim(ed_Seq.Text)) then
   begin
      if not DispMsg((Sender as TBitBtn).Caption) then exit;
   end;
/////////

   TR_KIND := 'I';
   SLIP_CLS := 'R';
   DEPT := ed_Dept.Text;
   YEAR := ed_Yr.Text;
   SEQ := ed_Seq.Text;
   CONT_DTE := FormatDateTime('YYYYMMDD', dtp_ConDte.Date);

   //전송CHECK
   kind := ge1_ez_module_Storage_Check(SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE);
   if kind = 'I' then
   begin
      MessageDlg('기전송된 자료가 있습니다. 전송취소를 먼저 해주시기 바랍니다. !!', mtError, [mbOK], 0);
      exit;
   end;

   OraQuery1 := TOraQuery.Create(Application);
   OraQuery1.Connection := DM0.OraSession1;
   OraQuery1.Session.AutoCommit := False;

   if MessageDlg('자료를 전송하시겠습니까? ', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      //EZ전송
      ShowWait(10);
      Application.ProcessMessages;
      rv := ge1_ez_module_Storage(TR_KIND, SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE);
      HideWait;

      if rv <= 0 then
      begin
         MessageDlg('전송중 에러가 발생했습니다.!!', mtError, [mbOK], 0);
         rv := ora_rollback_work(OraQuery1);
      end
      else
      begin
         MessageDlg('전송이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
         rv := ora_commit_work(OraQuery1);
         Bbt_SearchClick(Sender);
      end;
   end;
end;

procedure TGE2201S0.Bbt_CancleClick(Sender: TObject);
var
   TR_KIND, SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE: string;
   kind: string;
   rv: Integer;
   OraQuery1: TOraQuery;
begin
///// 2008-12-23 (+)
   if not IsSameDeliveryNo(Trim(ed_Dept.Text), Trim(ed_Yr.Text), Trim(ed_Seq.Text)) then
   begin
      if not DispMsg((Sender as TBitBtn).Caption) then exit;
   end;
/////////

   TR_KIND := 'D';
   SLIP_CLS := 'R';
   DEPT := ed_Dept.Text;
   YEAR := ed_Yr.Text;
   SEQ := ed_Seq.Text;
   CONT_DTE := FormatDateTime('YYYYMMDD', dtp_ConDte.Date);

   //전송CHECK
   kind := ge1_ez_module_Storage_Check(SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE);
   if kind = 'D' then
   begin
      MessageDlg('기전송된 자료가 없습니다. 전송을 먼저 해주시기 바랍니다. !!', mtError, [mbOK], 0);
      exit;
   end;

   OraQuery1 := TOraQuery.Create(Application);
   OraQuery1.Connection := DM0.OraSession1;
   OraQuery1.Session.AutoCommit := False;

   if MessageDlg('자료를 전송취소하시겠습니까? ', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      //EZ전송
      ShowWait(10);
      Application.ProcessMessages;
      rv := ge1_ez_module_Storage(TR_KIND, SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE);
      HideWait;

      if rv <= 0 then
      begin
         MessageDlg('전송취소중 에러가 발생했습니다.!!', mtError, [mbOK], 0);
         rv := ora_rollback_work(OraQuery1);
      end
      else
      begin
         MessageDlg('전송취소가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
         rv := ora_commit_work(OraQuery1);
         Bbt_SearchClick(Sender);
      end;
   end;
end;

procedure TGE2201S0.bbt_allMtrcdClick(Sender: TObject);
var
  ADOQuery9: TADOQuery;
begin
  try
    CDSet_SendOrder.DisableControls;
    CDSet_SendOrder.OnCalcFields := nil;
    CDSet_SendOrder.BeforePost := nil;

    if not (CDSet_SendOrder.Active) then
      Bbt_SearchClick(Sender);

      ShowWait(1);
      Application.ProcessMessages;

      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         {물품코드정보에서 해당거래처로 설정된 모든 단가계약 물품코드를 일겅온다. }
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
            + '   And  A.MGT_DEPT     = :I_MGT_DEPT             '
            + '   And  A.ASSET_CLS    = ''' + Combx_AsstCls.Text + '''' //2004-10-01 선택하도록 수정
         // 2005-09-06 이인재 확인으로 다시 조건에 추가하는걸로 확인했음..
         + '   And  isnull(A.LAST_CONT_EDTE,''9999-99-99'') >= ''' + FormatDateTime('YYYY-MM-DD', dtp_ConDte.Date) + '''' //2005-02-01
         + ' order by A.MTR_CD                               ';
         //2004-09-23 계약만료일이 발행일 이후인것들

         Parameters.ParamByName('I_MGT_DEPT').Value := combx_MgtDept.Text;
         Parameters.ParamByName('I_VENDOR_CD').value := combx_Vendor.Text;
         LogWrite(TraceValue, 'TGE2201S0', 'bbt_allMtrcdClick' + CRLF + SQLDebug(ADOQuery9));
         Active := True;

         if RecordCount < 1 then Exit;

         First;
         while not (EOF) do begin
          CDSet_Cloned.Clone(CDSet_SendOrder);
          if CDSet_Cloned.Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD', VarArrayOf([FieldByName('A_ASSET_CLS').AsString,
               FieldByName('A_MTR_CD').AsString,
                  FieldByName('A_MTR_SUBCD').AsString]), []) then
            begin
               (*물품코드가 이미 등록된것은 제외*)
               Next;
               Continue;
            end;

            (*물품의 정보 체크-계약내역or일통계*)
            getMtrQry(FieldByName('A_MTR_CD').AsString, FieldByName('A_MTR_SUBCD').AsString);

            if CDSet_MtrQry.RecordCount < 1 then
            begin
               (*해당 거래처에 물품코드가 존재하지 않는것은 제외*)
               Next;
               Continue;
            end;
            CDSet_SendOrder.Append;
            CDSet_SendOrder.FieldByName('A_ASSET_CLS'       ).AsString    := CDSet_MtrQry.FieldByName('ASSET_CLS').AsString;
            CDSet_SendOrder.FieldByName('A_MTR_CD'          ).AsString    := CDSet_MtrQry.FieldByName('MTR_CD').AsString;
            CDSet_SendOrder.FieldByName('A_MTR_SUBCD'       ).AsString    := CDSet_MtrQry.FieldByName('MTR_SUBCD').AsString;
            CDSet_SendOrder.FieldByName('C_MTR_NM_KOR'      ).AsString    := CDSet_MtrQry.FieldByName('MTR_NM_KOR').AsString;
            CDSet_SendOrder.FieldByName('C_SZ'              ).AsString    := CDSet_MtrQry.FieldByName('SZ').AsString;
            CDSet_SendOrder.FieldByName('C_UNT'             ).AsString    := CDSet_MtrQry.FieldByName('UNT').AsString;
            CDSet_SendOrder.FieldByName('D_CURR_STCK_QTY'   ).AsFloat     := CDSet_MtrQry.FieldByName('B_M_STCK_QTY').AsFloat;
            CDSet_SendOrder.FieldByName('D_SOME_STCK'       ).AsFloat     := CDSet_MtrQry.FieldByName('SOME_STCK').AsFloat;
            CDSet_SendOrder.FieldByName('D_MON_AVR_USE'     ).AsFloat     := CDSet_MtrQry.FieldByName('MON_AVR_USE').AsFloat;
            CDSet_SendOrder.FieldByName('A_PRC'             ).AsFloat     := CDSet_MtrQry.FieldByName('LST_PRC').AsFloat;
            CDSet_SendOrder.FieldByName('C_ACCT_CD'         ).AsString    := CDSet_MtrQry.FieldByName('ACCT_CD').AsString;
            CDSet_SendOrder.FieldByName('C_MAKER_CD'        ).AsString    := CDSet_MtrQry.FieldByName('MAKER_CD').AsString;
            CDSet_SendOrder.FieldByName('A_CONV_QTY'        ).AsFloat     := CDSet_MtrQry.FieldByName('CONV_QTY').AsFloat;
            CDSet_SendOrder.FieldByName('EZTRAN'            ).AsString    := CDSet_MtrQry.FieldByName('EZTRAN').AsString;
            Next;
         end;

      end;
   finally
      CDSet_SendOrder.EnableControls;
      CDSet_SendOrder.OnCalcFields := CDSet_SendOrderCalcFields;
      CDSet_SendOrder.BeforePost := CDSet_SendOrderBeforePost;
      HideWait;
   end;
end;

procedure TGE2201S0.combx_vendornmClick(Sender: TObject);
begin
   combx_Vendor.ItemIndex := combx_VendorNm.Items.IndexOf(combx_VendorNm.Text);
end;

procedure TGE2201S0.combx_vendornmKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   //2004-08-31
   if Key <> VK_RETURN then
      Exit;
   combx_vendornmClick(Sender);
end;

procedure TGE2201S0.combx_VendorExit(Sender: TObject);
begin
   combx_VendorNm.ItemIndex := combx_Vendor.Items.IndexOf(combx_Vendor.Text);
end;

procedure TGE2201S0.dbgd_SendOrderEnter(Sender: TObject);
begin
   //2004-09-23
   if not (CDSet_SendOrder.Active) then
      Bbt_SearchClick(Sender);
end;

procedure TGE2201S0.Combx_AsstClsExit(Sender: TObject);
begin
   if Trim(Combx_AsstCls.Text) = '' then
      Combx_AsstCls.Text := '1';
end;

procedure TGE2201S0.Combx_AsstClsChange(Sender: TObject);
var
   lsASSET: string;
begin
   if Combx_AsstCls.Text = '' then
      Combx_AsstCls.Text := '1';
   case StrToInt(Combx_AsstCls.Text) of
      1:
         begin
            lsASSET := '재고자산';
         end;
      2:
         begin
            lsASSET := '유형자산';
         end;
      3:
         begin
            lsASSET := '부외자산';
         end;
      4:
         begin
            lsASSET := '직접비용';
         end;
   end;

   if lsASSET <> stx_AsstCls.Caption then
      combx_MgtDeptClick(nil);
   stx_AsstCls.Caption := lsASSET;
end;

procedure TGE2201S0.CDSet_SendOrderBeforePost(DataSet: TDataSet);
begin
   //2005-01-05
   with DataSet do
   begin
      if not (State in [dsInsert, dsEdit]) then
         Edit;
      FieldByName('A_MONY').AsFloat := Round(FieldByName('A_CONT_POINT_QTY').AsFloat * FieldByName('A_PRC').AsFloat);
   end;
end;

procedure TGE2201S0.combx_VendorEnter(Sender: TObject);
begin
   combx_Vendor.Enabled := True;
   combx_VendorNM.Enabled := True;

   if not CDSet_SendOrder.Active then
      Exit;
   if (CDSet_SendOrder.State in [dsInsert, dsEdit]) and
      (CDSet_SendOrder.FieldByname('A_MTR_CD').AsString <> '') then
   begin
      CDSet_SendOrder.Post;
   end;
   combx_Vendor.Enabled := not (CDSet_SendOrder.RecordCount > 0);
   combx_VendorNM.Enabled := combx_Vendor.Enabled;
end;

procedure TGE2201S0.CDSet_SendOrderCalcFields(DataSet: TDataSet);
var
   SelQuery: TADOQuery;

   lsAcctCD, lsDeptCD, lsContDTE: string;
begin
   try
      // 계정과 계약일자를 기준으로 분기예산액을 조회하여 분기배정잔액을 표시하여 준다.
      lsAcctCD  := CDSet_SendOrder.FieldByName('C_ACCT_CD').AsString;
      lsDeptCD  := combx_MgtDept.Text;             //CDSet_SendOrder.FieldByName('A_DEPT_CD').AsString;
      lsContDTE := CDSet_SendOrder.FieldByName('B_CONT_DTE').AsString;

      CDSet_SendOrder.FieldByName('BUD_Money').AsFloat := getBudReminiderMoney(lsDeptCD, lsAcctCD, lsContDTE);
   except
   end;

   SelQuery := TADOQuery.Create(Application);
   try
      SelQuery.Connection := DM0.ADOConnection1;

      if Trim(ed_Dept.Text) <> gsPHM then
         Exit;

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
            + '    and A.CONT_DTE   between ''' + FormatDateTime('YYYY-MM', IncMonth(dtp_ConDte.Date, -2)) + FormatDateTime('-DD', dtp_ConDte.Date) + ''' ' //2008-03-04 modify
            + '                         and ''' + FormatDateTime('YYYY-MM-DD', dtp_ConDte.Date) + '''     '
            + '    and A.DEPT_CD      = ''' + ed_Dept.Text + '''                                         '
            + '    and A.CONT_SEND_CD = ''R''                                                            '
            + '    and ISNULL(B.PUTIN_END_YN,''N'') <> ''Y''                                             '
            // 납품지시시 품목별 미입고수량 체크
            //  + '    and (B.PUTIN_END_YN is null or B.PUTIN_END_YN = ''N'')                                '
            + '    and B.ASSET_CLS    = ''' + CDSet_SendOrder.FieldByName('A_ASSET_CLS').AsString + '''  '
            + '    and B.MTR_CD       = ''' + CDSet_SendOrder.FieldByName('A_MTR_CD').AsString + '''  '
            + '    and B.MTR_SUBCD    = ''' + CDSet_SendOrder.FieldByName('A_MTR_SUBCD').AsString + '''  '
            + ' GROUP BY B.ASSET_CLS, B.MTR_CD, B.MTR_SUBCD                                              ';
         Open;
         if RecordCount > 0 then
            CDSet_SendOrder.FieldByName('caPRE_NON_IN_QTY').AsFloat := FieldByName('PRE_NON_IN_QTY').AsFloat;

      end;
   finally
      SelQuery.Close;
      SelQuery.Free;
   end;

end;

procedure TGE2201S0.dbgd_SendOrderEditButtonClick(Sender: TObject);
var
   lsAcctCD, lsAcctNM: string;
begin
   lsAcctCD := CDSet_SendOrder.FieldByName('C_ACCT_CD').AsString;
   lsAcctNM := OneCodeResult('GCCACCTT', 'ACCT_NM', 'ACCT_CD', lsAcctCD);

   ShowMessage(lsAcctNM);
end;

////// 2007-08-09 (+)
function TGE2201S0.IsPRC_CONT(sASSET_CLS, sMTRCD, sMTRSUBCD: String): Integer;  // 단가계약 물품인지 확인
var
   sQuery: TADOQuery;
   StDte, edDte: TDate;
begin
   Result := 0;

   sQuery := TADOQuery.Create(Application);
   try
      sQuery.Connection := DM0.ADOConnection1;

      with sQuery do
      begin
         Close;
         SQL.Clear;
         SQL.Text := ' SELECT PRC_CONT_YN, LST_CONT_DTE, LAST_CONT_EDTE  '
                   + ' FROM GEMTCDIT                                     '
                   + ' WHERE ASSET_CLS = :sASSET_CLS                     '
                   + '   AND MTR_CD = :sMTR_CD                           '
                   + '   AND MTR_SUBCD = :sMTR_SUBCD                     ';
         Parameters.ParamByName('sASSET_CLS').Value := sASSET_CLS;
         Parameters.ParamByName('sMTR_CD').Value    := sMTRCD;
         Parameters.ParamByName('sMTR_SUBCD').Value := sMTRSUBCD;
         Open;

         if RecordCount > 0 then
         begin
            if AnsiCompareText(Trim(FieldByName('PRC_CONT_YN').AsString), 'Y') = 0 then
               Result := -1
            else
               exit;

            if (Trim(FieldByName('LST_CONT_DTE').AsString)<> '')   and
               (Trim(FieldByName('LAST_CONT_EDTE').AsString)<> '') then
            begin
               StDte := StrToDate(FieldByName('LST_CONT_DTE').AsString);
               EdDte := StrToDate(FieldByName('LAST_CONT_EDTE').AsString);
               if (CompareDate(StDte, dtp_ConDte.Date) <= 0) and
                  (CompareDate(dtp_ConDte.Date, EdDte) <= 0) then
                  Result := 1;
            end;

         end;
      end;
   finally
      sQuery.Close;
      sQuery.Free;
   end;
end;
////////////////////
//////// 2008-12-23 (+)
procedure TGE2201S0.SetDeliveryNo(aDept, aYr, aSeq: String);
begin
   fDept := Trim(aDept);
   fYr   := Trim(aYr);
   fSeq  := Trim(aSeq);

   Label18.Caption := GetDeliveryNo;
end;

function TGE2201S0.GetDeliveryNo: String;
begin
   Result := Format('R-%s-%s-%s', [fDept, fYr, fSeq]);
end;

function TGE2201S0.IsSameDeliveryNo(aDept, aYr, aSeq: String): Boolean;
begin
   Result := ((AnsiCompareText(fDept, Trim(aDept)) = 0) and
              (AnsiCompareText(fYr, Trim(aYr)) = 0) and
              (AnsiCompareText(fSeq, Trim(aSeq)) = 0) );

end;

function TGE2201S0.DispMsg(aKeyStr: String): Boolean;
begin
   Result := True;
   if MessageDlg(  Format('조회된 목록의 납품지시 번호와 입력된 번호가 다릅니다. ' + #13#10  + #13#10
                          + '조회하신 목록의 납품지시 번호는 '                     + #13#10  + #13#10
                          + '[%s]입니다.'                                          + #13#10  + #13#10
                          + '해당 번호로 "%s"하시겠습니까? '                       + #13#10, [GetDeliveryNo, Trim(aKeyStr)])
                 , mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      ed_Dept.Text := fDept;
      ed_Yr.Text   := fYr;
      ed_Seq.Text  := fSeq;
   end
   else
      Result := False;
end;

////////////////////////

end.

