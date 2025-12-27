{==============================================================================
   화일이름 : GE31090.PAS
   작 성 일 :
   작 성 자 :
   화일설명 : 구매/재고 구매관리 계약내역 등록
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
   비고 : -.계약구분에 따라
              하단의 계약번호추가와 단가계약추가버튼이 동적으로 보여짐
              저장하는 DataSet 도 틀려진다..
              일반계약 - CDS_ContT, CDS_ContM
              일반계약 - CDS_ProcT, CDS_ProcM

          계약업체 보증금 예정가 * 수량 = 예정가 합 * 0.1 / 5 >>>> 계약업체보증금
          계약번호 + 계약구분(일반, 단가)로 자료를 가져온다.
           -.계약번호 + 일반은 계약/납품 테이블(추가, 조회, 수정, 삭제)
           -.계약번호 + 단가는 단가계약 테이블(추가, 조회, 수정, 삭제)
           -.계약보증금 계산(품의서, 입찰 조회 시만 계산하고 수정가능 함)

             (단 수정 삭제 시 내용의 변경에 따라 다시 계산 하지 않음.)
               if rg4.ItemIndex = 1 then //단가계약 시
                  st18.Caption := format('%7.0n',[(sum * 0.1) / 5])
               else
               if rg4.ItemIndex = 0 then   //일반계약 시
                 st18.Caption := format('%7.0n',[sum * 0.1]);

 ==============================================================================}
unit GE3109T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   DBSumLst,
   Db,
   DBCtrls,
   ComCtrls,
   ExtCtrls,
   StdCtrls,
   NumEdit,
   Spin,
   Buttons,
   Grids,
   DBGrids,
   Menus,
   QuickRpt,
   Mask,
   Variants,
   ADODB, Excels;

type
   TGE3109S0 = class(TForm)
      Panel1: TPanel;
      bbtExit: TBitBtn;
      bbtSave_Cont: TBitBtn;
      bbtNew_Cont: TBitBtn;
      bbtDelete_Cont: TBitBtn;
      Label12: TLabel;
      Label14: TLabel;
      Label15: TLabel;
      Label16: TLabel;
      Label21: TLabel;
      bbtVendor: TBitBtn;
      bbtMtrFind: TBitBtn;
      dsr1: TDataSource;
      dsr2: TDataSource;
      DS_ContM: TDataSource;
      DS_PrcM: TDataSource;
      bbtNew_Prc: TBitBtn;
      bbtDelete_Prc: TBitBtn;
      bbtSave_Prc: TBitBtn;
      DS_ContT: TDataSource;
      DS_PrcT: TDataSource;
      DS_Maker: TDataSource;
      DS_M_Cnslt: TDataSource;
      DS_T_Cnslt: TDataSource;
      DS_Vend: TDataSource;
      DBSumList1: TDBSumList;
      DBSumList2: TDBSumList;
      PopupMenu1: TPopupMenu;
      N1: TMenuItem;
      N2: TMenuItem;
      DBNavi_PrcT: TDBNavigator;
      DBNavi_ContT: TDBNavigator;
      N3: TMenuItem;
      N4: TMenuItem;
      N5: TMenuItem;
      N6: TMenuItem;
      N7: TMenuItem;
      N8: TMenuItem;
      DBSumList3: TDBSumList;
      CDS_M_Cnslt: TADOQuery;
      CDS_T_Cnslt: TADOQuery;
      CDS_Vend: TADOQuery;
      CDS_Maker: TADOQuery;
      CDSet2: TADOQuery;
      CDSet1: TADOQuery;
      CDS_Req: TADOQuery;
      CDS_Cnslt1: TADOQuery;
      CDS_Mtr: TADOQuery;
      CDS_AcptDte: TADOQuery;
      CDS_IN: TADOQuery;
      CDS_ContM: TADOQuery;
      CDS_ContT: TADOQuery;
      CDS_PrcM: TADOQuery;
      CDS_ContMA_CONT_SEND_CD: TStringField;
      CDS_ContMA_DEPT_CD: TStringField;
      CDS_ContMA_YR: TStringField;
      CDS_ContMA_SEQ: TIntegerField;
      CDS_ContMA_REQ_DEPT_CD: TStringField;
      CDS_ContMA_CNSLT_NO: TStringField;
      CDS_ContMA_BID_NO: TStringField;
      CDS_ContMA_PUTIN_NO: TStringField;
      CDS_ContMA_NAT_YN: TStringField;
      CDS_ContMA_CONT_DTE: TStringField;
      CDS_ContMA_VENDOR_CD: TStringField;
      CDS_ContMA_CONT_WAY_CD: TStringField;
      CDS_ContMA_CONT_SDTE: TStringField;
      CDS_ContMA_CONT_EDTE: TStringField;
      CDS_ContMA_CUR_UNT: TStringField;
      CDS_ContMA_CONT_MONY: TBCDField;
      CDS_ContMA_MTR_CNT: TIntegerField;
      CDS_ContMA_EXP_NM: TStringField;
      CDS_ContMA_OCC_CD: TStringField;
      CDS_ContMA_SEND_END_CD: TStringField;
      CDS_ContMA_CONT_CLS: TStringField;
      CDS_ContMA_CONT_EVI_MONY: TBCDField;
      CDS_ContMA_CASH_CD: TStringField;
      CDS_ContMA_REFUND_YN: TStringField;
      CDS_ContMA_CHRG: TStringField;
      CDS_ContMA_ID: TStringField;
      CDS_ContMA_USER_DATE: TStringField;
      CDS_ContMB_VENDOR_NM: TStringField;
      CDS_ContTA_CONT_SEND_CD: TStringField;
      CDS_ContTA_DEPT_CD: TStringField;
      CDS_ContTA_YR: TStringField;
      CDS_ContTA_SEQ: TIntegerField;
      CDS_ContTA_LINE_NO: TIntegerField;
      CDS_ContTA_ASSET_CLS: TStringField;
      CDS_ContTA_MTR_CD: TStringField;
      CDS_ContTA_MTR_SUBCD: TStringField;
      CDS_ContTA_CASE_UNT: TStringField;
      CDS_ContTA_CONV_QTY: TBCDField;
      CDS_ContTA_ACCT_CD: TStringField;
      CDS_ContTA_REQ_QTY: TBCDField;
      CDS_ContTA_CONT_POINT_QTY: TBCDField;
      CDS_ContTA_PRC: TBCDField;
      CDS_ContTA_MONY: TBCDField;
      CDS_ContTA_MAKER_CD: TStringField;
      CDS_ContTA_CNSLT_GRP_CD: TStringField;
      CDS_ContTA_PUTIN_SUM_QTY: TBCDField;
      CDS_ContTA_LST_PUTIN_DTE: TStringField;
      CDS_ContTA_PUTIN_END_YN: TStringField;
      CDS_ContTA_ACPTNO: TStringField;
      CDS_ContTA_FXASSET_MGTNO: TStringField;
      CDS_ContTB_MTR_NM_KOR: TStringField;
      CDS_ContTB_SZ: TStringField;
      CDS_ContTB_UNT: TStringField;
      CDS_ContTStateflag: TStringField;
      CDS_ContTA_CONT_NO: TStringField;
      CDS_ContTlupMaker: TStringField;
      Panel7: TPanel;
      dbgd2: TDBGrid;
      dbgd1: TDBGrid;
      Panel2: TPanel;
      spb0: TSpeedButton;
      spb1: TSpeedButton;
      spbChange: TSpeedButton;
      lbNm: TLabel;
      Label8: TLabel;
      Label6: TLabel;
      Label22: TLabel;
      Label11: TLabel;
      Label5: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      Label24: TLabel;
      Label7: TLabel;
      Label9: TLabel;
      spbVend1: TSpeedButton;
      Label10: TLabel;
      lbContWayCd: TLabel;
      lbLastDay: TLabel;
      lbExtDate: TLabel;
      spb3: TSpeedButton;
      Label1: TLabel;
      Label13: TLabel;
      spb6: TSpeedButton;
      lb18: TLabel;
      CbbBx1ContWayCd: TComboBox;
      bbtSearch: TBitBtn;
      bbtSearch1: TBitBtn;
      edVendor_cd: TEdit;
      gbx2: TGroupBox;
      Label28: TLabel;
      Label29: TLabel;
      Label30: TLabel;
      Label31: TLabel;
      stxType: TStaticText;
      sedYear: TSpinEdit;
      stxDept: TStaticText;
      edtNum: TNumEdit;
      stPrc_amt: TStaticText;
      stCont_amt: TStaticText;
      stPrc_cnt: TStaticText;
      stCont_cnt: TStaticText;
      rg1: TRadioGroup;
      ed1: TEdit;
      DTP1: TDateTimePicker;
      DTP2: TDateTimePicker;
      DTP3: TDateTimePicker;
      stCnslt_cnt: TStaticText;
      stxType2: TStaticText;
      stCnslt_amt: TStaticText;
      sedYear2: TSpinEdit;
      stNatcls: TStaticText;
      edtNum2: TNumEdit;
      bbtSearch2: TBitBtn;
      rg4: TRadioGroup;
      DTP4: TDateTimePicker;
      edVendor_nm: TEdit;
      DTP5: TDateTimePicker;
      gbx0: TGroupBox;
      chkBx1: TCheckBox;
      combx_Curunt: TComboBox;
      chkbx2: TCheckBox;
      rg3: TRadioGroup;
      rg2: TRadioGroup;
      edGroup: TEdit;
      gbx4: TGroupBox;
      spb5: TSpeedButton;
      Numed1: TNumEdit;
      NumEd2: TNumEdit;
      st18: TStaticText;
      gbx5: TGroupBox;
      SpeedButton1: TSpeedButton;
      NumEd4: TNumEdit;
      NumEd3: TNumEdit;
      stxPrc: TStaticText;
      CDS_PrcT: TADOQuery;
      CDS_PrcMA_PRC_CONT_CLS: TStringField;
      CDS_PrcMA_DEPT_CD: TStringField;
      CDS_PrcMA_YR: TStringField;
      CDS_PrcMA_SEQ: TIntegerField;
      CDS_PrcMA_CNSLT_NO: TStringField;
      CDS_PrcMA_CONT_DTE: TStringField;
      CDS_PrcMA_REQ_DEPT_CD: TStringField;
      CDS_PrcMA_VENDOR_CD: TStringField;
      CDS_PrcMA_CONT_SDTE: TStringField;
      CDS_PrcMA_CONT_EDTE: TStringField;
      CDS_PrcMA_EXT_EDTE: TStringField;
      CDS_PrcMA_CUR_UNT: TStringField;
      CDS_PrcMA_CONT_MONY: TBCDField;
      CDS_PrcMA_MTR_CNT: TIntegerField;
      CDS_PrcMA_EXP_NM: TStringField;
      CDS_PrcMA_BID_NO: TStringField;
      CDS_PrcMA_CONT_EVI_MONY: TBCDField;
      CDS_PrcMA_CASH_CD: TStringField;
      CDS_PrcMA_REFUND_YN: TStringField;
      CDS_PrcMA_CHRG: TStringField;
      CDS_PrcMA_ETC_CORR: TStringField;
      CDS_PrcMA_ID: TStringField;
      CDS_PrcMA_USER_DATE: TStringField;
      CDS_PrcMB_VENDOR_NM: TStringField;
      CDS_PrcTA_PRC_CONT_CLS: TStringField;
      CDS_PrcTA_DEPT_CD: TStringField;
      CDS_PrcTA_YR: TStringField;
      CDS_PrcTA_SEQ: TIntegerField;
      CDS_PrcTA_LINE_NO: TIntegerField;
      CDS_PrcTA_CONT_WAY_CD: TStringField;
      CDS_PrcTA_CNSLT_GRP_CD: TStringField;
      CDS_PrcTA_ASSET_CLS: TStringField;
      CDS_PrcTA_MTR_CD: TStringField;
      CDS_PrcTA_MTR_SUBCD: TStringField;
      CDS_PrcTA_CASE_UNT: TStringField;
      CDS_PrcTA_CONV_QTY: TBCDField;
      CDS_PrcTA_ACCT_CD: TStringField;
      CDS_PrcTA_CONT_DTE: TStringField;
      CDS_PrcTA_REQ_QTY: TBCDField;
      CDS_PrcTA_CONT_QTY: TBCDField;
      CDS_PrcTA_PRC: TBCDField;
      CDS_PrcTA_CONT_MONY: TBCDField;
      CDS_PrcTA_MAKER_CD: TStringField;
      CDS_PrcTA_BUY_REQ_NO: TStringField;
      CDS_PrcTB_MTR_NM_KOR: TStringField;
      CDS_PrcTB_SZ: TStringField;
      CDS_PrcTB_UNT: TStringField;
      CDS_PrcTStateflag: TStringField;
      CDS_PrcTEND_YN: TStringField;
      CDS_PrcTA_CONT_NO: TStringField;
      CDS_PrcTlupMaker: TStringField;
      gbx1: TGroupBox;
      Label19: TLabel;
      Label20: TLabel;
      Label25: TLabel;
      Label26: TLabel;
      stxDept2: TEdit;
      stxType1: TStaticText;
      stxDept1: TEdit;
      sedYear1: TSpinEdit;
      edtNum1: TNumEdit;
      CDS_ContTD_BUD_AGRE_NO: TStringField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbtExitClick(Sender: TObject);
      procedure bbtVendorClick(Sender: TObject);
      procedure bbtMtrFindClick(Sender: TObject);
      procedure rg1Click(Sender: TObject);
      procedure bbtSearch1Click(Sender: TObject);
      procedure bbtSearchClick(Sender: TObject);
      procedure rg4Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure spbVend1Click(Sender: TObject);
      procedure spbChangeClick(Sender: TObject);
      procedure dbgd2EditButtonClick(Sender: TObject);
      procedure dbgd1EditButtonClick(Sender: TObject);
      procedure DBSumList1SumListChanged(Sender: TObject);
      procedure DBSumList2SumListChanged(Sender: TObject);
      procedure bbtSearch2Click(Sender: TObject);
      procedure bbtNew_PrcClick(Sender: TObject);
      procedure bbtDelete_PrcClick(Sender: TObject);
      procedure spb1Click(Sender: TObject);
      procedure spb0Click(Sender: TObject);
      procedure bbtSave_PrcClick(Sender: TObject);
      procedure bbtNew_ContClick(Sender: TObject);
      procedure bbtDelete_ContClick(Sender: TObject);
      procedure bbtSave_ContClick(Sender: TObject);
      procedure edVendor_cdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DS_ContTDataChange(Sender: TObject; Field: TField);
      procedure DS_PrcTDataChange(Sender: TObject; Field: TField);
      procedure DTP3Change(Sender: TObject);
      procedure N1Click(Sender: TObject);
      procedure N2Click(Sender: TObject);
      procedure spb3Click(Sender: TObject);
      procedure N3Click(Sender: TObject);
      procedure dbgd1ColExit(Sender: TObject);
      procedure dbgd2ColExit(Sender: TObject);
      procedure N4Click(Sender: TObject);
      procedure N5Click(Sender: TObject);
      procedure DTP1Change(Sender: TObject);
      procedure N6Click(Sender: TObject);
      procedure spb5Click(Sender: TObject);
      procedure Numed1Change(Sender: TObject);
      procedure N7Click(Sender: TObject);
      procedure N8Click(Sender: TObject);
      procedure dbgd1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbgd2KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure rg2Click(Sender: TObject);
      procedure spb6Click(Sender: TObject);
      procedure CbbBx1ContWayCdChange(Sender: TObject);
      procedure DBSumList3SumListChanged(Sender: TObject);
      procedure SpeedButton1Click(Sender: TObject);
      procedure dbgd1Enter(Sender: TObject);
      procedure CDS_ContTAfterScroll(DataSet: TDataSet);
      procedure CDS_ContTBeforeDelete(DataSet: TDataSet);
      procedure CDS_PrcTAfterScroll(DataSet: TDataSet);
      procedure CDS_PrcTBeforeDelete(DataSet: TDataSet);
      procedure edVendor_cdExit(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
   private
      procedure Cnslt_Move_rtn(Sender: TObject);
      procedure Bid_Move_rtn;
      procedure setButton_Status();
      { Private declarations }
   public
      tPrc_amt: string;
      tPrc_prc: string;

      cDate: string;
      wHour: Integer;
      wMinute: Integer;
      wSecond: Integer;

      St_Dept_cd: string;
      sPos: Integer;
      ORG_5: string;                              // 품의 >> 수의
      CONT_OLD_DTE: string;                       // 수정된 계약 일자
      ContEndMtrCnt: Integer;
      CnsltEndMtrCnt: Integer;
      T_SUM, sum: Double;

      // 단가계약 var
      CONT_MONY: string;
      MTR_CNT: string;
      EXP_NM: string;
      CONT_EVI_MONY: string;
      CHRG: string;
      ID: string;
      USER_DATE: string;
      CONT_SEND_CD: string;
      PRC_CONT_CLS: string;
      DEPT_CD: string;
      YR: string;
      SEQ: string;
      CONT_NO: string;
      VENDOR_CD: string;
      C_CNSLT_CLS: string;
      C_DEPT_CD: string;
      C_YR: string;
      C_SEQ: string;
      B_BID_CLS: string;
      B_DEPT_CD: string;
      B_YR: string;
      B_SEQ: string;
      CONT_END_CLS: string;
      CONT_MTR_CNT: string;
      LINE_NO: string;
      ASSET_CLS: string;
      MTR_CD: string;
      MTR_SUBCD: string;

      { Public declarations }
   end;

var
   GE3109S0: TGE3109S0;

implementation

uses
   GE3112T0,
   GE8207T0,
   GE3112B0,
   GE8201T0,
   GE3113B0,
   DBT2,
   ge0_t_01_c,
   GeFunc,
   GEWait,
   DBT0,
   DBT1,
   Main,
   GE8105T0,
   GEgValue,
   GE3405T0,
   GE3406T0,
   GE3111B0;

{$R *.DFM}

{==============================================================================
   함수이름 : setButton_Status
   함수설명 : 일반, 단가계약여부에 따른 하단 처리버튼 표시 상태 변경
   수정이력 : 수정일자 :
              수 정 자 :  LCN
              수정내역 :
 ==============================================================================}

procedure TGE3109S0.setButton_Status();
begin

   dbgd1.Visible := False;                        // 일반계약 Gride
   bbtNew_Cont.Visible := False;                  // 일반계약 추가
   bbtSave_Cont.Visible := False;                 // 일반계약 저장
   bbtDelete_Cont.Visible := False;               // 일반계약 삭제
   stCont_amt.Visible := False;
   stCont_cnt.Visible := False;
   DBNavi_ContT.Visible := False;                 // 일반계약 네비게이터

   lbContWayCd.Visible := False;
   lbLastDay.Visible := False;

   dbgd2.Visible := False;                        // 단가계약 Gride
   bbtNew_Prc.Visible := False;                   // 단가계약 추가
   bbtSave_Prc.Visible := False;                  // 단가계약 저장
   bbtDelete_Prc.Visible := False;                // 단가계약 삭제
   stPrc_amt.Visible := False;
   stPrc_cnt.Visible := False;
   DBNavi_PrcT.Visible := False;                  // 단가계약 네비게이터
   gbx5.Visible := False;
   stxPrc.Visible := False;

   if rg4.ItemIndex = 0 then
      begin                                       // 일반계약
         dbgd1.Visible := True;                   // 일반계약 Gride
         DBNavi_ContT.Visible := True;            // 일반계약 네비게이터
         if dbgd1.DataSource.DataSet.Active = False then
            Exit;                                 //데이터가 없을경우는 Exit;
         if dbgd1.DataSource.DataSet.RecordCount = 0 then
            Exit;                                 //데이터가 없을경우는 Exit;

         // 일반계약 추가버튼은 품의번호조회일때만 보여짐
         bbtNew_Cont.Visible := (StrToIntDef(edtNum1.Text, 0) <> 0);

         //일반계약 저장,삭제 버튼은 계약번호조회일때만 보여짐
         bbtSave_Cont.Visible := (StrToIntDef(edtNum2.Text, 0) <> 0); // 일반계약 저장
         bbtDelete_Cont.Visible := (StrToIntDef(edtNum2.Text, 0) <> 0); // 일반계약 삭제

         stCont_amt.Visible := True;
         stCont_cnt.Visible := True;
         lbContWayCd.Visible := True;
         lbLastDay.Visible := True;

         dbgd1.PopupMenu := PopupMenu1;

      end
   else
      begin                                       // 단가계약
         dbgd2.Visible := True;                   // 단가계약 Gride
         DBNavi_PrcT.Visible := True;             // 단가계약 네비게이터
         if dbgd2.DataSource.DataSet.Active = False then
            Exit;                                 //데이터가 없을경우는 Exit;
         if dbgd2.DataSource.DataSet.RecordCount = 0 then
            Exit;                                 //데이터가 없을경우는 Exit;

         // 단가계약 추가버튼은 품의번호조회일때만 보여짐
         bbtNew_Prc.Visible := (StrToIntDef(edtNum1.Text, 0) <> 0);

         //단가계약 저장,삭제 버튼은 계약번호조회일때만 보여짐
         bbtSave_Prc.Visible := (StrToIntDef(edtNum2.Text, 0) <> 0); // 단가계약 저장
         bbtDelete_Prc.Visible := (StrToIntDef(edtNum2.Text, 0) <> 0); // 단가계약 삭제

         lbContWayCd.Visible := True;
         stPrc_amt.Visible := True;
         stPrc_cnt.Visible := True;

         gbx5.Visible := True;                    // 낙찰 단가 합
         stxPrc.Visible := True;                  // 단가 합
         dbgd2.PopupMenu := PopupMenu1;

      end;
end;

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}

procedure TGE3109S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   with DM0 do
      begin
         CDS156.Active := False;
         CDS157.Active := False;
      end;

   CDSet1.Active := False;
   CDSet2.Active := False;
   CDS_M_Cnslt.Active := False;
   CDS_T_Cnslt.Active := False;
   CDS_Maker.Active := False;
   CDS_Vend.Active := False;
   CDS_Req.Active := False;
   CDS_Cnslt1.Active := False;
   CDS_Mtr.Active := False;
   CDS_ContM.Active := False;
   CDS_ContT.Active := False;
   CDS_PrcM.Active := False;
   CDS_PrcT.Active := False;

   Action := caFree;

end;

procedure TGE3109S0.bbtExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3109S0.bbtVendorClick(Sender: TObject);
begin                                             // 거래처관리로 이동.
   if (GE8105S0 = nil) then
      Application.CreateForm(TGE8105S0, GE8105S0)
   else
      BringWindowToTop(GE8105S0.Handle);
end;

procedure TGE3109S0.bbtMtrFindClick(Sender: TObject);
begin                                             // 물품기본정보 조회
   if GE8201S0 = nil then
      Application.CreateForm(TGE8201S0, GE8201S0)
   else
      BringToFrontWindow(GE8201S0);
end;

procedure TGE3109S0.rg1Click(Sender: TObject);
begin
   if rg1.ItemIndex = 0 then
      gbx0.Visible := False
   else
      if rg1.ItemIndex = 1 then
      gbx0.Visible := True;
end;

procedure TGE3109S0.bbtSearch1Click(Sender: TObject);
//var
//  j : integer;
begin

   spb1.Visible := True;
   spb0.Visible := False;


   // 거래처 누락을 점검한다.
 {  if (edVendor_cd.Text = '') or (edVendor_nm.Text = '') then begin
     ShowMessage('거래처코드가 누락 되었습니다, 거래처를 입력후 작업하세요');
     CDS_M_Cnslt.Active := False;
     CDS_T_Cnslt.Active := False;
     Exit;
   end;
 }
   ShowWait(1);
   Application.ProcessMessages;

   try
      st18.Visible := True;
      rg1.Enabled := False;                       // 수의 or 입찰
      edtNum2.Text := '0';                        //LCN  계약번호를 0으로 설정

      // 품의서 조회(수의계약)
      CDS_M_Cnslt.Active := False;
      with CDS_M_Cnslt do
         begin
            parameters.ParamByName('I_CNSLT_CLS').Value := stxType1.Caption;
            parameters.ParamByName('I_DEPT_CD').Value := stxDept1.Text;
            parameters.ParamByName('I_YR').Value := sedYear1.Text;
            parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum1.Text, 0);
         end;
      CDS_M_Cnslt.Active := True;

      CDS_T_Cnslt.Active := False;
      with CDS_T_Cnslt do
         begin
            //ge0_d_01.sql gec_sel_GECNSTDT:
            SQL.Clear;
            SQL.Text := ' SELECT DISTINCT                                                                    '
               + '        A.CNSLT_CLS         A_CNSLT_CLS,                                            '
               + '        A.DEPT_CD           A_DEPT_CD,                                              '
               + '        A.YR                A_YR,                                                   '
               + '        A.SEQ               A_SEQ,                                                  '
               + '        A.LINE_NO           A_LINE_NO,                                              '
               + '        A.CNSLT_CLS_CD      A_CNSLT_CLS_CD,                                         '
               + '        A.CNSLT_GRP         A_CNSLT_GRP,                                            '
               + '        A.ASSET_CLS         A_ASSET_CLS,                                            '
               + '        A.MTR_CD            A_MTR_CD,                                               '
               + '        A.MTR_SUBCD         A_MTR_SUBCD,                                            '
               + '        A.CASE_UNT          A_CASE_UNT,                                             '
               + '        A.CONV_QTY          A_CONV_QTY,                                             '
               + '        A.CONSULT_QTY       A_CONSULT_QTY,                                          '
               + '        A.CNSLT_PRC         A_CNSLT_PRC,                                            '
               + '        A.CNSLT_MONY        A_CNSLT_MONY,                                           '
               + '        A.BUY_REQ_NO        A_BUY_REQ_NO,                                           '
               + '        A.CONT_NO           A_CONT_NO,                                              '
               + '        A.ACPTNO            A_ACPTNO,                                               '
               + '        A.BUY_REQ_QTY       A_BUY_REQ_QTY,                                          '
               + '        A.BID_NO            A_BID_NO,                                               '
               + '        A.RE_CNSLT_YN       A_RE_CNSLT_YN,                                          '
               + '        A.B_BID_NO          A_B_BID_NO,                                             '
               + '        A.LOW_APP_MONY      A_LOW_APP_MONY,                                         '
               + '        B.MTR_NM_KOR        B_MTR_NM_KOR,                                           '
               + '        B.SZ                B_SZ,                                                   '
               + '        B.UNT               B_UNT,                                                  '
               + '        B.ACCT_CD           B_ACCT_CD,                                              '
               + '        B.MAKER_CD          B_MAKER_CD,                                             '
               + '        isnull(B.INS_PRC,0) B_INS_PRC,                                              '
               + '        C.VENDOR_CD         C_VENDOR_CD,                                            '
               + '        (SELECT D.BUD_AGRE_NO                                                       '
               + '           FROM GEBRCMST D                                                          '
               + '          WHERE D.BUY_CLS   = C.BUY_CLS                                             '
               + '            AND D.DEPT_CD   = C.DEPT_CD                                             '
               + '            AND D.YR        = C.YR                                                  '
               + '            AND D.SEQ       = C.SEQ)  D_BUD_AGRE_NO                                 '
               + '   FROM GECNSTDT A, GEMTCDIT B, GEBRDEST C                                          '
               + '  WHERE A.ASSET_CLS  = B.ASSET_CLS                                                  '
               + '    AND A.MTR_CD     = B.MTR_CD                                                     '
               + '    AND A.MTR_SUBCD  = B.MTR_SUBCD                                                  '
               + '    AND C.BUY_CLS    =* substring(A.BUY_REQ_NO,1,1)                                 '
               + '    AND C.DEPT_CD    =* rtrim(Str_Replace(substring(A.BUY_REQ_NO,2,5),''-'',''''))  '
               + '    AND C.YR         =* substring(A.BUY_REQ_NO,7,4)                                 '
               + '    AND C.SEQ        =* convert(int, substring(A.BUY_REQ_NO,11,5))                  '
               + '    AND B.BUY_REQ_YN = ''Y''                                                        '
               + '    AND A.CNSLT_CLS  = :I_CNSLT_CLS                                                 '
               + '    AND A.DEPT_CD    = :I_DEPT_CD                                                   '
               + '    AND A.YR         = :I_YR                                                        '
               + '    AND A.SEQ        = :I_SEQ                                                       ';
            parameters.ParamByName('I_CNSLT_CLS').Value := stxType1.Caption;
            parameters.ParamByName('I_DEPT_CD').Value := stxDept1.Text;
            parameters.ParamByName('I_YR').Value := sedYear1.Text;
            parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum1.Text, 0);
         end;
      CDS_T_Cnslt.Active := True;

   finally                                        // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
      HideWait;                                   // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
   end;

   if CDS_M_Cnslt.RecordCount > 0 then
      begin
         rg2.Visible := True;                     // 그룹별 입찰 시 사용
         lbNm.Visible := True;
         stCnslt_cnt.Visible := True;
         Label6.Visible := True;
         stCnslt_amt.Visible := True;

         if rg4.ItemIndex = 0 then
            begin                                 // 일반계약
               bbtNew_Cont.Visible := True;
               CDS_ContM.Active := False;
               with CDS_ContM do
                  begin
                     parameters.ParamByName('I_CONT_SEND_CD').Value := 'N';
                     parameters.ParamByName('I_DEPT_CD').Value := stxDept1.Text;
                     parameters.ParamByName('I_YR').Value := sedYear1.Text;
                     parameters.ParamByName('I_SEQ').Value := 0;
                  end;
               CDS_ContM.Active := True;

               CDS_ContT.Active := False;
               with CDS_ContT do
                  begin
                     parameters.ParamByName('I_CONT_SEND_CD').Value := 'N';
                     parameters.ParamByName('I_DEPT_CD').Value := stxDept1.Text;
                     parameters.ParamByName('I_YR').Value := sedYear1.Text;
                     parameters.ParamByName('I_SEQ').Value := 0;
                  end;
               CDS_ContT.Active := True;

               CDS_PrcM.Active := False;
               CDS_PrcT.Active := False;
            end
         else
            if rg4.ItemIndex = 1 then
            begin                                 // 단가계약
               bbtNew_Prc.Visible := True;

               CDS_ContM.Active := False;
               CDS_ContT.Active := False;

               CDS_PrcM.Active := False;
               with CDS_PrcM do
                  begin
                     parameters.ParamByName('I_PRC_CONT_CLS').Value := 'N';
                     parameters.ParamByName('I_DEPT_CD').Value := stxDept1.Text;
                     parameters.ParamByName('I_YR').Value := sedYear1.Text;
                     parameters.ParamByName('I_SEQ').Value := 0;
                  end;
               CDS_PrcM.Active := True;

               CDS_PrcT.Active := False;
               with CDS_PrcT do
                  begin
                     parameters.ParamByName('I_PRC_CONT_CLS').Value := 'N';
                     parameters.ParamByName('I_DEPT_CD').Value := stxDept1.Text;
                     parameters.ParamByName('I_YR').Value := sedYear1.Text;
                     parameters.ParamByName('I_SEQ').Value := 0;
                  end;
               CDS_PrcT.Active := True;
            end;

         // 품의자료를 move하는 routine
         Org_5 := 'Y';                            // 품의 >> 수의계약
         Cnslt_Move_rtn(Sender);
      end
   else
      begin
         ShowMessage('품의서 자료가 없습니다, 확인 후 다시 하세요');
         rg1.Enabled := True;                     // 수의 or 입찰
         rg2.Visible := False;                    // 그룹별 입찰 시 사용
      end;
   setButton_Status;                              //하단작업버튼 표시 설정
end;

procedure TGE3109S0.Cnslt_Move_rtn(Sender: TObject);
var
   wKey: Word;
begin
   with CDS_M_Cnslt do
      begin
         // 화면에 내용 set.
         lbNm.Visible := True;
         stCnslt_cnt.Visible := True;

         CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[4];

         stCnslt_cnt.Caption := FieldByName('MTR_CNT').AsString;
         stCnslt_amt.Caption := format('%m', [FieldByName('TOT_MONY').AsCurrency]);
         CnsltEndMtrCnt := FieldByName('MTR_CNT').AsInteger;
         ContEndMtrCnt := FieldByName('CONT_MTR_CNT').AsInteger;
         ed1.Text := FieldByName('EXP_NM').AsString;

         if FieldByName('NAT_CLS').AsString = '2' then
            stNatcls.Caption := '외 자'
         else
            stNatcls.Caption := '내 자';
      end;                                        // CDS_M_Cnslt end

   // 계약/납품 테이블에 SET.
   if rg4.ItemIndex = 0 then                      //일반계약
      begin
         with CDS_M_Cnslt do
            begin
               CDS_ContM.Append;

               CDS_ContM.FieldByName('A_REQ_DEPT_CD').Value // 요구부서
               := FieldByName('BUY_REQ_DEPT').AsString;
               CDS_ContM.FieldByName('A_CNSLT_NO').Value // 품의번호
               := stxType1.Caption + ConCatDept(stxDept1.Text)
                  + sedYear1.Text + Trim(edtNum1.Text);
               CDS_ContM.FieldByName('A_BID_NO').Value // 입찰번호
               := '';
               CDS_ContM.FieldByName('A_PUTIN_NO').Value // 입고번호
               := '';
               CDS_ContM.FieldByName('A_NAT_YN').Value // 취득구분(국적)
               := FieldByName('NAT_CLS').AsString;
               CDS_ContM.FieldByName('A_CONT_DTE').Value // 계약일자
               := DateToStr(DTP1.Date);
               CDS_ContM.FieldByName('A_VENDOR_CD').Value // 거래처
               := edVendor_cd.Text;
               CDS_ContM.FieldByName('A_CONT_WAY_CD').Value // 계약방법
               := '5';
               CDS_ContM.FieldByName('A_CONT_SDTE').Value // 계약시작일
               := DateToStr(DTP2.Date);
               CDS_ContM.FieldByName('A_CONT_EDTE').Value // 계약완료일
               := DateToStr(DTP3.Date);

               // 코드를 가져온다.
               CDS_ContM.FieldByName('A_CUR_UNT').Value // 화폐단위
               := IntToStr(combx_Curunt.Items.indexof(combx_Curunt.Text));

               CDS_ContM.FieldByName('A_CONT_MONY').Value // 계약금액
               := FieldByName('TOT_MONY').AsFloat;
               CDS_ContM.FieldByName('A_MTR_CNT').Value // 물품건수
               := FieldByName('MTR_CNT').AsInteger;
               CDS_ContM.FieldByName('A_EXP_NM').Value // 건명
               := FieldByName('EXP_NM').AsString;
               CDS_ContM.FieldByName('A_OCC_CD').Value // 발주구분
               := '';
               CDS_ContM.FieldByName('A_SEND_END_CD').Value // 납품완료구분
               := '';
               CDS_ContM.FieldByName('A_CONT_CLS').Value // 계약구분(1일반, 2단가)
               := 1;
               CDS_ContM.FieldByName('A_CHRG').Value // 담당
               := s_UserId;
               CDS_ContM.FieldByName('A_ID').Value // ID
               := s_UserId;
               CDS_ContM.FieldByName('A_USER_DATE').Value // USER_DATE
               := DateToStr(DTP4.Date);

               CDS_ContM.Post;
            end;

         // 품의서 명세을 >>> 계약납품 명세
         with CDS_T_Cnslt do
            begin
               First;
               (*emptyDataSet*)
      //            CDS_ContT.EmptyDataSet;
               CDS_ContT.Active := False;
               CDS_ContT.Active := True;

               T_SUM := 0;
               // 중앙공급과 인 경우 선납을 점검한다.
               if CDS_M_Cnslt.FieldByName('BUY_REQ_DEPT').AsString = 'AAPC' then
                  begin
                     if FieldByName('C_VENDOR_CD').AsString <> '' then
                        begin
                           edVendor_cd.Text := FieldByName('C_VENDOR_CD').AsString;
                           wKey := vk_return;
                           edVendor_cdKeyDown(Sender, wKey, []);
                        end;
                  end;

               while not Eof do
                  begin
                     CDS_ContT.Append;

                     // 일반계약
                     CDS_ContT.FieldByName('A_LINE_NO').Value // 연번
                     := FieldByName('A_LINE_NO').AsInteger;
                     CDS_ContT.FieldByName('A_CNSLT_GRP_CD').Value // 구룹
                     := FieldByName('A_CNSLT_GRP').AsString;
                     CDS_ContT.FieldByName('A_ASSET_CLS').Value // 자산구분
                     := FieldByName('A_ASSET_CLS').AsString;
                     CDS_ContT.FieldByName('A_MTR_CD').Value // 물품코드
                     := FieldByName('A_MTR_CD').AsString;
                     CDS_ContT.FieldByName('A_MTR_SUBCD').Value // 부코드
                     := FieldByName('A_MTR_SUBCD').AsString;
                     CDS_ContT.FieldByName('A_CASE_UNT').Value // 포장단위
                     := FieldByName('A_CASE_UNT').AsString;
                     CDS_ContT.FieldByName('A_CONV_QTY').Value // 환산수량
                     := FieldByName('A_CONV_QTY').AsFloat;
                     CDS_ContT.FieldByName('A_ACCT_CD').Value // 계정과목
                     := FieldByName('B_ACCT_CD').AsString;
                     CDS_ContT.FieldByName('A_REQ_QTY').Value // 수량
                     := FieldByName('A_BUY_REQ_QTY').AsFloat;
                     CDS_ContT.FieldByName('A_CONT_POINT_QTY').Value // 수량
                     := FieldByName('A_CONSULT_QTY').AsFloat;
                     CDS_ContT.FieldByName('A_PRC').Value // 단가
                     := FieldByName('A_CNSLT_PRC').AsFloat;
                     CDS_ContT.FieldByName('A_MONY').Value // 금액
                     := FieldByName('A_CNSLT_MONY').AsFloat;

                     CDS_ContT.FieldByName('A_CONT_NO').Value //계약번호여부
                     := FieldByName('A_CONT_NO').AsString;
                     // 계약업체 보증금
                     T_SUM := T_SUM
                        + CDS_ContT.FieldByName('A_MONY').AsFloat;
                     CDS_ContT.FieldByName('A_MAKER_CD').Value // 제조회사
                     := FieldByName('B_MAKER_CD').AsString;
                     CDS_ContT.FieldByName('A_PUTIN_SUM_QTY').Value // 입고누적수량
                     := 0;
                     CDS_ContT.FieldByName('A_LST_PUTIN_DTE').Value // 최종 입고일
                     := '';
                     CDS_ContT.FieldByName('A_PUTIN_END_YN').Value // 입고완료여부
                     := '';

                     CDS_ContT.FieldByName('A_ACPTNO').Value // 접수번호
                     := FieldByName('A_ACPTNO').AsString;

                     CDS_ContT.FieldByName('B_MTR_NM_KOR').Value // 물품명
                     := FieldByName('B_MTR_NM_KOR').AsString;
                     CDS_ContT.FieldByName('B_SZ').Value // 규격
                     := FieldByName('B_SZ').AsString;
                     CDS_ContT.FieldByName('B_UNT').Value // 단위
                     := FieldByName('B_UNT').AsString;
                     CDS_ContT.FieldByName('A_FXASSET_MGTNO').Value
                        := '';
                     CDS_ContT.FieldByName('Stateflag').Value := '';

                     CDS_ContT.FieldByName('D_BUD_AGRE_NO').Value //합의번호
                     := FieldByName('D_BUD_AGRE_NO').AsString;
                     CDS_ContT.FieldByName('A_CONT_NO').Value //계약번호
                     := FieldByName('A_CONT_NO').AsString;

                     CDS_ContT.Post;

                     Next;
                  end;                            // while end
            end;                                  // if 일반 end
      end;

   // 단가계약 테이블에 SET.
   if rg4.ItemIndex = 1 then
      begin
         with CDS_M_Cnslt do
            begin
               CDS_PrcM.Append;

               // 단가계약
               CDS_PrcM.FieldByName('A_CNSLT_NO').Value // 품의번호
               := stxType1.Caption + ConCatDept(stxDept1.Text)
                  + sedYear1.Text + Trim(edtNum1.Text);
               CDS_PrcM.FieldByName('A_BID_NO').Value // 입찰번호
               := '';
               CDS_PrcM.FieldByName('A_CONT_DTE').Value // 계약일자
               := DateToStr(DTP1.Date);
               CDS_PrcM.FieldByName('A_REQ_DEPT_CD').Value // 요구 부서
               := FieldByName('BUY_REQ_DEPT').AsString;
               CDS_PrcM.FieldByName('A_VENDOR_CD').Value // 거래처
               := edVendor_cd.Text;
               CDS_PrcM.FieldByName('A_CONT_SDTE').Value // 계약시작일
               := DateToStr(DTP2.Date);
               CDS_PrcM.FieldByName('A_CONT_EDTE').Value // 계약완료일
               := DateToStr(DTP3.Date);
               CDS_PrcM.FieldByName('A_EXT_EDTE').Value // 연장 계약완료일
               := DateToStr(DTP5.Date);
               // 화폐단위
               CDS_PrcM.FieldByName('A_CUR_UNT').Value // 화폐단위
               := IntToStr(combx_Curunt.Items.indexof(combx_Curunt.Text));

               CDS_PrcM.FieldByName('A_CONT_MONY').Value // 계약금액
               := FieldByName('TOT_MONY').AsFloat;
               CDS_PrcM.FieldByName('A_MTR_CNT').Value // 물품건수
               := FieldByName('MTR_CNT').AsInteger;
               CDS_PrcM.FieldByName('A_EXP_NM').Value // 건명
               := FieldByName('EXP_NM').AsString;
               CnsltEndMtrCnt
                  := FieldByName('MTR_CNT').AsInteger;
               ContEndMtrCnt
                  := FieldByName('CONT_MTR_CNT').AsInteger;
               CDS_PrcM.FieldByName('A_CHRG').Value // 담당
               := s_UserId;
               CDS_PrcM.FieldByName('A_ETC_CORR').Value // 붙임서류
               := '';
               CDS_PrcM.FieldByName('A_ID').Value // ID
               := s_UserId;
               CDS_PrcM.FieldByName('A_USER_DATE').Value // USER_DATE
               := DateToStr(DTP4.Date);

               CDS_PrcM.Post;
            end;

         // 품의서 명세을 >>> 단가 명세
         with CDS_T_Cnslt do
            begin
               T_SUM := 0;
               First;
               //            CDS_PrcT.EmptyDataSet;

               CDS_PrcT.Active := False;
               CDS_PrcT.Active := True;

               while not Eof do
                  begin
                     CDS_PrcT.Append;

                     // 단가계약
                     CDS_PrcT.FieldByName('A_LINE_NO').Value // 연번
                     := FieldByName('A_LINE_NO').AsInteger;
                     CDS_PrcT.FieldByName('A_CONT_WAY_CD').Value // 계약방법(수의로 SET)
                     := '5';
                     CDS_PrcT.FieldByName('A_CNSLT_GRP_CD').Value // 구룹
                     := FieldByName('A_CNSLT_GRP').AsString;
                     CDS_PrcT.FieldByName('A_ASSET_CLS').Value // 자산구분
                     := FieldByName('A_ASSET_CLS').AsString;
                     CDS_PrcT.FieldByName('A_MTR_CD').Value // 물품코드
                     := FieldByName('A_MTR_CD').AsString;
                     CDS_PrcT.FieldByName('A_MTR_SUBCD').Value // 부코드
                     := FieldByName('A_MTR_SUBCD').AsString;
                     CDS_PrcT.FieldByName('A_CASE_UNT').Value // 포장단위
                     := FieldByName('A_CASE_UNT').AsString;
                     CDS_PrcT.FieldByName('A_CONV_QTY').Value // 환산수량
                     := FieldByName('A_CONV_QTY').AsFloat;
                     CDS_PrcT.FieldByName('A_ACCT_CD').Value // 계정과목
                     := FieldByName('B_ACCT_CD').AsString;
                     CDS_PrcT.FieldByName('A_REQ_QTY').Value // 요구수량
                     := FieldByName('A_BUY_REQ_QTY').AsFloat;
                     CDS_PrcT.FieldByName('A_CONT_QTY').Value // 요구수량
                     := FieldByName('A_CONSULT_QTY').AsFloat;
                     CDS_PrcT.FieldByName('A_PRC').Value // 단가
                     := FieldByName('A_CNSLT_PRC').AsFloat;
                     CDS_PrcT.FieldByName('A_CONT_MONY').Value // 금액
                     := FieldByName('A_CNSLT_MONY').AsFloat;
                     // 계약업체 보증금
                     T_SUM := T_SUM
                        + CDS_PrcT.FieldByName('A_CONT_MONY').AsFloat;
                     CDS_PrcT.FieldByName('A_MAKER_CD').Value // 제조회사
                     := FieldByName('B_MAKER_CD').AsString;
                     CDS_PrcT.FieldByName('A_BUY_REQ_NO').Value // 구매요구번호
                     := FieldByName('A_BUY_REQ_NO').AsString;
                     CDS_PrcT.FieldByName('B_MTR_NM_KOR').Value // 물품명
                     := FieldByName('B_MTR_NM_KOR').AsString;
                     CDS_PrcT.FieldByName('B_SZ').Value // 규격
                     := FieldByName('B_SZ').AsString;
                     CDS_PrcT.FieldByName('B_UNT').Value // 단위
                     := FieldByName('B_UNT').AsString;
                     CDS_PrcT.FieldByName('Stateflag').Value := '';
                     // 품의에서 계약 완료 된 내용인지 점검한다.

                     CDS_PrcT.FieldByName('A_CONT_NO').Value // 계약번호
                     := FieldByName('A_CONT_NO').AsString;

                     if FieldByName('A_CONT_NO').AsString <> '' then
                        CDS_PrcT.FieldByName('END_YN').Value := 'Y';

                     CDS_PrcT.Post;
                     Next;
                  end;                            // while end
            end;                                  // if 단가 end
      end;

   // 계약보증금
   if rg4.ItemIndex = 1 then                      //단가계약 시
      st18.Caption := format('%7.0n', [(T_SUM * 0.1) / 5])
   else
      if rg4.ItemIndex = 0 then                   //일반계약 시
      st18.Caption := format('%7.0n', [T_SUM * 0.1]);
end;

procedure TGE3109S0.bbtSearchClick(Sender: TObject);
//var
//  filter_flg : String;
begin
   // 거래처 유, 무 확인
   if (edVendor_cd.Text = '') or (edVendor_nm.Text = '') then
      begin
         ShowMessage('낙찰된 업체의 거래처코드가 누락 되었습니다');
         Exit;
      end;

   lb18.Visible := True;
   st18.Visible := True;

   // 입찰 조회(계약)
   CDSet1.Active := False;
   with CDSet1 do
      begin
         //ge0_d_01.sql geb_sel_GEBIDDCT_03:  --EP1
         SQL.Clear;
         SQL.Text := ' select BID_CLS                 '
            + '      , DEPT_CD                 '
            + '      , YR                      '
            + '      , SEQ                     '
            + '      , NAT_CLS                 '
            + '      , WRK_DTE                 '
            + '      , INS_PER                 '
            + '      , TOT_MONY                '
            + '      , PROC_END_CD             '
            + '      , PROC_END_DTE            '
            + '      , CNSLT_NO                '
            + '      , BUD_AGRE_NO             '
            + '      , BUD_AGRE_MONY           '
            + '      , REM                     '
            + '      , ID                      '
            + '      , USER_DATE               '
            + ' from   GEBIDDCT                '
            + ' where  BID_CLS   = :I_BID_CLS  '
            + ' and    DEPT_CD   = :I_DEPT_CD  '
            + ' and    YR        = :I_YR       '
            + ' and    SEQ       = :I_SEQ      ';
         parameters.ParamByName('I_BID_CLS').Value := stxType.Caption;
         parameters.ParamByName('I_DEPT_CD').Value := stxDept.Caption;
         parameters.ParamByName('I_YR').Value := sedYear.Text;
         parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum.Text, 0);
      end;
   CDSet1.Active := True;

   CDSet2.Active := False;
   with CDSet2 do
      begin
         //ge0_d_01.sql geb_sel_GEBIDDDT_01:
         SQL.Clear;
         SQL.Text := '  select A.BID_CLS                     A_BID_CLS                            '
            + '       , A.DEPT_CD                     A_DEPT_CD                            '
            + '       , A.YR                          A_YR                                 '
            + '       , A.SEQ                         A_SEQ                                '
            + '       , A.LINE_NO                     A_LINE_NO                            '
            + '       , A.SEQ_NO                      A_SEQ_NO                             '
            + '       , A.ACCT_CD                     A_ACCT_CD                            '
            + '       , A.BID_CLS_CD                  A_BID_CLS_CD                         '
            + '       , A.BID_GRP_CD                  A_BID_GRP_CD                         '
            + '       , A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD   MTR_NO          '
            + '       , A.ASSET_CLS                   A_ASSET_CLS                          '
            + '       , A.MTR_CD                      A_MTR_CD                             '
            + '       , A.MTR_SUBCD                   A_MTR_SUBCD                          '
            + '       , A.MAKER_CD_1                  A_MAKER_CD_1                         '
            + '       , A.INS_M1                      A_INS_M1                             '
            + '       , A.MAKER_CD_2                  A_MAKER_CD_2                         '
            + '       , A.INS_M2                      A_INS_M2                             '
            + '       , A.MAKER_CD_3                  A_MAKER_CD_3                         '
            + '       , A.INS_M3                      A_INS_M3                             '
            + '       , A.MAKER_CD_4                  A_MAKER_CD_4                         '
            + '       , A.INS_M4                      A_INS_M4                             '
            + '       , A.MAKER_CD_5                  A_MAKER_CD_5                         '
            + '       , A.INS_M5                      A_INS_M5                             '
            + '       , A.INS_MONY                    A_INS_MONY                           '
            + '       , A.INS_BO                      A_INS_BO                             '
            + '       , A.INS_PER                     A_INS_PER                            '
            + '       , A.INS_S_MONY                  A_INS_S_MONY                         '
            + '       , A.BEF_PRC                     A_BEF_PRC                            '
            + '       , A.QTY                         A_QTY                                '
            + '       , A.SER_PRC                     A_SER_PRC                            '
            + '       , A.SER_RAT                     A_SER_RAT                            '
            + '       , A.MONY                        A_MONY                               '
            + '       , A.WIN_VEN_CD                  A_WIN_VEN_CD                         '
            + '       , isnull(A.WIN_MONY,0)          A_WIN_MONY                           '
            + '       , isnull(A.WIN_RAT,0)           A_WIN_RAT                            '
            + '       , A.REM                         A_REM                                '
            + '       , A.BUD_AGRE_NO                 A_BUD_AGRE_NO                        '
            + '       , A.BUD_AGRE_MONY               A_BUD_AGRE_MONY                      '
            + '       , A.CNSLT_NO                    A_CNSLT_NO                           '
            + '       , A.CONT_NO                     A_CONT_NO                            '
            + '       , isnull(A.NOWIN_CNT,0)         A_NOWIN_CNT                          '
            + '       , A.MID_MAN_YN                  A_MID_MAN_YN                         '
            + '       , A.END_YN                      A_END_YN                             '
            + '       , isnull(A.CHO_MAKER_NO,0)      A_CHO_MAKER_NO                       '
            + '       , B.ACCT_CD                     B_ACCT_CD                            '
            + '       , B.MTR_NM_KOR                  B_MTR_NM_KOR                         '
            + '       , B.SZ                          B_SZ                                 '
            + '       , B.UNT                         B_UNT                                '
            + '       , isnull(B.INS_PRC,0)           B_INS_PRC                            '
            + '       , isnull(A.WIN_MONY,0) - A.SER_PRC    WIN_MIN_MONY                   '
            + '       , convert(varchar,'''')           BUY_REQ_NO                         '
            + '       , convert(int, 0 )              WIN_CNT                              '
            + '       , convert(varchar,'''')           WIN_VEN_NM                         '
            + '       , (case A.CHO_MAKER_NO when 1 then A.MAKER_CD_1                      '
            + '                              when 2 then A.MAKER_CD_2                      '
            + '                              when 3 then A.MAKER_CD_3                      '
            + '                              when 4 then A.MAKER_CD_4                      '
            + '                              when 5 then A.MAKER_CD_5 end)    C_MAKER_CD   '
            + '       , (case A.CHO_MAKER_NO when 1 then isnull(A.INS_M1,0)                '
            + '                              when 2 then isnull(A.INS_M2,0)                '
            + '                              when 3 then isnull(A.INS_M3,0)                '
            + '                              when 4 then isnull(A.INS_M4,0)                '
            + '                              when 5 then isnull(A.INS_M5,0) end) C_INS_MO  '
            + '       , A.RE_CNSLT                    A_RE_CNSLT                           '
            + ' from   GEBIDDDT A , GEMTCDIT B                                             '
            + ' where  B.ASSET_CLS  = A.ASSET_CLS                                          '
            + '   and  B.MTR_CD     = A.MTR_CD                                             '
            + '   and  B.MTR_SUBCD  = A.MTR_SUBCD                                          '
            + '   and  B.BUY_REQ_YN = ''Y''                                                '
            + '   and  A.BID_CLS    = :I_BID_CLS                                           '
            + '   and  A.DEPT_CD    = :I_DEPT_CD                                           '
            + '   and  A.YR         = :I_YR                                                '
            + '   and  A.SEQ        = :I_SEQ                                               ';
         parameters.ParamByName('I_BID_CLS').Value := stxType.Caption;
         parameters.ParamByName('I_DEPT_CD').Value := stxDept.Caption;
         parameters.ParamByName('I_YR').Value := sedYear.Text;
         parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum.Text, 0);
      end;
   CDSet2.Active := True;

   if rg1.ItemIndex = 1 then
      begin
         Org_5 := 'N';                            // 품의 >> 수의계약 여부가 아님을 set
         CDSet2.Filtered := False;
         if chkBx1.State = cbUnchecked then
            begin                                 // 입찰 계약 (낙찰 시)
               CDSet2.Filter := '     A_END_YN = ''Y'''
                  + ' And A_WIN_VEN_CD = ''' + edVendor_cd.Text + ''''
                  + ' And A_CONT_NO = ''''';
            end
         else                                     // 입찰 -- >  유찰 >>수의계약 (수의계약이므로 낙찰 업체가 없음)BLINK
            CDSet2.Filter := '     A_END_YN = ''''' + ' And A_CONT_NO = ''''';

         CDSet2.Filtered := True;
      end;

   if CDSet2.RecordCount > 0 then
      begin
         if CDSet2.FieldByName('A_CONT_NO').AsString <> '' then
            begin
               ShowMessage('계약번호 '
                  + CDSet2.FieldByName('A_CONT_NO').AsString
                  + '에 이미 계약된 자료입니다');
               CDSet1.Active := False;
               CDSet2.Active := False;
               Exit;
            end;
      end;

   if CDSet1.RecordCount > 0 then
      begin
         case rg4.ItemIndex of
            0: bbtNew_Cont.Visible := True;
            1: bbtNew_Prc.Visible := True;
         end;

         lbNm.Visible := False;
         stCnslt_cnt.Visible := False;
         Label6.Visible := False;
         stCnslt_amt.Visible := False;

         case CDSet2.FieldByName('A_BID_CLS_CD').AsInteger of
            1: CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[3]; // 품목별 비율
            2: CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[5]; // 그룹별 비율
            3: CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[1]; // 품목별 단가
            4: CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[2]; // 그룹별 단가
            5: CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[0]; // 금액 총액
         end;

         if rg4.ItemIndex = 0 then
            begin                                 // 일반계약
               CDS_ContM.Active := False;
               CDS_ContM.Active := True;
               CDS_ContT.Active := False;
               CDS_ContT.Active := True;

               CDS_PrcM.Active := False;
               CDS_PrcT.Active := False;
            end
         else
            begin                                 // 단가계약
               CDS_ContM.Active := False;
               CDS_ContT.Active := False;

               CDS_PrcM.Active := False;
               CDS_PrcM.Active := True;
               CDS_PrcT.Active := False;
               CDS_PrcT.Active := True;
            end;
         // 입찰자료를 move하는 routine

         try
            // 정리 시 는 Ds_change 을 수행하지 않게한다.
            CDS_ContT.DisableControls;
            CDS_PrcT.DisableControls;
            Bid_Move_rtn;
         finally
            CDS_ContT.EnableControls;
            CDS_PrcT.EnableControls;
         end;
      end
   else
      begin
         ShowMessage('입찰 자료가 없습니다, 확인 후 다시 하세요');
         exit;
      end;
end;

procedure TGE3109S0.Bid_Move_rtn;
var
   T_CNT: Integer;
begin
   with CDSet1 do
      begin
         lbNm.Visible := False;
         stCnslt_cnt.Visible := False;
         stCnslt_amt.Caption := FloatToStr(FieldByName('TOT_MONY').AsFloat);
         if FieldByName('NAT_CLS').AsString = '2' then
            begin
               stNatcls.Caption := '외 자'
            end
         else
            begin
               stNatcls.Caption := '내 자';
            end;
      end;

   // 입찰공통 >> 계약/납품 테이블에 SET.
   if rg4.ItemIndex = 0 then
      begin
         with CDSet1 do
            begin
               CDS_ContM.Append;

               CDS_ContM.FieldByName('A_CNSLT_NO').Value // 품의번호
               := FieldByName('CNSLT_NO').AsString;
               CDS_ContM.FieldByName('A_BID_NO').Value // 입찰번호
               := stxType.Caption + ConCatDept(stxDept.Caption)
                  + sedYear.Text + Trim(edtNum.Text);
               CDS_ContM.FieldByName('A_PUTIN_NO').Value // 입고번호
               := '';
               CDS_ContM.FieldByName('A_NAT_YN').Value // 취득구분(국적)
               := FieldByName('NAT_CLS').AsString;

               CDS_ContM.FieldByName('A_CONT_DTE').Value // 계약일자
               := DateToStr(DTP1.Date);
               CDS_ContM.FieldByName('A_VENDOR_CD').Value // 거래처
               := edVendor_cd.Text;
               CDS_ContM.FieldByName('A_CONT_SDTE').Value // 계약시작일
               := DateToStr(DTP2.Date);
               CDS_ContM.FieldByName('A_CONT_EDTE').Value // 계약완료일
               := DateToStr(DTP3.Date);
               // 화폐단위
               CDS_ContM.FieldByName('A_CUR_UNT').Value // 화폐단위
               := IntToStr(combx_Curunt.Items.indexof(combx_Curunt.Text));

               CDS_ContM.FieldByName('A_CONT_MONY').Value // 계약금액
               := FieldByName('TOT_MONY').AsFloat;
               CDS_ContM.FieldByName('A_MTR_CNT').Value // 물품건수
               := 0;
               CDS_ContM.FieldByName('A_OCC_CD').Value // 발주구분
               := '';
               CDS_ContM.FieldByName('A_SEND_END_CD').Value // 납품완료구분
               := '';
               CDS_ContM.FieldByName('A_CONT_CLS').Value // 계약구분(1일반, 2단가)
               := 1;
               CDS_ContM.FieldByName('A_CHRG').Value // 담당
               := s_UserId;
               CDS_ContM.FieldByName('A_ID').Value // ID
               := s_UserId;
               CDS_ContM.FieldByName('A_USER_DATE').Value // USER_DATE
               := DateToStr(DTP4.Date);
               // 품의서 공통
               CDS_M_Cnslt.Active := False;
               with CDS_M_Cnslt do
                  begin
                     parameters.ParamByName('I_CNSLT_CLS').Value := COPY((FieldByName('CNSLT_NO').AsString), 1, 1);
                     parameters.ParamByName('I_DEPT_CD').Value := DeleteBar(COPY((FieldByName('CNSLT_NO').AsString), 2, 5));
                     parameters.ParamByName('I_YR').Value := COPY((FieldByName('CNSLT_NO').AsString), 7, 4);
                     parameters.ParamByName('I_SEQ').Value := StrToIntDef(COPY((FieldByName('CNSLT_NO').AsString), 11, 5), 0);
                  end;
               CDS_M_Cnslt.Active := True;
               CDS_ContM.FieldByName('A_REQ_DEPT_CD').Value
                  := CDS_M_Cnslt.FieldByName('BUY_REQ_DEPT').AsString;
               CDS_ContM.FieldByName('A_EXP_NM').Value // 건명
               := CDS_M_Cnslt.FieldByName('EXP_NM').AsString;
               CnsltEndMtrCnt := CDS_M_Cnslt.FieldByName('MTR_CNT').AsInteger;
               ContEndMtrCnt := CDS_M_Cnslt.FieldByName('CONT_MTR_CNT').AsInteger;
               CDS_M_Cnslt.Active := False;

               CDS_ContM.Post;
            end;

         // 입찰 명세을 >>> 계약납품 명세
         with CDSet2 do
            begin
               T_SUM := 0;

               First;
               while not Eof do
                  begin
                     CDS_ContT.Append;

                     // 일반계약
                     CDS_ContM.Edit;
                     CDS_ContM.FieldByName('A_CONT_WAY_CD').Value // 계약방법
                     := FieldByName('A_BID_CLS_CD').AsString;

                     CDS_ContT.FieldByName('A_LINE_NO').Value // 연번
                     := FieldByName('A_LINE_NO').AsString;

                     CDS_ContT.FieldByName('A_CNSLT_GRP_CD').Value // 구룹
                     := FieldByName('A_BID_GRP_CD').AsString;
                     CDS_ContT.FieldByName('A_ASSET_CLS').Value // 자산구분
                     := FieldByName('A_ASSET_CLS').AsString;
                     CDS_ContT.FieldByName('A_MTR_CD').Value // 물품코드
                     := FieldByName('A_MTR_CD').AsString;
                     CDS_ContT.FieldByName('A_MTR_SUBCD').Value // 부코드
                     := FieldByName('A_MTR_SUBCD').AsString;
                     CDS_ContT.FieldByName('A_CASE_UNT').Value // 포장단위
                     := '';
                     CDS_ContT.FieldByName('A_CONV_QTY').Value // 환산수량
                     := 0;
                     CDS_ContT.FieldByName('A_ACCT_CD').Value // 계정과목
                     := FieldByName('A_ACCT_CD').AsString;
                     CDS_ContT.FieldByName('A_REQ_QTY').Value // 요구수량
                     := 0;
                     CDS_ContT.FieldByName('A_CONT_POINT_QTY').Value // 요구수량
                     := FieldByName('A_QTY').AsFloat;

                     if rg1.ItemIndex = 1 then
                        begin
                           if chkBx1.State = cbUnchecked then
                              begin               // 입찰에서 낙찰 시(낙찰가 set)
                                 CDS_ContT.FieldByName('A_PRC').Value // 단가
                                 := FieldByName('A_WIN_MONY').AsFloat
                                    / FieldByName('A_QTY').AsFloat;
                                 CDS_ContT.FieldByName('A_MONY').Value // 금액
                                 := FieldByName('A_WIN_MONY').AsFloat;
                              end
                           else
                              begin               // 입찰에서 수의 시(종전가 set)
                                 CDS_ContT.FieldByName('A_PRC').Value // 단가
                                 := FieldByName('A_BEF_PRC').AsFloat
                                    / FieldByName('A_QTY').AsFloat;
                                 CDS_ContT.FieldByName('A_MONY').Value // 금액
                                 := FieldByName('A_QTY').AsFloat
                                    * CDS_ContT.FieldByName('A_PRC').AsFloat;
                                 CDS_ContM.FieldByName('A_CONT_WAY_CD').Value // 계약방법
                                 := '5';
                              end;
                        end;

                     // 계약업체 보증금
                     T_SUM := T_SUM
                        + CDS_ContT.FieldByName('A_MONY').AsFloat;
                     CDS_ContT.FieldByName('A_MAKER_CD').Value // 제조회사
                     := '';
                     CDS_ContT.FieldByName('A_PUTIN_SUM_QTY').Value // 입고누적수량
                     := 0;
                     CDS_ContT.FieldByName('A_LST_PUTIN_DTE').Value // 최종 입고일
                     := '';
                     CDS_ContT.FieldByName('A_PUTIN_END_YN').Value // 입고완료여부
                     := '';
                     CDS_ContT.FieldByName('B_MTR_NM_KOR').Value // 물품명
                     := FieldByName('B_MTR_NM_KOR').AsString;
                     CDS_ContT.FieldByName('B_SZ').Value // 규격
                     := FieldByName('B_SZ').AsString;
                     CDS_ContT.FieldByName('B_UNT').Value // 단위
                     := FieldByName('B_UNT').AsString;

                     // 구매요구에서 고정자산관리번호를 가져온다.
                     // 품의서 명세
                     CDS_Cnslt1.Active := False;
                     with CDS_Cnslt1 do
                        begin
                           //ge0_d_01.sql gec_sel_GECNSTDT_01:
                           SQL.Clear;
                           SQL.Text := ' select BUY_REQ_NO,                    '
                              + '        CASE_UNT,                      '
                              + '        CONV_QTY                       '
                              + '   from GECNSTDT                       '
                              + '  Where ASSET_CLS   = :I_ASSET_CLS     '
                              + '    and MTR_CD      = :I_MTR_CD        '
                              + '    and MTR_SUBCD   = :I_MTR_SUBCD     '
                              + '    and CNSLT_CLS   = :I_CNSLT_CLS     '
                              + '    and DEPT_CD     = :I_DEPT_CD       '
                              + '    and YR          = :I_YR            '
                              + '    and SEQ         = :I_SEQ           ';

                           parameters.ParamByName('I_ASSET_CLS').Value := FieldByName('A_ASSET_CLS').AsString;
                           parameters.ParamByName('I_MTR_CD').Value := FieldByName('A_MTR_CD').AsString;
                           parameters.ParamByName('I_MTR_SUBCD').Value := FieldByName('A_MTR_SUBCD').AsString;
                           parameters.ParamByName('I_CNSLT_CLS').Value := COPY((FieldByName('A_CNSLT_NO').AsString), 1, 1);
                           parameters.ParamByName('I_DEPT_CD').Value := DeleteBar(COPY((FieldByName('A_CNSLT_NO').AsString), 2, 5));
                           parameters.ParamByName('I_YR').Value := COPY((FieldByName('A_CNSLT_NO').AsString), 7, 4);
                           parameters.ParamByName('I_SEQ').Value := STrToIntDef(COPY((FieldByName('A_CNSLT_NO').AsString), 11, 5), 0);
                        end;
                     CDS_Cnslt1.Active := True;

                     CDS_Req.Active := False;
                     with CDS_Req do
                        begin
                           parameters.ParamByName('I_BUY_CLS').Value := COPY((CDS_Cnslt1.FieldByName('BUY_REQ_NO').AsString), 1, 1);
                           parameters.ParamByName('I_DEPT_CD').Value := DeleteBar(COPY((CDS_Cnslt1.FieldByName('BUY_REQ_NO').AsString), 2, 5));
                           parameters.ParamByName('I_YR').Value := COPY((CDS_Cnslt1.FieldByName('BUY_REQ_NO').AsString), 7, 4);
                           parameters.ParamByName('I_SEQ').Value := StrToIntDef(COPY((CDS_Cnslt1.FieldByName('BUY_REQ_NO').AsString), 11, 5), 0);
                        end;
                     CDS_Req.Active := True;
                     if CDS_Req.RecordCount <> 0 then
                        begin
                           CDS_ContT.FieldByName('A_FXASSET_MGTNO').Value
                              := CDS_Req.FieldByName('FXASSET_MGTNO').AsString;
                           CDS_ContT.FieldByName('A_ACPTNO').Value // 접수번호
                           := CDS_Req.FieldByName('ACPTNO').AsString;
                        end;
                     CDS_Req.Active := False;
                     CDS_Cnslt1.Active := False;
                     // --------------------------------------------------------
                     CDS_ContT.FieldByName('Stateflag').Value := '';

                     CDS_ContT.Post;
                     Next;
                  end;                            // while end
            end;                                  // if 일반 end
      end;

   // 단가계약 테이블에 SET.
   if rg4.ItemIndex = 1 then
      begin
         with CDSet1 do
            begin
               CDS_PrcM.Append;

               CDS_PrcM.FieldByName('A_CNSLT_NO').Value // 품의번호
               := stxType1.Caption + ConCatDept(stxDept1.Text)
                  + sedYear1.Text + Trim(edtNum1.Text);
               CDS_PrcM.FieldByName('A_BID_NO').Value // 입찰번호
               := '';
               CDS_PrcM.FieldByName('A_CONT_DTE').Value // 계약일자
               := DateToStr(DTP1.Date);
               CDS_PrcM.FieldByName('A_VENDOR_CD').Value // 거래처
               := edVendor_cd.Text;
               CDS_PrcM.FieldByName('A_CONT_SDTE').Value // 계약시작일
               := DateToStr(DTP2.Date);
               CDS_PrcM.FieldByName('A_CONT_EDTE').Value // 계약완료일
               := DateToStr(DTP3.Date);
               CDS_PrcM.FieldByName('A_EXT_EDTE').Value // 연장 계약완료일
               := DateToStr(DTP5.Date);
               // 화폐단위
               CDS_PrcM.FieldByName('A_CUR_UNT').Value // 화폐단위
               := IntToStr(combx_Curunt.Items.indexof(combx_Curunt.Text));

               CDS_PrcM.FieldByName('A_CONT_MONY').Value // 계약금액
               := FieldByName('TOT_MONY').AsFloat;
               //            CDS_PrcM.FieldByName('A_MTR_CNT').Value                             // 물품건수
               //                  := FieldByName('MTR_CNT').AsInteger;
               CDS_PrcM.FieldByName('A_CHRG').Value // 담당
               := s_UserId;
               CDS_PrcM.FieldByName('A_ID').Value // ID
               := s_UserId;
               CDS_PrcM.FieldByName('A_USER_DATE').Value // USER_DATE
               := DateToStr(DTP4.Date);
               // 품의서공통
               CDS_M_Cnslt.Active := False;
               with CDS_M_Cnslt do
                  begin
                     parameters.ParamByName('I_CNSLT_CLS').Value := COPY((FieldByName('CNSLT_NO').AsString), 1, 1);
                     parameters.ParamByName('I_DEPT_CD').Value := DeleteBar(COPY((FieldByName('CNSLT_NO').AsString), 2, 5));
                     parameters.ParamByName('I_YR').Value := COPY((FieldByName('CNSLT_NO').AsString), 7, 4);
                     parameters.ParamByName('I_SEQ').Value := StrToIntDef(COPY((FieldByName('CNSLT_NO').AsString), 11, 5), 0);
                  end;
               CDS_M_Cnslt.Active := True;
               CDS_PrcM.FieldByName('A_EXP_NM').Value := CDS_M_Cnslt.FieldByName('EXP_NM').AsString;
               CDS_PrcM.FieldByName('A_REQ_DEPT_CD').Value
                  := CDS_M_Cnslt.FieldByName('BUY_REQ_DEPT').AsString;
               CnsltEndMtrCnt := CDS_M_Cnslt.FieldByName('MTR_CNT').AsInteger;
               ContEndMtrCnt := CDS_M_Cnslt.FieldByName('CONT_MTR_CNT').AsInteger;
               CDS_M_Cnslt.Active := False;

               CDS_PrcM.Post;
            end;

         // 입찰 명세을 >>> 단가 명세
         with CDSet2 do
            begin
               T_CNT := 0;
               T_SUM := 0;
               First;
               while not Eof do
                  begin
                     CDS_PrcT.Append;

                     // 단가계약
                     CDS_PrcT.FieldByName('A_LINE_NO').Value // 연번
                     := FieldByName('A_LINE_NO').AsInteger;
                     CDS_PrcT.FieldByName('A_CONT_WAY_CD').Value // 계약방법
                     := FieldByName('A_BID_CLS_CD').AsString;
                     CDS_PrcT.FieldByName('A_CNSLT_GRP_CD').Value // 구룹
                     := FieldByName('A_BID_GRP_CD').AsString;
                     CDS_PrcT.FieldByName('A_ASSET_CLS').Value // 자산구분
                     := FieldByName('A_ASSET_CLS').AsString;
                     CDS_PrcT.FieldByName('A_MTR_CD').Value // 물품코드
                     := FieldByName('A_MTR_CD').AsString;
                     CDS_PrcT.FieldByName('A_MTR_SUBCD').Value // 부코드
                     := FieldByName('A_MTR_SUBCD').AsString;
                     CDS_PrcT.FieldByName('A_ACCT_CD').Value // 계정과목
                     := FieldByName('B_ACCT_CD').AsString;
                     CDS_PrcT.FieldByName('A_REQ_QTY').Value // 요구수량
                     := FieldByName('A_QTY').AsFloat;
                     CDS_PrcT.FieldByName('A_CONT_QTY').Value // 요구수량
                     := FieldByName('A_QTY').AsFloat;

                     // 품의서 명세을 읽어서 구매요구번호를 가져와서 SET
                     CDS_Cnslt1.Active := False;
                     with CDS_Cnslt1 do
                        begin
                           //ge0_d_01.sql gec_sel_GECNSTDT_01:
                           SQL.Clear;
                           SQL.Text := ' select BUY_REQ_NO,                    '
                              + '        CASE_UNT,                      '
                              + '        CONV_QTY                       '
                              + '   from GECNSTDT                       '
                              + '  Where ASSET_CLS   = :I_ASSET_CLS     '
                              + '    and MTR_CD      = :I_MTR_CD        '
                              + '    and MTR_SUBCD   = :I_MTR_SUBCD     '
                              + '    and CNSLT_CLS   = :I_CNSLT_CLS     '
                              + '    and DEPT_CD     = :I_DEPT_CD       '
                              + '    and YR          = :I_YR            '
                              + '    and SEQ         = :I_SEQ           ';
                           parameters.ParamByName('I_ASSET_CLS').Value := FieldByName('A_ASSET_CLS').AsString;
                           parameters.ParamByName('I_MTR_CD').Value := FieldByName('A_MTR_CD').AsString;
                           parameters.ParamByName('I_MTR_SUBCD').Value := FieldByName('A_MTR_SUBCD').AsString;
                           parameters.ParamByName('I_CNSLT_CLS').Value := COPY((FieldByName('A_CNSLT_NO').AsString), 1, 1);
                           parameters.ParamByName('I_DEPT_CD').Value := DeleteBar(COPY((FieldByName('A_CNSLT_NO').AsString), 2, 5));
                           parameters.ParamByName('I_YR').Value := COPY((FieldByName('A_CNSLT_NO').AsString), 7, 4);
                           parameters.ParamByName('I_SEQ').Value := StrToIntDef(COPY((FieldByName('A_CNSLT_NO').AsString), 11, 5), 0);
                        end;
                     CDS_Cnslt1.Active := True;
                     CDS_PrcT.FieldByName('A_BUY_REQ_NO').Value
                        := CDS_Cnslt1.FieldByName('BUY_REQ_NO').AsString;
                     CDS_PrcT.FieldByName('A_CASE_UNT').Value // 포장단위
                     := CDS_Cnslt1.FieldByName('CASE_UNT').AsString;
                     CDS_PrcT.FieldByName('A_CONV_QTY').Value // 환산수량
                     := CDS_Cnslt1.FieldByName('CONV_QTY').AsString;

                     CDS_Cnslt1.Active := False;

                     if rg1.ItemIndex = 1 then
                        begin
                           if chkBx1.State = cbUnchecked then
                              begin               // 입찰에서 낙찰 시(낙찰가 set)
                                 CDS_PrcT.FieldByName('A_PRC').Value // 단가
                                 := FieldByName('A_WIN_MONY').AsFloat
                                    / FieldByName('A_QTY').AsFloat;
                                 CDS_PrcT.FieldByName('A_CONT_MONY').Value // 금액
                                 := FieldByName('A_WIN_MONY').AsFloat;
                              end
                           else
                              begin               // 입찰에서 수의 시(종전가 set)
                                 CDS_PrcT.FieldByName('A_PRC').Value // 단가
                                 := FieldByName('A_BEF_PRC').AsFloat
                                    / FieldByName('A_QTY').AsFloat;
                                 CDS_PrcT.FieldByName('A_CONT_MONY').Value // 금액
                                 := FieldByName('A_QTY').AsFloat
                                    * CDS_ContT.FieldByName('A_PRC').AsFloat;
                                 CDS_PrcT.FieldByName('A_CONT_WAY_CD').Value // 계약방법
                                 := '5';
                              end;
                        end;

                     // 계약업체 보증금
                     T_SUM := T_SUM
                        + CDS_PrcT.FieldByName('A_CONT_MONY').AsFloat;
                     //               CDS_PrcT.FieldByName('A_MAKER_CD').Value                         // 제조회사
                     //                     := FieldByName('B_MAKER_CD').AsString;
                     CDS_PrcT.FieldByName('B_MTR_NM_KOR').Value // 물품명
                     := FieldByName('B_MTR_NM_KOR').AsString;
                     CDS_PrcT.FieldByName('B_SZ').Value // 규격
                     := FieldByName('B_SZ').AsString;
                     CDS_PrcT.FieldByName('B_UNT').Value // 단위
                     := FieldByName('B_UNT').AsString;
                     CDS_PrcT.FieldByName('Stateflag').Value := '';

                     INC(T_CNT);

                     CDS_PrcT.Post;
                     Next;
                  end;                            // while end
            end;                                  // if 단가 end
         CDS_PrcM.Edit;
         CDS_PrcM.FieldByName('A_MTR_CNT').Value := T_CNT; // 물품건수
         CDS_PrcM.Post;
      end;
   // 계약보증금
   if rg4.ItemIndex = 1 then                      //단가계약 시
      st18.Caption := format('%7.0n', [(T_SUM * 0.1) / 5])
   else
      if rg4.ItemIndex = 0 then                   //일반계약 시
      st18.Caption := format('%7.0n', [T_SUM * 0.1]);
end;

procedure TGE3109S0.rg4Click(Sender: TObject);
begin
   dbgd1.DataSource.DataSet.Close;
   dbgd1.DataSource.DataSet.Close;

   dbgd1.Visible := (rg4.ItemIndex = 0);          // 일반계약 Gride
   bbtNew_Cont.Visible := False;                  // 일반계약 추가
   bbtSave_Cont.Visible := False;                 // 일반계약 저장
   bbtDelete_Cont.Visible := False;               // 일반계약 삭제
   stCont_amt.Visible := False;
   stCont_cnt.Visible := False;
   DBNavi_ContT.Visible := False;                 // 일반계약 네비게이터

   lbContWayCd.Visible := False;
   lbLastDay.Visible := False;

   dbgd2.Visible := (rg4.ItemIndex = 1);          // 단가계약 Gride
   bbtNew_Prc.Visible := False;                   // 단가계약 추가
   bbtSave_Prc.Visible := False;                  // 단가계약 저장
   bbtDelete_Prc.Visible := False;                // 단가계약 삭제
   stPrc_amt.Visible := False;
   stPrc_cnt.Visible := False;
   DBNavi_PrcT.Visible := False;                  // 단가계약 네비게이터
   gbx5.Visible := False;
   stxPrc.Visible := False;

   {LCN
     if rg4.ItemIndex = 0 then begin   // 일반계약
       dbgd1.Visible          := True;  // 일반계약 Gride
       bbtNew_Cont.Visible    := True;  // 일반계약 추가
       bbtSave_Cont.Visible   := True;  // 일반계약 저장
       bbtDelete_Cont.Visible := True;  // 일반계약 삭제
       stCont_amt.Visible     := True;
       stCont_cnt.Visible     := True;
       DBNavi_ContT.Visible   := True;  // 일반계약 네비게이터
       lbContWayCd.Visible    := True;
       lbLastDay.Visible      := True;

       dbgd1.PopupMenu        := PopupMenu1;

       dbgd2.Visible          := False; // 단가계약 Gride
       bbtNew_Prc.Visible     := False; // 단가계약 추가
       bbtSave_Prc.Visible    := False; // 단가계약 저장
       bbtDelete_Prc.Visible  := False; // 단가계약 삭제
       stPrc_amt.Visible      := False;
       stPrc_cnt.Visible      := False;
       DBNavi_PrcT.Visible    := False; // 단가계약 네비게이터
       gbx5.Visible           := False;
       stxPrc.Visible         := False;
     end
     else begin   // 단가계약
       dbgd2.Visible          := True;  // 단가계약 Gride
       bbtNew_Prc.Visible     := True;  // 단가계약 추가
       bbtSave_Prc.Visible    := True;  // 단가계약 저장
       bbtDelete_Prc.Visible  := True;  // 단가계약 삭제
       stPrc_amt.Visible      := True;
       stPrc_cnt.Visible      := True;
       DBNavi_PrcT.Visible    := True;  // 단가계약 네비게이터
       gbx5.Visible           := True;  // 낙찰 단가 합
       stxPrc.Visible         := True;  // 단가 합

       dbgd2.PopupMenu        := PopupMenu1;

       dbgd1.Visible          := False; // 일반계약 Gride
       bbtNew_Cont.Visible    := False; // 일반계약 추가
       bbtSave_Cont.Visible   := False; // 일반계약 저장
       bbtDelete_Cont.Visible := False; // 일반계약 삭제
       stCont_amt.Visible     := False;
       stCont_cnt.Visible     := False;
       DBNavi_ContT.Visible   := False; // 일반계약 네비게이터

       lbContWayCd.Visible    := False;
       lbLastDay.Visible      := False;
     end;
     }
end;

procedure TGE3109S0.FormCreate(Sender: TObject);
begin

   //   St_Dept_cd := gsPU;
   //stxDept1.Text := gsPU;
   //stxDept2.Text := gsPU;                           // 구매과
   //2016.02.11 구매과가 원무팀(22BB)로 사용하다 총무과(22BA)에서도 사용하기 위해
   St_Dept_cd := s_DeptCD;
   stxDept1.Text := s_DeptCD;
   stxDept2.Text := s_DeptCD;

   DTP1.Date := Date;
   DTP2.Date := Date;
   DTP3.Date := Date + 7;            //2020.04.10 세미샘 요청 : 계약 납기일은 현재일자 + 7일로 설정되도록 ~
   DTP4.Date := Date;                             //user_date
   DTP5.Date := Date;

   // 품의번호의 년도를 SET한다.
   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));
   sedYear1.Value := StrToInt(FormatDateTime('YYYY', Date));
   sedYear2.Value := StrToInt(FormatDateTime('YYYY', Date));

   // 화폐단위을 가져오는 rtn
   with DM0 do
      begin
         with CDS157 do
            //if not(Active) then
            begin
               parameters.ParamByName('I_CODEGUBN').Value := '157';
               Open;
               First;
               combx_Curunt.Clear;
               while not EOF do
                  begin
                     combx_Curunt.Items.Add(FieldbyName('CODNAME').AsString);

                     Next;
                  end;
               combx_Curunt.ItemIndex := 0;       //.Text := combx_Curunt.Items[0];
            end;
      end;

   with DM0 do
      begin
         CDS156.Active := False;
         CDS156.parameters.ParamByName('I_CODEGUBN').Value := '156';
         CDS156.Active := True;

         CDS156.First;
         while not CDS156.EOF do
            begin
               CbbBx1ContWayCd.Items.Add(CDS156.FieldbyName('CODNAME').AsString);

               CDS156.Next;
            end;
         CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[4];
      end;

   with CDS_Cnslt1 do
      begin
         //ge0_d_01.sql gec_sel_GECNSTDT_01:
         SQL.Clear;
         SQL.Text := ' select BUY_REQ_NO,                    '
            + '        CASE_UNT,                      '
            + '        CONV_QTY                       '
            + '   from GECNSTDT                       '
            + '  Where ASSET_CLS   = :I_ASSET_CLS     '
            + '    and MTR_CD      = :I_MTR_CD        '
            + '    and MTR_SUBCD   = :I_MTR_SUBCD     '
            + '    and CNSLT_CLS   = :I_CNSLT_CLS     '
            + '    and DEPT_CD     = :I_DEPT_CD       '
            + '    and YR          = :I_YR            '
            + '    and SEQ         = :I_SEQ           ';
      end;

   with CDS_Req do
      begin
         //ge0_d_01.sql geb_sel_GEBRDEST_02:
         SQL.Clear;
         SQL.Text := ' select A.FXASSET_MGTNO  FXASSET_MGTNO, '
            + '        B.ACPTNO         ACPTNO         '
            + '   from GEBRDEST A, GEBRCMST B          '
            + '  where A.BUY_CLS    = B.BUY_CLS        '
            + '    and A.DEPT_CD    = B.DEPT_CD        '
            + '    and A.YR         = B.YR             '
            + '    and A.SEQ        = B.SEQ            '
            + '    and A.ASSET_CLS  = :I_ASSET_CLS     '
            + '    and A.MTR_CD     = :I_MTR_CD        '
            + '    and A.MTR_SUBCD  = :I_MTR_SUBCD     '
            + '    and A.BUY_CLS    = :I_BUY_CLS       '
            + '    and A.DEPT_CD    = :I_DEPT_CD       '
            + '    and A.YR         = :I_YR            '
            + '    and A.SEQ        = :I_SEQ           ';
      end;

   with CDS_Mtr do
      begin
         //ge0_d_01.sql gem_sel_GEMTCDIT_11:
         SQL.Clear;
         SQL.Text := ' select ASSET_CLS,                    '
            + '        MTR_CD,                       '
            + '        MTR_SUBCD,                    '
            + '        MGT_DEPT,                     '
            + '        ACCT_CD,                      '
            + '        MTR_FRCT_CLS,                 '
            + '        DRUG_MGT_CLS,                 '
            + '        EDI_NO,                       '
            + '        INS_CLS,                      '
            + '        FEECD,                        '
            + '        SUGA_DTE,                     '
            + '        FRM_CLS,                      '
            + '        DRUG_CLS,                     '
            + '        VENDOR_CD,                    '
            + '        MAKER_CD,                     '
            + '        MTR_NM_KOR,                   '
            + '        MTR_NM_ENG2,                  '
            + '        MTR_NM_ENG1,                  '
            + '        SZ,                           '
            + '        UNT,                          '
            + '        CASE_UNT,                     '
            + '        CONV_QTY,                     '
            + '        DCMAL_YN,                     '
            + '        LST_PRC,                      '
            + '        LST_CONT_DTE,                 '
            + '        LAST_CONT_EDTE,               '
            + '        PRC_CONT_YN,                  '
            + '        BUY_REQ_YN,                   '
            + '        INP_LIST_CD,                  '
            + '        SELF_PROD_CD,                 '
            + '        PUBL_EFT,                     '
            + '        SNUH_EFT,                     '
            + '        USE_DEPT_STCK_FLG,            '
            + '        EQUIP_MGTNO,                  '
            + '        POSI_CD,                      '
            + '        CHK_YN,                       '
            + '        SUGA_CONF_FLAG,               '
            + '        MGT_CLS,                      '
            + '        KIND,                         '
            + '        SAVE_CLS,                     '
            + '        REQ_PERS_NO                   '
            + '   from GEMTCDIT                      '
            + '  Where ASSET_CLS  = :I_ASSET_CLS     '
            + '    and MTR_CD     = :I_MTR_CD        '
            + '    and MTR_SUBCD  = :I_MTR_SUBCD     '
            + '    and BUY_REQ_YN = ''Y''            ';
      end;

   with CDS_AcptDte do
      begin
         //ge0_d_01.sql gec_sel_GECDCMNT_08:
         SQL.Clear;
         SQL.Text := ' Select Max(ACPT_DTE) MaxAcptDte              '
            + '  From   GECDDETT A, GEBRCMST B               '
            + '  Where  A.ACPTNO       = B.ACPTNO            '
            + '  And    A.CONT_SEND_CD = :I_CONT_SEND_CD     '
            + '  And    A.DEPT_CD      = :I_DEPT_CD          '
            + '  And    A.YR           = :I_YR               '
            + '  And    A.SEQ          = :I_SEQ              ';
      end;

   (*품의서공통*)
   with CDS_M_Cnslt do
      begin
         //ge0_d_01.sql gec_sel_GECNSTCT_05:
         SQL.Clear;
         SQL.Text := ' select CNSLT_CLS||''-''||DEPT_CD||''-''||YR||''-''||convert(varchar,SEQ) CNSLT_NO, '
            + '        CNSLT_CLS,                                                            '
            + '        DEPT_CD,                                                              '
            + '        YR,                                                                   '
            + '        SEQ,                                                                  '
            + '        OCC_WRK_DTE,                                                          '
            + '        EXP_NM,                                                               '
            + '        PURPOSE,                                                              '
            + '        REM,                                                                  '
            + '        BUY_REQ_CLS,                                                          '
            + '        CONT_WAY_CD,                                                          '
            + '        NAT_CLS,                                                              '
            + '        TOT_MONY,                                                             '
            + '        MTR_CNT,                                                              '
            + '        CONT_END_CLS,                                                         '
            + '        CNSLT_REG_CLS,                                                        '
            + '        CONT_MTR_CNT,                                                         '
            + '        BUY_REQ_DEPT,                                                         '
            + '        ID,                                                                   '
            + '        USER_DATE                                                             '
            + '  from GECNSTCT                                                               '
            + ' where CNSLT_CLS = :I_CNSLT_CLS                                               '
            + '   and DEPT_CD   = :I_DEPT_CD                                                 '
            + '   and YR        = :I_YR                                                      '
            + '   and SEQ       = :I_SEQ                                                     ';
      end;

   (*계약/납품지시공통*)
   with CDS_ContM do
      begin
         //ge0_d_01.sql gec_sel_GECDCMNT_06:
         SQL.Clear;
         SQL.Text := ' select                                                   '
            + '      A.CONT_SEND_CD    A_CONT_SEND_CD,                   '
            + '      A.DEPT_CD         A_DEPT_CD,                        '
            + '      A.YR              A_YR,                             '
            + '      A.SEQ             A_SEQ,                            '
            + '      A.REQ_DEPT_CD     A_REQ_DEPT_CD,                    '
            + '      A.CNSLT_NO        A_CNSLT_NO,                       '
            + '      A.BID_NO          A_BID_NO,                         '
            + '      A.PUTIN_NO        A_PUTIN_NO,                       '
            + '      A.NAT_YN          A_NAT_YN,                         '
            + '      A.CONT_DTE        A_CONT_DTE,                       '
            + '      A.VENDOR_CD       A_VENDOR_CD,                      '
            + '      A.CONT_WAY_CD     A_CONT_WAY_CD,                    '
            + '      A.CONT_SDTE       A_CONT_SDTE,                      '
            + '      A.CONT_EDTE       A_CONT_EDTE,                      '
            + '      A.CUR_UNT         A_CUR_UNT,                        '
            + '      A.CONT_MONY       A_CONT_MONY,                      '
            + '      A.MTR_CNT         A_MTR_CNT,                        '
            + '      A.EXP_NM          A_EXP_NM,                         '
            + '      A.OCC_CD          A_OCC_CD,                         '
            + '      A.SEND_END_CD     A_SEND_END_CD,                    '
            + '      A.CONT_CLS        A_CONT_CLS,                       '
            + '      A.CONT_EVI_MONY   A_CONT_EVI_MONY,                  '
            + '      A.CASH_CD         A_CASH_CD,                        '
            + '      A.REFUND_YN       A_REFUND_YN,                      '
            + '      A.CHRG            A_CHRG,                           '
            + '      A.ID              A_ID,                             '
            + '      A.USER_DATE       A_USER_DATE,                      '
            + '      B.VENDOR_NM       B_VENDOR_NM                       '
            + ' from GECDCMNT A, GEVNDIFT B                              '
            + ' Where A.VENDOR_CD    *= B.VENDOR_CD                      '
            + '   And A.CONT_SEND_CD = :I_CONT_SEND_CD                   '
            + '   And A.DEPT_CD      = :I_DEPT_CD                        '
            + '   And A.YR           = :I_YR                             '
            + '   And A.SEQ          = :I_SEQ                            ';
      end;
   (*계약/납품지시명세*)
   with CDS_ContT do
      begin
         //ge0_d_01.sql  gec_sel_GECDDETT_04:
         SQL.Clear;
         SQL.Text := ' select                                                   '
            + '      A.CONT_SEND_CD             A_CONT_SEND_CD,          '
            + '      A.DEPT_CD                  A_DEPT_CD,               '
            + '      A.YR                       A_YR,                    '
            + '      A.SEQ                      A_SEQ,                   '
            + '      A.LINE_NO                  A_LINE_NO,               '
            + '      A.ASSET_CLS                A_ASSET_CLS,             '
            + '      A.MTR_CD                   A_MTR_CD,                '
            + '      A.MTR_SUBCD                A_MTR_SUBCD,             '
            + '      A.CASE_UNT                 A_CASE_UNT,              '
            + '      A.CONV_QTY                 A_CONV_QTY,              '
            + '      A.ACCT_CD                  A_ACCT_CD,               '
            + '      A.REQ_QTY                  A_REQ_QTY,               '
            + '      A.CONT_POINT_QTY           A_CONT_POINT_QTY,        '
            + '      A.PRC                      A_PRC,                   '
            + '      A.MONY                     A_MONY,                  '
            + '      A.MAKER_CD                 A_MAKER_CD,              '
            + '      A.CNSLT_GRP_CD             A_CNSLT_GRP_CD,          '
            + '      A.PUTIN_SUM_QTY            A_PUTIN_SUM_QTY,         '
            + '      A.LST_PUTIN_DTE            A_LST_PUTIN_DTE,         '
            + '      A.PUTIN_END_YN             A_PUTIN_END_YN,          '
            + '      A.ACPTNO                   A_ACPTNO,                '
            + '      A.FXASSET_MGTNO            A_FXASSET_MGTNO,         '
            + '      B.MTR_NM_KOR               B_MTR_NM_KOR,            '
            + '      B.SZ                       B_SZ,                    '
            + '      B.UNT                      B_UNT,                   '
            + '      convert(varchar,'''')      Stateflag,               '
            + '      convert(varchar,'''')      A_CONT_NO,               '
            + '      convert(varchar,'''')      D_BUD_AGRE_NO            '
            + ' from GECDDETT A, GEMTCDIT B                              '
            + ' Where A.ASSET_CLS  = B.ASSET_CLS                         '
            + '   And A.MTR_CD     = B.MTR_CD                            '
            + '   And A.MTR_SUBCD  = B.MTR_SUBCD                         '
            + '   and B.BUY_REQ_YN = ''Y''                               '
            + '   And CONT_SEND_CD = :I_CONT_SEND_CD                     '
            + '   And DEPT_CD      = :I_DEPT_CD                          '
            + '   And YR           = :I_YR                               '
            + '   And SEQ          = :I_SEQ                              ';
      end;

   (*단가계약공통*)
   with CDS_PrcM do
      begin
         //ge0_d_01.sql geu_sel_GEUNCNCT_03:
         SQL.Clear;
         SQL.Text := ' SELECT                                           '
            + '          A.PRC_CONT_CLS         A_PRC_CONT_CLS   '
            + '        , A.DEPT_CD              A_DEPT_CD        '
            + '        , A.YR                   A_YR             '
            + '        , A.SEQ                  A_SEQ            '
            + '        , A.CNSLT_NO             A_CNSLT_NO       '
            + '        , A.CONT_DTE             A_CONT_DTE       '
            + '        , A.REQ_DEPT_CD          A_REQ_DEPT_CD    '
            + '        , A.VENDOR_CD            A_VENDOR_CD      '
            + '        , A.CONT_SDTE            A_CONT_SDTE      '
            + '        , A.CONT_EDTE            A_CONT_EDTE      '
            + '        , A.EXT_EDTE             A_EXT_EDTE       '
            + '        , A.CUR_UNT              A_CUR_UNT        '
            + '        , A.CONT_MONY            A_CONT_MONY      '
            + '        , A.MTR_CNT              A_MTR_CNT        '
            + '        , A.EXP_NM               A_EXP_NM         '
            + '        , A.BID_NO               A_BID_NO         '
            + '        , A.CONT_EVI_MONY        A_CONT_EVI_MONY  '
            + '        , A.CASH_CD              A_CASH_CD        '
            + '        , A.REFUND_YN            A_REFUND_YN      '
            + '        , A.CHRG                 A_CHRG           '
            + '        , A.ETC_CORR             A_ETC_CORR       '
            + '        , A.ID                   A_ID             '
            + '        , A.USER_DATE            A_USER_DATE      '
            + '        , B.VENDOR_NM            B_VENDOR_NM      '
            + ' FROM    GEUNCNCT  A                              '
            + '        ,GEVNDIFT  B                              '
            + ' WHERE   A.VENDOR_CD     *= B.VENDOR_CD           '
            + ' AND     A.PRC_CONT_CLS   = :I_PRC_CONT_CLS       '
            + ' AND     A.DEPT_CD        = :I_DEPT_CD            '
            + ' AND     A.YR             = :I_YR                 '
            + ' AND     A.SEQ            = :I_SEQ                ';

      end;

   (*단가계약명세*)
   with CDS_PrcT do
      begin
         //ge0_d_01.sql geu_sel_GEUNCNDT_01:
         SQL.Clear;
         SQL.Text := ' select A.PRC_CONT_CLS        A_PRC_CONT_CLS,     '
            + '        A.DEPT_CD             A_DEPT_CD,          '
            + '        A.YR                  A_YR,               '
            + '        A.SEQ                 A_SEQ,              '
            + '        A.LINE_NO             A_LINE_NO,          '
            + '        A.CONT_WAY_CD         A_CONT_WAY_CD,      '
            + '        A.CNSLT_GRP_CD        A_CNSLT_GRP_CD,     '
            + '        A.ASSET_CLS           A_ASSET_CLS,        '
            + '        A.MTR_CD              A_MTR_CD,           '
            + '        A.MTR_SUBCD           A_MTR_SUBCD,        '
            + '        A.CASE_UNT            A_CASE_UNT,         '
            + '        A.CONV_QTY            A_CONV_QTY,         '
            + '        A.ACCT_CD             A_ACCT_CD,          '
            + '        A.CONT_DTE            A_CONT_DTE,         '
            + '        A.REQ_QTY             A_REQ_QTY,          '
            + '        A.CONT_QTY            A_CONT_QTY,         '
            + '        A.PRC                 A_PRC,              '
            + '        A.CONT_MONY           A_CONT_MONY,        '
            + '        A.MAKER_CD            A_MAKER_CD,         '
            + '        A.BUY_REQ_NO          A_BUY_REQ_NO,       '
            + '        B.MTR_NM_KOR          B_MTR_NM_KOR,       '
            + '        B.SZ                  B_SZ,               '
            + '        B.UNT                 B_UNT,              '
            + '        convert(varchar,'''') Stateflag,          '
            + '        convert(varchar,'''') END_YN,             '
            + '        convert(varchar,'''') A_CONT_NO           '
            + ' from   GEUNCNDT A, GEMTCDIT B                    '
            + ' Where  A.ASSET_CLS       = B.ASSET_CLS           '
            + ' And    A.MTR_CD          = B.MTR_CD              '
            + ' And    A.MTR_SUBCD       = B.MTR_SUBCD           '
            + ' and    B.BUY_REQ_YN      = ''Y''                 '
            + ' And    A.PRC_CONT_CLS    = :I_PRC_CONT_CLS       '
            + ' and    A.DEPT_CD         = :I_DEPT_CD            '
            + ' and    A.YR              = :I_YR                 '
            + ' and    A.SEQ             = :I_SEQ                ';

      end;
end;

procedure TGE3109S0.spbVend1Click(Sender: TObject);
begin
   if Trim(edVendor_cd.Text) = '' then
      Exit;
   // 거래처코드 조회
   with CDS_Vend do
      begin
         Active := False;
         //ge0_d_01.sql gev_sel_GEVNDIFT_01:
         SQL.Clear;
         SQL.Text := ' select                   '
            + '        VENDOR_CD,               '
            + '        VENDOR_NM,               '
            + '        REG_DEPT_CD,             '
            + '        REG_USR,                 '
            + '        REGDTE,                  '
            + '        ISNULL(RTRIM(VALID),''N'')  VALID,  '
            + '        BIZSNO,                  '
            + '        PRESI,                   '
            + '        ADDR,                    '
            + '        ZIPCODE,                 '
            + '        PHONE1,                  '
            + '        PHONE2,                  '
            + '        FAX1,                    '
            + '        FAX2,                    '
            + '        BIZ_CLS,                 '
            + '        BIZ_TYPE,                '
            + '        EMAIL,                   '
            + '        ISNULL(RTRIM(VENDOR_CLS_CD),''N'')  VENDOR_CLS_CD, '
            + '        CHK1_YN,                 '
            + '        CHK2_YN,                 '
            + '        ACCNO,                   '
            + '        BNK_CD,                  '
            + '        SVG_OWNR,                '
            + '        OLD_VENDOR_CD            '
            + '   from GEVNDIFT                 '
            + '  where VENDOR_CD = :I_VENDOR_CD ';

         parameters.ParamByName('I_VENDOR_CD').Value := edVendor_cd.Text;
         Active := True;

         if RecordCount <> 0 then
            begin
               if (Trim(CDS_Vend.FieldByName('VALID').AsString) = 'N') then
               //if ((Trim(CDS_Vend.FieldByName('VALID').AsString) = 'N') or
               //    (Trim(CDS_Vend.FieldByName('VENDOR_CLS_CD').AsString) = 'Y')) then
                  begin
                     ShowMessage('이 거래처코드는 중지, 변경 되었습니다.!!');
                     edVendor_cd.Clear;
                     edVendor_nm.Clear;
                  end
               else
                  edVendor_nm.Text := FieldByName('VENDOR_NM').AsString;
                  //edVendor_cd.SetFocus;
            end
         else
            begin
               ShowMessage('입력 하신 거래처코드에 자료가 존재하지 않습니다!!');
               edVendor_cd.SetFocus;
            end;
end;                                        // cds_vend end
end;

procedure TGE3109S0.spbChangeClick(Sender: TObject);
begin
   if gbx1.Visible = True then                    // 품의번호 조회 시 >>> 입찰로
      begin
         gbx1.Visible := False;
         bbtSearch1.Visible := False;
         gbx2.Visible := True;
         bbtSearch.Visible := True;

         rg1.ItemIndex := 1;                      // 입찰 set
      end
   else
      if gbx2.Visible = True then                 // 입찰번호 조회 시 >>> 품의로
      begin
         gbx1.Visible := True;
         bbtSearch1.Visible := True;
         gbx2.Visible := False;
         bbtSearch.Visible := False;

         rg1.ItemIndex := 0;                      // 품의 set
      end;
end;

procedure TGE3109S0.dbgd2EditButtonClick(Sender: TObject);
begin
   if CDS_PrcT.Active then
      begin
         with CDS_PrcT do
            begin
               if (FieldByName('StateFlag').Value = 'Y') or
                  (FieldByName('StateFlag').Value = 'y') then
                  begin
                     Edit;
                     FieldByName('StateFlag').Value := '';
                  end
               else
                  if Trim(FieldByName('StateFlag').Value) = '' then
                  begin
                     Edit;
                     FieldByName('StateFlag').Value := 'Y';
                  end;
            end;                                  // with end
      end;
end;

procedure TGE3109S0.dbgd1EditButtonClick(Sender: TObject);
begin
   if CDS_ContT.Active then
      begin
         with CDS_ContT do
            begin
               if (FieldByName('StateFlag').Value = 'Y') or
                  (FieldByName('StateFlag').Value = 'y') then
                  begin
                     Edit;
                     FieldByName('StateFlag').Value := '';
                     Post;
                  end
               else
                  if (Trim(FieldByName('StateFlag').Value) = 'N') or (Trim(FieldByName('StateFlag').Value) = '') then
                  begin
                     Edit;
                     FieldByName('StateFlag').Value := 'Y';
                     Post;
                  end;
            end;                                  // with end
      end;
end;

procedure TGE3109S0.DBSumList1SumListChanged(Sender: TObject);
begin
   if CDS_ContT.Active then
      begin
         // 합계금액
         stCont_amt.Caption := format('%7.0n', [DBSumList1.SumCollection.items[0].SumValue]);
         stCont_cnt.Caption := IntToStr(CDS_ContT.RecordCount);
      end;
end;

procedure TGE3109S0.DBSumList2SumListChanged(Sender: TObject);
begin
   if CDS_PrcT.Active then
      begin
         // 합계금액
         stPrc_amt.Caption := format('%7.0n', [DBSumList2.SumCollection.items[0].SumValue]);
         tPrc_amt := FormatFloat('###0', DBSumList2.SumCollection.items[0].SumValue);

         stPrc_cnt.Caption := IntToStr(CDS_PrcT.RecordCount);
      end;
end;

procedure TGE3109S0.DBSumList3SumListChanged(Sender: TObject);
begin
   if CDS_PrcT.Active then
      begin
         stxPrc.Caption := format('%7.0n', [DBSumList3.SumCollection.items[0].SumValue]);
         tPrc_prc := FormatFloat('###0', DBSumList3.SumCollection.items[0].SumValue);
      end;

end;

procedure TGE3109S0.bbtSearch2Click(Sender: TObject);
var
   cur_idx: Integer;
begin

   spb1.Visible := True;
   spb0.Visible := False;

   // 품의건수, 금액 Clear
   edtNum1.Text := '0';                           //LCN  품의번호 0으로 설정
   lbNm.Visible := False;
   stCnslt_cnt.Visible := False;
   Label6.Visible := False;
   stCnslt_amt.Visible := False;
   ///////////////////////////////////////////////////////////////////////////
   case rg4.ItemIndex of
      0:
         begin                                    // 일반계약 조회

            CDS_ContM.Active := False;
            with CDS_ContM do
               begin
                  parameters.ParamByName('I_CONT_SEND_CD').Value := stxType2.Caption;
                  parameters.ParamByName('I_DEPT_CD').Value := stxDept2.Text;
                  parameters.ParamByName('I_YR').Value := sedYear2.Text;
                  parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum2.Text, 0);
               end;
            CDS_ContM.Active := True;

            CDS_ContT.Active := False;
            with CDS_ContT do
               begin
                  parameters.ParamByName('I_CONT_SEND_CD').Value := stxType2.Caption;
                  parameters.ParamByName('I_DEPT_CD').Value := stxDept2.Text;
                  parameters.ParamByName('I_YR').Value := sedYear2.Text;
                  parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum2.Text, 0);
               end;
            CDS_ContT.Active := True;

            setButton_Status;                     //하단작업버튼 표시 설정

            if (CDS_ContM.RecordCount = 0) or (CDS_ContT.RecordCount = 0) then
               begin
                  ShowMessage('일반계약에 자료가 없습니다, 확인 후 다시 하세요');
                  CDS_ContM.Active := False;
                  CDS_ContT.Active := False;
               end
            else
               begin                              // 자료가 있는 경우

                  // 계약일자 변경을 점검하여 수정 시 삭제 후 저장하게 한다.
                  CONT_OLD_DTE := CDS_ContM.FieldByName('A_CONT_DTE').AsString;

                  edVendor_cd.Text := CDS_ContM.FieldByName('A_VENDOR_CD').AsString;
                  edVendor_nm.Text := CDS_ContM.FieldByName('B_VENDOR_NM').AsString;
                  
                  ed1.Text := CDS_ContM.FieldByName('A_EXP_NM').AsString;
                  DTP1.Date := StrToDate(CDS_ContM.FieldByName('A_CONT_DTE').AsString);
                  DTP2.Date := StrToDate(CDS_ContM.FieldByName('A_CONT_SDTE').AsString);
                  DTP3.Date := StrToDate(CDS_ContM.FieldByName('A_CONT_EDTE').AsString);
                  lbExtDate.Visible := False;
                  DTP5.Visible := False;

                  //2003.05.28 하드코드부분을 아래와 같이 수정 하였음.
                  cur_idx := strtoint(CDS_ContM.FieldByName('A_CUR_UNT').AsString);

                  combx_Curunt.Text := combx_Curunt.Items[cur_idx];

                  if CDS_ContM.FieldByName('A_NAT_YN').AsString = '2' then
                     stNatcls.Caption := '외 자'
                  else
                     stNatcls.Caption := '내 자';

                  case CDS_ContM.FieldByName('A_CONT_WAY_CD').AsInteger of
                     1: CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[0];
                     2: CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[1];
                     3: CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[2];
                     4: CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[3];
                     5: CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[4];
                     6: CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[5];
                  end;

                  // 계약보증금 상황
                  if CDS_ContM.FieldByName('A_CASH_CD').AsString = '1' then
                     rg3.ItemIndex := 0
                  else
                     if CDS_ContM.FieldByName('A_CASH_CD').AsString = '2' then
                     rg3.ItemIndex := 1
                  else
                     if CDS_ContM.FieldByName('A_CASH_CD').AsString = '3' then
                     rg3.ItemIndex := 2
                  else
                     if CDS_ContM.FieldByName('A_CASH_CD').AsString = '4' then
                     rg3.ItemIndex := 3;

                  if rg3.ItemIndex <> 3 then
                     begin
                        ST18.Caption := CDS_ContM.FieldByName('A_CONT_EVI_MONY').AsString;
                        if CDS_ContM.FieldByName('A_REFUND_YN').AsString = 'Y' then
                           chkbx2.State := cbChecked
                        else
                           chkbx2.State := cbUnchecked;
                     end;
                  // 입고내역을 조회한다.
                  CDS_IN.Active := False;
                  with CDS_IN do
                     begin
                        //ge0_d_01.sql gem_sel_GEMDPICT:
                        SQL.Clear;
                        SQL.Text := ' select PUTIN_CLS, 	        '
                           + '        DEPT_CD,                   '
                           + '        YR,                        '
                           + '        SEQ,                       '
                           + '        VENDOR_CD,                 '
                           + '        SUB_DOC_NO,                '
                           + '        PUTIN_DTE                  '
                           + '   from GEMDPICT                   '
                           + '  Where SUB_DOC_NO = :I_SUB_DOC_NO ';
                        parameters.ParamByName('I_SUB_DOC_NO').Value := stxType2.Caption
                           + ConCatDept(stxDept2.Text)
                           + sedYear2.Text
                           + Trim(edtNum2.Text);
                     end;
                  CDS_IN.Active := True;
                  if CDS_IN.RecordCount > 0 then
                     begin
                        ShowMessage(CDS_IN.FieldByName('PUTIN_CLS').AsString + '-' +
                           CDS_IN.FieldByName('DEPT_CD').AsString + '-' +
                           CDS_IN.FieldByName('YR').AsString + '-' +
                           CDS_IN.FieldByName('SEQ').AsString +
                           '에 입고처리된 자료라 수정 삭제가 안됩니다');
                        bbtDelete_Cont.Visible := False;
                        bbtDelete_Prc.Visible := False;
                        bbtSave_Cont.Visible := False;
                        bbtSave_Prc.Visible := False;
                        DBNavi_ContT.Visible := False;
                        DBNavi_PrcT.Visible := False;
                     end;
                  {2004-09-23
                  else begin
                    // 입고자료가 없는 경우
                    bbtDelete_Cont.Visible := True;
                    bbtDelete_Prc.Visible  := True;
                    bbtSave_Cont.Visible   := True;
                    bbtSave_Prc.Visible    := True;
                    DBNavi_ContT.Visible   := True;

                  end;       }
                  CDS_IN.Active := False;
               end;
         end;                                     // case 0 end
      ///////////////////////////////////////////////////////////////////////////
      1:
         begin                                    // 단가계약 조회

            CDS_PrcM.Active := False;
            with CDS_PrcM do
               begin
                  parameters.ParamByName('I_PRC_CONT_CLS').Value := stxType2.Caption;
                  parameters.ParamByName('I_DEPT_CD').Value := stxDept2.Text;
                  parameters.ParamByName('I_YR').Value := sedYear2.Text;
                  parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum2.Text, 0);
               end;
            CDS_PrcM.Active := True;

            CDS_PrcT.Active := False;
            with CDS_PrcT do
               begin
                  parameters.ParamByName('I_PRC_CONT_CLS').Value := stxType2.Caption;
                  parameters.ParamByName('I_DEPT_CD').Value := stxDept2.Text;
                  parameters.ParamByName('I_YR').Value := sedYear2.Text;
                  parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum2.Text, 0);
               end;
            CDS_PrcT.Active := True;
            setButton_Status;                     //하단작업버튼 표시 설정

            if (CDS_PrcM.RecordCount = 0) or (CDS_PrcT.RecordCount = 0) then
               begin
                  ShowMessage('단가계약에 자료가 없습니다, 확인 후 다시 하세요');
                  CDS_PrcM.Active := False;
                  CDS_PrcT.Active := False;
                  Exit;
               end
            else
               begin
                  bbtNew_Prc.Visible := False;

                  edVendor_cd.Text := CDS_PrcM.FieldByName('A_VENDOR_CD').AsString;
                  edVendor_nm.Text := CDS_PrcM.FieldByName('B_VENDOR_NM').AsString;
                  ed1.Text := CDS_PrcM.FieldByName('A_EXP_NM').AsString;
                  DTP1.Date := StrToDate(CDS_PrcM.FieldByName('A_CONT_DTE').AsString);
                  DTP2.Date := StrToDate(CDS_PrcM.FieldByName('A_CONT_SDTE').AsString);
                  DTP3.Date := StrToDate(CDS_PrcM.FieldByName('A_CONT_EDTE').AsString);
                  lbExtDate.Visible := True;
                  DTP5.Visible := True;
                  DTP3.Date := StrToDate(CDS_PrcM.FieldByName('A_EXT_EDTE').AsString);
                  stNatcls.Caption := '내 자';
                  combx_Curunt.Text
                     := combx_Curunt.Items[(CDS_PrcM.FieldByName('A_CUR_UNT').AsInteger)];

                  case CDS_PrcT.FieldByName('A_CONT_WAY_CD').AsInteger of
                     1: CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[0];
                     2: CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[1];
                     3: CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[2];
                     4: CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[3];
                     5: CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[4];
                     6: CbbBx1ContWayCd.Text := CbbBx1ContWayCd.Items[5];
                  end;

                  // 계약보증금 상황
                  if CDS_PrcM.FieldByName('A_CASH_CD').AsString = '1' then
                     rg3.ItemIndex := 0
                  else
                     if CDS_PrcM.FieldByName('A_CASH_CD').AsString = '2' then
                     rg3.ItemIndex := 1
                  else
                     if CDS_PrcM.FieldByName('A_CASH_CD').AsString = '3' then
                     rg3.ItemIndex := 2
                  else
                     if CDS_PrcM.FieldByName('A_CASH_CD').AsString = '4' then
                     rg3.ItemIndex := 3;

                  if rg3.ItemIndex <> 3 then
                     begin
                        ST18.Caption := CDS_PrcM.FieldByName('A_CONT_EVI_MONY').AsString; // 계약보증금
                        if CDS_PrcM.FieldByName('A_REFUND_YN').AsString = 'Y' then
                           chkbx2.State := cbChecked
                        else
                           chkbx2.State := cbUnchecked;
                     end;                         // if rg3.ItemIndex <> 3
               end;
         end;                                     // case 1 end
   end;                                           // case end
end;

procedure TGE3109S0.bbtNew_PrcClick(Sender: TObject);
var
   i, j, rv: integer;
   ROW_CNT, PRC_CONT_CLS, DEPT_CD, DEPT_CD_BAR, YR, SEQ, CNSLT_NO, CONT_DTE,
      REQ_DEPT_CD, VENDOR_CD, CONT_SDTE, CONT_EDTE, EXT_EDTE, CUR_UNT, CONT_MONY,
      MTR_CNT, EXP_NM, BID_NO, CONT_EVI_MONY, CASH_CD, REFUND_YN, CHRG, ETC_CORR, ID,
      USER_DATE, C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ, B_BID_CLS, B_DEPT_CD, B_YR,
      B_SEQ, CONT_END_CLS, CONT_MTR_CNT, BUY_REQ_CLS: string;

   LINE_NO, CNSLT_GRP_CD, CONT_WAY_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, CASE_UNT,
      CONV_QTY, ACCT_CD, REQ_QTY, CONT_QTY, PRC, CONT_T_MONY, MAKER_CD, BUY_REQ_NO,
      // 물품코드 관련 사항 set
   PRC_CONT_YN, C_CHA_DTETM, C_MGT_DEPT, C_ACCT_CD, C_MTR_FRCT_CLS,
      C_DRUG_MGT_CLS, C_EDI_NO, C_INS_CLS, C_FEECD, C_SUGA_DTE, C_FRM_CLS,
      C_DRUG_CLS, C_VENDOR_CD, C_MAKER_CD, C_MTR_NM_KOR, C_MTR_NM_ENG2,
      C_MTR_NM_ENG1, C_SZ, C_UNT, C_CASE_UNT, C_CONV_QTY, C_DCMAL_YN, C_LST_PRC,
      C_LST_CONT_DTE, C_LAST_CONT_EDTE, C_PRC_CONT_YN, C_BUY_REQ_YN, C_INP_LIST_CD,
      C_SELF_PROD_CD, C_PUBL_EFT, C_SNUH_EFT, C_USE_DEPT_STCK_FLG, C_EQUIP_MGTNO,
      C_POSI_CD, C_CHK_YN, C_SUGA_CONF_FLAG, C_MGT_CLS, C_KIND, C_SAVE_CLS,
      C_REQ_PERS_NO, C_CNTNT, C_PKG_CNTNT, C_PKG_SZ, C_DRUG_GRP, C_CMT, C_AVG_USE,
      C_CUR_STCK, C_REG_DTE, C_INF_YN, C_DEL_YN, C_DEL_DTE, C_UPDT_DTE,
      C_UPDTPS: Variant;
begin                                             // 단가계약 추가
   //if (edVendor_cd.Text = '') or (edVendor_nm.Text = '') then
   //   begin
   //      ShowMessage('거래처코드가 누락 되었습니다, 거래처를 입력후 작업하세요');
   //      Exit;
   //   end;

   if DateToStr(DTP5.Date) > DateToStr(DTP3.Date) then
      begin
         ShowMessage('연장일자을 점검하세요!!');
         Exit;
      end
   else
      if DateToStr(DTP1.Date) > DateToStr(DTP2.Date) then
      begin
         ShowMessage('계약일자을 점검하세요!!');
         Exit;
      end
   else
      if DateToStr(DTP2.Date) >= DateToStr(DTP3.Date) then
      begin
         ShowMessage('계약기간를 점검하세요!!(FROM > TO)');
         Exit;
      end;
   if Trim(CbbBx1ContWayCd.Text) = '' then
      begin
         ShowMessage('계약방법을 선택하세요');
         Exit;
      end;
   if Trim(CDS_T_Cnslt.FieldByName('A_CONT_NO').AsString) <> '' then
      begin
         Showmessage(CDS_T_Cnslt.FieldByName('A_CONT_NO').AsString + '번으로 계약된 품의입니다.');
         Exit;
      end;
   //--------------------------------------------------------
   cDate := FORMATDATETIME('YYYY-MM-DD ', now);
   wHour := StrToInt(FormatDateTime('hh', now));
   wMinute := StrToInt(FormatDateTime('nn', now));
   wSecond := StrToInt(FormatDateTime('ss', now));
   //--------------------------------------------------------
   PRC_CONT_CLS := stxType2.Caption;
   DEPT_CD := stxDept2.Text;
   DEPT_CD_BAR := ConCatDept(stxDept2.Text);
   YR := sedYear2.Text;
   SEQ := '0';

   with CDS_PrcM do
      begin
         CNSLT_NO := FieldByName('A_CNSLT_NO').AsString;
         CONT_DTE := FormatDateTime('YYYY-MM-DD', DTP1.Date);
         REQ_DEPT_CD := FieldByName('A_REQ_DEPT_CD').AsString;
         VENDOR_CD := FieldByName('A_VENDOR_CD').AsString;
         CONT_SDTE := DateToStr(DTP2.Date);
         CONT_EDTE := DateToStr(DTP3.Date);
         EXT_EDTE := DateToStr(DTP5.Date);
         CUR_UNT := IntToStr(combx_Curunt.Items.indexof(combx_Curunt.Text));

         CONT_EVI_MONY := StringReplace(ST18.Caption, ',', '', [rfReplaceAll]); // 계약보증금

         EXP_NM := FieldByName('A_EXP_NM').AsString;
         BID_NO := FieldByName('A_BID_NO').AsString;

         case rg3.ItemIndex of
            0: CASH_CD := '1';
            1: CASH_CD := '2';
            2: CASH_CD := '3';
            3: CASH_CD := '4';
         end;

         if CASH_CD <> '4' then
            begin
               if chkBx2.State = cbUnchecked then
                  REFUND_YN := 'N'                // 환불여부
               else
                  REFUND_YN := 'Y';
            end;

         CHRG := FieldByName('A_CHRG').AsString;
         ETC_CORR := FieldByName('A_ETC_CORR').AsString;
         ID := FieldByName('A_ID').AsString;
         USER_DATE := FieldByName('A_USER_DATE').AsString;
         BUY_REQ_CLS := '2';

         C_CNSLT_CLS := COPY((FieldByName('A_CNSLT_NO').AsString), 1, 1);
         C_DEPT_CD := DeleteBar(COPY((FieldByName('A_CNSLT_NO').AsString), 2, 5));
         C_YR := COPY((FieldByName('A_CNSLT_NO').AsString), 7, 4);
         C_SEQ := COPY((FieldByName('A_CNSLT_NO').AsString), 11, 5);

         if BID_NO <> '' then
            begin
               B_BID_CLS := COPY((FieldByName('A_BID_NO').AsString), 1, 1);
               B_DEPT_CD := DeleteBar(COPY((FieldByName('A_BID_NO').AsString), 2, 5));
               B_YR := COPY((FieldByName('A_BID_NO').AsString), 7, 4);
               B_SEQ := COPY((FieldByName('A_BID_NO').AsString), 11, 5);
            end;                                  // if bid no check
      end;                                        // with CDS_PrcM end

   with CDS_PrcT do
      begin
         LINE_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         CNSLT_GRP_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         CONT_WAY_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         ASSET_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_SUBCD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         CASE_UNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         CONV_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         ACCT_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         REQ_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         CONT_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         PRC := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         CONT_T_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MAKER_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         BUY_REQ_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         // 물품코드에 계약사항을 set.
         PRC_CONT_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CHA_DTETM := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MGT_DEPT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_ACCT_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MTR_FRCT_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DRUG_MGT_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_EDI_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_INS_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_FEECD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SUGA_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_FRM_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DRUG_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_VENDOR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MAKER_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MTR_NM_KOR := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MTR_NM_ENG2 := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MTR_NM_ENG1 := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SZ := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_UNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CASE_UNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CONV_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DCMAL_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_LST_PRC := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_LST_CONT_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_LAST_CONT_EDTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_PRC_CONT_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_BUY_REQ_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_INP_LIST_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SELF_PROD_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_PUBL_EFT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SNUH_EFT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_USE_DEPT_STCK_FLG := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_EQUIP_MGTNO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_POSI_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CHK_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SUGA_CONF_FLAG := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MGT_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_KIND := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SAVE_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_REQ_PERS_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CNTNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_PKG_CNTNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_PKG_SZ := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DRUG_GRP := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CMT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_AVG_USE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CUR_STCK := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_REG_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_INF_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DEL_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DEL_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_UPDT_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_UPDTPS := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         i := 0;
         j := ContEndMtrCnt;                      // 계약수량 점검(j을 사용한 것은 오류 시 예전의 계약수량을 갖기위해).
         sum := 0;
         First;
         while not Eof do
            begin
               if FieldByName('Stateflag').AsString = 'Y' then
                  begin
                     LINE_NO[i] := IntToStr(i + 1);
                     CNSLT_GRP_CD[i] := FieldByName('A_CNSLT_GRP_CD').AsString;
                     CONT_WAY_CD[i] := FieldByName('A_CONT_WAY_CD').AsString;
                     ASSET_CLS[i] := FieldByName('A_ASSET_CLS').AsString;
                     MTR_CD[i] := FieldByName('A_MTR_CD').AsString;
                     MTR_SUBCD[i] := FieldByName('A_MTR_SUBCD').AsString;
                     CASE_UNT[i] := FieldByName('A_CASE_UNT').AsString;
                     CONV_QTY[i] := FieldByName('A_CONV_QTY').AsString;
                     ACCT_CD[i] := FieldByName('A_ACCT_CD').AsString;
                     REQ_QTY[i] := FieldByName('A_REQ_QTY').AsString;
                     CONT_QTY[i] := FieldByName('A_CONT_QTY').AsString;
                     PRC[i] := FieldByName('A_PRC').AsString;
                     CONT_T_MONY[i] := FieldByName('A_CONT_MONY').AsString;
                     MAKER_CD[i] := FieldByName('A_MAKER_CD').AsString;

                     BUY_REQ_NO[i] := FieldByName('A_BUY_REQ_NO').AsString;

                     // ---------------------------------------------------------------
                     // 물품코드정보을 읽어서 SET
                     CDS_Mtr.Active := False;
                     with CDS_Mtr do
                        begin
                           parameters.ParamByName('I_ASSET_CLS').Value
                              := CDS_PrcT.FieldByName('A_ASSET_CLS').AsString;
                           parameters.ParamByName('I_MTR_CD').Value := CDS_PrcT.FieldByName('A_MTR_CD').AsString;
                           parameters.ParamByName('I_MTR_SUBCD').Value
                              := CDS_PrcT.FieldByName('A_MTR_SUBCD').AsString;
                        end;
                     CDS_Mtr.Active := True;
                     // 물품코드에 계약사항을 set.
                     PRC_CONT_YN[i] := 'Y';       // 단가계약 이므로
                     //----------------------------------------------------------------------
                     if wSecond = 59 then
                        begin
                           if wMinute = 59 then
                              begin
                                 if wHour = 23 then
                                    begin
                                       wHour := 0;
                                       wMinute := 0;
                                       wSecond := 0;
                                    end
                                 else
                                    begin
                                       inc(wHour);
                                       wMinute := 0;
                                       wSecond := 0;
                                    end;
                              end
                           else
                              begin
                                 wSecond := 0;
                                 inc(wMinute);
                              end;
                        end
                     else
                        inc(wSecond);

                     C_CHA_DTETM[i] := cDate
                        + IntToStr(wHour) + ':'
                        + IntToStr(wMinute) + ':'
                        + IntToStr(wSecond);
                     //----------------------------------------------------------------------
                     // 물품코드변경 사항set.(예전 사항 SET)
                     C_MGT_DEPT[i] := CDS_Mtr.FieldByName('MGT_DEPT').AsString;
                     C_ACCT_CD[i] := CDS_Mtr.FieldByName('ACCT_CD').AsString;
                     C_MTR_FRCT_CLS[i] := CDS_Mtr.FieldByName('MTR_FRCT_CLS').AsString;
                     C_DRUG_MGT_CLS[i] := CDS_Mtr.FieldByName('DRUG_MGT_CLS').AsString;
                     C_EDI_NO[i] := CDS_Mtr.FieldByName('EDI_NO').AsString;
                     C_INS_CLS[i] := CDS_Mtr.FieldByName('INS_CLS').AsString;
                     C_FEECD[i] := CDS_Mtr.FieldByName('FEECD').AsString;
                     C_SUGA_DTE[i] := CDS_Mtr.FieldByName('SUGA_DTE').AsString;
                     C_FRM_CLS[i] := CDS_Mtr.FieldByName('FRM_CLS').AsString;
                     C_DRUG_CLS[i] := CDS_Mtr.FieldByName('DRUG_CLS').AsString;
                     C_VENDOR_CD[i] := CDS_Mtr.FieldByName('VENDOR_CD').AsString;
                     C_MAKER_CD[i] := CDS_Mtr.FieldByName('MAKER_CD').AsString;
                     C_MTR_NM_KOR[i] := CDS_Mtr.FieldByName('MTR_NM_KOR').AsString;
                     C_MTR_NM_ENG2[i] := CDS_Mtr.FieldByName('MTR_NM_ENG2').AsString;
                     C_MTR_NM_ENG1[i] := CDS_Mtr.FieldByName('MTR_NM_ENG1').AsString;
                     C_SZ[i] := CDS_Mtr.FieldByName('SZ').AsString;
                     C_UNT[i] := CDS_Mtr.FieldByName('UNT').AsString;
                     C_CASE_UNT[i] := CDS_Mtr.FieldByName('CASE_UNT').AsString;
                     C_CONV_QTY[i] := CDS_Mtr.FieldByName('CONV_QTY').AsFloat;
                     C_DCMAL_YN[i] := CDS_Mtr.FieldByName('DCMAL_YN').AsString;
                     C_LST_PRC[i] := CDS_Mtr.FieldByName('LST_PRC').AsString;
                     C_LST_CONT_DTE[i] := CDS_Mtr.FieldByName('LST_CONT_DTE').AsString;
                     C_LAST_CONT_EDTE[i] := CDS_Mtr.FieldByName('DCMAL_YN').AsString;
                     C_PRC_CONT_YN[i] := CDS_Mtr.FieldByName('PRC_CONT_YN').AsString;
                     C_BUY_REQ_YN[i] := CDS_Mtr.FieldByName('BUY_REQ_YN').AsString;
                     C_INP_LIST_CD[i] := CDS_Mtr.FieldByName('INP_LIST_CD').AsString;
                     C_SELF_PROD_CD[i] := CDS_Mtr.FieldByName('SELF_PROD_CD').AsString;
                     C_PUBL_EFT[i] := CDS_Mtr.FieldByName('PUBL_EFT').AsString;
                     C_SNUH_EFT[i] := CDS_Mtr.FieldByName('SNUH_EFT').AsString;
                     C_USE_DEPT_STCK_FLG[i]
                        := CDS_Mtr.FieldByName('USE_DEPT_STCK_FLG').AsString;
                     C_EQUIP_MGTNO[i] := CDS_Mtr.FieldByName('EQUIP_MGTNO').AsString;
                     C_POSI_CD[i] := CDS_Mtr.FieldByName('POSI_CD').AsString;
                     C_CHK_YN[i] := CDS_Mtr.FieldByName('CHK_YN').AsString;
                     C_SUGA_CONF_FLAG[i] := CDS_Mtr.FieldByName('SUGA_CONF_FLAG').AsString;
                     C_REQ_PERS_NO[i] := CDS_Mtr.FieldByName('REQ_PERS_NO').AsString;
                     C_CNTNT[i] := ' ';
                     C_PKG_CNTNT[i] := ' ';
                     C_PKG_SZ[i] := ' ';
                     C_DRUG_GRP[i] := ' ';
                     C_CMT[i] := ' ';
                     C_AVG_USE[i] := 0;
                     C_CUR_STCK[i] := 0;
                     C_REG_DTE[i] := ' ';
                     C_INF_YN[i] := ' ';
                     C_DEL_YN[i] := ' ';
                     C_DEL_DTE[i] := ' ';
                     C_UPDT_DTE[i] := ' ';
                     C_UPDTPS[i] := ' ';

                     if CDS_PrcM.FieldByName('A_REQ_DEPT_CD').AsString = 'FSNC' then
                        begin
                           C_MGT_CLS[i] := Copy((CDS_PrcT.FieldByName('A_CNSLT_GRP_CD').AsString), 1, 1);
                           C_KIND[i] := Copy((CDS_PrcT.FieldByName('A_CNSLT_GRP_CD').AsString), 2, 2);
                           C_SAVE_CLS[i] := Copy((CDS_PrcT.FieldByName('A_CNSLT_GRP_CD').AsString), 4, 1);
                        end;

                     CDS_Mtr.Active := False;
                     // ---------------------------------------------------------------

                     inc(i);
                     inc(j);                      // 품의의 계약완료건수 점검.
                     sum := sum + FieldByName('A_CONT_MONY').AsFloat;
                  end                             // if FieldByName('Stateflag').AsString = 'Y' then
               else
                  begin
                     sum := sum + FieldByName('A_CONT_MONY').AsFloat;
                  end;                            // if FieldByName('Stateflag').AsString = 'Y' end
               Next;
            end;                                  // while end
      end;                                        // with CDS_PrcT end

   if CnsltEndMtrCnt = j then
      CONT_END_CLS := 'Y'
   else
      CONT_END_CLS := '';

   CONT_MONY := FloatToStr(sum);
   MTR_CNT := IntToStr(j);

   CONT_MTR_CNT := IntToStr(j);
   ROW_CNT := IntToStr(i);

   if i = 0 then
      ShowMessage('선택 된 자료가 없습니다!! 확인 후 다시 하세요!!')
   else
      begin
         rv := ge0_t_01_039(ORG_5, ROW_CNT, PRC_CONT_CLS, DEPT_CD, DEPT_CD_BAR, YR,
            SEQ, CONT_DTE, CNSLT_NO, REQ_DEPT_CD, VENDOR_CD,
            CONT_SDTE, CONT_EDTE, EXT_EDTE, CUR_UNT, CONT_MONY,
            MTR_CNT, EXP_NM, BID_NO, CONT_EVI_MONY, CASH_CD,
            REFUND_YN, CHRG, ETC_CORR, ID, USER_DATE, C_CNSLT_CLS,
            C_DEPT_CD, C_YR, C_SEQ, B_BID_CLS, B_DEPT_CD, B_YR, B_SEQ,
            CONT_END_CLS, CONT_MTR_CNT, BUY_REQ_CLS, LINE_NO,
            CNSLT_GRP_CD, CONT_WAY_CD, ASSET_CLS, MTR_CD, MTR_SUBCD,
            CASE_UNT, CONV_QTY, ACCT_CD, REQ_QTY, CONT_QTY, PRC,
            CONT_T_MONY, MAKER_CD, BUY_REQ_NO, PRC_CONT_YN,
            {/물품코드사항/}C_CHA_DTETM, C_MGT_DEPT, C_ACCT_CD, C_MTR_FRCT_CLS,
            C_DRUG_MGT_CLS, C_EDI_NO, C_INS_CLS, C_FEECD, C_SUGA_DTE,
            C_FRM_CLS, C_DRUG_CLS, C_VENDOR_CD, C_MAKER_CD,
            C_MTR_NM_KOR, C_MTR_NM_ENG2, C_MTR_NM_ENG1, C_SZ, C_UNT,
            C_CASE_UNT, C_CONV_QTY, C_DCMAL_YN, C_LST_PRC,
            C_LST_CONT_DTE, C_LAST_CONT_EDTE, C_PRC_CONT_YN,
            C_BUY_REQ_YN, C_INP_LIST_CD, C_SELF_PROD_CD, C_PUBL_EFT,
            C_SNUH_EFT, C_USE_DEPT_STCK_FLG, C_EQUIP_MGTNO,
            C_POSI_CD, C_CHK_YN, C_SUGA_CONF_FLAG, C_MGT_CLS, C_KIND,
            C_SAVE_CLS, C_REQ_PERS_NO, C_DRUG_GRP, C_CMT, C_AVG_USE,
            C_CUR_STCK, C_REG_DTE, C_DEL_YN, C_DEL_DTE, C_UPDT_DTE,
            C_UPDTPS);

         if rv <= 0 then
            showmessage('단가계약 추가작업이 되지 않았습니다.')
         else
            begin
               edtNum2.Text := IntToStr(rv);      // 새로운 seq부여
               showmessage('성공적으로 단가계약이 추가되었습니다.');
               FlagClear(CDS_PrcT, 'Stateflag');
               // 전체선택 토글
               spb1.Visible := True;
               spb0.Visible := False;
               bbtNew_Prc.Visible := False;
            end;
      end;                                        // else end
end;

procedure TGE3109S0.bbtDelete_PrcClick(Sender: TObject);
var
   i, j, rv: Integer;
   ROW_CNT, PRC_CONT_CLS, DEPT_CD, YR, SEQ, CONT_NO, VENDOR_CD, C_CNSLT_CLS,
      C_DEPT_CD, C_YR, C_SEQ, B_BID_CLS, B_DEPT_CD, B_YR, B_SEQ, CONT_END_CLS,
      CONT_MTR_CNT, CONT_DTE: string;
   LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD: Variant;
begin
   if MessageDlg('현재의 단가계약번호를 삭제하시겠습니까?',
      mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   PRC_CONT_CLS := stxType2.Caption;
   DEPT_CD := stxDept2.Text;
   YR := sedYear2.Text;
   SEQ := Trim(edtNum2.Text);
   CONT_DTE := DateToStr(DTP1.Date);

   with CDS_PrcM do
      begin
         // 품의서공통
         CDS_M_Cnslt.Active := False;
         with CDS_M_Cnslt do
            begin
               parameters.ParamByName('I_CNSLT_CLS').Value
                  := COPY((CDS_PrcM.FieldByName('A_CNSLT_NO').AsString), 1, 1);
               parameters.ParamByName('I_DEPT_CD').Value
                  := DeleteBar(COPY((CDS_PrcM.FieldByName('A_CNSLT_NO').AsString), 2, 5));
               parameters.ParamByName('I_YR').Value
                  := COPY((CDS_PrcM.FieldByName('A_CNSLT_NO').AsString), 7, 4);
               parameters.ParamByName('I_SEQ').Value
                  := StrToIntDef(COPY((CDS_PrcM.FieldByName('A_CNSLT_NO').AsString), 11, 5), 0);
            end;
         CDS_M_Cnslt.Active := True;
         CnsltEndMtrCnt := CDS_M_Cnslt.FieldByName('MTR_CNT').AsInteger;
         ContEndMtrCnt := CDS_M_Cnslt.FieldByName('CONT_MTR_CNT').AsInteger;
         CDS_M_Cnslt.Active := False;

         CONT_NO := '';
         VENDOR_CD := FieldByName('A_VENDOR_CD').AsString;

         C_CNSLT_CLS := COPY((FieldByName('A_CNSLT_NO').AsString), 1, 1);
         C_DEPT_CD := DeleteBar(COPY((FieldByName('A_CNSLT_NO').AsString), 2, 5));
         C_YR := COPY((FieldByName('A_CNSLT_NO').AsString), 7, 4);
         C_SEQ := COPY((FieldByName('A_CNSLT_NO').AsString), 11, 5);

         if FieldByName('A_BID_NO').AsString <> '' then
            begin
               B_BID_CLS := COPY((FieldByName('A_BID_NO').AsString), 1, 1);
               B_DEPT_CD := DeleteBar(COPY((FieldByName('A_BID_NO').AsString), 2, 5));
               B_YR := COPY((FieldByName('A_BID_NO').AsString), 7, 4);
               B_SEQ := COPY((FieldByName('A_BID_NO').AsString), 11, 5);
            end                                   // if bid no check
         else
            B_BID_CLS := '';                      // 자료가 없는 경우(수의)
      end;                                        // with CDS_PrcM end

   with CDS_PrcT do
      begin
         LINE_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         ASSET_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_SUBCD := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         i := 0;
         j := ContEndMtrCnt;                      // 계약수량 점검(j을 사용한 것은 오류 시 예전의 계약수량을 갖기위해).
         First;
         while not Eof do
            begin
               LINE_NO[i] := FieldByName('A_LINE_NO').AsString;
               ASSET_CLS[i] := FieldByName('A_ASSET_CLS').AsString;
               MTR_CD[i] := FieldByName('A_MTR_CD').AsString;
               MTR_SUBCD[i] := FieldByName('A_MTR_SUBCD').AsString;

               i := i + 1;
               j := j - 1;                        // 품의의 계약완료건수 점검.

               Next;
            end;                                  // while end
      end;                                        // with CDS_PrcT end

   CONT_END_CLS := '';
   CONT_MTR_CNT := IntToStr(j);
   ROW_CNT := IntToStr(i);

   rv := ge0_t_01_040(ROW_CNT, PRC_CONT_CLS, DEPT_CD, YR, SEQ, CONT_DTE, CONT_NO,
      VENDOR_CD, C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ, B_BID_CLS,
      B_DEPT_CD, B_YR, B_SEQ, CONT_END_CLS, CONT_MTR_CNT,
      LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD);

   if rv <= 0 then
      showmessage('단가계약 삭제작업이 되지 않았습니다.')
   else
      begin
         showmessage('성공적으로 단가계약이 삭제되었습니다.');

         CDS_PrcM.Active := False;
         CDS_PrcM.Active := True;
         CDS_PrcT.Active := False;
         CDS_PrcT.Active := True;
         // 상단 SET내용 CLEAR
         ed1.Text := '';
         edVendor_cd.Text := '';
         edVendor_nm.Text := '';
         stNatcls.Caption := '';
         st18.Caption := '';
         rg3.ItemIndex := 3;
         chkbx2.State := cbUnchecked;
      end;
end;

procedure TGE3109S0.spb1Click(Sender: TObject);
var
   i: integer;
begin
   // 전체 선택 시 set한다.
   i := 0;
   if CDS_PrcT.Active then
      with CDS_PrcT do
         begin
            First;
            while not EOF do
               begin
                  if Copy(CDS_PrcT.FieldByName('A_CONT_NO').AsString, 1, 1) = 'N' then
                     begin
                        dbgd2.Columns[0].ButtonStyle := cbsNone;
                        dbgd2.Columns.Items[0].ReadOnly := True;
                        inc(i);
                     end
                  else
                     begin
                        dbgd2.Columns[0].ButtonStyle := cbsEllipsis;
                        // 품의에서 계약 완료 된 내용인지 점검한다.
                        Edit;
                        FieldByName('StateFlag').AsString := 'Y';
                     end;
                  Next;
               end;
            First;
            if CDS_PrcT.RecordCount = i then
               ShowMessage('단가계약이 완료되었습니다.');
            spb1.Visible := False;
            spb0.Visible := True;
         end
   else
      if CDS_ContT.Active then
      with CDS_ContT do
         begin
            First;
            while not EOF do
               begin
                  if Copy(CDS_ContT.FieldByName('A_CONT_NO').AsString, 1, 1) = 'N' then
                     begin
                        dbgd1.Columns[0].ButtonStyle := cbsNone;
                        dbgd1.Columns.Items[0].ReadOnly := True;
                        inc(i);
                     end
                  else
                     begin
                        dbgd1.Columns[0].ButtonStyle := cbsEllipsis;
                        Edit;
                        FieldByName('StateFlag').AsString := 'Y';
                     end;
                  Next;
               end;
            First;
            if CDS_ContT.RecordCount = i then
               ShowMessage('일반계약이 완료되었습니다.');
            spb1.Visible := False;
            spb0.Visible := True;
         end
   else
      ShowMessage('계약번호를 먼저 입력하셔야 작업 가능합니다!!');

end;

procedure TGE3109S0.spb0Click(Sender: TObject);
begin
   // 전체 취소 시 set한다.
   if CDS_PrcT.Active then
      with CDS_PrcT do
         begin
            First;
            while not EOF do
               begin
                  Edit;
                  FieldByName('StateFlag').AsString := '';
                  Next;
               end;
            First;
            spb1.Visible := True;
            spb0.Visible := False;
         end
   else
      if CDS_ContT.Active then
      with CDS_ContT do
         begin
            First;
            while not EOF do
               begin
                  Edit;
                  FieldByName('StateFlag').AsString := '';
                  Next;
               end;
            First;
            spb1.Visible := True;
            spb0.Visible := False;
         end
   else
      begin
         ShowMessage('계약번호를 먼저 입력하셔야 작업 가능합니다!!');
      end;

end;

procedure TGE3109S0.bbtSave_PrcClick(Sender: TObject);
var
   i, rv: Integer;
   chk_flg: string;

   ROW_CNT: string;
   CONT_DTE: string;
   VENDOR_CD: string;
   CONT_SDTE: string;
   CONT_EDTE: string;
   EXT_EDTE: string;
   CUR_UNT: string;
   CONT_MONY: string;
   EXP_NM: string;
   CONT_EVI_MONY: string;
   CASH_CD: string;
   REFUND_YN: string;
   CHRG: string;
   ETC_CORR: string;
   ID: string;
   USER_DATE: string;
   PRC_CONT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BUY_REQ_CLS: string;
   CONT_QTY: Variant;
   PRC: Variant;
   CONT_T_MONY: Variant;
   MAKER_CD: Variant;
   LINE_NO: Variant;
   CNSLT_GRP_CD: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   PRC_CONT_YN: Variant;
   C_CHA_DTETM: Variant;
   C_MGT_DEPT: Variant;
   C_ACCT_CD: Variant;
   C_MTR_FRCT_CLS: Variant;
   C_DRUG_MGT_CLS: Variant;
   C_EDI_NO: Variant;
   C_INS_CLS: Variant;
   C_FEECD: Variant;
   C_SUGA_DTE: Variant;
   C_FRM_CLS: Variant;
   C_DRUG_CLS: Variant;
   C_VENDOR_CD: Variant;
   C_MAKER_CD: Variant;
   C_MTR_NM_KOR: Variant;
   C_MTR_NM_ENG2: Variant;
   C_MTR_NM_ENG1: Variant;
   C_SZ: Variant;
   C_UNT: Variant;
   C_CASE_UNT: Variant;
   C_CONV_QTY: Variant;
   C_DCMAL_YN: Variant;
   C_LST_PRC: Variant;
   C_LST_CONT_DTE: Variant;
   C_LAST_CONT_EDTE: Variant;
   C_PRC_CONT_YN: Variant;
   C_BUY_REQ_YN: Variant;
   C_INP_LIST_CD: Variant;
   C_SELF_PROD_CD: Variant;
   C_PUBL_EFT: Variant;
   C_SNUH_EFT: Variant;
   C_USE_DEPT_STCK_FLG: Variant;
   C_EQUIP_MGTNO: Variant;
   C_POSI_CD: Variant;
   C_CHK_YN: Variant;
   C_SUGA_CONF_FLAG: Variant;
   C_MGT_CLS: Variant;
   C_KIND: Variant;
   C_SAVE_CLS: Variant;
   C_REQ_PERS_NO: Variant;
   C_DRUG_GRP: Variant;
   C_CMT: Variant;
   C_AVG_USE: Variant;
   C_CUR_STCK: Variant;
   C_REG_DTE: Variant;
   C_DEL_YN: Variant;
   C_DEL_DTE: Variant;
   C_UPDT_DTE: Variant;
   C_UPDTPS: Variant;

begin
   //---------------- 단가계약 저장 ----------------
   if (Trim(edVendor_cd.Text) = '') or (Trim(edVendor_nm.Text) = '') then
      begin
         ShowMessage('거래처코드가 누락 되었습니다, 거래처를 입력후 작업하세요');
         Exit;
      end;

   if not (CDS_PrcT.Active) then
      begin
         ShowMessage('저장할 계약 자료가 없습니다');
         Exit;
      end;
   if DateToStr(DTP5.Date) > DateToStr(DTP3.Date) then
      begin
         ShowMessage('연장일자을 점검하세요!!');
         Exit;
      end
   else
      if DateToStr(DTP1.Date) > DateToStr(DTP2.Date) then
      begin
         ShowMessage('계약일자을 점검하세요!!');
         Exit;
      end
   else
      if DateToStr(DTP2.Date) > DateToStr(DTP3.Date) then
      begin
         ShowMessage('계약기간을 점검하세요!!(FROM > TO)');
         Exit;
      end;

   //--------------------------------------------------------
   cDate := FORMATDATETIME('YYYY-MM-DD ', now);
   wHour := StrToInt(FormatDateTime('hh', now));
   wMinute := StrToInt(FormatDateTime('nn', now));
   wSecond := StrToInt(FormatDateTime('ss', now));
   //--------------------------------------------------------
   CONT_DTE := DateToStr(DTP1.Date);
   VENDOR_CD := edVendor_cd.Text;
   CONT_SDTE := DateToStr(DTP2.Date);
   CONT_EDTE := DateToStr(DTP3.Date);
   EXT_EDTE := DateToStr(DTP5.Date);

   // 화폐단위
   CUR_UNT := IntToStr(combx_Curunt.Items.indexof(combx_Curunt.Text));
   case rg3.ItemIndex of
      0: CASH_CD := '1';
      1: CASH_CD := '2';
      2: CASH_CD := '3';
      3: CASH_CD := '4';
   end;

   if CASH_CD <> '4' then
      begin
         if chkBx2.State = cbUnchecked then
            REFUND_YN := 'N'                      // 환불여부
         else
            REFUND_YN := 'Y';
      end;

   EXP_NM := ed1.Text;
   CHRG := s_UserId;
   ETC_CORR := CDS_PrcM.FieldByName('A_ETC_CORR').AsString;
   //    ShowMessage(CDS_PrcM.FieldByName('A_ETC_CORR').AsString);
   ID := s_UserId;
   USER_DATE := DateToStr(DTP4.Date);
   PRC_CONT_CLS := stxType2.Caption;
   DEPT_CD := stxDept2.Text;
   YR := sedYear2.Text;
   SEQ := Trim(edtNum2.Text);
   BUY_REQ_CLS := '2';

   with CDS_PrcT do        
      begin
         CONT_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         PRC := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         CONT_T_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MAKER_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         LINE_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         CNSLT_GRP_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         // 물품코드에 계약사항을 set.
         ASSET_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_SUBCD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         PRC_CONT_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CHA_DTETM := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MGT_DEPT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_ACCT_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MTR_FRCT_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DRUG_MGT_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_EDI_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_INS_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_FEECD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SUGA_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_FRM_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DRUG_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_VENDOR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MAKER_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MTR_NM_KOR := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MTR_NM_ENG2 := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MTR_NM_ENG1 := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SZ := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_UNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CASE_UNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CONV_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DCMAL_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_LST_PRC := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_LST_CONT_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_LAST_CONT_EDTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_PRC_CONT_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_BUY_REQ_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_INP_LIST_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SELF_PROD_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_PUBL_EFT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SNUH_EFT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_USE_DEPT_STCK_FLG := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_EQUIP_MGTNO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_POSI_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CHK_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SUGA_CONF_FLAG := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MGT_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_KIND := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SAVE_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_REQ_PERS_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DRUG_GRP := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CMT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_AVG_USE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CUR_STCK := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_REG_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DEL_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DEL_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_UPDT_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_UPDTPS := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         i := 0;
         sum := 0;
         chk_flg := 'N';

         First;
         while not EOF do
            begin
               if FieldByName('Stateflag').AsString = 'Y' then
                  begin
                     chk_flg := 'Y';

                     CONT_QTY[i] := FieldByName('A_CONT_QTY').AsString;
                     PRC[i] := FieldByName('A_PRC').AsString;
                     CONT_T_MONY[i] := FieldByName('A_CONT_MONY').AsString;
                     MAKER_CD[i] := FieldByName('A_MAKER_CD').AsString;
                     LINE_NO[i] := FieldByName('A_LINE_NO').AsString;
                     CNSLT_GRP_CD[i] := FieldByName('A_CNSLT_GRP_CD').AsString;

                     // ---------------------------------------------------------------
                     // 물품코드정보을 읽어서 SET
                     CDS_Mtr.Active := False;
                     with CDS_Mtr do
                        begin
                           parameters.ParamByName('I_ASSET_CLS').Value := CDS_PrcT.FieldByName('A_ASSET_CLS').AsString;
                           parameters.ParamByName('I_MTR_CD').Value := CDS_PrcT.FieldByName('A_MTR_CD').AsString;
                           parameters.ParamByName('I_MTR_SUBCD').Value := CDS_PrcT.FieldByName('A_MTR_SUBCD').AsString;
                        end;
                     CDS_Mtr.Active := True;
                     // 물품코드에 계약사항을 set.
                     ASSET_CLS[i] := FieldByName('A_ASSET_CLS').AsString;
                     MTR_CD[i] := FieldByName('A_MTR_CD').AsString;
                     MTR_SUBCD[i] := FieldByName('A_MTR_SUBCD').AsString;

                     // 물품코드변경 사항set.(예전 사항 SET)
                     PRC_CONT_YN[i] := CDS_Mtr.FieldByName('PRC_CONT_YN').AsString;
                     //--------------------------------------------------------------------------------
                     if wSecond = 59 then
                        begin
                           if wMinute = 59 then
                              begin
                                 if wMinute = 23 then
                                    begin
                                       wHour := 0;
                                       wMinute := 0;
                                       wSecond := 0;
                                    end
                                 else
                                    begin
                                       inc(wHour);
                                       wMinute := 0;
                                       wSecond := 0;
                                    end;
                              end
                           else
                              begin
                                 wSecond := 0;
                                 inc(wMinute);
                              end;
                        end
                     else
                        inc(wSecond);

                     C_CHA_DTETM[i] := cDate + IntToStr(wHour) + ':' + IntToStr(wMinute) + ':' + IntToStr(wSecond);
                     //--------------------------------------------------------------------------------
                     C_MGT_DEPT[i] := CDS_Mtr.FieldByName('MGT_DEPT').AsString;
                     C_ACCT_CD[i] := CDS_Mtr.FieldByName('ACCT_CD').AsString;
                     C_MTR_FRCT_CLS[i] := CDS_Mtr.FieldByName('MTR_FRCT_CLS').AsString;
                     C_DRUG_MGT_CLS[i] := CDS_Mtr.FieldByName('DRUG_MGT_CLS').AsString;
                     C_EDI_NO[i] := CDS_Mtr.FieldByName('EDI_NO').AsString;
                     C_INS_CLS[i] := CDS_Mtr.FieldByName('INS_CLS').AsString;
                     C_FEECD[i] := CDS_Mtr.FieldByName('FEECD').AsString;
                     C_SUGA_DTE[i] := CDS_Mtr.FieldByName('SUGA_DTE').AsString;
                     C_FRM_CLS[i] := CDS_Mtr.FieldByName('FRM_CLS').AsString;
                     C_DRUG_CLS[i] := CDS_Mtr.FieldByName('DRUG_CLS').AsString;
                     C_VENDOR_CD[i] := CDS_Mtr.FieldByName('VENDOR_CD').AsString;
                     C_MAKER_CD[i] := CDS_Mtr.FieldByName('MAKER_CD').AsString;
                     C_MTR_NM_KOR[i] := CDS_Mtr.FieldByName('MTR_NM_KOR').AsString;
                     C_MTR_NM_ENG2[i] := CDS_Mtr.FieldByName('MTR_NM_ENG2').AsString;
                     C_MTR_NM_ENG1[i] := CDS_Mtr.FieldByName('MTR_NM_ENG1').AsString;
                     C_SZ[i] := CDS_Mtr.FieldByName('SZ').AsString;
                     C_UNT[i] := CDS_Mtr.FieldByName('UNT').AsString;
                     C_CASE_UNT[i] := CDS_Mtr.FieldByName('CASE_UNT').AsString;
                     C_CONV_QTY[i] := CDS_Mtr.FieldByName('CONV_QTY').AsFloat;
                     C_DCMAL_YN[i] := CDS_Mtr.FieldByName('DCMAL_YN').AsString;
                     C_LST_PRC[i] := CDS_Mtr.FieldByName('LST_PRC').AsString;
                     C_LST_CONT_DTE[i] := CDS_Mtr.FieldByName('LST_CONT_DTE').AsString;
                     C_LAST_CONT_EDTE[i] := CDS_Mtr.FieldByName('DCMAL_YN').AsString;
                     C_PRC_CONT_YN[i] := CDS_Mtr.FieldByName('PRC_CONT_YN').AsString;
                     C_BUY_REQ_YN[i] := CDS_Mtr.FieldByName('BUY_REQ_YN').AsString;
                     C_INP_LIST_CD[i] := CDS_Mtr.FieldByName('INP_LIST_CD').AsString;
                     C_SELF_PROD_CD[i] := CDS_Mtr.FieldByName('SELF_PROD_CD').AsString;
                     C_PUBL_EFT[i] := CDS_Mtr.FieldByName('PUBL_EFT').AsString;
                     C_SNUH_EFT[i] := CDS_Mtr.FieldByName('SNUH_EFT').AsString;
                     C_USE_DEPT_STCK_FLG[i] := CDS_Mtr.FieldByName('USE_DEPT_STCK_FLG').AsString;
                     C_EQUIP_MGTNO[i] := CDS_Mtr.FieldByName('EQUIP_MGTNO').AsString;
                     C_POSI_CD[i] := CDS_Mtr.FieldByName('POSI_CD').AsString;
                     C_CHK_YN[i] := CDS_Mtr.FieldByName('CHK_YN').AsString;
                     C_SUGA_CONF_FLAG[i] := CDS_Mtr.FieldByName('SUGA_CONF_FLAG').AsString;
                     C_REQ_PERS_NO[i] := CDS_Mtr.FieldByName('REQ_PERS_NO').AsString;
                     C_DRUG_GRP[i] := ' ';
                     C_CMT[i] := ' ';
                     C_AVG_USE[i] := 0;
                     C_CUR_STCK[i] := 0;
                     C_REG_DTE[i] := ' ';
                     C_DEL_YN[i] := ' ';
                     C_DEL_DTE[i] := ' ';
                     C_UPDT_DTE[i] := ' ';
                     C_UPDTPS[i] := ' ';

                     CDS_Mtr.Active := False;
                     // ---------------------------------------------------------------

                     inc(i);
                     sum := sum + FieldByName('A_CONT_MONY').AsFloat;
                  end                             // if end
               else
                  begin
                     sum := sum + FieldByName('A_CONT_MONY').AsFloat;
                  end;
               Next
            end;                                  // while not EOF do
      end;                                        //    with CDS_PrcT do end

   //    if chk_flg <> 'Y' then
   //       begin
   //          ShowMessage('선택하신 자료가 없습니다.(선택 후 수정하세요)!!');
   //          Exit;
   //       end;

   ROW_CNT := IntToStr(i);
   CONT_EVI_MONY := StringReplace(ST18.Caption, ',', '', [rfReplaceAll]); // 계약보증금
   CONT_MONY := FloatToStr(sum);

   rv := ge0_t_01_042(ROW_CNT, CONT_DTE, CONT_OLD_DTE, VENDOR_CD, CONT_SDTE, CONT_EDTE,
      EXT_EDTE, CUR_UNT, CONT_MONY, EXP_NM, CONT_EVI_MONY,
      CASH_CD, REFUND_YN, CHRG, ETC_CORR, ID, USER_DATE, PRC_CONT_CLS,
      DEPT_CD, YR, SEQ, BUY_REQ_CLS, CONT_QTY, PRC, CONT_T_MONY,
      MAKER_CD, LINE_NO, CNSLT_GRP_CD, ASSET_CLS, MTR_CD, MTR_SUBCD,
      PRC_CONT_YN, C_CHA_DTETM, C_MGT_DEPT, C_ACCT_CD, C_MTR_FRCT_CLS,
      C_DRUG_MGT_CLS, C_EDI_NO, C_INS_CLS, C_FEECD, C_SUGA_DTE,
      C_FRM_CLS, C_DRUG_CLS, C_VENDOR_CD, C_MAKER_CD,
      C_MTR_NM_KOR, C_MTR_NM_ENG2, C_MTR_NM_ENG1, C_SZ,
      C_UNT, C_CASE_UNT, C_CONV_QTY, C_DCMAL_YN, C_LST_PRC,
      C_LST_CONT_DTE, C_LAST_CONT_EDTE, C_PRC_CONT_YN,
      C_BUY_REQ_YN, C_INP_LIST_CD, C_SELF_PROD_CD, C_PUBL_EFT,
      C_SNUH_EFT, C_USE_DEPT_STCK_FLG, C_EQUIP_MGTNO,
      C_POSI_CD, C_CHK_YN, C_SUGA_CONF_FLAG, C_MGT_CLS, C_KIND,
      C_SAVE_CLS, C_REQ_PERS_NO, C_DRUG_GRP, C_CMT, C_AVG_USE,
      C_CUR_STCK, C_REG_DTE, C_DEL_YN, C_DEL_DTE, C_UPDT_DTE,
      C_UPDTPS);

   if rv <= 0 then
      showmessage('수정한 내용의 저장작업이 되지 않았습니다.')
   else
      begin
         showmessage('성공적으로 저장되었습니다.');
         FlagClear(CDS_PrcT, 'StateFlag');
      end;

   spb1.Visible := True;
   spb0.Visible := False;

end;

procedure TGE3109S0.bbtNew_ContClick(Sender: TObject); // 계약번호추가
var
   i, j, rv: Integer;

   ROW_CNT, CONT_SEND_CD, DEPT_CD, DEPT_CD_BAR, YR, SEQ, REQ_DEPT_CD, CNSLT_NO,
      BID_NO, NAT_YN, CONT_DTE, VENDOR_CD, CONT_WAY_CD, CONT_SDTE, CONT_EDTE,
      CUR_UNT, CONT_MONY, MTR_CNT, EXP_NM, OCC_CD, SEND_END_CD, CONT_CLS,
      CONT_EVI_MONY, CASH_CD, REFUND_YN, CHRG, ID, USER_DATE, C_CNSLT_CLS,
      C_DEPT_CD, C_YR, C_SEQ, B_BID_CLS, B_DEPT_CD, B_YR, B_SEQ, CONT_END_CLS,
      CONT_MTR_CNT, BUY_REQ_CLS, TEMP_BUD_AGRE_NO: string;

   LINE_NO, CNSLT_GRP_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, CASE_UNT, CONV_QTY,
      ACCT_CD, REQ_QTY, CONT_POINT_QTY, PRC, MONY, MAKER_CD, ACPTNO, FXASSET_MGTNO,
      BUD_AGRE_NO,
      // 물품코드 관련 사항 set
   PRC_CONT_YN, C_CHA_DTETM, C_MGT_DEPT, C_ACCT_CD, C_MTR_FRCT_CLS,
      C_DRUG_MGT_CLS, C_EDI_NO, C_INS_CLS, C_FEECD, C_SUGA_DTE, C_FRM_CLS,
      C_DRUG_CLS, C_VENDOR_CD, C_MAKER_CD, C_MTR_NM_KOR, C_MTR_NM_ENG2,
      C_MTR_NM_ENG1, C_SZ, C_UNT, C_CASE_UNT, C_CONV_QTY, C_DCMAL_YN, C_LST_PRC,
      C_LST_CONT_DTE, C_LAST_CONT_EDTE, C_PRC_CONT_YN, C_BUY_REQ_YN, C_INP_LIST_CD,
      C_SELF_PROD_CD, C_PUBL_EFT, C_SNUH_EFT, C_USE_DEPT_STCK_FLG, C_EQUIP_MGTNO,
      C_POSI_CD, C_CHK_YN, C_SUGA_CONF_FLAG, C_MGT_CLS, C_KIND, C_SAVE_CLS,
      C_REQ_PERS_NO, C_CNTNT, C_PKG_CNTNT, C_PKG_SZ, C_DRUG_GRP, C_CMT, C_AVG_USE,
      C_CUR_STCK, C_REG_DTE, C_INF_YN, C_DEL_YN, C_DEL_DTE, C_UPDT_DTE,
      C_UPDTPS: Variant;
begin

   if (edVendor_cd.Text = '') or (edVendor_nm.Text = '') then
      begin
         ShowMessage('거래처코드가 누락 되었습니다, 거래처를 입력후 작업하세요');
         Exit;
      end;

   if DateToStr(DTP5.Date) > DateToStr(DTP3.Date) then
      begin
         ShowMessage('연장일자을 점검하세요!!');
         Exit;
      end
   else
      if DateToStr(DTP1.Date) > DateToStr(DTP2.Date) then
      begin
         ShowMessage('계약일자을 점검하세요!!');
         Exit;
      end
   else
      if DateToStr(DTP2.Date) > DateToStr(DTP3.Date) then
      begin
         ShowMessage('계약기간을 점검하세요!!(FROM > TO)');
         Exit;
      end;

   CDS_ContT.Active := True;
   CDS_ContT.First;
   while not CDS_ContT.Eof do
      begin
         if (Trim(CDS_ContT.FieldByName('A_CONT_NO').AsString) <> '') and
            (Trim(CDS_ContT.FieldByName('Stateflag').AsString) = 'Y') then
            begin
               Showmessage(CDS_ContT.FieldByName('A_CONT_NO').AsString + '번으로 계약된 품의입니다.');
               Exit;
            end;
         CDS_ContT.Next;
      end;

   //--------------------------------------------------------
   cDate := FORMATDATETIME('YYYY-MM-DD ', now);
   wHour := StrToInt(FormatDateTime('hh', now));
   wMinute := StrToInt(FormatDateTime('nn', now));
   wSecond := StrToInt(FormatDateTime('ss', now));
   //--------------------------------------------------------
   CONT_SEND_CD := stxType2.Caption;
   VENDOR_CD := edVendor_cd.Text;
// 2006-06-01 이주희씨 요청 계약번호 추가시 등록했던 거래처 누락 부분 수정   
   DEPT_CD := stxDept2.Text;
   DEPT_CD_BAR := ConCatDept(stxDept2.Text);
   YR := sedYear2.Text;
   SEQ := '0';

   with CDS_ContM do
      begin
         CONT_WAY_CD
            := IntToStr((CbbBx1ContWayCd.Items.indexof(CbbBx1ContWayCd.Text)) + 1);

         CNSLT_NO := FieldByName('A_CNSLT_NO').AsString;
         BID_NO := FieldByName('A_BID_NO').AsString;

         if stNatcls.Caption = '외 자' then
            NAT_YN := '2'
         else
            NAT_YN := '1';

         CONT_DTE := DateToStr(DTP1.Date);
         REQ_DEPT_CD := FieldByName('A_REQ_DEPT_CD').AsString;
//       VENDOR_CD := FieldByName('A_VENDOR_CD').AsString;
//       2006-06-01 이주희씨 요청 계약번호 추가시 등록했던 거래처 누락 부분 수정
         CONT_SDTE := DateToStr(DTP2.Date);
         CONT_EDTE := DateToStr(DTP3.Date);

         CUR_UNT := IntToStr(combx_Curunt.Items.indexof(combx_Curunt.Text));

         EXP_NM := FieldByName('A_EXP_NM').AsString;
         OCC_CD := '';
         SEND_END_CD := '';
         CONT_CLS := '1';                         // 일반

         case rg3.ItemIndex of
            0: CASH_CD := '1';
            1: CASH_CD := '2';
            2: CASH_CD := '3';
            3: CASH_CD := '4';
         end;
         if CASH_CD <> '4' then
            begin
               CONT_EVI_MONY := StringReplace(ST18.Caption, ',', '', [rfReplaceAll]); // 계약보증금
               if chkBx2.State = cbUnchecked then
                  REFUND_YN := 'N'                // 환불여부
               else
                  REFUND_YN := 'Y';
            end;

         CHRG := FieldByName('A_CHRG').AsString;
         ID := FieldByName('A_ID').AsString;
         USER_DATE := FieldByName('A_USER_DATE').AsString;
         BUY_REQ_CLS := '1';                      // 종전단가정보의 일반계약

         C_CNSLT_CLS := COPY((FieldByName('A_CNSLT_NO').AsString), 1, 1);
         C_DEPT_CD := DeleteBar(COPY((FieldByName('A_CNSLT_NO').AsString), 2, 5));
         C_YR := COPY((FieldByName('A_CNSLT_NO').AsString), 7, 4);
         C_SEQ := COPY((FieldByName('A_CNSLT_NO').AsString), 11, 5);
         if BID_NO <> '' then
            begin
               B_BID_CLS := COPY((FieldByName('A_BID_NO').AsString), 1, 1);
               B_DEPT_CD := DeleteBar(COPY((FieldByName('A_BID_NO').AsString), 2, 5));
               B_YR := COPY((FieldByName('A_BID_NO').AsString), 7, 4);
               B_SEQ := COPY((FieldByName('A_BID_NO').AsString), 11, 5);
            end;                                  // if bid no check
      end;                                        // with CDS_ContM end

   with CDS_ContT do
      begin
         LINE_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         CNSLT_GRP_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         ASSET_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_SUBCD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         CASE_UNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         CONV_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         ACCT_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         REQ_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         CONT_POINT_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         PRC := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MAKER_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         FXASSET_MGTNO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         ACPTNO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         BUD_AGRE_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         // 물품코드에 계약사항을 set.
         PRC_CONT_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CHA_DTETM := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MGT_DEPT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_ACCT_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MTR_FRCT_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DRUG_MGT_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_EDI_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_INS_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_FEECD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SUGA_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_FRM_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DRUG_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_VENDOR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MAKER_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MTR_NM_KOR := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MTR_NM_ENG2 := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MTR_NM_ENG1 := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SZ := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_UNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CASE_UNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CONV_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DCMAL_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_LST_PRC := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_LST_CONT_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_LAST_CONT_EDTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_PRC_CONT_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_BUY_REQ_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_INP_LIST_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SELF_PROD_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_PUBL_EFT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SNUH_EFT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_USE_DEPT_STCK_FLG := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_EQUIP_MGTNO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_POSI_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CHK_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SUGA_CONF_FLAG := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MGT_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_KIND := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SAVE_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_REQ_PERS_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CNTNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_PKG_CNTNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_PKG_SZ := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DRUG_GRP := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CMT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_AVG_USE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CUR_STCK := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_REG_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_INF_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DEL_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DEL_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_UPDT_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_UPDTPS := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         i := 0;
         j := ContEndMtrCnt;                      // 계약수량 점검(j을 사용한 것은 오류 시 예전의 계약수량을 갖기위해).
         sum := 0;
         TEMP_BUD_AGRE_NO := '';
         First;
         while not Eof do
            begin
               if FieldByName('Stateflag').AsString = 'Y' then
                  begin
                     LINE_NO[i] := IntToStr(i + 1);
                     CNSLT_GRP_CD[i] := FieldByName('A_CNSLT_GRP_CD').AsString;
                     ASSET_CLS[i] := FieldByName('A_ASSET_CLS').AsString;
                     MTR_CD[i] := FieldByName('A_MTR_CD').AsString;
                     MTR_SUBCD[i] := FieldByName('A_MTR_SUBCD').AsString;
                     CASE_UNT[i] := FieldByName('A_CASE_UNT').AsString;
                     CONV_QTY[i] := FieldByName('A_CONV_QTY').AsString;
                     ACCT_CD[i] := FieldByName('A_ACCT_CD').AsString;
                     REQ_QTY[i] := FieldByName('A_REQ_QTY').AsString;
                     CONT_POINT_QTY[i] := FieldByName('A_CONT_POINT_QTY').AsString;
                     PRC[i] := FieldByName('A_PRC').AsString;
                     MONY[i] := FieldByName('A_MONY').AsString;
                     MAKER_CD[i] := FieldByName('A_MAKER_CD').AsString;
                     ACPTNO[i] := FieldByName('A_ACPTNO').AsString;
                     BUD_AGRE_NO[i] := FieldByName('D_BUD_AGRE_NO').AsString;
                     TEMP_BUD_AGRE_NO := BUD_AGRE_NO[i];

                     // 품의서 명세에서 구매요구번호를 읽는다.
                     CDS_Cnslt1.Active := False;
                     with CDS_Cnslt1 do
                        begin
                           //ge0_d_01.sql gec_sel_GECNSTDT_01:
                           SQL.Clear;
                           SQL.Text := ' select BUY_REQ_NO,                    '
                              + '        CASE_UNT,                      '
                              + '        CONV_QTY                       '
                              + '   from GECNSTDT                       '
                              + '  Where ASSET_CLS   = :I_ASSET_CLS     '
                              + '    and MTR_CD      = :I_MTR_CD        '
                              + '    and MTR_SUBCD   = :I_MTR_SUBCD     '
                              + '    and CNSLT_CLS   = :I_CNSLT_CLS     '
                              + '    and DEPT_CD     = :I_DEPT_CD       '
                              + '    and YR          = :I_YR            '
                              + '    and SEQ         = :I_SEQ           ';
                           parameters.ParamByName('I_ASSET_CLS').Value
                              := CDS_ContT.FieldByName('A_ASSET_CLS').AsString;
                           parameters.ParamByName('I_MTR_CD').Value := CDS_ContT.FieldByName('A_MTR_CD').AsString;
                           parameters.ParamByName('I_MTR_SUBCD').Value
                              := CDS_ContT.FieldByName('A_MTR_SUBCD').AsString;
                           parameters.ParamByName('I_CNSLT_CLS').Value := COPY((CDS_ContM.FieldByName('A_CNSLT_NO').AsString), 1, 1);
                           parameters.ParamByName('I_DEPT_CD').Value
                              := DeleteBar(COPY((CDS_ContM.FieldByName('A_CNSLT_NO').AsString),
                              2, 5));
                           parameters.ParamByName('I_YR').Value
                              := COPY((CDS_ContM.FieldByName('A_CNSLT_NO').AsString), 7, 4);
                           parameters.ParamByName('I_SEQ').Value
                              := StrToIntDef(COPY((CDS_ContM.FieldByName('A_CNSLT_NO').AsString), 11, 5), 0);
                        end;
                     CDS_Cnslt1.Active := True;

                     // 구매요구에서 고정자산관리번호를 가져온다.
                     CDS_Req.Active := False;
                     with CDS_Req do
                        begin
                           parameters.ParamByName('I_ASSET_CLS').Value
                              := CDS_ContT.FieldByName('A_ASSET_CLS').AsString;
                           parameters.ParamByName('I_MTR_CD').Value := CDS_ContT.FieldByName('A_MTR_CD').AsString;
                           parameters.ParamByName('I_MTR_SUBCD').Value
                              := CDS_ContT.FieldByName('A_MTR_SUBCD').AsString;
                           parameters.ParamByName('I_BUY_CLS').Value
                              := COPY((CDS_Cnslt1.FieldByName('BUY_REQ_NO').AsString), 1, 1);
                           parameters.ParamByName('I_DEPT_CD').Value
                              := DeleteBar(COPY((CDS_Cnslt1.FieldByName('BUY_REQ_NO').AsString),
                              2, 5));
                           parameters.ParamByName('I_YR').Value
                              := COPY((CDS_Cnslt1.FieldByName('BUY_REQ_NO').AsString), 7, 4);
                           parameters.ParamByName('I_SEQ').Value
                              := StrToIntDef(COPY((CDS_Cnslt1.FieldByName('BUY_REQ_NO').AsString), 11, 5), 0);
                        end;
                     CDS_Req.Active := True;
                     FXASSET_MGTNO[i] := CDS_Req.FieldByName('FXASSET_MGTNO').AsString;
                     DeleteBar(COPY((CDS_Cnslt1.FieldByName('BUY_REQ_NO').AsString), 2, 5));

                     CDS_Cnslt1.Active := False;
                     CDS_Req.Active := False;
                     // ---------------------------------------------------------------
                     // 물품코드정보을 읽어서 SET
                     CDS_Mtr.Active := False;
                     with CDS_Mtr do
                        begin
                           parameters.ParamByName('I_ASSET_CLS').Value
                              := CDS_ContT.FieldByName('A_ASSET_CLS').AsString;
                           parameters.ParamByName('I_MTR_CD').Value := CDS_ContT.FieldByName('A_MTR_CD').AsString;
                           parameters.ParamByName('I_MTR_SUBCD').Value
                              := CDS_ContT.FieldByName('A_MTR_SUBCD').AsString;
                        end;
                     CDS_Mtr.Active := True;

                     // 물품코드에 계약사항을 set.
                     PRC_CONT_YN[i] := 'N';       // 일반계약 이므로
                     //--------------------------------------------------------------------------------
                     if wSecond = 59 then
                        begin
                           if wMinute = 59 then
                              begin
                                 if wHour = 23 then
                                    begin
                                       wHour := 0;
                                       wMinute := 0;
                                       wSecond := 0;
                                    end
                                 else
                                    begin
                                       inc(wHour);
                                       wMinute := 0;
                                       wSecond := 0;
                                    end;
                              end
                           else
                              begin
                                 wSecond := 0;
                                 inc(wMinute);
                              end;
                        end
                     else
                        inc(wSecond);

                     C_CHA_DTETM[i] := cDate
                        + IntToStr(wHour) + ':'
                        + IntToStr(wMinute) + ':'
                        + IntToStr(wSecond);
                     //--------------------------------------------------------------------------------
                     C_MGT_DEPT[i] := CDS_Mtr.FieldByName('MGT_DEPT').AsString;
                     C_ACCT_CD[i] := CDS_Mtr.FieldByName('ACCT_CD').AsString;
                     C_MTR_FRCT_CLS[i] := CDS_Mtr.FieldByName('MTR_FRCT_CLS').AsString;
                     C_DRUG_MGT_CLS[i] := CDS_Mtr.FieldByName('DRUG_MGT_CLS').AsString;
                     C_EDI_NO[i] := CDS_Mtr.FieldByName('EDI_NO').AsString;
                     C_INS_CLS[i] := CDS_Mtr.FieldByName('INS_CLS').AsString;
                     C_FEECD[i] := CDS_Mtr.FieldByName('FEECD').AsString;
                     C_SUGA_DTE[i] := CDS_Mtr.FieldByName('SUGA_DTE').AsString;
                     C_FRM_CLS[i] := CDS_Mtr.FieldByName('FRM_CLS').AsString;
                     C_DRUG_CLS[i] := CDS_Mtr.FieldByName('DRUG_CLS').AsString;
                     C_VENDOR_CD[i] := CDS_Mtr.FieldByName('VENDOR_CD').AsString;
                     C_MAKER_CD[i] := CDS_Mtr.FieldByName('MAKER_CD').AsString;
                     C_MTR_NM_KOR[i] := CDS_Mtr.FieldByName('MTR_NM_KOR').AsString;
                     C_MTR_NM_ENG2[i] := CDS_Mtr.FieldByName('MTR_NM_ENG2').AsString;
                     C_MTR_NM_ENG1[i] := CDS_Mtr.FieldByName('MTR_NM_ENG1').AsString;
                     C_SZ[i] := CDS_Mtr.FieldByName('SZ').AsString;
                     C_UNT[i] := CDS_Mtr.FieldByName('UNT').AsString;
                     C_CASE_UNT[i] := CDS_Mtr.FieldByName('CASE_UNT').AsString;
                     C_CONV_QTY[i] := CDS_Mtr.FieldByName('CONV_QTY').AsFloat;
                     C_DCMAL_YN[i] := CDS_Mtr.FieldByName('DCMAL_YN').AsString;
                     C_LST_PRC[i] := CDS_Mtr.FieldByName('LST_PRC').AsString;
                     C_LST_CONT_DTE[i] := CDS_Mtr.FieldByName('LST_CONT_DTE').AsString;
                     C_LAST_CONT_EDTE[i] := CDS_Mtr.FieldByName('DCMAL_YN').AsString;
                     C_PRC_CONT_YN[i] := CDS_Mtr.FieldByName('PRC_CONT_YN').AsString;
                     C_BUY_REQ_YN[i] := CDS_Mtr.FieldByName('BUY_REQ_YN').AsString;
                     C_INP_LIST_CD[i] := CDS_Mtr.FieldByName('INP_LIST_CD').AsString;
                     C_SELF_PROD_CD[i] := CDS_Mtr.FieldByName('SELF_PROD_CD').AsString;
                     C_PUBL_EFT[i] := CDS_Mtr.FieldByName('PUBL_EFT').AsString;
                     C_SNUH_EFT[i] := CDS_Mtr.FieldByName('SNUH_EFT').AsString;
                     C_USE_DEPT_STCK_FLG[i] := CDS_Mtr.FieldByName('USE_DEPT_STCK_FLG').AsString;
                     C_EQUIP_MGTNO[i] := CDS_Mtr.FieldByName('EQUIP_MGTNO').AsString;
                     C_POSI_CD[i] := CDS_Mtr.FieldByName('POSI_CD').AsString;
                     C_CHK_YN[i] := CDS_Mtr.FieldByName('CHK_YN').AsString;
                     C_SUGA_CONF_FLAG[i] := CDS_Mtr.FieldByName('SUGA_CONF_FLAG').AsString;
                     C_REQ_PERS_NO[i] := CDS_Mtr.FieldByName('REQ_PERS_NO').AsString;
                     C_CNTNT[i] := ' ';
                     C_PKG_CNTNT[i] := ' ';
                     C_PKG_SZ[i] := ' ';
                     C_DRUG_GRP[i] := ' ';
                     C_CMT[i] := ' ';
                     C_AVG_USE[i] := 0;
                     C_CUR_STCK[i] := 0;
                     C_REG_DTE[i] := ' ';
                     C_INF_YN[i] := ' ';
                     C_DEL_YN[i] := ' ';
                     C_DEL_DTE[i] := ' ';
                     C_UPDT_DTE[i] := ' ';
                     C_UPDTPS[i] := ' ';

                     if CDS_ContM.FieldByName('A_REQ_DEPT_CD').AsString = 'FSNC' then
                        begin
                           C_MGT_CLS[i] := Copy((FieldByName('A_CNSLT_GRP_CD').AsString), 1, 1);
                           C_KIND[i] := Copy((FieldByName('A_CNSLT_GRP_CD').AsString), 2, 2);
                           C_SAVE_CLS[i] := Copy((FieldByName('A_CNSLT_GRP_CD').AsString), 4, 1);
                        end;

                     CDS_Mtr.Active := False;
                     // ---------------------------------------------------------------

                     inc(i);
                     inc(j);                      // 품의의 계약완료건수 점검.
                     sum := sum + FieldByName('A_MONY').AsFloat;
                  end                             // if FieldByName('Stateflag').AsString = 'Y' then
               else
                  begin
                     sum := sum + FieldByName('A_MONY').AsFloat;
                  end;                            // if FieldByName('Stateflag').AsString = 'Y' end

               Next;
            end;                                  // while end
      end;                                        // with CDS_PrcT end

   if CnsltEndMtrCnt = j then
      CONT_END_CLS := 'Y'
   else
      CONT_END_CLS := '';

   CONT_MONY := FloatToStr(sum);
   MTR_CNT := IntToStr(j);

   CONT_MTR_CNT := IntToStr(j);
   ROW_CNT := IntToStr(i);

   if i = 0 then
      ShowMessage('선택 된 자료가 없습니다!! 확인 후 다시 하세요!!')
   else
      begin
         rv := ge0_t_01_043(ORG_5
            , ROW_CNT
            , CONT_SEND_CD
            , DEPT_CD
            , DEPT_CD_BAR
            , YR
            , SEQ
            , REQ_DEPT_CD
            , CNSLT_NO
            , BID_NO
            , NAT_YN
            , CONT_DTE
            , VENDOR_CD
            , CONT_WAY_CD
            , CONT_SDTE
            , CONT_EDTE
            , CUR_UNT
            , CONT_MONY
            , MTR_CNT
            , EXP_NM
            , OCC_CD
            , SEND_END_CD
            , CONT_CLS
            , CONT_EVI_MONY
            , CASH_CD
            , REFUND_YN
            , CHRG
            , ID
            , USER_DATE
            , LINE_NO
            , CNSLT_GRP_CD
            , ASSET_CLS
            , MTR_CD
            , MTR_SUBCD
            , CASE_UNT
            , CONV_QTY
            , ACCT_CD
            , REQ_QTY
            , CONT_POINT_QTY
            , PRC
            , MONY
            , MAKER_CD
            , ACPTNO
            , FXASSET_MGTNO
            , C_CNSLT_CLS
            , C_DEPT_CD
            , C_YR
            , C_SEQ
            , B_BID_CLS
            , B_DEPT_CD
            , B_YR
            , B_SEQ
            , CONT_END_CLS
            , CONT_MTR_CNT
            , BUY_REQ_CLS
            , PRC_CONT_YN
            , C_CHA_DTETM
            {/물품코드사항/}, C_MGT_DEPT
            , C_ACCT_CD
            , C_MTR_FRCT_CLS
            , C_DRUG_MGT_CLS
            , C_EDI_NO
            , C_INS_CLS
            , C_FEECD
            , C_SUGA_DTE
            , C_FRM_CLS
            , C_DRUG_CLS
            , C_VENDOR_CD
            , C_MAKER_CD
            , C_MTR_NM_KOR
            , C_MTR_NM_ENG2
            , C_MTR_NM_ENG1
            , C_SZ
            , C_UNT
            , C_CASE_UNT
            , C_CONV_QTY
            , C_DCMAL_YN
            , C_LST_PRC
            , C_LST_CONT_DTE
            , C_LAST_CONT_EDTE
            , C_PRC_CONT_YN
            , C_BUY_REQ_YN
            , C_INP_LIST_CD
            , C_SELF_PROD_CD
            , C_PUBL_EFT
            , C_SNUH_EFT
            , C_USE_DEPT_STCK_FLG
            , C_EQUIP_MGTNO
            , C_POSI_CD
            , C_CHK_YN
            , C_SUGA_CONF_FLAG
            , C_MGT_CLS
            , C_KIND
            , C_SAVE_CLS
            , C_REQ_PERS_NO
            , C_DRUG_GRP
            , C_CMT
            , C_AVG_USE
            , C_CUR_STCK
            , C_REG_DTE
            , C_DEL_YN
            , C_DEL_DTE
            , C_UPDT_DTE
            , C_UPDTPS
            , TEMP_BUD_AGRE_NO
            );

         if rv <= 0 then
            showmessage('일반계약 추가작업이 되지 않았습니다. ' + IntToStr(rv))
         else
            begin
               edtNum2.Text := IntToStr(rv);      // 새로운 seq부여
               showmessage('성공적으로 일반계약이 추가되었습니다.');
               FlagClear(CDS_ContT, 'Stateflag');
               // 전체선택 토글
               spb1.Visible := True;
               spb0.Visible := False;

               bbtNew_Cont.Visible := False;
               bbtNew_Prc.Visible := False;
            end;
      end;                                        // else end
end;

procedure TGE3109S0.bbtDelete_ContClick(Sender: TObject);
var
   i, j, rv: Integer;
   ROW_CNT, CONT_SEND_CD, DEPT_CD, YR, SEQ, CONT_NO, VENDOR_CD, C_CNSLT_CLS,
      C_DEPT_CD, C_YR, C_SEQ, B_BID_CLS, B_DEPT_CD, B_YR, B_SEQ, CONT_END_CLS,
      CONT_MTR_CNT, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, CONT_DTE: Variant;
begin
   if MessageDlg('현재의 일반 계약번호를 삭제하시겠습니까?',
      mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   CONT_SEND_CD := stxType2.Caption;
   DEPT_CD := stxDept2.Text;
   YR := sedYear2.Text;
   SEQ := Trim(edtNum2.Text);
   CONT_DTE := DateToStr(DTP1.Date);

   with CDS_ContM do
      begin
         CDS_M_Cnslt.Active := False;
         with CDS_M_Cnslt do
            begin
               parameters.ParamByName('I_CNSLT_CLS').Value
                  := COPY((CDS_ContM.FieldByName('A_CNSLT_NO').AsString), 1, 1);
               parameters.ParamByName('I_DEPT_CD').Value
                  := DeleteBar(COPY((CDS_ContM.FieldByName('A_CNSLT_NO').AsString), 2, 5));
               parameters.ParamByName('I_YR').Value
                  := COPY((CDS_ContM.FieldByName('A_CNSLT_NO').AsString), 7, 4);
               parameters.ParamByName('I_SEQ').Value
                  := StrToIntDef(COPY((CDS_ContM.FieldByName('A_CNSLT_NO').AsString), 11, 5), 0);
            end;
         CDS_M_Cnslt.Active := True;
         CnsltEndMtrCnt := CDS_M_Cnslt.FieldByName('MTR_CNT').AsInteger;
         ContEndMtrCnt := CDS_M_Cnslt.FieldByName('CONT_MTR_CNT').AsInteger;
         CDS_M_Cnslt.Active := False;
         C_CNSLT_CLS := COPY((FieldByName('A_CNSLT_NO').AsString), 1, 1);
         C_DEPT_CD := DeleteBar(COPY((FieldByName('A_CNSLT_NO').AsString), 2, 5));
         C_YR := COPY((FieldByName('A_CNSLT_NO').AsString), 7, 4);
         C_SEQ := COPY((FieldByName('A_CNSLT_NO').AsString), 11, 5);
         //--------------------------------------------------------------

         CONT_NO := '';
         VENDOR_CD := FieldByName('A_VENDOR_CD').AsString;

         if FieldByName('A_BID_NO').AsString <> '' then
            begin                                 // 자료가 있는 경우(입찰)
               B_BID_CLS := COPY((FieldByName('A_BID_NO').AsString), 1, 1);
               B_DEPT_CD := DeleteBar(COPY((FieldByName('A_BID_NO').AsString), 2, 5));
               B_YR := COPY((FieldByName('A_BID_NO').AsString), 7, 4);
               B_SEQ := COPY((FieldByName('A_BID_NO').AsString), 11, 5);
            end                                   // if bid no check
         else
            B_BID_CLS := '';                      // 자료가 없는 경우(수의)
      end;                                        // with CDS_ContM end

   with CDS_ContT do
      begin
         LINE_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         ASSET_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_SUBCD := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         i := 0;
         j := ContEndMtrCnt;                      // 계약수량 점검(j을 사용한 것은 오류 시 예전의 계약수량을 갖기위해).
         First;
         while not Eof do
            begin
               LINE_NO[i] := FieldByName('A_LINE_NO').AsString;
               ASSET_CLS[i] := FieldByName('A_ASSET_CLS').AsString;
               MTR_CD[i] := FieldByName('A_MTR_CD').AsString;
               MTR_SUBCD[i] := FieldByName('A_MTR_SUBCD').AsString;

               i := i + 1;
               j := j - 1;                        // 품의의 계약완료건수 점검.

               Next;
            end;                                  // while end
      end;                                        // with CDS_PrcT end

   CONT_END_CLS := '';
   CONT_MTR_CNT := IntToStr(j);
   ROW_CNT := IntToStr(i);

   rv := ge0_t_01_044(ROW_CNT, CONT_SEND_CD, DEPT_CD, YR, SEQ, CONT_DTE, CONT_NO,
      VENDOR_CD, C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ, B_BID_CLS,
      B_DEPT_CD, B_YR, B_SEQ, CONT_END_CLS, CONT_MTR_CNT,
      LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD);

   if rv <= 0 then
      showmessage('일반계약 삭제작업이 되지 않았습니다.')
   else
      begin
         showmessage('성공적으로 일반계약이 삭제되었습니다.');
         CDS_ContM.Active := False;
         CDS_ContM.Active := True;
         CDS_ContT.Active := False;
         CDS_ContT.Active := True;
         // 상단 SET내용 CLEAR
         ed1.Text := '';
         edVendor_cd.Text := '';
         edVendor_nm.Text := '';
         stNatcls.Caption := '';
         st18.Caption := '';
         rg3.ItemIndex := 3;
         chkbx2.State := cbUnchecked;
      end;
end;

procedure TGE3109S0.bbtSave_ContClick(Sender: TObject);
var
   i, rv: Integer;
   chk_flg, ROW_CNT, CONT_DTE, VENDOR_CD, CONT_WAY_CD, CONT_SDTE, CONT_EDTE,
      CUR_UNT, CONT_MONY, MTR_CNT, EXP_NM, CONT_EVI_MONY, CASH_CD, REFUND_YN, CHRG,
      ID, USER_DATE, CONT_SEND_CD, DEPT_CD, YR, SEQ, BUY_REQ_CLS: string;

   CONT_POINT_QTY, PRC, MONY, MAKER_CD, LINE_NO, CNSLT_GRP_CD, ASSET_CLS, MTR_CD,
      MTR_SUBCD, PRC_CONT_YN, C_CHA_DTETM, C_MGT_DEPT, C_ACCT_CD, C_MTR_FRCT_CLS,
      C_DRUG_MGT_CLS, C_EDI_NO, C_INS_CLS, C_FEECD, C_SUGA_DTE, C_FRM_CLS,
      C_DRUG_CLS, C_VENDOR_CD, C_MAKER_CD, C_MTR_NM_KOR, C_MTR_NM_ENG2,
      C_MTR_NM_ENG1, C_SZ, C_UNT, C_CASE_UNT, C_CONV_QTY, C_DCMAL_YN, C_LST_PRC,
      C_LST_CONT_DTE, C_LAST_CONT_EDTE, C_PRC_CONT_YN, C_BUY_REQ_YN, C_INP_LIST_CD,
      C_SELF_PROD_CD, C_PUBL_EFT, C_SNUH_EFT, C_USE_DEPT_STCK_FLG, C_EQUIP_MGTNO,
      C_POSI_CD, C_CHK_YN, C_SUGA_CONF_FLAG, C_MGT_CLS, C_KIND, C_SAVE_CLS,
      C_REQ_PERS_NO, C_DRUG_GRP, C_CMT, C_AVG_USE, C_CUR_STCK, C_REG_DTE, C_DEL_YN,
      C_DEL_DTE, C_UPDT_DTE, C_UPDTPS: Variant;
begin

   if (edVendor_cd.Text = '') or (edVendor_nm.Text = '') then
      begin
         ShowMessage('거래처코드가 누락 되었습니다, 거래처를 입력후 작업하세요');
         Exit;
      end;

   if (DateToStr(DTP5.Date) > DateToStr(DTP3.Date))
      and (MessageDlg('연장일자을 점검하세요(점검:Yes,무시:No)',
      mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      Exit;

   if DateToStr(DTP1.Date) > DateToStr(DTP2.Date) then
      begin
         ShowMessage('계약일자을 점검하세요!!');
         Exit;
      end;

   if DateToStr(DTP2.Date) > DateToStr(DTP3.Date) then
      begin
         ShowMessage('계약기간을 점검하세요!!(FROM > TO)');
         Exit;
      end;

   if not (CDS_ContT.Active) then
      begin
         ShowMessage('저장할 계약 자료가 없습니다');
         Exit;
      end;

   //--------------------------------------------------------
   cDate := FORMATDATETIME('YYYY-MM-DD ', now);
   wHour := StrToInt(FormatDateTime('hh', now));
   wMinute := StrToInt(FormatDateTime('nn', now));
   wSecond := StrToInt(FormatDateTime('ss', now));
   //--------------------------------------------------------

   CONT_DTE := DateToStr(DTP1.Date);
   VENDOR_CD := edVendor_cd.Text;
   CONT_WAY_CD
      := IntToStr((CbbBx1ContWayCd.Items.indexof(CbbBx1ContWayCd.Text)) + 1);
   CONT_SDTE := DateToStr(DTP2.Date);
   CONT_EDTE := DateToStr(DTP3.Date);

   // 화폐단위
   CUR_UNT := IntToStr(combx_Curunt.Items.indexof(combx_Curunt.Text));

   case rg3.ItemIndex of
      0: CASH_CD := '1';
      1: CASH_CD := '2';
      2: CASH_CD := '3';
      3: CASH_CD := '4';
   end;

   if CASH_CD <> '4' then
      begin
         CONT_EVI_MONY := StringReplace(ST18.Caption, ',', '', [rfReplaceAll]);
         if chkBx2.State = cbUnchecked then
            REFUND_YN := 'N'                      // 환불여부
         else
            REFUND_YN := 'Y';
      end;

   EXP_NM := ed1.Text;
   CHRG := s_UserId;
   ID := s_UserId;
   USER_DATE := DateToStr(DTP4.Date);
   CONT_SEND_CD := stxType2.Caption;
   DEPT_CD := stxDept2.Text;
   YR := sedYear2.Text;
   SEQ := Trim(edtNum2.Text);
   BUY_REQ_CLS := '1';

   with CDS_ContT do
      begin
         CONT_POINT_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         PRC := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MAKER_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         LINE_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         CNSLT_GRP_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         ASSET_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_SUBCD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         PRC_CONT_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CHA_DTETM := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MGT_DEPT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_ACCT_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MTR_FRCT_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DRUG_MGT_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_EDI_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_INS_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_FEECD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SUGA_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_FRM_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DRUG_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_VENDOR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MAKER_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MTR_NM_KOR := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MTR_NM_ENG2 := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MTR_NM_ENG1 := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SZ := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_UNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CASE_UNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CONV_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DCMAL_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_LST_PRC := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_LST_CONT_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_LAST_CONT_EDTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_PRC_CONT_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_BUY_REQ_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_INP_LIST_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SELF_PROD_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_PUBL_EFT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SNUH_EFT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_USE_DEPT_STCK_FLG := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_EQUIP_MGTNO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_POSI_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CHK_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SUGA_CONF_FLAG := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_MGT_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_KIND := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_SAVE_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_REQ_PERS_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DRUG_GRP := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CMT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_AVG_USE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_CUR_STCK := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_REG_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DEL_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_DEL_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_UPDT_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         C_UPDTPS := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         i := 0;
         sum := 0;
         chk_flg := 'N';
         First;
         while not EOF do
            begin
               if FieldByName('Stateflag').AsString = 'Y' then
                  begin
                     chk_flg := 'Y';

                     CONT_POINT_QTY[i] := FieldByName('A_CONT_POINT_QTY').AsString;
                     PRC[i] := FieldByName('A_PRC').AsString;
                     MONY[i] := FieldByName('A_MONY').AsString;
                     MAKER_CD[i] := FieldByName('A_MAKER_CD').AsString;
                     LINE_NO[i] := FieldByName('A_LINE_NO').AsString;
                     CNSLT_GRP_CD[i] := FieldByName('A_CNSLT_GRP_CD').AsString;
                     // ---------------------------------------------------------------
                     // 물품코드정보을 읽어서 SET
                     CDS_Mtr.Active := False;
                     with CDS_Mtr do
                        begin
                           parameters.ParamByName('I_ASSET_CLS').Value := CDS_ContT.FieldByName('A_ASSET_CLS').AsString;
                           parameters.ParamByName('I_MTR_CD').Value := CDS_ContT.FieldByName('A_MTR_CD').AsString;
                           parameters.ParamByName('I_MTR_SUBCD').Value := CDS_ContT.FieldByName('A_MTR_SUBCD').AsString;
                        end;
                     CDS_Mtr.Active := True;
                     // 물품코드에 계약사항을 set.
                     ASSET_CLS[i] := CDS_ContT.FieldByName('A_ASSET_CLS').AsString;
                     MTR_CD[i] := CDS_ContT.FieldByName('A_MTR_CD').AsString;
                     MTR_SUBCD[i] := CDS_ContT.FieldByName('A_MTR_SUBCD').AsString;
                     // 물품코드변경 사항set.(예전 사항 SET)
                     PRC_CONT_YN[i] := CDS_Mtr.FieldByName('PRC_CONT_YN').AsString;
                     //----------------------------------------------------------------------
                     if wSecond = 59 then
                        begin
                           if wMinute = 59 then
                              begin
                                 if wMinute = 23 then
                                    begin
                                       wHour := 0;
                                       wMinute := 0;
                                       wSecond := 0;
                                    end
                                 else
                                    begin
                                       inc(wHour);
                                       wMinute := 0;
                                       wSecond := 0;
                                    end;
                              end
                           else
                              begin
                                 wSecond := 0;
                                 inc(wMinute);
                              end;
                        end
                     else
                        inc(wSecond);

                     C_CHA_DTETM[i] := cDate + IntToStr(wHour) + ':' + IntToStr(wMinute)
                        + ':' + IntToStr(wSecond);
                     //----------------------------------------------------------------------
                     C_MGT_DEPT[i] := CDS_Mtr.FieldByName('MGT_DEPT').AsString;
                     C_ACCT_CD[i] := CDS_Mtr.FieldByName('ACCT_CD').AsString;
                     C_MTR_FRCT_CLS[i] := CDS_Mtr.FieldByName('MTR_FRCT_CLS').AsString;
                     C_DRUG_MGT_CLS[i] := CDS_Mtr.FieldByName('DRUG_MGT_CLS').AsString;
                     C_EDI_NO[i] := CDS_Mtr.FieldByName('EDI_NO').AsString;
                     C_INS_CLS[i] := CDS_Mtr.FieldByName('INS_CLS').AsString;
                     C_FEECD[i] := CDS_Mtr.FieldByName('FEECD').AsString;
                     C_SUGA_DTE[i] := CDS_Mtr.FieldByName('SUGA_DTE').AsString;
                     C_FRM_CLS[i] := CDS_Mtr.FieldByName('FRM_CLS').AsString;
                     C_DRUG_CLS[i] := CDS_Mtr.FieldByName('DRUG_CLS').AsString;
                     C_VENDOR_CD[i] := CDS_Mtr.FieldByName('VENDOR_CD').AsString;
                     C_MAKER_CD[i] := CDS_Mtr.FieldByName('MAKER_CD').AsString;
                     C_MTR_NM_KOR[i] := CDS_Mtr.FieldByName('MTR_NM_KOR').AsString;
                     C_MTR_NM_ENG2[i] := CDS_Mtr.FieldByName('MTR_NM_ENG2').AsString;
                     C_MTR_NM_ENG1[i] := CDS_Mtr.FieldByName('MTR_NM_ENG1').AsString;
                     C_SZ[i] := CDS_Mtr.FieldByName('SZ').AsString;
                     C_UNT[i] := CDS_Mtr.FieldByName('UNT').AsString;
                     C_CASE_UNT[i] := CDS_Mtr.FieldByName('CASE_UNT').AsString;
                     C_CONV_QTY[i] := CDS_Mtr.FieldByName('CONV_QTY').AsFloat;
                     C_DCMAL_YN[i] := CDS_Mtr.FieldByName('DCMAL_YN').AsString;
                     C_LST_PRC[i] := CDS_Mtr.FieldByName('LST_PRC').AsString;
                     C_LST_CONT_DTE[i] := CDS_Mtr.FieldByName('LST_CONT_DTE').AsString;
                     C_LAST_CONT_EDTE[i] := CDS_Mtr.FieldByName('DCMAL_YN').AsString;
                     C_PRC_CONT_YN[i] := CDS_Mtr.FieldByName('PRC_CONT_YN').AsString;
                     C_BUY_REQ_YN[i] := CDS_Mtr.FieldByName('BUY_REQ_YN').AsString;
                     C_INP_LIST_CD[i] := CDS_Mtr.FieldByName('INP_LIST_CD').AsString;
                     C_SELF_PROD_CD[i] := CDS_Mtr.FieldByName('SELF_PROD_CD').AsString;
                     C_PUBL_EFT[i] := CDS_Mtr.FieldByName('PUBL_EFT').AsString;
                     C_SNUH_EFT[i] := CDS_Mtr.FieldByName('SNUH_EFT').AsString;
                     C_USE_DEPT_STCK_FLG[i]
                        := CDS_Mtr.FieldByName('USE_DEPT_STCK_FLG').AsString;
                     C_EQUIP_MGTNO[i] := CDS_Mtr.FieldByName('EQUIP_MGTNO').AsString;
                     C_POSI_CD[i] := CDS_Mtr.FieldByName('POSI_CD').AsString;
                     C_CHK_YN[i] := CDS_Mtr.FieldByName('CHK_YN').AsString;
                     C_SUGA_CONF_FLAG[i] := CDS_Mtr.FieldByName('SUGA_CONF_FLAG').AsString;
                     C_REQ_PERS_NO[i] := CDS_Mtr.FieldByName('REQ_PERS_NO').AsString;
                     C_DRUG_GRP[i] := ' ';
                     C_CMT[i] := ' ';
                     C_AVG_USE[i] := 0;
                     C_CUR_STCK[i] := 0;
                     C_REG_DTE[i] := ' ';
                     C_DEL_YN[i] := ' ';
                     C_DEL_DTE[i] := ' ';
                     C_UPDT_DTE[i] := ' ';
                     C_UPDTPS[i] := ' ';

                     CDS_Mtr.Active := False;
                     // ---------------------------------------------------------------
                     inc(i);
                     sum := sum + CDS_ContT.FieldByName('A_MONY').AsFloat;
                  end                             // if end
               else
                  sum := sum + CDS_ContT.FieldByName('A_MONY').AsFloat;
               Next
            end;                                  // while not EOF do
      end;                                        //    with CDS_ContT do end

   //    if chk_flg <> 'Y' then
   //       begin
   //          ShowMessage('선택하신 자료가 없습니다.(선택 후 수정하세요)!!');
   //          Exit;
   //       end;

   ROW_CNT := IntToStr(i);
   CONT_MONY := FloatToStr(sum);

   //LCN  CONT_EVI_MONY := ST18.Caption;   //13,222이렇게 되었을경우 디비저장시 오류발생
   CONT_EVI_MONY := StringReplace(ST18.Caption, ',', '', [rfReplaceAll]);

   MTR_CNT := IntToStr(CDS_ContT.recordCount);

   rv := ge0_t_01_046(ROW_CNT, CONT_OLD_DTE, CONT_DTE, VENDOR_CD, CONT_WAY_CD,
      CONT_SDTE, CONT_EDTE, CUR_UNT, CONT_MONY, MTR_CNT, EXP_NM,
      CONT_EVI_MONY, CASH_CD, REFUND_YN, CHRG, ID, USER_DATE,
      CONT_SEND_CD, DEPT_CD, YR, SEQ, BUY_REQ_CLS, CONT_POINT_QTY,
      PRC, MONY, MAKER_CD, LINE_NO, CNSLT_GRP_CD, ASSET_CLS,
      MTR_CD, MTR_SUBCD, PRC_CONT_YN, C_CHA_DTETM, C_MGT_DEPT,
      C_ACCT_CD, C_MTR_FRCT_CLS, C_DRUG_MGT_CLS, C_EDI_NO,
      C_INS_CLS, C_FEECD, C_SUGA_DTE, C_FRM_CLS, C_DRUG_CLS,
      C_VENDOR_CD, C_MAKER_CD, C_MTR_NM_KOR, C_MTR_NM_ENG2,
      C_MTR_NM_ENG1, C_SZ, C_UNT, C_CASE_UNT, C_CONV_QTY,
      C_DCMAL_YN, C_LST_PRC, C_LST_CONT_DTE, C_LAST_CONT_EDTE,
      C_PRC_CONT_YN, C_BUY_REQ_YN, C_INP_LIST_CD, C_SELF_PROD_CD,
      C_PUBL_EFT, C_SNUH_EFT, C_USE_DEPT_STCK_FLG, C_EQUIP_MGTNO,
      C_POSI_CD, C_CHK_YN, C_SUGA_CONF_FLAG, C_MGT_CLS, C_KIND,
      C_SAVE_CLS, C_REQ_PERS_NO, C_DRUG_GRP, C_CMT, C_AVG_USE,
      C_CUR_STCK, C_REG_DTE, C_DEL_YN, C_DEL_DTE, C_UPDT_DTE,
      C_UPDTPS);

   if rv <= 0 then
      showmessage('수정한 내용의 저장작업이 되지 않았습니다.')
   else
      begin
         showmessage('성공적으로 저장되었습니다.');
         FlagClear(CDS_ContT, 'StateFlag');
      end;

   spb1.Visible := True;
   spb0.Visible := False;

end;

procedure TGE3109S0.edVendor_cdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      spbVend1Click(Sender);
end;

procedure TGE3109S0.DS_ContTDataChange(Sender: TObject; Field: TField);
var
   i: Integer;
begin                                             // CDSet2의 제조회사 5개를 set
   if (CDS_ContT.State in [dsEdit, dsInsert]) then
      Exit;

   if not (CDSet2.Active) then
      Exit;

   // cdset2의 자료를 찾는다.
   CDSet2.Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD',
      VarArrayOf([CDS_ContT.FieldByName('A_ASSET_CLS').AsString,
      CDS_ContT.FieldByName('A_MTR_CD').AsString,
         CDS_ContT.FieldByName('A_MTR_SUBCD').AsString]), []);

   // row 별로 이동할 때 마다 set되므로 내용을 clear한다.
   // items[11]은 제조회사 코드 자리
   dbgd1.Columns.Items[11].PickList.Clear;
   // 5번을 수행하는데 제조회사 1 ~ 5를 set한다.
   // 1번이 12번째에 위치 해 있음.
   // dbgd1.Columns.Items[11].PickList.Add(CDSet2.FieldByName('MAKER_CD1').AsString);
   // 상단의 내용을 5번 기술시 아래 내용과 동일 함.
   for i := 0 to 4 do
      if (CDSet2.Fields[12 + (2 * i)].AsString <> '') then
         dbgd1.Columns.Items[11].PickList.Add(CDSet2.Fields[12 + (2 * i)].AsString);
end;

procedure TGE3109S0.DS_PrcTDataChange(Sender: TObject; Field: TField);
var
   i: Integer;
begin                                             // CDSet2의 제조회사 5개를 set
   if (CDS_PrcT.State in [dsEdit, dsInsert]) then
      Exit;

   if not (CDSet2.Active) then
      Exit;

   // cdset2의 자료를 찾는다.
   CDSet2.Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD',
      VarArrayOf([CDS_PrcT.FieldByName('A_ASSET_CLS').AsString,
      CDS_PrcT.FieldByName('A_MTR_CD').AsString,
         CDS_PrcT.FieldByName('A_MTR_SUBCD').AsString]), []);

   // row 별로 이동할 때 마다 set되므로 내용을 clear한다.
   // items[11]은 제조회사 코드 자리
   dbgd1.Columns.Items[11].PickList.Clear;
   // 5번을 수행하는데 제조회사 1 ~ 5를 set한다.
   // 1번이 12번째에 위치 해 있음.
   // dbgd1.Columns.Items[11].PickList.Add(CDSet2.FieldByName('MAKER_CD1').AsString);
   // 상단의 내용을 5번 기술시 아래 내용과 동일 함.
   for i := 0 to 4 do
      if (CDSet2.Fields[12 + (2 * i)].AsString <> '') then
         dbgd1.Columns.Items[11].PickList.Add(CDSet2.Fields[12 + (2 * i)].AsString);

end;

procedure TGE3109S0.DTP3Change(Sender: TObject);
begin
   DTP5.Date := DTP3.Date;
end;

procedure TGE3109S0.N1Click(Sender: TObject);
var
   MaxAcptDte: string;
begin
   if Trim(edtNum2.Text) = '0' then
      begin
         ShowMessage('계약번호를 입력후 작업하세요!!');
         Exit;
      end
   else
      begin
         // 접수일자를 조회 한다.
         CDS_AcptDte.Active := False;
         with CDS_AcptDte do
            begin
               parameters.ParamByName('I_CONT_SEND_CD').Value := stxType2.Caption;
               parameters.ParamByName('I_DEPT_CD').Value := stxDept2.Text;
               parameters.ParamByName('I_YR').Value := sedYear2.Text;
               parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum2.Text, 0);
            end;                                  // with end
         CDS_AcptDte.Active := True;
         MaxAcptDte := CDS_AcptDte.FieldByName('MaxAcptDte').AsString;
         CDS_AcptDte.Active := False;

         // 수의계약 품의서 출력
         GE3111R0 := TGE3111R0.Create(Application);
         GE3111R0.QRL_AcptDte.Caption := MaxAcptDte;
         with GE3111R0 do
            begin
               case rg4.ItemIndex of
                  0:
                     begin
                        with GE3111R0.CDSet1.SQL do
                           begin
                              Clear;
                              ADD('Select A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) CONT_NO,                      ');
                              ADD('        A.REQ_DEPT_CD           REQ_DEPT_CD,                                       ');
                              ADD('        A.CNSLT_NO              CNSLT_NO,                                          ');
                              ADD('        A.CONT_DTE              CONT_DTE,                                          ');
                              ADD('        A.VENDOR_CD             VENDOR_CD,                                         ');
                              ADD('        A.CONT_WAY_CD           CONT_WAY_CD,                                       ');
                              ADD('        A.CONT_SDTE             CONT_SDTE,                                         ');
                              ADD('        A.CONT_EDTE             CONT_EDTE,                                         ');
                              ADD('        A.CUR_UNT               CUR_UNT,                                           ');
                              ADD('        A.CONT_MONY             CONT_MONY,                                         ');
                              ADD('        A.MTR_CNT               MTR_CNT,                                           ');
                              ADD('        A.EXP_NM                EXP_NM,                                            ');
                              ADD('        A.OCC_CD                OCC_CD,                                            ');
                              ADD('        A.SEND_END_CD           SEND_END_CD,                                       ');
                              ADD('        A.CONT_CLS 						CONT_CLS,                                          ');
                              ADD('        A.CHRG                  CHRG,                                              ');
                              ADD('        A.ID                    ID,                                                ');
                              ADD('        A.USER_DATE             USER_DATE,                                         ');
                              ADD('        B.LINE_NO               LINE_NO,                                           ');
                              ADD('        B.CNSLT_GRP_CD          CNSLT_GRP_CD,                                      ');
                              ADD('        B.ASSET_CLS             ASSET_CLS,                                         ');
                              ADD('        B.MTR_CD								MTR_CD,                                            ');
                              ADD('        B.MTR_SUBCD             MTR_SUBCD,                                         ');
                              ADD('        B.CASE_UNT              CASE_UNT,                                          ');
                              ADD('        B.CONV_QTY              CONV_QTY,                                          ');
                              ADD('        B.ACCT_CD               ACCT_CD,                                           ');
                              ADD('        B.REQ_QTY               REQ_QTY,                                           ');
                              ADD('        B.CONT_POINT_QTY        QTY,                                               ');
                              ADD('        B.PRC 		              PRC,                                               ');
                              ADD('        B.MONY		              MONY,                                              ');
                              ADD('        B.MAKER_CD	              MAKER_CD,                                          ');
                              ADD('        B.PUTIN_SUM_QTY         PUTIN_SUM_QTY,                                     ');
                              ADD('        B.LST_PUTIN_DTE         LST_PUTIN_DTE,                                     ');
                              ADD('        B.PUTIN_END_YN          PUTIN_END_YN,                                      ');
                              ADD('        B.ACPTNO                ACPTNO,                                            ');
                              ADD('        C.MTR_NM_KOR            MTR_NM_KOR,                                        ');
                              ADD('        C.SZ                    SZ,                                                ');
                              ADD('        C.UNT                   UNT,                                               ');
                              ADD('        D.VENDOR_NM 							VENDOR_NM,                                         ');
                              ADD('        D.PRESI                 PRESI,                                             ');
                              ADD('        D.ADDR                  ADDR,                                              ');
                              ADD('        D.PHONE1                PHONE1,                                            ');
                              ADD('        E.MAKER_NM							MAKER_NM,                                          ');
                              ADD('        F.DEPT_NM               DEPT_NM,                                           ');
                              ADD('        G.CODNAME               CODNAME                                            ');
                              ADD('from   GECDCMNT A, GECDDETT B, GEMTCDIT C, GEVNDIFT D, GEMANCOT E, CCDEPART F, CCCODEST G  ');
                              ADD('Where  A.CONT_SEND_CD     = B.CONT_SEND_CD                                                 ');
                              ADD('And    A.DEPT_CD          = B.DEPT_CD                                                      ');
                              ADD('And    A.YR               = B.YR                                                           ');
                              ADD('And    A.SEQ              = B.SEQ                                                          ');
                              ADD('And    B.ASSET_CLS        = C.ASSET_CLS                                                    ');
                              ADD('And    B.MTR_CD           = C.MTR_CD                                                       ');
                              ADD('And    B.MTR_SUBCD        = C.MTR_SUBCD                                                    ');
                              ADD('And    A.VENDOR_CD        = D.VENDOR_CD                                                    ');
                              ADD('and    C.BUY_REQ_YN       = ''Y''                                                            ');
                              ADD('And    B.MAKER_CD         *= E.MAKER_CD                                                  ');
                              ADD('And    A.REQ_DEPT_CD      *= F.DEPT_CD                                                   ');
                              ADD('And    G.CODEGUBN         = ''156''                                                          ');
                              ADD('And    A.CONT_WAY_CD      = G.CCD                                                          ');
                              ADD('And    A.CONT_SEND_CD     = :I_CONT_SEND_CD                                          ');
                              ADD('And    A.DEPT_CD          = :I_DEPT_CD                                               ');
                              ADD('And    A.YR               = :I_YR                                                    ');
                              ADD('And    A.SEQ              = convert(integer, :I_SEQ)                                                    ');
                              ADD('Order  by B.LINE_NO                                                                        ');
                           end;
                        CDSet1.Parameters.ParamByName('I_CONT_SEND_CD').Value := stxType2.Caption;
                        CDSet1.Parameters.ParamByName('I_DEPT_CD').Value := stxDept2.Text;
                        CDSet1.Parameters.ParamByName('I_YR').Value := sedYear2.Text;
                        CDSet1.Parameters.ParamByName('I_SEQ').Value := edtNum2.Text;
                     end;                         // case 0 end
                  1:
                     begin
                        with GE3111R0.CDSet1.SQL do
                           begin
                              Clear;
                              ADD(' select A.PRC_CONT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) CONT_NO,                       ');
                              ADD('	 A.CNSLT_NO             CNSLT_NO,                                            ');
                              ADD('	 A.CONT_DTE		CONT_DTE,                                            ');
                              ADD('	 A.REQ_DEPT_CD		REQ_DEPT_CD,                                         ');
                              ADD('	 A.VENDOR_CD		VENDOR_CD,                                           ');
                              ADD('	 A.CONT_SDTE		CONT_SDTE,                                           ');
                              ADD('	 A.CONT_EDTE		CONT_EDTE,                                           ');
                              ADD('	 A.EXT_EDTE		EXT_EDTE,                                            ');
                              ADD('	 A.CUR_UNT		CUR_UNT,                                             ');
                              ADD('	 A.CONT_MONY		CONT_MONY,                                           ');
                              ADD('	 A.MTR_CNT		MTR_CNT,                                             ');
                              ADD('	 A.EXP_NM		EXP_NM,                                              ');
                              ADD('	 A.BID_NO		BID_NO,                                              ');
                              ADD('	 A.CHRG			CHRG,                                                ');
                              ADD('	 A.ID			ID,                                                  ');
                              ADD('	 A.USER_DATE		USER_DATE,                                           ');
                              ADD('	 B.LINE_NO		LINE_NO,                                             ');
                              ADD('	 B.CONT_WAY_CD		CONT_WAY_CD,                                         ');
                              ADD('	 B.CNSLT_GRP_CD		CNSLT_GRP_CD,                                        ');
                              ADD('	 B.ASSET_CLS		ASSET_CLS,                                           ');
                              ADD('	 B.MTR_CD		MTR_CD,                                              ');
                              ADD('	 B.MTR_SUBCD		MTR_SUBCD,                                           ');
                              ADD('	 B.CASE_UNT		CASE_UNT,                                            ');
                              ADD('	 B.CONV_QTY		CONV_QTY,                                            ');
                              ADD('	 B.ACCT_CD		ACCT_CD,                                             ');
                              ADD('	 B.REQ_QTY		REQ_QTY,                                             ');
                              ADD('	 B.CONT_QTY		QTY,                                                 ');
                              ADD('	 B.PRC			PRC,                                                 ');
                              ADD('	 B.CONT_MONY		MONY,                                                ');
                              ADD('	 B.MAKER_CD		MAKER_CD,                                            ');
                              ADD('  B.BUY_REQ_NO		BUY_REQ_NO,                                          ');
                              ADD('	 C.MTR_NM_KOR		MTR_NM_KOR,                                          ');
                              ADD('	 C.SZ			SZ,                                                  ');
                              ADD('	 C.UNT			UNT,                                                 ');
                              ADD('  D.VENDOR_NM		VENDOR_NM,                                           ');
                              ADD('  D.PRESI                PRESI,                                               ');
                              ADD('  D.ADDR                 ADDR,                                                ');
                              ADD('  D.PHONE1               PHONE1,                                              ');
                              ADD('  E.MAKER_NM		MAKER_NM,                                            ');
                              ADD('  F.DEPT_NM              DEPT_NM,                                             ');
                              ADD('  G.CODNAME              CODNAME                                              ');
                              ADD('   from                                                                                      ');
                              ADD('	GEUNCNCT A, GEUNCNDT B, GEMTCDIT C, GEVNDIFT D, GEMANCOT E, CCDEPART F, CCCODEST G   ');
                              ADD('  Where                                                                                      ');
                              ADD('        A.PRC_CONT_CLS = B.PRC_CONT_CLS                                                      ');
                              ADD('    and A.DEPT_CD      = B.DEPT_CD                                                           ');
                              ADD('    and A.YR           = B.YR                                                                ');
                              ADD('    and A.SEQ          = B.SEQ                                                               ');
                              ADD('    and B.ASSET_CLS    = C.ASSET_CLS                                                         ');
                              ADD('    and B.MTR_CD       = C.MTR_CD                                                            ');
                              ADD('    and B.MTR_SUBCD    = C.MTR_SUBCD                                                         ');
                              ADD('    and C.BUY_REQ_YN   = ''Y''                                                                 ');
                              ADD('    and A.VENDOR_CD    = D.VENDOR_CD                                                         ');
                              ADD('    and B.MAKER_CD     *= E.MAKER_CD                                                       ');
                              ADD('    and A.REQ_DEPT_CD  *= F.DEPT_CD                                                        ');
                              ADD('    and G.CODEGUBN     = ''156''                                                               ');
                              ADD('    and B.CONT_WAY_CD  = G.CCD                                                               ');
                              ADD('    and A.PRC_CONT_CLS = :I_PRC_CONT_CLS                                               ');
                              ADD('    and A.DEPT_CD      = :I_DEPT_CD                                                    ');
                              ADD('    and A.YR           = :I_YR                                                         ');
                              ADD('    and A.SEQ          = convert(integer, :I_SEQ)                                                         ');
                           end;

                        GE3111R0.CDSet1.Parameters.ParamByName('I_PRC_CONT_CLS').Value := stxType2.Caption;
                        GE3111R0.CDSet1.Parameters.ParamByName('I_DEPT_CD').Value := stxDept2.Text;
                        GE3111R0.CDSet1.Parameters.ParamByName('I_YR').Value := sedYear2.Text;
                        GE3111R0.CDSet1.Parameters.ParamByName('I_SEQ').Value := edtNum2.Text;
                     end;                         // case 1 end
               end;                               // case end
               // 일반계약 시 만 처리.
               GE3111R0.CDSet1.Active := True;
               (*2004-07-06 *)
               if GE3111R0.CDSet1.RecordCount < 1 then
                  begin
                     ShowMessage(rg4.Items.Strings[rg4.ItemIndex] + '계약 자료가 없습니다.');
                     Free;
                     GE3111R0 := nil;
                     Exit;
                  end;

               QuickRep1.Print;
               GE3111R0.CDSet1.Active := False;

               Free;
               GE3111R0 := nil;

            end;                                  // with GE111R0 end

         case MessageDlg('500만원 이하 시 계약 통지서를 출력합니다.',
            mtConfirmation, [mbYes, mbNo], 0) of
            mrYes:
               begin
                  GE3112R0 := TGE3112R0.Create(Application);
                  GE3112R0.QRL_AcptDte.Caption := MaxAcptDte;
                  with GE3112R0 do
                     begin
                        case rg4.ItemIndex of
                           0:
                              begin
                                 with GE3112R0.CDSet1 do
                                    begin
                                       Active := False;
                                       //ge0_d_01.sql gec_sel_GECDCMNT_03:--EP1
                                       SQL.Clear;
                                       SQL.Text := ' SELECT  A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) CONT_NO             '
                                          + '        ,A.REQ_DEPT_CD                                REQ_DEPT_CD                                         '
                                          + '        ,A.CNSLT_NO                                   CNSLT_NO                                            '
                                          + '        ,A.CONT_DTE                                   CONT_DTE                                            '
                                          + '        ,substring(A.CONT_DTE,1,4)                    CONT_YEAR                                           '
                                          + '        ,A.VENDOR_CD                                  VENDOR_CD                                           '
                                          + '        ,A.CONT_WAY_CD                                CONT_WAY_CD                                         '
                                          + '        ,A.CONT_SDTE                                  CONT_SDTE                                           '
                                          + '        ,A.CONT_EDTE                                  CONT_EDTE                                           '
                                          + '        ,A.CUR_UNT                                    CUR_UNT                                             '
                                          + '        ,A.CONT_MONY                                  CONT_MONY                                           '
                                          + '        ,A.MTR_CNT                                    MTR_CNT                                             '
                                          + '        ,A.EXP_NM                                     EXP_NM                                              '
                                          + '        ,A.OCC_CD                                     OCC_CD                                              '
                                          + '        ,A.SEND_END_CD                                SEND_END_CD                                         '
                                          + '        ,A.CONT_CLS                                   CONT_CLS                                            '
                                          + '        ,A.CHRG                                       CHRG                                                '
                                          + '        ,A.ID                                         ID                                                  '
                                          + '        ,A.USER_DATE                                  USER_DATE                                           '
                                          + '        ,B.LINE_NO                                    LINE_NO                                             '
                                          + '        ,B.CNSLT_GRP_CD                               CNSLT_GRP_CD                                        '
                                          + '        ,B.ASSET_CLS                                  ASSET_CLS                                           '
                                          + '        ,B.MTR_CD                                     MTR_CD                                              '
                                          + '        ,B.MTR_SUBCD                                  MTR_SUBCD                                           '
                                          + '        ,B.CASE_UNT                                   CASE_UNT                                            '
                                          + '        ,B.CONV_QTY                                   CONV_QTY                                            '
                                          + '        ,B.ACCT_CD                                    ACCT_CD                                             '
                                          + '        ,B.REQ_QTY                                    REQ_QTY                                             '
                                          + '        ,B.CONT_POINT_QTY                             QTY                                                 '
                                          + '        ,B.PRC                                        PRC                                                 '
                                          + '        ,B.MONY                                       MONY                                                '
                                          + '        ,B.MAKER_CD                                   MAKER_CD                                            '
                                          + '        ,B.PUTIN_SUM_QTY                              PUTIN_SUM_QTY                                       '
                                          + '        ,B.LST_PUTIN_DTE                              LST_PUTIN_DTE                                       '
                                          + '        ,B.PUTIN_END_YN                               PUTIN_END_YN                                        '
                                          + '        ,B.ACPTNO                                     ACPTNO                                              '
                                          + '        ,C.MTR_NM_KOR                                 MTR_NM_KOR                                          '
                                          + '        ,C.SZ                                         SZ                                                  '
                                          + '        ,C.UNT                                        UNT                                                 '
                                          + '        ,D.VENDOR_NM                                  VENDOR_NM                                           '
                                          + '        ,D.PRESI                                      PRESI                                               '
                                          + '        ,D.ADDR                                       ADDR                                                '
                                          + '        ,D.PHONE1                                     PHONE1                                              '
                                          + '        ,substring(D.BIZSNO,1,3)||''-''||substring(D.BIZSNO,4,2)||''-''||substring(D.BIZSNO,6,5) BIZSNO   '
                                          + '        ,E.MAKER_NM                                   MAKER_NM                                            '
                                          + '        ,F.DEPT_NM                                    DEPT_NM                                             '
                                          + '        ,F.DEPT_NM||''장''                              DEPT_NM1                                          '
                                          + '        ,G.CODNAME                                    CODNAME                                             '
                                          + '        ,A.DEPT_CD                                    DEPT_CD                                             '
                                          + ' FROM    GECDCMNT A                                                                                       '
                                          + '        ,GECDDETT B                                                                                       '
                                          + '        ,GEMTCDIT C                                                                                       '
                                          + '        ,GEVNDIFT D                                                                                       '
                                          + '        ,GEMANCOT E                                                                                       '
                                          + '        ,CCDEPART F                                                                                       '
                                          + '        ,CCCODEST G                                                                                       '
                                          + ' WHERE   A.CONT_SEND_CD    = B.CONT_SEND_CD                                                               '
                                          + ' AND     A.DEPT_CD         = B.DEPT_CD                                                                    '
                                          + ' AND     A.YR              = B.YR                                                                         '
                                          + ' AND     A.SEQ             = B.SEQ                                                                        '
                                          + ' AND     B.ASSET_CLS       = C.ASSET_CLS                                                                  '
                                          + ' AND     B.MTR_CD          = C.MTR_CD                                                                     '
                                          + ' AND     B.MTR_SUBCD       = C.MTR_SUBCD                                                                  '
                                          + ' AND     A.VENDOR_CD       = D.VENDOR_CD                                                                  '
                                          + ' AND     C.BUY_REQ_YN      = ''Y''                                                                        '
                                          + ' AND     B.MAKER_CD       *= E.MAKER_CD                                                                   '
                                          + ' AND     A.REQ_DEPT_CD    *= F.DEPT_CD                                                                    '
                                          + ' AND     G.CODEGUBN        = ''156''                                                                      '
                                          + ' AND     A.CONT_WAY_CD     = G.CCD                                                                        '
                                          + ' AND     A.CONT_SEND_CD    = :I_CONT_SEND_CD                                                              '
                                          + ' AND     A.DEPT_CD         = :I_DEPT_CD                                                                   '
                                          + ' AND     A.YR              = :I_YR                                                                        '
                                          + ' AND     A.SEQ             = :I_SEQ                                                                       '
                                          + ' Order   By B.LINE_NO                                                                                     ';

                                       parameters.ParamByName('I_CONT_SEND_CD').Value := stxType2.Caption;
                                       parameters.ParamByName('I_DEPT_CD').Value := stxDept2.Text;
                                       parameters.ParamByName('I_YR').Value := sedYear2.Text;
                                       parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum2.Text, 0);
                                    end;
                              end;
                           1:
                              begin
                                 with GE3112R0.CDSet1 do
                                    begin
                                       Active := False;
                                       //ge0_d_01.sql geu_sel_GEUNCNCT_04:--EP2
                                       SQL.Clear;
                                       SQL.Text := ' SELECT A.PRC_CONT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) CONT_NO            '
                                          + '       ,A.CNSLT_NO                                   CNSLT_NO                                           '
                                          + '       ,A.CONT_DTE                                   CONT_DTE                                           '
                                          + '       ,substring(A.CONT_DTE,1,4)                    CONT_YEAR                                          '
                                          + '       ,A.REQ_DEPT_CD                                REQ_DEPT_CD                                        '
                                          + '       ,A.VENDOR_CD                                  VENDOR_CD                                          '
                                          + '       ,A.CONT_SDTE                                  CONT_SDTE                                          '
                                          + '       ,A.CONT_EDTE                                  CONT_EDTE                                          '
                                          + '       ,A.EXT_EDTE                                   EXT_EDTE                                           '
                                          + '       ,A.CUR_UNT                                    CUR_UNT                                            '
                                          + '       ,A.CONT_MONY                                  CONT_MONY                                          '
                                          + '       ,A.MTR_CNT                                    MTR_CNT                                            '
                                          + '       ,A.EXP_NM                                     EXP_NM                                             '
                                          + '       ,A.BID_NO                                     BID_NO                                             '
                                          + '       ,A.CHRG                                       CHRG                                               '
                                          + '       ,A.ID                                         ID                                                 '
                                          + '       ,A.USER_DATE                                  USER_DATE                                          '
                                          + '       ,B.LINE_NO                                    LINE_NO                                            '
                                          + '       ,B.CONT_WAY_CD                                CONT_WAY_CD                                        '
                                          + '       ,B.CNSLT_GRP_CD                               CNSLT_GRP_CD                                       '
                                          + '       ,B.ASSET_CLS                                  ASSET_CLS                                          '
                                          + '       ,B.MTR_CD                                     MTR_CD                                             '
                                          + '       ,B.MTR_SUBCD                                  MTR_SUBCD                                          '
                                          + '       ,B.CASE_UNT                                   CASE_UNT                                           '
                                          + '       ,B.CONV_QTY                                   CONV_QTY                                           '
                                          + '       ,B.ACCT_CD                                    ACCT_CD                                            '
                                          + '       ,B.REQ_QTY                                    REQ_QTY                                            '
                                          + '       ,B.CONT_QTY                                   QTY                                                '
                                          + '       ,B.PRC                                        PRC                                                '
                                          + '       ,B.CONT_MONY                                  MONY                                               '
                                          + '       ,B.MAKER_CD                                   MAKER_CD                                           '
                                          + '       ,B.BUY_REQ_NO                                 BUY_REQ_NO                                         '
                                          + '       ,C.MTR_NM_KOR                                 MTR_NM_KOR                                         '
                                          + '       ,C.SZ                                         SZ                                                 '
                                          + '       ,C.UNT                                        UNT                                                '
                                          + '       ,D.VENDOR_NM                                  VENDOR_NM                                          '
                                          + '       ,D.PRESI                                      PRESI                                              '
                                          + '       ,D.ADDR                                       ADDR                                               '
                                          + '       ,D.PHONE1                                     PHONE1                                             '
                                          + '       ,substring(D.BIZSNO,1,3)||''-''||substring(D.BIZSNO,4,2)||''-''||substring(D.BIZSNO,6,5) BIZSNO  '
                                          + '       ,E.MAKER_NM                                   MAKER_NM                                           '
                                          + '       ,F.DEPT_NM                                    DEPT_NM                                            '
                                          + '       ,F.DEPT_NM||''장''                            DEPT_NM1                                           '
                                          + '       ,G.CODNAME                                    CODNAME                                            '
                                          + '       ,A.DEPT_CD                                    DEPT_CD                                            '
                                          + 'FROM    GEUNCNCT A                                                                                      '
                                          + '       ,GEUNCNDT B                                                                                      '
                                          + '       ,GEMTCDIT C                                                                                      '
                                          + '       ,GEVNDIFT D                                                                                      '
                                          + '       ,GEMANCOT E                                                                                      '
                                          + '       ,CCDEPART F                                                                                      '
                                          + '       ,CCCODEST G                                                                                      '
                                          + 'WHERE   A.PRC_CONT_CLS    = B.PRC_CONT_CLS                                                              '
                                          + 'AND     A.DEPT_CD         = B.DEPT_CD                                                                   '
                                          + 'AND     A.YR              = B.YR                                                                        '
                                          + 'AND     A.SEQ             = B.SEQ                                                                       '
                                          + 'AND     B.ASSET_CLS       = C.ASSET_CLS                                                                 '
                                          + 'AND     B.MTR_CD          = C.MTR_CD                                                                    '
                                          + 'AND     B.MTR_SUBCD       = C.MTR_SUBCD                                                                 '
                                          + 'AND     C.BUY_REQ_YN      = ''Y''                                                                       '
                                          + 'AND     A.VENDOR_CD       = D.VENDOR_CD                                                                 '
                                          + 'AND     B.MAKER_CD       *= E.MAKER_CD                                                                  '
                                          + 'AND     A.REQ_DEPT_CD    *= F.DEPT_CD                                                                   '
                                          + 'AND     G.CODEGUBN        = ''156''                                                                     '
                                          + 'AND     B.CONT_WAY_CD     = G.CCD                                                                       '
                                          + 'AND     A.PRC_CONT_CLS    = :I_PRC_CONT_CLS                                                             '
                                          + 'AND     A.DEPT_CD         = :I_DEPT_CD                                                                  '
                                          + 'AND     A.YR              = :I_YR                                                                       '
                                          + 'AND     A.SEQ             = :I_SEQ                                                                      ';

                                       parameters.ParamByName('I_PRC_CONT_CLS').Value := stxType2.Caption;
                                       parameters.ParamByName('I_DEPT_CD').Value := stxDept2.Text;
                                       parameters.ParamByName('I_YR').Value := sedYear2.Text;
                                       parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum2.Text, 0);
                                    end;
                              end;
                        end;                      // case end
                        GE3112R0.CDSet1.Active := True;
                        (*2004-07-06*)
                        if GE3112R0.CDSet1.RecordCount > 0 then
                           begin
                              QuickRep.Print;
                           end;
                        GE3112R0.CDSet1.Active := False;
                        Free;
                     end;                         // with end
               end;                               // 출력 점검 end
         end;                                     // case end

         case MessageDlg('계약 명세서를 출력합니다.',
            mtConfirmation, [mbYes, mbNo], 0) of
            mrYes:
               begin
                  GE3113R0 := TGE3113R0.Create(Application);
                  with GE3113R0 do
                     begin
                        case rg4.ItemIndex of
                           0:
                              begin
                                 with GE3113R0.CDSet1 do
                                    begin
                                       Active := False;
                                       //ge0_d_01.sql gec_sel_GECDCMNT_03:--EP1
                                       SQL.Clear;
                                       SQL.Text := ' SELECT  A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) CONT_NO             '
                                          + '        ,A.REQ_DEPT_CD                                REQ_DEPT_CD                                         '
                                          + '        ,A.CNSLT_NO                                   CNSLT_NO                                            '
                                          + '        ,A.CONT_DTE                                   CONT_DTE                                            '
                                          + '        ,substring(A.CONT_DTE,1,4)                    CONT_YEAR                                           '
                                          + '        ,A.VENDOR_CD                                  VENDOR_CD                                           '
                                          + '        ,A.CONT_WAY_CD                                CONT_WAY_CD                                         '
                                          + '        ,A.CONT_SDTE                                  CONT_SDTE                                           '
                                          + '        ,A.CONT_EDTE                                  CONT_EDTE                                           '
                                          + '        ,A.CUR_UNT                                    CUR_UNT                                             '
                                          + '        ,A.CONT_MONY                                  CONT_MONY                                           '
                                          + '        ,A.MTR_CNT                                    MTR_CNT                                             '
                                          + '        ,A.EXP_NM                                     EXP_NM                                              '
                                          + '        ,A.OCC_CD                                     OCC_CD                                              '
                                          + '        ,A.SEND_END_CD                                SEND_END_CD                                         '
                                          + '        ,A.CONT_CLS                                   CONT_CLS                                            '
                                          + '        ,A.CHRG                                       CHRG                                                '
                                          + '        ,A.ID                                         ID                                                  '
                                          + '        ,A.USER_DATE                                  USER_DATE                                           '
                                          + '        ,B.LINE_NO                                    LINE_NO                                             '
                                          + '        ,B.CNSLT_GRP_CD                               CNSLT_GRP_CD                                        '
                                          + '        ,B.ASSET_CLS                                  ASSET_CLS                                           '
                                          + '        ,B.MTR_CD                                     MTR_CD                                              '
                                          + '        ,B.MTR_SUBCD                                  MTR_SUBCD                                           '
                                          + '        ,B.CASE_UNT                                   CASE_UNT                                            '
                                          + '        ,B.CONV_QTY                                   CONV_QTY                                            '
                                          + '        ,B.ACCT_CD                                    ACCT_CD                                             '
                                          + '        ,B.REQ_QTY                                    REQ_QTY                                             '
                                          + '        ,B.CONT_POINT_QTY                             QTY                                                 '
                                          + '        ,B.PRC                                        PRC                                                 '
                                          + '        ,B.MONY                                       MONY                                                '
                                          + '        ,B.MAKER_CD                                   MAKER_CD                                            '
                                          + '        ,B.PUTIN_SUM_QTY                              PUTIN_SUM_QTY                                       '
                                          + '        ,B.LST_PUTIN_DTE                              LST_PUTIN_DTE                                       '
                                          + '        ,B.PUTIN_END_YN                               PUTIN_END_YN                                        '
                                          + '        ,B.ACPTNO                                     ACPTNO                                              '
                                          + '        ,C.MTR_NM_KOR                                 MTR_NM_KOR                                          '
                                          + '        ,C.SZ                                         SZ                                                  '
                                          + '        ,C.UNT                                        UNT                                                 '
                                          + '        ,D.VENDOR_NM                                  VENDOR_NM                                           '
                                          + '        ,D.PRESI                                      PRESI                                               '
                                          + '        ,D.ADDR                                       ADDR                                                '
                                          + '        ,D.PHONE1                                     PHONE1                                              '
                                          + '        ,substring(D.BIZSNO,1,3)||''-''||substring(D.BIZSNO,4,2)||''-''||substring(D.BIZSNO,6,5) BIZSNO   '
                                          + '        ,E.MAKER_NM                                   MAKER_NM                                            '
                                          + '        ,F.DEPT_NM                                    DEPT_NM                                             '
                                          + '        ,F.DEPT_NM||''장''                              DEPT_NM1                                          '
                                          + '        ,G.CODNAME                                    CODNAME                                             '
                                          + ' FROM    GECDCMNT A                                                                                       '
                                          + '        ,GECDDETT B                                                                                       '
                                          + '        ,GEMTCDIT C                                                                                       '
                                          + '        ,GEVNDIFT D                                                                                       '
                                          + '        ,GEMANCOT E                                                                                       '
                                          + '        ,CCDEPART F                                                                                       '
                                          + '        ,CCCODEST G                                                                                       '
                                          + ' WHERE   A.CONT_SEND_CD    = B.CONT_SEND_CD                                                               '
                                          + ' AND     A.DEPT_CD         = B.DEPT_CD                                                                    '
                                          + ' AND     A.YR              = B.YR                                                                         '
                                          + ' AND     A.SEQ             = B.SEQ                                                                        '
                                          + ' AND     B.ASSET_CLS       = C.ASSET_CLS                                                                  '
                                          + ' AND     B.MTR_CD          = C.MTR_CD                                                                     '
                                          + ' AND     B.MTR_SUBCD       = C.MTR_SUBCD                                                                  '
                                          + ' AND     A.VENDOR_CD       = D.VENDOR_CD                                                                  '
                                          + ' AND     C.BUY_REQ_YN      = ''Y''                                                                        '
                                          + ' AND     B.MAKER_CD       *= E.MAKER_CD                                                                   '
                                          + ' AND     A.REQ_DEPT_CD    *= F.DEPT_CD                                                                    '
                                          + ' AND     G.CODEGUBN        = ''156''                                                                      '
                                          + ' AND     A.CONT_WAY_CD     = G.CCD                                                                        '
                                          + ' AND     A.CONT_SEND_CD    = :I_CONT_SEND_CD                                                              '
                                          + ' AND     A.DEPT_CD         = :I_DEPT_CD                                                                   '
                                          + ' AND     A.YR              = :I_YR                                                                        '
                                          + ' AND     A.SEQ             = :I_SEQ                                                                       '
                                          + ' Order   By B.LINE_NO                                                                                     ';

                                       parameters.ParamByName('I_CONT_SEND_CD').Value := stxType2.Caption;
                                       parameters.ParamByName('I_DEPT_CD').Value := stxDept2.Text;
                                       parameters.ParamByName('I_YR').Value := sedYear2.Text;
                                       parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum2.Text, 0);
                                    end;
                              end;
                           1:
                              begin
                                 with GE3113R0.CDSet1 do
                                    begin
                                       Active := False;
                                       //ge0_d_01.sql geu_sel_GEUNCNCT_04:--EP2
                                       SQL.Clear;
                                       SQL.Text := ' SELECT A.PRC_CONT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) CONT_NO            '
                                          + '       ,A.CNSLT_NO                                   CNSLT_NO                                           '
                                          + '       ,A.CONT_DTE                                   CONT_DTE                                           '
                                          + '       ,substring(A.CONT_DTE,1,4)                    CONT_YEAR                                          '
                                          + '       ,A.REQ_DEPT_CD                                REQ_DEPT_CD                                        '
                                          + '       ,A.VENDOR_CD                                  VENDOR_CD                                          '
                                          + '       ,A.CONT_SDTE                                  CONT_SDTE                                          '
                                          + '       ,A.CONT_EDTE                                  CONT_EDTE                                          '
                                          + '       ,A.EXT_EDTE                                   EXT_EDTE                                           '
                                          + '       ,A.CUR_UNT                                    CUR_UNT                                            '
                                          + '       ,A.CONT_MONY                                  CONT_MONY                                          '
                                          + '       ,A.MTR_CNT                                    MTR_CNT                                            '
                                          + '       ,A.EXP_NM                                     EXP_NM                                             '
                                          + '       ,A.BID_NO                                     BID_NO                                             '
                                          + '       ,A.CHRG                                       CHRG                                               '
                                          + '       ,A.ID                                         ID                                                 '
                                          + '       ,A.USER_DATE                                  USER_DATE                                          '
                                          + '       ,B.LINE_NO                                    LINE_NO                                            '
                                          + '       ,B.CONT_WAY_CD                                CONT_WAY_CD                                        '
                                          + '       ,B.CNSLT_GRP_CD                               CNSLT_GRP_CD                                       '
                                          + '       ,B.ASSET_CLS                                  ASSET_CLS                                          '
                                          + '       ,B.MTR_CD                                     MTR_CD                                             '
                                          + '       ,B.MTR_SUBCD                                  MTR_SUBCD                                          '
                                          + '       ,B.CASE_UNT                                   CASE_UNT                                           '
                                          + '       ,B.CONV_QTY                                   CONV_QTY                                           '
                                          + '       ,B.ACCT_CD                                    ACCT_CD                                            '
                                          + '       ,B.REQ_QTY                                    REQ_QTY                                            '
                                          + '       ,B.CONT_QTY                                   QTY                                                '
                                          + '       ,B.PRC                                        PRC                                                '
                                          + '       ,B.CONT_MONY                                  MONY                                               '
                                          + '       ,B.MAKER_CD                                   MAKER_CD                                           '
                                          + '       ,B.BUY_REQ_NO                                 BUY_REQ_NO                                         '
                                          + '       ,C.MTR_NM_KOR                                 MTR_NM_KOR                                         '
                                          + '       ,C.SZ                                         SZ                                                 '
                                          + '       ,C.UNT                                        UNT                                                '
                                          + '       ,D.VENDOR_NM                                  VENDOR_NM                                          '
                                          + '       ,D.PRESI                                      PRESI                                              '
                                          + '       ,D.ADDR                                       ADDR                                               '
                                          + '       ,D.PHONE1                                     PHONE1                                             '
                                          + '       ,substring(D.BIZSNO,1,3)||''-''||substring(D.BIZSNO,4,2)||''-''||substring(D.BIZSNO,6,5) BIZSNO  '
                                          + '       ,E.MAKER_NM                                   MAKER_NM                                           '
                                          + '       ,F.DEPT_NM                                    DEPT_NM                                            '
                                          + '       ,F.DEPT_NM||''장''                              DEPT_NM1                                         '
                                          + '       ,G.CODNAME                                    CODNAME                                            '
                                          + 'FROM    GEUNCNCT A                                                                                      '
                                          + '       ,GEUNCNDT B                                                                                      '
                                          + '       ,GEMTCDIT C                                                                                      '
                                          + '       ,GEVNDIFT D                                                                                      '
                                          + '       ,GEMANCOT E                                                                                      '
                                          + '       ,CCDEPART F                                                                                      '
                                          + '       ,CCCODEST G                                                                                      '
                                          + 'WHERE   A.PRC_CONT_CLS    = B.PRC_CONT_CLS                                                              '
                                          + 'AND     A.DEPT_CD         = B.DEPT_CD                                                                   '
                                          + 'AND     A.YR              = B.YR                                                                        '
                                          + 'AND     A.SEQ             = B.SEQ                                                                       '
                                          + 'AND     B.ASSET_CLS       = C.ASSET_CLS                                                                 '
                                          + 'AND     B.MTR_CD          = C.MTR_CD                                                                    '
                                          + 'AND     B.MTR_SUBCD       = C.MTR_SUBCD                                                                 '
                                          + 'AND     C.BUY_REQ_YN      = ''Y''                                                                       '
                                          + 'AND     A.VENDOR_CD       = D.VENDOR_CD                                                                 '
                                          + 'AND     B.MAKER_CD       *= E.MAKER_CD                                                                  '
                                          + 'AND     A.REQ_DEPT_CD    *= F.DEPT_CD                                                                   '
                                          + 'AND     G.CODEGUBN        = ''156''                                                                     '
                                          + 'AND     B.CONT_WAY_CD     = G.CCD                                                                       '
                                          + 'AND     A.PRC_CONT_CLS    = :I_PRC_CONT_CLS                                                             '
                                          + 'AND     A.DEPT_CD         = :I_DEPT_CD                                                                  '
                                          + 'AND     A.YR              = :I_YR                                                                       '
                                          + 'AND     A.SEQ             = :I_SEQ                                                                      ';

                                       parameters.ParamByName('I_PRC_CONT_CLS').Value := stxType2.Caption;
                                       parameters.ParamByName('I_DEPT_CD').Value := stxDept2.Text;
                                       parameters.ParamByName('I_YR').Value := sedYear2.Text;
                                       parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum2.Text, 0);
                                    end;
                              end;
                        end;                      // case end
                        GE3113R0.CDSet1.Active := True;
                        QuickRep.Print;
                        GE3113R0.CDSet1.Active := False;
                        Free;
                     end;                         // with end
               end;                               // 출력 점검 end
         end;                                     // case end
      end;                                        // if else end
end;

procedure TGE3109S0.N2Click(Sender: TObject);
begin                                             // 계약통지서 출력
   if GE3112S0 = nil then
      Application.CreateForm(TGE3112S0, GE3112S0)
   else
      BringWindowToTop(GE3112S0.Handle);

   GE3112S0.stxType.Caption := stxType2.Caption;
   GE3112S0.stxDept.Text := stxDept2.Text;
   GE3112S0.sedYear.Value := sedYear2.Value;
   GE3112S0.edtNum.Text := Trim(edtNum2.Text);
   GE3112S0.rg4.ItemIndex := rg4.ItemIndex;
   GE3112S0.combx_Curunt.ItemIndex := combx_Curunt.ItemIndex; //kds

   GE3112S0.bbtFindClick(Sender);
end;

procedure TGE3109S0.N8Click(Sender: TObject);
begin                                             // 계약명세서 조회/출력
   if GE3112S0 = nil then
      Application.CreateForm(TGE3112S0, GE3112S0)
   else
      BringWindowToTop(GE3112S0.Handle);

   GE3112S0.stxType.Caption := stxType2.Caption;
   GE3112S0.stxDept.Text := stxDept2.Text;
   GE3112S0.sedYear.Value := sedYear2.Value;
   GE3112S0.edtNum.Text := Trim(edtNum2.Text);
   GE3112S0.rg4.ItemIndex := rg4.ItemIndex;
   GE3112S0.combx_Curunt.ItemIndex := combx_Curunt.ItemIndex; //kds

   GE3112S0.bbtFindClick(Sender);
end;

procedure TGE3109S0.spb3Click(Sender: TObject);
begin
   Application.CreateForm(TGE8207S0, GE8207S0);
   GE8207S0.visible := False;                     //2004-07-02
   GE8207S0.ShowModal;
   GE8207S0.visible := True;                      //2004-07-02
   edVendor_cd.Text := GE8207S0.sVenCd;
   edVendor_nm.Text := GE8207S0.sVenNm;
   GE8207S0.Free;
   spbVend1Click(nil);
end;

procedure TGE3109S0.N3Click(Sender: TObject);
begin
   // 종전가격자료조회
   if GE3405S0 = nil then
      Application.CreateForm(TGE3405S0, GE3405S0)
   else
      BringWindowToTop(GE3405S0.Handle);

   GE3405S0.PageControl1.ActivePage := GE3405S0.TabSheet4;

   if rg4.ItemIndex = 0 then
      begin                                       // 일반계약
         GE3405S0.edAsset.Text := CDS_ContT.FieldByName('A_ASSET_CLS').AsString;
         GE3405S0.edMtr.Text := CDS_ContT.FieldByName('A_MTR_CD').AsString;
         GE3405S0.edMtrS.Text := CDS_ContT.FieldByName('A_MTR_SUBCD').AsString;
      end
   else
      begin                                       // 단가계약
         GE3405S0.edAsset.Text := CDS_PrcT.FieldByName('A_ASSET_CLS').AsString;
         GE3405S0.edMtr.Text := CDS_PrcT.FieldByName('A_MTR_CD').AsString;
         GE3405S0.edMtrS.Text := CDS_PrcT.FieldByName('A_MTR_SUBCD').AsString;
      end;

   GE3405S0.bbtFind4Click(Sender);

end;

procedure TGE3109S0.N4Click(Sender: TObject);
begin                                             // 낙찰 업체별 조회
   {LCN
      if GE3403S0 = nil then Application.CreateForm(TGE3403S0, GE3403S0)
                        else BringWindowToTop(GE3403S0.Handle);

      GE3403S0.PageControl1.ActivePage :=  GE3403S0.TabSheet1;
     // 입찰내용 set
      GE3403S0.stxType.Caption   := stxType.Caption;
      GE3403S0.stxDept.Caption   := stxDept.Caption;
      GE3403S0.sedYear.Value     := sedYear.Value;
      GE3403S0.edtNum.Text       := edtNum.Text;
   }
end;

procedure TGE3109S0.N5Click(Sender: TObject);
begin                                             // 낙찰 물품별 조회
   {LCN
      if GE3403S0 = nil then Application.CreateForm(TGE3403S0, GE3403S0)
                        else BringWindowToTop(GE3403S0.Handle);

      GE3403S0.PageControl1.ActivePage :=  GE3403S0.TabSheet2;
      // 입찰내용 set
      GE3403S0.stxType.Caption    := stxType.Caption;
      GE3403S0.stxDept.Caption    := stxDept.Caption;
      GE3403S0.sedYear.Value      := sedYear.Value;
      GE3403S0.edtNum.Text        := edtNum.Text;
   }
end;

procedure TGE3109S0.N6Click(Sender: TObject);
begin                                             // 지정업체 계약사항 조회

   if GE3406S0 = nil then
      Application.CreateForm(TGE3406S0, GE3406S0)
   else
      BringWindowToTop(GE3406S0.Handle);

end;

procedure TGE3109S0.N7Click(Sender: TObject);
begin                                             // 계약번호 세부 조회
   {LCN
      if GE4413S1 = nil then Application.CreateForm(TGE4413S1, GE4413S1)
                        else BringWindowToTop(GE4413S1.Handle);
   }
end;

procedure TGE3109S0.dbgd1ColExit(Sender: TObject);
begin
   case dbgd1.SelectedIndex of
      9:                                          // 계약 단가를 수정하는 경우(입찰 시는 낙찰가 유찰 시는 종전가)
         begin                                    // 단가 수정 시
            CDS_ContT.Edit;
            CDS_ContT.FieldByName('A_MONY').Value // 금액
            := CDS_ContT.FieldByName('A_CONT_POINT_QTY').AsFloat
               * CDS_ContT.FieldByName('A_PRC').AsFloat;
            CDS_ContT.Post;
         end;
   end;                                           // case ends....
end;

procedure TGE3109S0.dbgd2ColExit(Sender: TObject);
begin
   case dbgd2.SelectedIndex of
      11:                                         // 계약 단가를 수정하는 경우(입찰 시는 낙찰가 유찰 시는 종전가)
         begin                                    // 단가 수정 시
            CDS_PrcT.Edit;
            CDS_PrcT.FieldByName('A_CONT_MONY').Value // 금액
            := CDS_PrcT.FieldByName('A_CONT_QTY').AsFloat
               * CDS_PrcT.FieldByName('A_PRC').AsFloat;
            CDS_PrcT.Post;
         end;
   end;                                           // case ends....
end;

procedure TGE3109S0.DTP1Change(Sender: TObject);
begin
   DTP2.Date := DTP1.Date;

   if (Trim(edtNum2.Text) = '') or (Trim(edtNum2.Text) = '0') then
      sedYear2.Value := StrToInt(FormatDateTime('YYYY', DTP1.Date));
end;

procedure TGE3109S0.spb5Click(Sender: TObject);
var
   sRat, sCnslt: Double;
   sum, sMin: Integer;
begin                                             // 낙찰 금액 적용Routine;
   if MessageDlg('낙찰금액을 계약단가에 적용하시겠습니까?',
      mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   if CDS_M_Cnslt.Active = False then
      begin
         ShowMessage('품의조회 버튼을 클릭 후 작업하세요.');
         Exit;
      end;

   case rg4.ItemIndex of
      0: sCnslt := CDS_M_Cnslt.FieldByName('TOT_MONY').AsFloat;
      1: sCnslt := StrToFloat(tPrc_amt);
   end;

   sRat := NumEd2.Value / sCnslt;
   sum := 0;

   spb5.Caption := '낙찰금액';

   if rg4.ItemIndex = 0 then
      begin                                       // 일반계약
         with CDS_ContT do
            begin
               if Active then
                  First;
               while not Eof do
                  begin
                     Edit;
                     // 낙찰 비율 만큼을 조사가에 적용하여 계약단가에 적용.
                     FieldByName('A_PRC').AsFloat
                        := ROUND(FieldByName('A_PRC').AsFloat * sRat);
                     FieldByName('A_MONY').AsFloat
                        := ROUND(FieldByName('A_CONT_POINT_QTY').AsFloat
                        * FieldByName('A_PRC').AsFloat);
                     sum := sum + ROUND(FieldByName('A_MONY').AsFloat);

                     Post;
                     Next;
                  end;
               // 차액을 보여준다.
               if NumEd2.Value > sum then
                  begin
                     sMin := Round(NumEd2.Value - sum);
                     ShowMessage('낙찰금액 set후 차액은 ' + IntToStr(sMin));
                     Exit;
                  end;
            end;                                  // with end
      end                                         // if rg4.ItemIndex = 0 then End
   else
      if rg4.ItemIndex = 1 then
      begin                                       // 단가계약
         with CDS_PrcT do
            begin
               if Active then
                  First;
               while not Eof do
                  begin
                     Edit;
                     // 낙찰 비율 만큼을 조사가에 적용하여 계약단가에 적용.
                     FieldByName('A_PRC').AsFloat
                        := ROUND(FieldByName('A_PRC').AsFloat * sRat);
                     FieldByName('A_CONT_MONY').AsFloat
                        := ROUND(FieldByName('A_CONT_QTY').AsFloat
                        * FieldByName('A_PRC').AsFloat);
                     sum := sum + Round(FieldByName('A_CONT_MONY').AsFloat);
                     Post;
                     Next;
                  end;
               // 차액을 보여준다.
               if NumEd2.Value > sum then
                  begin
                     sMin := Round(NumEd2.Value - sum);
                     ShowMessage('낙찰금액 set후 차액은 ' + IntToStr(sMin));
                     Exit;
                  end;
            end;                                  // with end
      end;                                        // if rg4.ItemIndex = 1 then End
end;

procedure TGE3109S0.Numed1Change(Sender: TObject);
begin
   if Numed1.Value <> 0 then
      spb5.Caption := '단가적용';
end;

procedure TGE3109S0.dbgd1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   // RETURN KEY 입력 시 TAB KEY 값을 넣어서 작동하게 한다.
   if Key = vk_Return then
      begin
         key := 0;
         PostMessage(dbgd1.Handle, WM_KEYDOWN, VK_Tab, 0);
         PostMessage(dbgd1.Handle, WM_KEYDOWN, VK_DOWN, 0);
         PostMessage(dbgd1.Handle, WM_KEYDOWN, VK_Left, 0);
      end;
end;

procedure TGE3109S0.dbgd2KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   // RETURN KEY 입력 시 TAB KEY 값을 넣어서 작동하게 한다.
   if Key = vk_Return then
      begin
         key := 0;
         PostMessage(dbgd2.Handle, WM_KEYDOWN, VK_Tab, 0);
         PostMessage(dbgd2.Handle, WM_KEYDOWN, VK_DOWN, 0);
         PostMessage(dbgd2.Handle, WM_KEYDOWN, VK_Left, 0);
      end;
end;

procedure TGE3109S0.rg2Click(Sender: TObject);
begin
   case rg2.ItemIndex of
      0:
         begin
            case rg4.ItemIndex of
               0:
                  begin                           // 일반계약
                     with CDS_ContT do
                        begin
                           if Active = False then
                              Exit;
                           Filter := '';
                           Filtered := False;
                        end;
                  end;
               1:
                  begin                           // 단가계약
                     with CDS_PrcT do
                        begin
                           if Active = False then
                              Exit;
                           Filter := '';
                           Filtered := False;
                        end;
                  end;
            end;

            edGroup.Visible := False;
            spb6.Visible := False;
         end;
      1:
         begin
            edGroup.Visible := True;
            spb6.Visible := True;
         end;
   end;

end;

procedure TGE3109S0.spb6Click(Sender: TObject);
begin                                             // 품의 그룹에 Filter를 걸어준다.
   case rg4.ItemIndex of
      0:
         begin                                    // 일반계약
            with CDS_ContT do
               begin
                  if Active = False then
                     Exit;

                  Filtered := False;
                  Filter := '';
                  Filter := 'A_CNSLT_GRP_CD = ''' + edGroup.Text + '*''';
                  Filtered := True;
               end;
         end;
      1:
         begin                                    // 단가계약
            with CDS_PrcT do
               begin
                  if Active = False then
                     Exit;

                  Filtered := False;
                  Filter := '';
                  Filter := 'A_CNSLT_GRP_CD = ''' + edGroup.Text + '*''';
                  Filtered := True;
               end;
         end;
   end;
end;

procedure TGE3109S0.CbbBx1ContWayCdChange(Sender: TObject);
begin                                             // 단가계약 시
   if rg4.ItemIndex = 1 then
      begin
         with CDS_PrcT do
            begin
               DisableControls;

               First;
               while not Eof do
                  begin
                     Edit;

                     FieldByName('A_CONT_WAY_CD').AsString
                        := IntToStr((CbbBx1ContWayCd.Items.indexof(CbbBx1ContWayCd.Text)) + 1);
                     Post;

                     Next;
                  end;
               EnableControls;
            end;
      end;
end;

procedure TGE3109S0.SpeedButton1Click(Sender: TObject);
var
   sRat, sCnslt: Double;
   sum, sMin: Integer;
begin
   case rg4.ItemIndex of
      0: sCnslt := CDS_M_Cnslt.FieldByName('TOT_MONY').AsFloat;
      1: sCnslt := StrToFloat(tPrc_prc);
   end;

   sRat := NumEd3.Value / sCnslt;
   sum := 0;

   if rg4.ItemIndex = 1 then
      begin                                       // 단가계약
         with CDS_PrcT do
            begin
               if Active then
                  First;
               while not Eof do
                  begin
                     Edit;
                     // 낙찰 비율 만큼을 조사가에 적용하여 계약단가에 적용.
                     FieldByName('A_PRC').AsFloat
                        := ROUND(FieldByName('A_PRC').AsFloat * sRat);
                     FieldByName('A_CONT_MONY').AsFloat
                        := ROUND(FieldByName('A_CONT_QTY').AsFloat
                        * FieldByName('A_PRC').AsFloat);
                     sum := sum + Round(FieldByName('A_CONT_MONY').AsFloat);
                     Post;
                     Next;
                  end;
               // 차액을 보여준다.
               if NumEd3.Value > sum then
                  begin
                     sMin := Round(NumEd3.Value - sum);
                     ShowMessage('낙찰금액 set후 차액은 ' + IntToStr(sMin));
                     Exit;
                  end
               else
                  Exit;
            end;                                  // with end
      end;                                        // if rg4.ItemIndex = 1 then End
end;

procedure TGE3109S0.dbgd1Enter(Sender: TObject);
begin
   //showmessage(dbgd1.datasource.dataset.name);
end;

procedure TGE3109S0.CDS_ContTAfterScroll(DataSet: TDataSet);
begin
   if Copy(CDS_ContT.FieldByName('A_CONT_NO').AsString, 1, 1) = 'N' then
      begin

         dbgd1.Columns[0].ButtonStyle := cbsNone;
         dbgd1.Columns.Items[0].ReadOnly := True;
      end
   else
      dbgd1.Columns[0].ButtonStyle := cbsEllipsis;
end;

procedure TGE3109S0.CDS_ContTBeforeDelete(DataSet: TDataSet);
var
   i, rv: Integer;
   oldPos: TBookMark;
begin
   if StrToIntDef(edtNum2.Text, 0) = 0 then
      Exit;

   {start-LCN}
   //레코드가 한개일경우는 계약번호 전체삭제처리
   if DataSet.RecordCount = 1 then
      begin
         bbtDelete_ContClick(bbtDelete_Cont);
         Exit;
      end;

   if MessageDlg('선택한 계약물품을 삭제하시겠습니까?',
      mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;
   {end-LCN}

   with CDS_ContT do
      begin
         LINE_NO := FieldByName('A_LINE_NO').AsString;
         ASSET_CLS := FieldByName('A_ASSET_CLS').AsString;
         MTR_CD := FieldByName('A_MTR_CD').AsString;
         MTR_SUBCD := FieldByName('A_MTR_SUBCD').AsString;
      end;

   CONT_SEND_CD := stxType2.Caption;
   DEPT_CD := stxDept2.Text;
   YR := sedYear2.Text;
   SEQ := Trim(edtNum2.Text);
   CONT_NO := '';

   with CDS_ContT do
      begin
         DisableControls;
         oldPos := GetBookMark;                   // 원 위치 저장

         First;
         i := -1;
         sum := 0;

         while not Eof do
            begin
               if i = -1 then
                  EXP_NM := FieldByName('B_MTR_NM_KOR').AsString;

               sum := sum + FieldByName('A_MONY').AsFloat;

               Inc(i);
               Next;
            end;                                  // while not Eof do end
         GotoBookMark(oldPos);                    // 원 위치 이동(작업 후)
         FreeBookMark(oldPos);                    // area 해제

         EnableControls;
      end;                                        // with CDS_PrcT do end

   with CDS_ContM do
      begin
         EXP_NM := EXP_NM + ' 외 ' + IntToStr(i) + ' 종';
         VENDOR_CD := FieldByName('A_VENDOR_CD').AsString;
         CONT_MONY := FloatToStr(sum);
         CONT_EVI_MONY := FloatToStr((sum * 0.1) / 5);

         inc(i);
         MTR_CNT := IntToStr(i);

         CHRG := s_UserId;
         ID := s_UserId;
         USER_DATE := DateToStr(DTP4.Date);

         C_CNSLT_CLS := COPY((FieldByName('A_CNSLT_NO').AsString), 1, 1);
         C_DEPT_CD := DeleteBar(COPY((FieldByName('A_CNSLT_NO').AsString), 2, 5));
         C_YR := COPY((FieldByName('A_CNSLT_NO').AsString), 7, 4);
         C_SEQ := COPY((FieldByName('A_CNSLT_NO').AsString), 11, 5);
         if FieldByName('A_BID_NO').AsString <> '' then
            begin
               B_BID_CLS := COPY((FieldByName('A_BID_NO').AsString), 1, 1);
               B_DEPT_CD := DeleteBar(COPY((FieldByName('A_BID_NO').AsString), 2, 5));
               B_YR := COPY((FieldByName('A_BID_NO').AsString), 7, 4);
               B_SEQ := COPY((FieldByName('A_BID_NO').AsString), 11, 5);
            end;                                  // if bid no check

         // 품의서공통
         CDS_M_Cnslt.Active := False;
         with CDS_M_Cnslt do
            begin
               parameters.ParamByName('I_CNSLT_CLS').Value := COPY((FieldByName('A_CNSLT_NO').AsString), 1, 1);
               parameters.ParamByName('I_DEPT_CD').Value := DeleteBar(COPY((FieldByName('A_CNSLT_NO').AsString), 2, 5));
               parameters.ParamByName('I_YR').Value := COPY((FieldByName('A_CNSLT_NO').AsString), 7, 4);
               parameters.ParamByName('I_SEQ').Value := StrToIntDef(COPY((FieldByName('A_CNSLT_NO').AsString), 11, 5), 0);
            end;
         CDS_M_Cnslt.Active := True;
         ContEndMtrCnt := CDS_M_Cnslt.FieldByName('CONT_MTR_CNT').AsInteger;
         CDS_M_Cnslt.Active := False;
      end;                                        // with CDS_PrcM end

   CONT_END_CLS := '';
   CONT_MTR_CNT := IntToStr(ContEndMtrCnt - 1);

   rv := ge0_t_01_045(CONT_MONY, MTR_CNT, EXP_NM, CONT_EVI_MONY, CHRG, ID, USER_DATE,
      CONT_SEND_CD, DEPT_CD, YR, SEQ, CONT_NO, VENDOR_CD,
      C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ, B_BID_CLS,
      B_DEPT_CD, B_YR, B_SEQ, CONT_END_CLS, CONT_MTR_CNT,
      LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD);

   if rv <= 0 then
      showmessage('삭제작업이 되지 않았습니다.')
   else
      begin
         showmessage('성공적으로 삭제되었습니다.');
      end;
end;

procedure TGE3109S0.CDS_PrcTAfterScroll(DataSet: TDataSet);
begin
   if Copy(CDS_PrcT.FieldByName('A_CONT_NO').AsString, 1, 1) = 'N' then
      begin

         dbgd2.Columns[0].ButtonStyle := cbsNone;
         dbgd2.Columns.Items[0].ReadOnly := True;
      end
   else
      dbgd2.Columns[0].ButtonStyle := cbsEllipsis;
end;

procedure TGE3109S0.CDS_PrcTBeforeDelete(DataSet: TDataSet);
var
   i, rv: Integer;
   oldPos: TBookMark;
begin
   if StrToIntDef(edtNum2.Text, 0) = 0 then
      Exit;

   {start-LCN}
   //레코드가 한개일경우는 계약번호 전체삭제처리
   if DataSet.RecordCount = 1 then
      begin
         bbtDelete_PrcClick(bbtDelete_Prc);
         Exit;
      end;

   if MessageDlg('선택한 계약물품을 삭제하시겠습니까?',
      mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;
   {end-LCN}

   with CDS_PrcT do
      begin
         LINE_NO := FieldByName('A_LINE_NO').AsString;
         ASSET_CLS := FieldByName('A_ASSET_CLS').AsString;
         MTR_CD := FieldByName('A_MTR_CD').AsString;
         MTR_SUBCD := FieldByName('A_MTR_SUBCD').AsString;
      end;

   PRC_CONT_CLS := stxType2.Caption;
   DEPT_CD := stxDept2.Text;
   YR := sedYear2.Text;
   SEQ := Trim(edtNum2.Text);
   CONT_NO := '';

   with CDS_PrcT do
      begin
         DisableControls;
         oldPos := GetBookMark;                   // 원 위치 저장

         First;
         i := -1;
         sum := 0;
         while not Eof do
            begin
               if i = -1 then
                  EXP_NM := FieldByName('B_MTR_NM_KOR').AsString;

               sum := sum + FieldByName('A_CONT_MONY').AsFloat;

               Inc(i);
               Next;
            end;                                  // while not Eof do end
         GotoBookMark(oldPos);                    // 원 위치 이동(작업 후)
         FreeBookMark(oldPos);                    // area 해제

         EnableControls;
      end;                                        // with CDS_PrcT do end

   with CDS_PrcM do
      begin
         EXP_NM := EXP_NM + ' 외 ' + IntToStr(i) + ' 종';
         VENDOR_CD := FieldByName('A_VENDOR_CD').AsString;
         CONT_MONY := FloatToStr(sum);
         CONT_EVI_MONY := FloatToStr((sum * 0.1) / 5);

         inc(i);
         MTR_CNT := IntToStr(i);

         CHRG := s_UserId;
         ID := s_UserId;
         USER_DATE := DateToStr(DTP4.Date);

         C_CNSLT_CLS := COPY((FieldByName('A_CNSLT_NO').AsString), 1, 1);
         C_DEPT_CD := DeleteBar(COPY((FieldByName('A_CNSLT_NO').AsString), 2, 5));
         C_YR := COPY((FieldByName('A_CNSLT_NO').AsString), 7, 4);
         C_SEQ := COPY((FieldByName('A_CNSLT_NO').AsString), 11, 5);
         if FieldByName('A_BID_NO').AsString <> '' then
            begin
               B_BID_CLS := COPY((FieldByName('A_BID_NO').AsString), 1, 1);
               B_DEPT_CD := DeleteBar(COPY((FieldByName('A_BID_NO').AsString), 2, 5));
               B_YR := COPY((FieldByName('A_BID_NO').AsString), 7, 4);
               B_SEQ := COPY((FieldByName('A_BID_NO').AsString), 11, 5);
            end;                                  // if bid no check

         // 품의서공통
         CDS_M_Cnslt.Active := False;
         with CDS_M_Cnslt do
            begin
               parameters.ParamByName('I_CNSLT_CLS').Value := COPY((FieldByName('A_CNSLT_NO').AsString), 1, 1);
               parameters.ParamByName('I_DEPT_CD').Value := DeleteBar(COPY((FieldByName('A_CNSLT_NO').AsString), 2, 5));
               parameters.ParamByName('I_YR').Value := COPY((FieldByName('A_CNSLT_NO').AsString), 7, 4);
               parameters.ParamByName('I_SEQ').Value := StrToIntDef(COPY((FieldByName('A_CNSLT_NO').AsString), 11, 5), 0);
            end;
         CDS_M_Cnslt.Active := True;
         ContEndMtrCnt := CDS_M_Cnslt.FieldByName('CONT_MTR_CNT').AsInteger;
         CDS_M_Cnslt.Active := False;
      end;                                        // with CDS_PrcM end

   CONT_END_CLS := '';
   CONT_MTR_CNT := IntToStr(ContEndMtrCnt - 1);

   rv := ge0_t_01_041(CONT_MONY, MTR_CNT, EXP_NM, CONT_EVI_MONY, CHRG, ID, USER_DATE,
      PRC_CONT_CLS, DEPT_CD, YR, SEQ, CONT_NO, VENDOR_CD,
      C_CNSLT_CLS, C_DEPT_CD, C_YR, C_SEQ, B_BID_CLS,
      B_DEPT_CD, B_YR, B_SEQ, CONT_END_CLS, CONT_MTR_CNT,
      LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD);

   if rv <= 0 then
      showmessage('삭제 할 line이 삭제작업이 되지 않았습니다.')
   else
      begin
         showmessage('성공적으로 삭제되었습니다.');
      end;
end;

procedure TGE3109S0.edVendor_cdExit(Sender: TObject);
begin
   spbVend1Click(Sender);
end;

procedure TGE3109S0.FormDestroy(Sender: TObject);
begin
   GE3109S0 := nil;
end;

end.

