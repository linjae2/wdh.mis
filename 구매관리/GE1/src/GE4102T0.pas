//--------------------------------------------------------------------------------//
//  Form Id     : GE4102S0
//  Description : 불출관리
//  Remark      : 청구번호 , 청구일자와 수신부서로 조회...(청구공통테이블에서...)
//                불출의 종류 구분 조건:
//                 -> 물품에 대해 사용부서 재고원장테이블에 있는지 유무
//                      yes: 재고원장에 있다면 사용부서에서 재고를 관리하겠다는 의미이므로
//                          사용부서 재고원장테이블, 사용부서 일통계, 사용부서입고공통/명세테이블 UPDATE 함.)
//                         (주의) 사용부서 입고시 입고수량 =입고수량*사용부서 환산수량
//                      no :사용부서 재고원장에 없다면 자산관리부서테이블쪽만 UPDATE...
//                등록(1):발신부서 : 이화면을 사용하는 사용자의 부서(자산관리부서-예전:청구부서로되어있었음))
//                        청구부서 : 물품청구한 사용부서(즉, 불출수신부서임-사용부서,자산관리부서)
//                        상태     : 불출완료코드: 청구공통에서 읽어옴
//                등록(2): 불출완료코드:청구명세에서 읽어옴.
//                셋팅: 자산관리부재고원장의 현재고량= 현재고량-불출수량,
//                                           가용재고= 가용재고-청구수량으로 셋팅
//                   ( 하나의 항목만 불출되었을 경우 명세에는 불출완료'Y'로 셋팅하고,
//                   공통에도 'Y'로 셋팅을 한다.
//                   --> 자산관리부재고원장에 가용재고= 가용재고-명세의 청구량으로 셋팅.)
//                 - 날짜를 변경하면 이동평균단가가 바뀐다.(-DateTimePicker의 OnChange Event =>이동평균단가를 구하는 루틴)
//                 - 청구공통의 불출누적수량 '0' 으로 셋팅
//                 - 불출번호생성시 selectCd가 'Y'이면 불출수량이 0이 되어서는 안됨.
//                 - 불출구분코드 : '1'로 셋팅(즉, 청구에 의한 불출인 경우)
//                 - 상태:=> 불출완료상태(in 등록(2))의 갯수가 한개라도 있으면 청구 공통의 불출완료여부는 'Y'로 셋팅됨. <--SEQ 생성시에만 적용되는 루틴
//  Table       : 전표 번호,
//                이동평균단가,
//                자산관리부  불출 공통/명세,
//                자산관리부 재고원장,
//                자산관리부 일통계(32일자 UPDATE),
//                청구 공통/명세
//                전표테이블)회계),
//                불출전표(회계) -> 대변금액에 생성  ,
//                사용부서  입고 공통/명세, <- 사용부서에서 재고관리하는 경우
//                사용부서 재고원장,
//                사용부서 일통계(32일자 UPDATE),
//  DATE        : 1999, 4, 19
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE4102T0;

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
   StdCtrls,
   ComCtrls,
   DBCtrls,
   Grids,
   DBGrids,
   Db,
   DBTables,
   ExtCtrls,
   Buttons,
   Mask,
   ImgList,
   NumEdit,
   QRCTRLS,
   ADODB,
   Variants;

type
   TGE4102S0 = class(TForm)
      PageControl1: TPageControl;
      TabSheet2: TTabSheet;
      Panel3: TPanel;
      BitBtn9: TBitBtn;
      Panel2: TPanel;
      TabSheet3: TTabSheet;
      Panel1: TPanel;
      Panel5: TPanel;
      BitBtn3: TBitBtn;
      bbt_Delete: TBitBtn;
      dbgd_Out1: TDBGrid;
      dbgd_Out2: TDBGrid;
      bbt_Save: TBitBtn;
      bbt_ReqSelect: TBitBtn;
      Panel4: TPanel;
      bbt_Select1: TBitBtn;
      Panel6: TPanel;
      Label26: TLabel;
      Label27: TLabel;
      Label30: TLabel;
      Label46: TLabel;
      Label47: TLabel;
      Label3: TLabel;
      stx_ReqSeq: TStaticText;
      stx_ReqYr: TStaticText;
      stx_ReqDept: TStaticText;
      stx_MtrCnt: TStaticText;
      stx_OutDept: TStaticText;
      stx_ReceDeptNm2: TStaticText;
      ImageList1: TImageList;
      bbt_SelectAll: TBitBtn;
      Panel7: TPanel;
      Label24: TLabel;
      Label29: TLabel;
      Label31: TLabel;
      Label32: TLabel;
      stx_OutCls: TStaticText;
      ed_OutSeq: TEdit;
      ed_OutYr: TEdit;
      StaticText1: TStaticText;
      Label15: TLabel;
      Label11: TLabel;
      Label10: TLabel;
      DS_ReqNoQry: TDataSource;
      bbt_Select2: TBitBtn;
      stx_ReceDept: TStaticText;
      DS_ReqSelect: TDataSource;
      DBNavigator1: TDBNavigator;
      sgd_Out: TStringGrid;
      Label8: TLabel;
      stx_Dept: TStaticText;
      pn_EquipNo: TPanel;
      Label23: TLabel;
      combx_EquipNo: TComboBox;
      stx_EquipNm: TStaticText;
      ed_Dept: TEdit;
      bbt_Print: TBitBtn;
      bbt_Preview: TBitBtn;
      rg_PrintOrder: TRadioGroup;
      rg_PrintOrder2: TRadioGroup;
      bbt_AllPrint: TBitBtn;
      Bbt_PreviewAll: TBitBtn;
      sbt_SetCurrQty: TSpeedButton;
      CDSet_ReqSelect: TADOQuery;
      CDSet_ReqSelectDEPT_CD: TStringField;
      CDSet_ReqSelectYR: TStringField;
      CDSet_ReqSelectLINE_NO: TIntegerField;
      CDSet_ReqSelectASSET_CLS: TStringField;
      CDSet_ReqSelectMTR_CD: TStringField;
      CDSet_ReqSelectMTR_SUBCD: TStringField;
      CDSet_ReqSelectDMD_QTY: TBCDField;
      CDSet_ReqSelectTOUT_ACCU_QTY: TBCDField;
      CDSet_ReqSelectMTR_NM_KOR: TStringField;
      CDSet_ReqSelectMTR_NM_ENG: TStringField;
      CDSet_ReqSelectSZ: TStringField;
      CDSet_ReqSelectUNT: TStringField;
      CDSet_ReqSelectFRM_CLS: TStringField;
      CDSet_ReqSelectDRUG_CLS: TStringField;
      CDSet_ReqSelectCASE_UNT: TStringField;
      CDSet_ReqSelectACCT_CD: TStringField;
      CDSet_ReqSelectMTR_CNT: TIntegerField;
      CDSet_ReqSelectOUT_QTY: TBCDField;
      CDSet_ReqSelectSelectCd: TStringField;
      CDSet_ReqSelectStateFlag: TStringField;
      CDSet_ReqSelectEQUIP_MGTNO: TStringField;
      CDSet_ReqSelectTOUT_DTE: TStringField;
      CDSet_ReqSelectSUB_DOC_NO: TStringField;
      CDSet_ReqSelectRECE_DEPT_CD: TStringField;
      CDSet_ReqSelectCURR_STCK_QTY: TBCDField;
      CDSet_ReqNoQry: TADOQuery;
      CDSet_ReqNoQryA_DMD_CLS: TStringField;
      CDSet_ReqNoQryA_DEPT_CD: TStringField;
      CDSet_ReqNoQryA_YR: TStringField;
      CDSet_ReqNoQryA_SEQ: TIntegerField;
      CDSet_ReqNoQryA_RECE_DEPT_CD: TStringField;
      CDSet_ReqNoQryA_DMD_DTE: TStringField;
      CDSet_ReqNoQryA_MTR_CNT: TIntegerField;
      CDSet_ReqNoQryA_TOUT_END_CD: TStringField;
      CDSet_ReqNoQryB_ASSET_CLS: TStringField;
      CDSet_ReqNoQryB_MTR_CD: TStringField;
      CDSet_ReqNoQryB_MTR_SUBCD: TStringField;
      CDSet_ReqNoQryC_MTR_NM_KOR: TStringField;
      CDSet_ReqNoQryC_SZ: TStringField;
      CDSet_ReqNoQryC_UNT: TStringField;
      CDSet_ReqNoQrySelectCd: TStringField;
      CDSet_ReqNoQryCaMtrCd: TStringField;
      CDSet_ReqNoQryLuReceDeptNm: TStringField;
      CDSet_ReqNoQryCaReqNo: TStringField;
      CDSet_ReqNoQryLuReqDeptNm: TStringField;
      CDSet_2nd: TADOQuery;
      CDSet_GetCurrQty: TADOQuery;
      CDSet_GetCurrQtyCURR_STCK_QTY: TBCDField;
      CDSet_GetDmdDte: TADOQuery;
      CDSet_ReqSelectCaMtrCd: TStringField;
      CDSet_ReqSelectLuDeptNm: TStringField;
      CDSet_ReqSelectCaOutNo: TStringField;
      CDSet_ReqSelectSEQ: TIntegerField;
      dtp_Dte: TDateTimePicker;
      Label2: TLabel;
      Label4: TLabel;
      Label7: TLabel;
      rbt_ReqNo: TRadioButton;
      rbt_ReqDept: TRadioButton;
      StaticText2: TStaticText;
      ed_ReqYr: TEdit;
      combx_MgtDept: TComboBox;
      stx_ReceDeptNm: TStaticText;
      combx_ReceDept: TComboBox;
      ned_ReqSeq: TNumEdit;
      Label25: TLabel;
      dtp_ReqFrom: TDateTimePicker;
      dtp_ReqTo: TDateTimePicker;
      Label28: TLabel;
      Label1: TLabel;
      stx_SendDept: TStaticText;
      rbt_ReqDate: TRadioButton;
      BitBtn1: TBitBtn;
      bbt_GWApprove: TBitBtn;
      CDSet_ReqNoQryGW_STEP: TStringField;
      CDSet_ReqNoQryGW_DOCID: TStringField;
      CDSet_ReqSelectGW_STEP: TStringField;
      CDSet_ReqSelectGW_DOCID: TStringField;
      CDSet_ReqNoQryDMD_CLS: TStringField;
      CDSet_ReqNoQryDEPT_CD: TStringField;
      CDSet_ReqNoQryYR: TStringField;
      CDSet_ReqNoQrySEQ: TIntegerField;
      CDSet_ReqSelectTOUT_CLS: TStringField;
      CDSet_ReqSelectOUTNUM: TStringField;
      CDSet_ReqSelectDMD_NUM: TStringField;
      Memo1: TMemo;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure combx_MgtDeptClick(Sender: TObject);
      procedure combx_MgtDeptKeyPress(Sender: TObject; var Key: Char);
      procedure FormCreate(Sender: TObject);
      procedure CDSet_ReqNoQryCalcFields(DataSet: TDataSet);
      procedure bbt_Select1Click(Sender: TObject);
      procedure combx_ReceDeptClick(Sender: TObject);
      procedure combx_ReceDeptKeyPress(Sender: TObject; var Key: Char);
      procedure RadioBtnKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_ReqSelectClick(Sender: TObject);
      procedure bbt_Select2Click(Sender: TObject);
      procedure dtp_DteChange(Sender: TObject);
      procedure CDSet_ReqSelectAfterOpen(DataSet: TDataSet);
      procedure bbt_SelectAllClick(Sender: TObject);
      procedure dbgd_Out2ColExit(Sender: TObject);
      procedure CDSet_ReqSelectAfterPost(DataSet: TDataSet);
      procedure combx_EquipNoClick(Sender: TObject);
      procedure combx_EquipNoKeyPress(Sender: TObject; var Key: Char);
      procedure bbt_SaveClick(Sender: TObject);
      procedure CDSet_ReqSelectBeforeDelete(DataSet: TDataSet);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure dbgd_Out2EditButtonClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure dtp_DteEnter(Sender: TObject);
      procedure dbgd_Out2KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed_OutSeqKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed_DeptChange(Sender: TObject);
      procedure rbt_ReqNoClick(Sender: TObject);
      procedure rbt_ReqDeptClick(Sender: TObject);
      procedure dbgd_Out2DrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBNavigator1BeforeAction(Sender: TObject;
         Button: TNavigateBtn);
      procedure bbt_PreviewClick(Sender: TObject);
      procedure ed_DeptExit(Sender: TObject);
      procedure ed_DeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet_1AfterDelete(DataSet: TDataSet);
      procedure BitBtn3Click(Sender: TObject);
      procedure bbt_AllPrintClick(Sender: TObject);
      procedure BitBtn9Click(Sender: TObject);
      procedure dtp_DteExit(Sender: TObject);
      procedure sbt_SetCurrQtyClick(Sender: TObject);
      procedure CDSet_ReqSelectBeforePost(DataSet: TDataSet);
      procedure FormDestroy(Sender: TObject);
      procedure PageControl1Change(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure rbt_ReqDateClick(Sender: TObject);
    procedure dbgd_Out1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
   private
      SelectAllFlag, SearchTag: Integer;
      sNewDte, sOldDte: string;

      DateChangeTag: Integer;
      // 불출번호생성시에는 날짜 수정가능하지만, 일단생성되면 날짜변경 불가능 위한 태그

      ROW_CNT, DMD_CLS, DMD_CLS_DEPT_CD, DMD_CLS_YR, DMD_CLS_SEQ, TOUT_CLS, DEPT_CD, YR, I_SLP_CLS,
         I_DEPT_CD, I_YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, EQUIP_MGTNO, MTR_CNT,
         TOUT_CLS_CD, ID, USER_DATE, TOUT_NO, GW_STEP, GW_DOCID: string;

      DTE: string;

      LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, CURR_STCK_QTY, QTY, QTY_MINUS,
         DMD_QTY, StateFlag, ACCT_CD: Variant;
      procedure SetCurrQty;
      procedure StringGridInit;
      procedure StaticTextInit;

      procedure VariantCreate(ROW_CNT: Integer);
      function SetVariantData(DataSet: TADOQuery; ROW_CNT: Integer; SingleDelete: string): Boolean;
      function ReadyToGo(SingleDelete: string): Boolean;
      // true 그냥 Exit 했을때 if singleDelete = 'y' then 한줄 지우기
      function GetCount: Integer;

      { Private declarations }
   public
      sDmdDte: string;
      { Public declarations }
   end;

var
   GE4102S0: TGE4102S0;

implementation

uses DBT1,
   GeFunc,
   GegValue,
   DBT0,
   GEWait,
   ge1_t_03_c,
   Main,
   GE1107B0,
   GE1107B1,
   GE4102B0,
   GECommon,
   GWFuncs
, DebugPrint, uLoggerConst, uLogger;

{$R *.DFM}

procedure TGE4102S0.SetCurrQty;
var
   TempMark: TBookMark;
begin
   try
      dtp_Dte.onChange := nil;
      {불출일자가 변경되면 이동평균단가와 바뀐 날짜에 해당하는 현재고량이 변경된다.}
      screen.Cursor := crHourGlass;

      with CDSet_ReqSelect do
      begin
         if not Active then
         begin
            exit;
         end;
         DisableControls;
         TempMark := GetBookMark;
         First;
         while not EOF do
         begin

            {특정시점의 현재고량 조회}
            CDSet_GetCurrQty.Active := False;
            with CDSet_GetCurrQty do
            begin
               SQL.Clear;
               Sql.BeginUpdate;
               SQL.ADD('Select convert(numeric(12,2), isnull(A.B_M_STCK_QTY,0)) CURR_STCK_QTY    ');
               SQL.ADD('From  GEMTSTDT A                                          ');
               SQL.ADD('Where A.ASSET_CLS = ''' + CDSet_ReqSelect.FieldByName('ASSET_CLS').Value +
                  '''');
               SQL.ADD('  And A.MTR_CD    = ''' + CDSet_ReqSelect.FieldByName('MTR_CD').Value +
                  '''   ');
               SQL.ADD('  And A.MTR_SUBCD = ''' + CDSet_ReqSelect.FieldByName('MTR_SUBCD').Value +
                  '''');
               SQL.ADD('  And A.DTE       = (select Max(AA.DTE)                   ');
               SQL.ADD('			from GEMTSTDT AA                  ');
               SQL.ADD('		       Where AA.ASSET_CLS= A.ASSET_CLS ');
               SQL.ADD('   			   And AA.MTR_CD   = A.MTR_CD    ');
               SQL.ADD('   			   And AA.MTR_SUBCD= A.MTR_SUBCD ');
               SQL.ADD('		    	   And AA.DTE    <= ''' + FormatDateTime('YYYY-MM-DD', dtp_Dte.date)
                  + ''') ');
               Sql.EndUpdate;
            end;
            CDSet_GetCurrQty.Active := True;
            CDSet_ReqSelect.Edit;
            CDSet_ReqSelect.FieldByName('CURR_STCK_QTY').AsFloat :=
               CDSet_GetCurrQty.FieldByName('CURR_STCK_QTY').AsFloat; // 현재고량
            CDSet_ReqSelect.Next;
         end;
         GotoBookmark(TempMark);
         FreeBookmark(TempMark);
         EnableControls;
      end;

   finally
      screen.Cursor := crDefault;
      dtp_Dte.onChange := dtp_DteChange;
   end;
end;

procedure TGE4102S0.StaticTextInit;
begin
   stx_MtrCnt.Caption := ' ';
   stx_ReqDept.Caption := ' ';
   stx_ReqYr.Caption := ' ';
   stx_ReqSeq.Caption := ' ';
   stx_ReceDept.Caption := ' ';
   stx_ReceDeptNm2.Caption := ' ';
   stx_OutDept.Caption := ' ';
   stx_EquipNm.Caption := ' ';
end;

// 특정 칼럼에 특정 String이 들어있는 레코드의 갯수

function TGE4102S0.GetCount: Integer;
begin
   result := 0;
   with CdSet_2nd do
   begin
      //    DisableControls;
      First;
      while not EOF do
      begin
         if FieldByName('SelectCd').Value = 'Y' then
            result := result + 1;
         Next;
      end;
      //    EnableControls;
   end;
end;

procedure TGE4102S0.StringGridInit;
var
   i: Integer;
begin
   with sgd_Out, CDSet_ReqSelect do
   begin
      for i := 1 to (RowCount) do
      begin
         Cells[0, i] := '0';
         Cells[1, i] := '0';
      end;

      DisableControls;
      RowCount := CDSet_ReqSelect.RecordCount + 2;
      First;
      for i := 1 to (RecordCount) do
      begin
         Cells[0, i] := FieldByName('OUT_QTY').AsString;
         Next;
      end;
      EnableControls;
   end;
end;

procedure TGE4102S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   with DM0 do
   begin
      CDS153.Close;
   end;
   Action := caFree;

end;

procedure TGE4102S0.combx_MgtDeptClick(Sender: TObject);
begin
   if Length(Combx_MgtDept.Text) >= 4 then
   begin
      with DM1.CDSet_Eqal do
      begin
         Active := False;
         Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
         Active := True;
      end;
      //ned_ReqSeq.SetFocus;
   end;
end;

procedure TGE4102S0.combx_MgtDeptKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then
      Combx_MgtDeptClick(Sender);
end;

procedure TGE4102S0.FormCreate(Sender: TObject);
begin
   ShowWait(4);
   Application.ProcessMessages;

   dtp_ReqFrom.Date := Date;
   dtp_ReqTo.Date := Date;
   dtp_Dte.Date := Date;
   SelectAllFlag := 0;
   SearchTag := 0;
   dtp_Dte.Date := Date;
   sgd_Out.Cells[0, 0] := '처음불출수량';
   sgd_Out.Cells[1, 0] := '처음합계';
   DateChangeTag := 0;
   with DM0 do
   begin
      with CDS153 do
      begin
         if not (Active) then
         begin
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
   end;

   with DM1.CDSet_Dept do
   begin
      Open;
      First;
      while not EOF do
      begin
         combx_ReceDept.Items.Add(FieldbyName('DEPT_CD').AsString); // 청구부서
         combx_MgtDept.Items.Add(FieldbyName('DEPT_CD').AsString); // 청구번호의 부서코드
         Next;
      end;
   end;
   HideWait;
end;

procedure TGE4102S0.CDSet_ReqNoQryCalcFields(DataSet: TDataSet);
begin
   with DataSet do
   begin
      // 청구번호
      FieldByName('CaReqNo').Value := FieldByName('A_DMD_CLS').AsString
         + '-' + FieldByName('A_DEPT_CD').AsString
         + '-' + FieldByName('A_YR').AsString
         + '-' + FieldByName('A_SEQ').AsString;
   end;

end;

procedure TGE4102S0.bbt_Select1Click(Sender: TObject);
begin
   if not (rbt_ReqNo.Checked) and not (rbt_ReqDept.Checked) and not (rbt_ReqDate.Checked) then
   begin
      MessageDlg('조회조건을 선택하십시요.!!', mtWarning, [mbOK], 0);
      Exit;
   end;

   if stx_SendDept.Caption = '' then
   begin
      MessageDlg('불출부서를 입력하십시요!!', mtWarning, [mbOK], 0);
      HideWait;
      exit;
   end;

   with CDSet_ReqNoQry do
   begin
      Close;
      SQL.Clear;
      Filtered := False;
      Filter := '';
      //      Active := False;
      //      Active := True;
            //    HideWait;
      SQL.ADD('select distinct                                                                                            ');
      Sql.ADD('    LTRIM(RTRIM(A.DMD_CLS)) DMD_CLS,                                                                       ');
      Sql.ADD('    A.DEPT_CD DEPT_CD,                                                                                     ');
      Sql.ADD('    A.YR YR,                                                                                               ');
      Sql.ADD('    A.SEQ SEQ,                                                                                             ');
      Sql.ADD('    LTRIM(RTRIM(A.DMD_CLS)) A_DMD_CLS,                                                                     ');
      Sql.ADD('    A.DEPT_CD A_DEPT_CD,                                                                                   ');
      Sql.ADD('    A.YR A_YR,                                                                                             ');
      Sql.ADD('    A.SEQ A_SEQ,                                                                                           ');
      Sql.ADD('    A.RECE_DEPT_CD A_RECE_DEPT_CD,                                                                         ');
      Sql.ADD('    A.DMD_DTE A_DMD_DTE,                                                                                   ');
      Sql.ADD('    A.MTR_CNT A_MTR_CNT,                                                                                   ');
      Sql.ADD('    A.TOUT_END_CD A_TOUT_END_CD,                                                                           ');
      Sql.ADD('    B.ASSET_CLS B_ASSET_CLS,                                                                               ');
      Sql.ADD('    B.MTR_CD B_MTR_CD,                                                                                     ');
      Sql.ADD('    B.MTR_SUBCD B_MTR_SUBCD,                                                                               ');
      Sql.ADD('    C.MTR_NM_KOR C_MTR_NM_KOR,                                                                             ');
      Sql.ADD('    C.SZ C_SZ,                                                                                             ');
      Sql.ADD('    C.UNT C_UNT,                                                                                           ');
      Sql.ADD('    A.GW_STEP,                                                                                             ');
      Sql.ADD('    A.GW_DOCID,                                                                                            ');
      Sql.ADD('    '' '' SelectCd                                                                                         ');
      Sql.ADD('from    GEREQCMT A, GEREQDET B, GEMTCDIT C                                                                 ');
      Sql.ADD('Where A.DMD_CLS  = B.DMD_CLS                                                                               ');
      Sql.ADD('  And  A.DEPT_CD = B.DEPT_CD                                                                               ');
      Sql.ADD('  And  A.YR      = B.YR                                                                                    ');
      Sql.ADD('  And  A.SEQ     = B.SEQ                                                                                   ');
      Sql.ADD('  And  B.ASSET_CLS = C.ASSET_CLS                                                                           ');
      Sql.ADD('  And  B.MTR_CD    = C.MTR_CD                                                                              ');
      Sql.ADD('  And  B.MTR_SUBCD = C.MTR_SUBCD                                                                           ');
      Sql.ADD('  and isnull(LTRIM(RTRIM(A.EM_CLS_CD)),''A'') in (''A'',''B'',''C'')                                       ');
      // 청구구분(CODEGUBN-172(일반,응급))
      if GetDept(s_UserId) = '22BB' then
      begin
         Sql.ADD('  And  (LTRIM(RTRIM(A.TOUT_END_CD)) IS NULL OR LTRIM(RTRIM(A.TOUT_END_CD)) = ''N'')                     ');
      end
      else
      begin
         Sql.ADD('  And  LTRIM(RTRIM(A.TOUT_END_CD)) IS NULL                                                              ');
      end;
      Sql.ADD('  And  A.CASE_FLG  IS NULL                                                                                 ');
      Sql.ADD('  And  C.BUY_REQ_YN   = ''Y''                                                                              ');
      Sql.ADD('  And  B.LINE_NO = (Select Min(BB.LINE_NO)                                                                 ');
      Sql.ADD('                       From  GEREQDET BB                                                                   ');
      Sql.ADD('                    Where B.DMD_CLS = BB.DMD_CLS                                                           ');
      Sql.ADD('                            And B.DEPT_CD = BB.DEPT_CD                                                     ');
      Sql.ADD('                       And B.YR      = BB.YR                                                               ');
      Sql.ADD('                           And B.SEQ     = BB.SEQ)                                                         ');
      //Sql.ADD(' And  A.RECE_DEPT_CD = ''' + I_RECE_DEPT_CD + '''                                                          ');
      Sql.ADD(' And  A.RECE_DEPT_CD = :I_RECE_DEPT_CD                                                                     ');
      Sql.ADD(' And  A.DMD_CLS      = ''E''                                                                               ');
      Sql.ADD('  Order BY A_DEPT_CD,A_SEQ,B.LINE_NO                                                                       ');
      Parameters.ParamByName('I_RECE_DEPT_CD'         ).Value := stx_SendDept.Caption;


      LogWrite(TraceValue, 'TGE4102S0', 'bbt_Select1Click' + CRLF + SQLDebug(CDSet_ReqNoQry));
      Open;

      if RecordCount < 1 then
      begin
         MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
         exit;
      end;

      if (rbt_ReqNo.Checked) then                 // 청구번호
      begin
         Filter := 'A_DMD_CLS = ''E'
            //Filter := 'ISNULL(LTRIM(RTRIM(A_DMD_CLS)),A) = ''E'
         + ''' And  A_DEPT_CD = ''' + combx_MgtDept.Text
            + ''' And  A_YR      = ''' + ed_ReqYr.Text
            + ''' And  A_SEQ  >= ' + trim(ned_ReqSeq.Text) // between ~ and
         + ' And  A_SEQ  <=  99999';
      end
      else
         if (rbt_ReqDept.Checked) and (trim(combx_ReceDept.Text) <> '') then // 청구부서
      begin
         Filter := 'A_DEPT_CD = ''' + combx_ReceDept.Text + '''';
      end;

      if (rbt_ReqDate.Checked) then               // 청구일자
      begin
         if (Filter <> '') then
            Filter := Filter + ' And ';
         Filter := Filter + 'A_DMD_DTE >= ''' + FormatDateTime('YYYY-MM-DD', dtp_ReqFrom.date)
            + ''' And A_DMD_DTE <=  ''' + FormatDateTime('YYYY-MM-DD', dtp_ReqTo.Date) + '''';
      end;
      Filtered := True;

      if RecordCount < 1 then
      begin
         MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
         exit;
      end;
      //    stx_ReqDeptNm.Caption  := FieldByName('LuReqDeptNm').Value ;
   end;
end;

procedure TGE4102S0.combx_ReceDeptClick(Sender: TObject);
begin
   with DM1 do
   begin
      CDSet_Eqal.Active := False;
      CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_ReceDept.Text;
      CDSet_Eqal.Active := True;
      stx_ReceDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
   end;
end;

procedure TGE4102S0.combx_ReceDeptKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then
      Combx_ReceDeptClick(Sender);
end;

procedure TGE4102S0.RadioBtnKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = VK_ESCAPE then
      TRadioButton(Sender).Checked := False;

end;

procedure TGE4102S0.bbt_ReqSelectClick(Sender: TObject);
var
   sSeq: string;
begin
   {
      if (getGWStep(CDSet_ReqNoQry, 'GEREQCMT') <> 3)
      and (stx_SendDept.Caption <> '14AA') then
      begin
         ShowMessage('그룹웨어 청구증 "미결" 상태의 자료입니다.');
      end;
   }
      {불출하는 일자에 해당하는 현재고량을 조회한다.}
   StaticTextInit;
   Bbt_Delete.Visible := False;
   DBNavigator1.VisibleButtons := [nbFirst, nbPrior, nbNext, nbLast, nbEdit, nbCancel, nbPost];
   bbt_SelectAll.Enabled := True;

   if not (CDSet_ReqNoQry.Active) then
      exit;

   ShowWait(1);
   Application.ProcessMessages;

   if GetDept(s_UserId) = '22BB' then
   begin
      with CDSet_ReqSelect do
      begin
         Active := False;
         SQL.Clear;
         Sql.BeginUpdate;
         SQL.ADD(' Select      ');
         SQL.Add('    '''' OUTNUM, ');
         SQL.Add('    D.DMD_CLS+D.DEPT_CD+''-''+D.YR+''-''+CONVERT(VARCHAR(4),D.SEQ) DMD_NUM, ');
         SQL.ADD('    '''' TOUT_CLS,      ');
         SQL.ADD('    D.DMD_CLS DMD_CLS,      ');
         SQL.ADD('    A.DEPT_CD DEPT_CD,      ');
         SQL.ADD('    A.YR YR,                    ');
         SQL.ADD('    A.SEQ SEQ,                  ');
         SQL.ADD('    A.LINE_NO LINE_NO,          ');
         SQL.ADD('    A.ASSET_CLS ASSET_CLS,      ');
         SQL.ADD('  	 A.MTR_CD MTR_CD,            ');
         SQL.ADD('    A.MTR_SUBCD MTR_SUBCD,      ');
         SQL.ADD('    isnull(A.DMD_QTY,0) DMD_QTY,');
         SQL.ADD('    isnull(A.TOUT_ACCU_QTY,0) TOUT_ACCU_QTY,');
         SQL.ADD(' 	  C.MTR_NM_KOR MTR_NM_KOR,    ');
         SQL.ADD('    C.MTR_NM_ENG2 MTR_NM_ENG,   ');
         SQL.ADD('    C.SZ SZ,                    ');
         SQL.ADD('    C.UNT UNT,                  ');
         SQL.ADD('    C.FRM_CLS FRM_CLS,          ');
         SQL.ADD('    C.DRUG_CLS DRUG_CLS,        ');
         SQL.ADD('    C.CASE_UNT CASE_UNT,        ');
         SQL.ADD(' 	  C.ACCT_CD ACCT_CD,          ');
         // GW_STEP = '3' 인경우가 기안부서의 결재가 완료된 상태이다.
         // 그 외의 경우는 불출처리 단계로 못 넘어가도록 한다.
         SQL.ADD(' 	  CASE WHEN D.GW_STEP = ''3'' THEN ''0'' ELSE D.GW_STEP END GW_STEP,          ');
         SQL.ADD(' 	  D.GW_DOCID GW_DOCID,          ');
         SQL.ADD('    Convert(integer, D.MTR_CNT) MTR_CNT,  ');
         SQL.ADD('    convert(numeric(12,2),0) OUT_QTY,  ');
         SQL.ADD('	  '' '' SelectCd,   '' '' StateFlag,  ');
         SQL.ADD('   '' '' EQUIP_MGTNO,Convert(Varchar(10),'''') TOUT_DTE, ');
         SQL.ADD('	  '' '' SUB_DOC_NO,	'' '' RECE_DEPT_CD,  ');
         SQL.ADD('   convert(numeric(12,2),0) CURR_STCK_QTY ');
         SQL.ADD(' From GEREQDET A, GEMTCDIT C, GEREQCMT D ');
         SQL.ADD(' Where A.ASSET_CLS = C.ASSET_CLS');
         SQL.ADD('  And A.MTR_CD    = C.MTR_CD  ');
         SQL.ADD('  And A.MTR_SUBCD = C.MTR_SUBCD  ');
         SQL.ADD('  And C.BUY_REQ_YN= ''Y'' ');
         SQL.ADD('  And A.DMD_CLS = D.DMD_CLS');
         SQL.ADD('  And A.DEPT_CD = D.DEPT_CD ');
         SQL.ADD('  And A.YR      = D.YR    ');
         SQL.ADD('  And A.SEQ     = D.SEQ  ');
         SQL.ADD('  And A.DMD_CLS = ''' + CDSet_ReqNoQry.FieldByName('A_DMD_CLS').AsString + '''');
         SQL.ADD('  And A.DEPT_CD = ''' + CDSet_ReqNoQry.FieldByName('A_DEPT_CD').AsString + ''' ');
         SQL.ADD('  And A.YR      = ''' + CDSet_ReqNoQry.FieldByName('A_YR').AsString + '''');
         SQL.ADD('  And A.SEQ     = convert(integer, ''' + CDSet_ReqNoQry.FieldByName('A_SEQ').AsString + ''') ');
         SQL.ADD('  And (A.TOUT_END_CD IS NULL OR A.TOUT_END_CD = ''N'') ');
         // 2006-12-18(정창우 선생님 요청) : 기 청구 내역에 대해서 완료 하지 못한 세부 건수에 대해서 다시 청구할수 있도록 요청.
         // 기 청구에 대한 세부 내역 중 완료되지 않은 건 즉 불출 구분이 NULL 이거나 N 인 건에 대해서 다시 셀렉트 한다.
         SQL.ADD('  order by C.MTR_CD');
         Sql.EndUpdate;
         Memo1.Text := Sql.Text;
         LogWrite(TraceValue, 'TGE4102S0', 'bbt_ReqSelectClick' + CRLF + SQLDebug(CDSet_ReqNoQry));
         Active := True;
         if RecordCount < 1 then                  // 일통계에 물품이 존재하지 않는 경우...
         begin
            MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
            HideWait;
            exit;
         end;
         stx_ReqDept.Caption := FieldByName('DEPT_CD').AsString;
         stx_ReqYr.Caption := FieldByName('YR').AsString;
         stx_ReqSeq.Caption := FieldByName('SEQ').AsString;
         stx_ReceDept.Caption := FieldByName('DEPT_CD').AsString;
         stx_ReceDeptNm2.Caption := FieldByName('LuDeptNm').AsString;
         stx_OutDept.Caption := GetDeptNm(ed_Dept.Text);
         combx_EquipNo.Text := FieldByName('EQUIP_MGTNO').AsString;
      end;
   end
   else
   begin
      with CDSet_ReqSelect do
      begin
         Active := False;
         SQL.Clear;
         Sql.BeginUpdate;
         SQL.ADD(' Select      ');
         SQL.Add('    '''' OUTNUM, ');
         SQL.Add('    D.DMD_CLS+D.DEPT_CD+''-''+D.YR+''-''+CONVERT(VARCHAR(4),D.SEQ) DMD_NUM, ');
         SQL.ADD('    '''' TOUT_CLS,      ');
         SQL.ADD('    D.DMD_CLS DMD_CLS,      ');
         SQL.ADD('    A.DEPT_CD DEPT_CD,      ');
         SQL.ADD('    A.YR YR,                    ');
         SQL.ADD('    A.SEQ SEQ,                  ');
         SQL.ADD('    A.LINE_NO LINE_NO,          ');
         SQL.ADD('    A.ASSET_CLS ASSET_CLS,      ');
         SQL.ADD('  	 A.MTR_CD MTR_CD,            ');
         SQL.ADD('    A.MTR_SUBCD MTR_SUBCD,      ');
         SQL.ADD('    isnull(A.DMD_QTY,0) DMD_QTY,');
         SQL.ADD('    isnull(A.TOUT_ACCU_QTY,0) TOUT_ACCU_QTY,');
         SQL.ADD(' 	  C.MTR_NM_KOR MTR_NM_KOR,    ');
         SQL.ADD('    C.MTR_NM_ENG2 MTR_NM_ENG,   ');
         SQL.ADD('    C.SZ SZ,                    ');
         SQL.ADD('    C.UNT UNT,                  ');
         SQL.ADD('    C.FRM_CLS FRM_CLS,          ');
         SQL.ADD('    C.DRUG_CLS DRUG_CLS,        ');
         SQL.ADD('    C.CASE_UNT CASE_UNT,        ');
         SQL.ADD(' 	  C.ACCT_CD ACCT_CD,          ');
         // GW_STEP = '3' 인경우가 기안부서의 결재가 완료된 상태이다.
         // 그 외의 경우는 불출처리 단계로 못 넘어가도록 한다.
         SQL.ADD(' 	  CASE WHEN D.GW_STEP = ''3'' THEN ''0'' ELSE D.GW_STEP END GW_STEP,          ');
         SQL.ADD(' 	  D.GW_DOCID GW_DOCID,          ');
         SQL.ADD('    Convert(integer, D.MTR_CNT) MTR_CNT,  ');
         SQL.ADD('    convert(numeric(12,2),0) OUT_QTY,  ');
         SQL.ADD('	  '' '' SelectCd,   '' '' StateFlag,  ');
         SQL.ADD('   '' '' EQUIP_MGTNO,Convert(Varchar(10),'''') TOUT_DTE, ');
         SQL.ADD('	  '' '' SUB_DOC_NO,	'' '' RECE_DEPT_CD,  ');
         SQL.ADD('   convert(numeric(12,2),0) CURR_STCK_QTY ');
         SQL.ADD(' From GEREQDET A, GEMTCDIT C, GEREQCMT D ');
         SQL.ADD(' Where A.ASSET_CLS = C.ASSET_CLS');
         SQL.ADD('  And A.MTR_CD    = C.MTR_CD  ');
         SQL.ADD('  And A.MTR_SUBCD = C.MTR_SUBCD  ');
         SQL.ADD('  And C.BUY_REQ_YN= ''Y'' ');
         SQL.ADD('  And A.DMD_CLS = D.DMD_CLS');
         SQL.ADD('  And A.DEPT_CD = D.DEPT_CD ');
         SQL.ADD('  And A.YR      = D.YR    ');
         SQL.ADD('  And A.SEQ     = D.SEQ  ');
         SQL.ADD('  And A.DMD_CLS = ''' + CDSet_ReqNoQry.FieldByName('A_DMD_CLS').AsString + '''');
         SQL.ADD('  And A.DEPT_CD = ''' + CDSet_ReqNoQry.FieldByName('A_DEPT_CD').AsString + ''' ');
         SQL.ADD('  And A.YR      = ''' + CDSet_ReqNoQry.FieldByName('A_YR').AsString + '''');
         SQL.ADD('  And A.SEQ     = convert(integer, ''' + CDSet_ReqNoQry.FieldByName('A_SEQ').AsString + ''') ');
         // SQL.ADD('  And (A.TOUT_END_CD IS NULL OR A.TOUT_END_CD = ''N'') ');
         // 2006-12-28(안성숙 계장님 요청) : 기 청구 내역에 대해서 완료 하지 못한 세부 건수에 대해서 다시 보이지 않아야 한다. 약국의 특성때문에
         // 예를들어 500ml 짜리 약품을 5개를 처구 했더라도 바텀이 1000ml 짜리기 때문에 4개로 불출 하는데 그 내역이 모두 미처리로 뜨면 안된다.
         SQL.ADD('  order by C.MTR_CD');
         Sql.EndUpdate;
         Memo1.Text := Sql.Text;
         Active := True;
         if RecordCount < 1 then                  // 일통계에 물품이 존재하지 않는 경우...
         begin
            MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
            HideWait;
            exit;
         end;
         stx_ReqDept.Caption := FieldByName('DEPT_CD').AsString;
         stx_ReqYr.Caption := FieldByName('YR').AsString;
         stx_ReqSeq.Caption := FieldByName('SEQ').AsString;
         stx_ReceDept.Caption := FieldByName('DEPT_CD').AsString;
         stx_ReceDeptNm2.Caption := FieldByName('LuDeptNm').AsString;
         stx_OutDept.Caption := GetDeptNm(ed_Dept.Text);
         combx_EquipNo.Text := FieldByName('EQUIP_MGTNO').AsString;
      end;
   end;

   SearchTag := 0;
   PageControl1.ActivePage := TabSheet3;
   HideWait;

   SetCurrQty;
   //  dtp_DteChange(Sender); // 이동평균단가 셋팅을 위하여....
   //  dtp_DteExit(dtp_Dte);
   StringGridInit;                                //  이동평균단가*수량 결과를 셋팅함...
   DateChangeTag := 0;                            // 불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
   dtp_Dte.Enabled := True;
   ed_OutSeq.Text := '';
   sSeq := Order_Seq_Out_Checking(Trim(StaticText1.Caption),
      Trim(stx_ReqDept.Caption),
      Trim(stx_ReqYr.Caption),
      Trim(stx_ReqSeq.Caption));

   // 새로운 SEQ 불출화면에 생성 및 기 청구에 대한 불출일경우 기 불출번호 CALL
   // 2006-12-18(정창우 선생님 요청) : 기 청구 내역에 대해서 완료 하지 못한 세부 건수에 대해서 다시 청구할수 있도록 요청.
   // 기 청구에 대한 불출 번호가 화면에 나타나게 되면 건수 및 불출내역에 해당 불출번호에 업데이트 되기 때문에
   // 공란으로 비워둔 상태에서 새로운 건에 대해서만 신규 불출번호로 불출 될 수 있도록 처리
   // 약국에 대해서는 제외 하기로 한다.(2006-12-28 안성숙 계장님 요청)
   if GetDept(s_UserId) <> '22BB' then
   begin
      if sSeq <> '' then
      begin
         ed_OutSeq.Text := sSeq;
      end;
   end;

end;

procedure TGE4102S0.bbt_Select2Click(Sender: TObject);
begin
   try
      CDSet_ReqSelect.BeforePost := nil;
      CDSet_ReqSelect.AfterPost := nil;

      bbt_SelectAll.Enabled := False;

      if TBitBtn(Sender).Name = 'bbt_Select2' then
      begin
         ShowWait(1);
         Application.ProcessMessages;
      end;

      {불출번호의 불출일자에 해당하는 현재고량을 조회한다.}
      StaticTextInit;
      Bbt_Delete.Visible := True;
      DBNavigator1.VisibleButtons := [nbFirst, nbPrior, nbNext, nbLast, nbDelete, nbEdit, nbCancel,
         nbPost];

      with CDSet_ReqSelect do
      begin
         Active := False;
         SQL.Clear;
         // pkcols TOUT_CLS, DEPT_CD, YR, SEQ
         Sql.BeginUpdate;
         SQL.ADD(' Select ');
         SQL.Add('   D.TOUT_CLS+D.DEPT_CD+''-''+D.YR+''-''+CONVERT(VARCHAR(4),D.SEQ) OUTNUM, ');
         SQL.Add('   D.SUB_DOC_NO DMD_NUM, ');
         SQL.Add('   D.TOUT_CLS    TOUT_CLS, ');
         SQL.ADD('   ''''          DMD_CLS,   ');
         SQL.Add('   A.DEPT_CD     DEPT_CD,  ');
         SQL.ADD('   A.YR          YR,       ');
         SQL.ADD('   A.SEQ         SEQ,      ');
         SQL.ADD('   A.LINE_NO LINE_NO,        ');
         SQL.ADD('   A.ASSET_CLS ASSET_CLS,    ');
         SQL.ADD('   A.MTR_CD MTR_CD,          ');
         SQL.ADD('   A.MTR_SUBCD MTR_SUBCD,    ');
         SQL.ADD('   A.QTY OUT_QTY,            ');
         SQL.ADD('   A.DMD_QTY DMD_QTY,        ');
         SQL.ADD('   D.EQUIP_MGTNO EQUIP_MGTNO,');
         SQL.ADD('   IsNull(D.MTR_CNT,0) MTR_CNT,');
         SQL.ADD('   D.TOUT_DTE TOUT_DTE,       ');
         SQL.ADD('   D.SUB_DOC_NO SUB_DOC_NO,   ');
         SQL.ADD('   '' '' SelectCd,            ');
         SQL.ADD('   '' '' StateFlag,           ');
         SQL.ADD('   D.RECE_DEPT_CD RECE_DEPT_CD,');
         SQL.ADD('   C.MTR_NM_KOR MTR_NM_KOR,    ');
         SQL.ADD('   Isnull(C.MTR_NM_ENG2,C.MTR_NM_KOR) MTR_NM_ENG,');
         SQL.ADD('   C.SZ SZ,                    ');
         SQL.ADD('   C.FRM_CLS FRM_CLS,          ');
         SQL.ADD('   C.DRUG_CLS DRUG_CLS,        ');
         SQL.ADD('   C.UNT UNT,                  ');
         SQL.ADD('   C.CASE_UNT CASE_UNT,        ');
         SQL.ADD('   C.ACCT_CD ACCT_CD,          ');
         SQL.ADD('   D.GW_STEP GW_STEP,          ');
         SQL.ADD('   D.GW_DOCID GW_DOCID,          ');
         SQL.ADD('   convert(numeric(12,2),0) TOUT_ACCU_QTY,');
         SQL.ADD('   convert(numeric(12,2),B_M_STCK_QTY) CURR_STCK_QTY   ');
         SQL.ADD(' From GEMDPODT A,GEMTSTDT B, GEMTCDIT C, GEMDPOCT D ');
         SQL.ADD(' Where A.ASSET_CLS = B.ASSET_CLS');
         SQL.ADD('   And A.MTR_CD    = B.MTR_CD');
         SQL.ADD('   And A.MTR_SUBCD = B.MTR_SUBCD');
         SQL.ADD('   And A.ASSET_CLS = C.ASSET_CLS');
         SQL.ADD('   And A.MTR_CD    = C.MTR_CD');
         SQL.ADD('   And A.MTR_SUBCD = C.MTR_SUBCD');
         SQL.ADD('   And C.BUY_REQ_YN   = ''Y''');
         SQL.ADD('   And A.TOUT_CLS  = D.TOUT_CLS');
         SQL.ADD('   And A.DEPT_CD   = D.DEPT_CD');
         SQL.ADD('   And A.YR        = D.YR');
         SQL.ADD('   And A.SEQ       = D.SEQ');
         SQL.ADD('   And A.TOUT_CLS  = ''B''');
         SQL.ADD('   And A.DEPT_CD   = ''' + ed_Dept.Text + '''');
         SQL.ADD('   And A.YR        = ''' + ed_OutYr.Text + '''');
         SQL.ADD('   And A.SEQ       = convert(integer, ''' + ed_OutSeq.Text + ''') ');
         SQL.ADD('   And B.DTE       = (select Max(AA.DTE)');
         SQL.ADD('                	     from GEMTSTDT AA');
         SQL.ADD(' 		                 Where AA.ASSET_CLS= A.ASSET_CLS');
         SQL.ADD('                        And AA.MTR_CD   = A.MTR_CD');
         SQL.ADD('               			   And AA.MTR_SUBCD= A.MTR_SUBCD');
         SQL.ADD('         			         And AA.DTE    <= D.TOUT_DTE )');
//         SQL.ADD('   and D.SUB_DOC_NO is not null                     ');
         SQL.ADD('  order by C.MTR_CD');
         Sql.EndUpdate;
         Active := True;
         if TBitBtn(Sender).Name = 'bbt_Select2' then
         begin
            HideWait;
         end;
         if RecordCount < 1 then
         begin
            MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
            ed_OutSeq.SelectAll;
            ed_OutSeq.SetFocus;
            exit;
         end
         else
         begin
            dtp_Dte.OnChange := nil;              //2005-01-27
            dtp_Dte.Date := StrToDate(FieldByName('TOUT_DTE').AsString);
            dtp_Dte.OnChange := dtp_DteChange;
         end;

         stx_ReqDept.Caption := DeleteBar(Copy(FieldByName('SUB_DOC_NO').AsString, 2, 5));
         stx_ReqYr.Caption := Copy(FieldByName('SUB_DOC_NO').AsString, 7, 4);
         stx_ReqSeq.Caption := Copy(FieldByName('SUB_DOC_NO').AsString, 11, 5);
         stx_ReceDept.Caption := stx_ReqDept.Caption;
         combx_EquipNo.Text := FieldByName('EQUIP_MGTNO').AsString;
         if stx_ReceDept.Caption <> '' then
            stx_ReceDeptNm2.Caption := GetDeptNm(stx_ReceDept.Caption); // DBT1.pas
         stx_OutDept.Caption := GetDeptNm(ed_Dept.Text);
      end;
      SearchTag := 1;

      stx_MtrCnt.Caption := IntToStr(CDSet_ReqSelect.RecordCount);
      stx_OutDept.Caption := GetDeptNm(ed_Dept.Text);

      dtp_DteChange(Sender);                      // 이동평균단가 셋팅을 위하여....
      StringGridInit;                             // 불출수량과 계산된 불출금액을 셋팅함
      FlagClear(CDSet_ReqSelect, 'StateFlag');
      // 이동평균단가셋팅작업때문에 생긴 'E'를 제거하는 루틴.
      DateChangeTag := 1;                         // 불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.

   finally
      CDSet_ReqSelect.BeforePost := CDSet_ReqSelectBeforePost;
      CDSet_ReqSelect.AfterPost := CDSet_ReqSelectAfterPost;

   end;
end;

procedure TGE4102S0.dtp_DteChange(Sender: TObject);

begin

   {불출일자가 변경되면 이동평균단가와 바뀐 날짜에 해당하는 현재고량이 변경된다.}

   SetCurrQty;                                    //2005-01-27

end;

procedure TGE4102S0.CDSet_ReqSelectAfterOpen(DataSet: TDataSet);
begin
   if (CDSet_ReqSelect.RecordCount <= 0) then
      exit;
   //   if CDSet_ReqSelect.FieldByName('TOUT_DTE').AsString <> '' then      // 처음에 date 를 가져올때...
   //      dtp_Dte.Date := StrToDate(CDSet_ReqSelect.FieldByName('TOUT_DTE').AsString);
   sOldDte := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
   // 요구날짜의 변경유무를 확인하기위해 먼저 변수에 넣어둠.
end;

procedure TGE4102S0.bbt_SelectAllClick(Sender: TObject);
var
   tImg: TBitmap;
begin
   tImg := TBitmap.Create;
   if not (CDSet_ReqSelect.Active) then
      exit;
   //  전체 선택할때, if 입고완료= 'Y' then 선택 불가능.
   if SelectAllFlag = 0 then
   begin
      ImageList1.GetBitmap(0, tImg);
      bbt_SelectAll.Glyph := tImg;
      with CDSet_ReqSelect do
      begin
         First;
         while not EOF do
         begin
            Edit;
            if FieldByName('DMD_QTY').Value > 0 then
            begin
               if FieldByName('CURR_STCK_QTY').Value > 0 then
               begin
                  FieldByName('SelectCd').Value := 'Y';
                  if FieldByName('CURR_STCK_QTY').Value < FieldByName('DMD_QTY').Value - FieldByName('TOUT_ACCU_QTY').Value then
                     FieldByName('OUT_QTY').Value := FieldByName('CURR_STCK_QTY').Value
                        // 원무과 현 재고수량 < 청구수량 - 기불출수량 이면 불출수량 = 원무과 현 재고수량
// 불출수량 = 원무과 재고수량 - 기 불출수량 (2006-12-18 정창우 선생님 요구사항에 따른 반영)
// 기 불출건에 대해서 완료하지 못한 청구에 대해서는 다시 불출 할 수 있도록 요구.
                  else
                     FieldByName('OUT_QTY').Value := FieldByName('DMD_QTY').Value - FieldByName('TOUT_ACCU_QTY').Value;
                  // 불출수량 = 원무과 재고수량 - 기 불출수량 (2006-12-18 정창우 선생님 요구사항에 따른 반영)
                  // 기 불출건에 대해서 완료하지 못한 청구에 대해서는 다시 불출 할 수 있도록 요구.
                  Post;
               end;
            end;
            Next;
         end;
      end;
      bbt_SelectAll.Caption := '전체선택ON';
      SelectAllFlag := 1;
   end
   else                                           // 전체 선택을 해제하는 루틴....
   begin
      ImageList1.GetBitmap(1, tImg);
      bbt_SelectAll.Glyph := tImg;
      with CDSet_ReqSelect do
      begin
         First;
         while not EOF do
         begin
            Edit;
            FieldByName('SelectCd').Value := ' ';
            FieldByName('OUT_QTY').Value := 0;
            Next;
         end;
      end;
      bbt_SelectAll.Caption := '전체선택OFF';
      SelectAllFlag := 0;
   end;
   tImg.Free;

end;

procedure TGE4102S0.dbgd_Out2ColExit(Sender: TObject);
begin

   case dbgd_Out2.SelectedIndex of
      9:
         begin
            {불출번호생성시 청구수량 100 % 불출시 '상태'란에 'Y'로 셋팅, 100%에 못미치는 경우 'N', else ''로 셋팅 }
            if SearchTag = 0 then
            begin
               if (CDSet_ReqSelect.FieldByName('OUT_QTY').AsFloat) <= 0 then
               begin
                  MessageDlg('0 보다 큰 수량을 입력하십시요!!', mtWarning, [mbOK], 0);
                  exit;
               end;
            end;
            { 불출수량<= 현재고량  &  불출수량<= 청구수량 }
 //          if not(((CDSet_ReqSelect.FieldByName('OUT_QTY').AsFloat) <= (CDSet_ReqSelect.FieldByName('CURR_STCK_QTY').AsFloat)) and
 //             ((CDSet_ReqSelect.FieldByName('OUT_QTY').AsFloat) <= (CDSet_ReqSelect.FieldByName('DMD_QTY').AsFloat))) then
            if not ((CDSet_ReqSelect.FieldByName('OUT_QTY').AsFloat) <=
               (CDSet_ReqSelect.FieldByName('CURR_STCK_QTY').AsFloat +
               CDSet_ReqSelect.FieldByName('DMD_QTY').AsFloat)) then
            begin
               MessageDlg('불출수량이 현재고량또는 청구수량을 넘는지를 재확인하세요.!!', mtWarning,
                  [mbOK], 0);
               dbgd_Out2.SelectedIndex := 9;
            end
            else
            begin
               SendMessage(dbgd_Out2.handle, WM_KEYDOWN, VK_HOME, 1);
            end;
         end;
   end;                                           // case ends....
end;

procedure TGE4102S0.CDSet_ReqSelectAfterPost(DataSet: TDataSet);
begin
   // 합계금액 및물품건수를 보여주는 루틴...
   if not (CDSet_ReqSelect.Active) then
      exit;

   //  CDSet_2nd.Data := CDSet_ReqSelect.Data ;
   CDSet_2nd.Clone(CDSet_ReqSelect);

   case SearchTag of
      0:
         begin                                    // 청구번호  조회 클릭시...선택 y인 것의 갯수
            stx_MtrCnt.Caption := IntToStr(GetCount);
         end;
      1:
         begin                                    // 불출번호 조회 클릭시
            stx_MtrCnt.Caption := IntToStr(CDSet_ReqSelect.RecordCount);
         end;
   end;
   //  CDSet_2nd.EmptyDataSet;

end;

procedure TGE4102S0.combx_EquipNoClick(Sender: TObject);
begin
   with DM1.CDSet_CdQry do
   begin
      Active := False;
      Parameters.ParamByName('I_CODEGUBN').Value := '153';
      Parameters.ParamByName('I_CCD').Value := GE4102S0.combx_EquipNo.Text;
      Active := True;
      stx_EquipNm.Caption := FieldByName('A_CODNAME').Value;
   end;
end;

procedure TGE4102S0.combx_EquipNoKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then
      combx_EquipNoClick(Sender);
end;

procedure TGE4102S0.VariantCreate(ROW_CNT: Integer);
begin
   LINE_NO := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
   ASSET_CLS := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
   MTR_CD := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
   MTR_SUBCD := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
   CURR_STCK_QTY := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
   QTY := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
   QTY_MINUS := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
   DMD_QTY := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
   StateFlag := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
   ACCT_CD := VarArrayCreate([0, ROW_CNT - 1], VarOleStr); // 불출전표

end;

//procedure TGE4102S0.SetVariantData(DataSet : TClientDataSet; ROW_CNT : Integer ; SingleDelete : String);

function TGE4102S0.SetVariantData(DataSet: TADOQuery; ROW_CNT: Integer; SingleDelete: string):
   Boolean;
var
   i, j: Integer;
begin
   Result := False;

   with DataSet do
   begin
      DisableControls;
      if SingleDelete = 'N' then
         First;

      i := 0;
      for j := 0 to RecordCount - 1 do
      begin
         if SingleDelete = 'N' then
            if (SearchTag = 0) and (FieldByName('SelectCd').AsString <> 'Y') then
               // SEQ 생성시 필요한 루틴
            begin
               Next;                              // 청구번호조회시 선택 된 항목 즉 SelectCd= 'Y'인 것만 저장함
               Continue;
            end;

         LINE_NO[i] := FieldByName('LINE_NO').AsString;
         ASSET_CLS[i] := FieldByName('ASSET_CLS').AsString;
         MTR_CD[i] := FieldByName('MTR_CD').AsString;
         MTR_SUBCD[i] := FieldByName('MTR_SUBCD').AsString;
         CURR_STCK_QTY[i] := FieldByName('CURR_STCK_QTY').AsString;
         case SearchTag of
            0:
               begin
                  if FieldByName('OUT_QTY').AsString = '0' then
                  begin
                     MessageDlg('''' + '0' + '''' + ' 이 아닌 불출수량을 입력하세요.!!', mtWarning,
                        [mbOK], 0);
                     Result := False;
                     EnableControls;
                     exit;
                  end;
                  QTY[i] := FieldByName('OUT_QTY').AsString;
                  QTY_MINUS[i] := '0';
               end;
            1:
               begin

                  { 불출수량 수정여부 체크....(불출수량-처음불출수량 <>= 0 ?? }
                  if (FieldByName('OUT_QTY').AsFloat - StrToFloat(sgd_Out.Cells[0, i + 1])) = 0 then
                     // 수정이 안된경우..
                  begin
                     QTY[i] := FieldByName('OUT_QTY').AsString;
                     QTY_MINUS[i] := '0';
                  end
                  else                            // 불출 수량이 수정이 된경우
                  begin
                     QTY_MINUS[i] := FloatToStr(FieldByName('OUT_QTY').AsFloat -
                        StrToFloat(sgd_Out.Cells[0, i + 1]));
                     QTY[i] := FloatToStr(StrToFloat(QTY_MINUS[i]) + StrToFloat(sgd_Out.Cells[0, i
                        + 1]));
                  end;

               end;
         end;
         DMD_QTY[i] := FieldByName('DMD_QTY').AsString;
         StateFlag[i] := 'E';                     //FieldByName('StateFlag').AsString;
         ACCT_CD[i] := FieldByName('ACCT_CD').AsString;
         if singleDelete = 'N' then
            Next
         else
         begin
            EnableControls;
            exit;
         end;
         inc(i);
      end;
      EnableControls;
      Result := True;
   end;
end;

function TGE4102S0.ReadyToGo(SingleDelete: string): Boolean;
// true 그냥 Exit 했을때 if singleDelete = 'y' then 한줄 지우기
begin
   Result := True;
   with CDSet_ReqSelect do
   begin
      if RecordCount = 0 then
         exit;
      if SingleDelete <> 'Y' then                 // 불출번호삭제 및  SEQ 생성 , 수정
      begin
         First;
         ROW_CNT := stx_MtrCnt.Caption;           // 물품건수와 동일함.(즉, 선택된 물품의 갯수= row_cnt)
      end
      else
         ROW_CNT := '1';                          // singleDelete인 경우

      if (ROW_CNT = '0') or (ROW_CNT = ' ') then
      begin
         MessageDlg('불출할 물품을 선택하십시요.!!', mtWarning, [mbOK], 0);
         exit;
      end;

      DMD_CLS := 'E';                             // 청구테이블 Update용
      DMD_CLS_DEPT_CD := stx_ReqDept.Caption;     // 청구테이블 Update용
      DMD_CLS_YR := stx_ReqYr.Caption;            // 청구테이블 Update용
      DMD_CLS_SEQ := stx_ReqSeq.Caption;          // 청구테이블 Update용

      TOUT_CLS := 'B';
      DEPT_CD := ed_Dept.Text;
      YR := ed_OutYr.Text;
      I_SLP_CLS := TOUT_CLS;
      I_DEPT_CD := DEPT_CD;
      I_YR := YR;
      SEQ := ed_OutSeq.Text;

      VariantCreate(StrToInt(ROW_CNT));

      DTE := DateToStr(dtp_Dte.Date);
      RECE_DEPT_CD := stx_ReceDept.Caption;
      SUB_DOC_NO := DMD_CLS + ConCatDept(DMD_CLS_DEPT_CD) + DMD_CLS_YR + DMD_CLS_SEQ;

      TOUT_DTE := DTE;
      EQUIP_MGTNO := combx_EquipNo.Text;
      MTR_CNT := stx_MtrCnt.Caption;

      TOUT_CLS_CD := '1';                         // 청구에 의한 불출인 경우
      ID := s_UserId;
      USER_DATE := DateToStr(Date);

      TOUT_NO := TOUT_CLS + ConCatDept(DEPT_CD) + YR + SEQ;
      // 불출전표 <--  singleline Delete하기 위한 것

   // 청구데이터에서 넘어온 상태값과 문서번호를 불출데이터에 넘겨주기 위해서..
      GW_STEP := CDSet_ReqSelect.FieldByName('GW_STEP').AsString;
      GW_DOCID := CDSet_ReqSelect.FieldByName('GW_DOCID').AsString;

      //      if not(SetVariantData(CDSet_ReqSelect,StrToInt(ROW_CNT),SingleDelete)) then exit;
      if not (SetVariantData(CDSet_ReqSelect, StrToInt(ROW_CNT), SingleDelete)) then
         exit;
   end;                                           // with cdset end...

   Result := False;
end;

procedure TGE4102S0.bbt_SaveClick(Sender: TObject);
var
   rv: integer;
   ReqNo: string;
begin
     {
     if isGWProcessing(CDSet_ReqSelect, 'GEMDPOCT') then begin
        ShowMessage('그룹웨어 결재 자료입니다.');
     end;
     }

     if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(Date)), dtp_Dte.Date) then
        Exit;                                       // 마감일 채크

     if not (CDSet_ReqSelect.Active) then
        Exit;

     if ReadyToGo('N') then
        Exit;

     //2005-01-28
     ShowWait(2);

     Application.ProcessMessages;
     rv := crtGEMTINIT(Copy(TOUT_DTE, 1, 7), DEPT_CD);
     HideWait;
     if rv <> 1 then begin
        MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK], 0);
        Exit;
     end;

     // 기존 SEQ 수정, 삭제, 업데이트...
     if ed_OutSeq.Text <> '' then begin
        ShowWait(2);
        Application.ProcessMessages;

        rv := ge1_t_03_028(ROW_CNT, DMD_CLS, DMD_CLS_DEPT_CD, DMD_CLS_YR, DMD_CLS_SEQ,
                           TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO,
                           TOUT_DTE, EQUIP_MGTNO, MTR_CNT, TOUT_CLS_CD,
                           ID, USER_DATE, TOUT_NO, GW_STEP, GW_DOCID,
                           LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
                           QTY, QTY_MINUS, DMD_QTY, StateFlag, ACCT_CD);
        HideWait;
        if rv <= 0 then begin
           MessageDlg('에러가 발생했습니다.', mtError, [mbOK], 0);
           Exit;
        end;
     end

     // 새로생성되는 SEQ....
     else begin
          rv := ge1_t_03_027(ROW_CNT, DMD_CLS, DMD_CLS_DEPT_CD, DMD_CLS_YR, DMD_CLS_SEQ,
                             TOUT_CLS, DEPT_CD, YR, I_SLP_CLS, I_DEPT_CD, I_YR, RECE_DEPT_CD,
                             SUB_DOC_NO, TOUT_DTE, EQUIP_MGTNO, MTR_CNT,
                             TOUT_CLS_CD, ID, USER_DATE, GW_STEP, GW_DOCID,
                             LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
                             QTY, DMD_QTY, StateFlag, ACCT_CD);
          HideWait;
          if rv <= 0 then begin
             MessageDlg('에러가 발생했습니다.', mtError, [mbOK], 0);
             Exit;
          end;

          ed_OutSeq.Text := inttostr(rv);             // 새로운 Seq 부여
     end;

     MessageDlg('변경사항이 저장되었습니다.', mtInformation, [mbOK], 0);

     bbt_Select2Click(bbt_Save);                    // stringgrid 초기화
end;

procedure TGE4102S0.CDSet_ReqSelectBeforeDelete(DataSet: TDataSet);
var
   rv: longint;
begin

   if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(Date)), dtp_Dte.Date) then
      Abort;                                      // 마감일 채크

   if CDSet_ReqSelect.RecordCount = 1 then
   begin
      bbt_DeleteClick(nil);
      Exit;
   end;

   if MessageDlg('물품코드 ' + '''' + CDSet_ReqSelect.FieldByName('MTR_CD').AsString + '''' +
      ' 의 불출을 취소하시겠습니까?', mtWarning, [mbYES, mbNO], 0) = mrYes then
   begin
      ReadyToGo('Y');                             // singleline Delete 임을 나타내는 flag(-'Y')표시

      rv := ge1_t_03_029(ROW_CNT, DMD_CLS, DMD_CLS_DEPT_CD, DMD_CLS_YR, DMD_CLS_SEQ,
         TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO,
         TOUT_DTE, EQUIP_MGTNO, MTR_CNT, TOUT_CLS_CD,
         ID, USER_DATE, TOUT_NO,
         LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
         QTY, QTY_MINUS,
         DMD_QTY, StateFlag, ACCT_CD);
      if rv <= 0 then
      begin
         MessageDlg('삭제가 되지 않았습니다.', mtWarning, [mbOK], 0);
         Abort;
      end
      else
      begin
         MessageDlg('성공적으로 삭제되었습니다.', mtInformation, [mbOK], 0);
      end;
   end
   else
      Abort;
end;

procedure TGE4102S0.bbt_DeleteClick(Sender: TObject);
var
   rv: Integer;
begin
     {
     if isGWProcessing(CDSet_ReqSelect, 'GEMDPOCT') then begin
        ShowMessage('그룹웨어 결재 자료입니다.');
     end;
     }

     if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(Date)), dtp_Dte.Date) then
        exit;                                       // 마감일 채크

     if (Trim(ed_OutSeq.Text) = '') then begin
        MessageDlg('삭제할 불출번호를 입력하십시요.!!', mtWarning, [mbOK], 0);
        exit;
     end;

     if CDSet_ReqSelect.RecordCount = 0 then
        Exit;

     ReadyToGo('N');                                // 불출지시번호를 삭제함을 나타내는 flag(-'N')표시

     //삭제여부를 재확인한다.
     if MessageDlg('불출번호를 정말로 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
        rv := ge1_t_03_030(ROW_CNT, DMD_CLS, DMD_CLS_DEPT_CD, DMD_CLS_YR, DMD_CLS_SEQ,
                           TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO,
                           TOUT_DTE, EQUIP_MGTNO, MTR_CNT, TOUT_CLS_CD,
                           ID, USER_DATE, TOUT_NO,
                           LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
                           QTY, QTY_MINUS,
                           DMD_QTY, StateFlag, ACCT_CD);
        if rv <= 0 then begin
           MessageDlg('삭제중 에러가 발생했습니다.', mtError, [mbOK], 0);
           CDSet_ReqSelect.Cancel;
        end

        else begin
             MessageDlg('삭제가 성공적으로 이뤄졌습니다.', mtInformation, [mbOK], 0);
             ed_OutSeq.Text := '';
             bbt_Select2Click(Sender);                //2004-09-30
        end;
     end;
end;

procedure TGE4102S0.dbgd_Out2EditButtonClick(Sender: TObject);
begin
   with CDSet_ReqSelect do
   begin
      Edit;
      if FieldByName('SelectCd').Value = '' then
      begin
         if FieldByName('DMD_QTY').Value > 0 then
         begin
            if FieldByName('CURR_STCK_QTY').Value > 0 then
            begin
               FieldByName('SelectCd').Value := 'Y';
               if FieldByName('CURR_STCK_QTY').Value < FieldByName('DMD_QTY').Value then
                  FieldByName('OUT_QTY').Value := FieldByName('CURR_STCK_QTY').Value
               else
                  FieldByName('OUT_QTY').Value := FieldByName('DMD_QTY').Value;
            end
            else
            begin
               MessageDlg('현재고량이 ' + '''' + '0' + '''' + ' 이므로 불출할 수 없습니다.!!',
                  mtWarning, [mbOK], 0);
               FieldByName('SelectCd').Value := '';
            end;
         end;
      end
      else
      begin
         FieldByName('SelectCd').Value := '';
         FieldByName('OUT_QTY').Value := 0;
      end;
      Post;
   end;

end;

procedure TGE4102S0.FormShow(Sender: TObject);
begin
   // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
   ed_Dept.Text := GetDept(s_UserId);
   stx_SendDept.Caption := GetDept(s_UserId);
   // 약국의 경우 그룹웨어 결재를 사용하지 않기로 하다. 약국계장님 2006.1.13
   // bbt_GWApprove.Visible := not(GetDept(s_UserId)='14AA');
   PageControl1.ActivePage := TabSheet2;
   ed_OutYr.Text := Copy(DateToStr(dtp_Dte.Date), 1, 4);
   ed_ReqYr.Text := Copy(DateToStr(dtp_ReqTo.Date), 1, 4);

   //  ed_Dept.Text := '14AA';
   //  stx_SendDept.Caption  := '14AA';

     { 의공학과인 경우만 장비번호를 보여준다. }

   if GetDept(s_UserID) = gsBE then
      pn_EquipNo.Visible := True
   else
      pn_EquipNo.Visible := False;

   { 중앙공급과인 경우만 일괄출력버튼를 보여준다.
   if GetDept(s_UserID) = 'CS' then
   begin
     bbt_AllPrint.Visible := True;
     Bbt_PreviewAll.Visible := True;
   end
   else begin
     bbt_AllPrint.Visible := False;
     Bbt_PreviewAll.Visible := False;
   end;
 }

end;

procedure TGE4102S0.dtp_DteEnter(Sender: TObject);
begin
   //  불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
   dtp_Dte.Enabled := not (DateChangeTag = 1);    // 2005-01-27 주석처리 재풀음..
end;

procedure TGE4102S0.dbgd_Out2KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = VK_ESCAPE then
      CDSet_ReqSelect.Cancel;
   if key = VK_RETURN then
      SendMessage(dbgd_Out2.handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGE4102S0.ed_OutSeqKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      bbt_Select2Click(bbt_Select2);
end;

procedure TGE4102S0.ed_DeptChange(Sender: TObject);
begin
   stx_SendDept.Caption := ed_Dept.Text;

   if ed_Dept.Text = 'BE' then
      pn_EquipNo.Visible := True
   else
      pn_EquipNo.Visible := False;

end;

procedure TGE4102S0.rbt_ReqNoClick(Sender: TObject);
begin
   combx_MgtDept.SelectAll;
   combx_MgtDept.SetFocus;
end;

procedure TGE4102S0.rbt_ReqDeptClick(Sender: TObject);
begin
   combx_ReceDept.SelectAll;
   combx_ReceDept.SetFocus;
end;

procedure TGE4102S0.dbgd_Out2DrawColumnCell(Sender: TObject;
   const Rect: TRect; DataCol: Integer; Column: TColumn;
   State: TGridDrawState);
begin
   if DataCol = 0 then
   begin
      if CDSet_ReqSelect.FieldByName('CURR_STCK_QTY').AsFloat <
         CDSet_ReqSelect.FieldByName('DMD_QTY').AsFloat then
      begin
         dbgd_Out2.Canvas.Font.Color := clRed;
         dbgd_Out2.Canvas.TextRect(Rect, Rect.Left + 12, Rect.Top + 3, Column.Field.Text);
      end;
   end;
end;

procedure TGE4102S0.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
   begin
      if ActiveControl is TDBGrid then
         exit;
      SelectNext(ActiveControl as TWinControl, True, True);
   end
   else
      if Key = VK_F12 then
   begin
      if Memo1.Visible then
         Memo1.Visible := False
      else
         Memo1.Visible := True;
   end;
end;

procedure TGE4102S0.DBNavigator1BeforeAction(Sender: TObject;
   Button: TNavigateBtn);
begin
   if Button = nbDelete then
   begin
      if CDSet_ReqSelect.RecordCount = 1 then
      begin
         Bbt_DeleteClick(Sender);
         Abort;
      end;
   end;

end;

procedure TGE4102S0.bbt_PreviewClick(Sender: TObject);
var
   i: Integer;
   IndexF, IndexA: string;
   ADOQuery9: TADOQuery;
begin
   IndexF := '';
   case rg_PrintOrder.ItemIndex of
      0:
         begin
            IndexF := 'Order BY ACCT_CD,FRM_CLS';
         end;
      1:
         begin
            IndexF := 'Order BY LINE_NO';
         end;
      2:
         begin
            IndexF := 'Order BY DRUG_CLS';
         end
   end;
   case rg_PrintOrder2.ItemIndex of
      0: IndexF := IndexF + ',MTR_NM_ENG,MTR_CD';
      1: IndexF := IndexF + ',MTR_NM_KOR,MTR_CD';
   end;

   {  with CDSet_GetDmdDte do
     begin  // 청구일자 구하기
       Active := False;
       Sql.Clear;
       Sql.Text := ' Select DMD_DTE	DMD_DTE '+
                   ' From GEREQCMT           '+
                   ' where DMD_CLS  = ''E'''+
                   '   and DEPT_CD  = '''+stx_ReqDept.Caption+''''+
                   '   and YR       = '''+stx_ReqYr.Caption+''''+
                   '   and SEQ      = '''+stx_ReqSeq.Caption+'''';
       Active := True;
      // sDmdDte := FieldByName('DMD_DTE').AsString;
     end;
    }
   IndexA := 'B-' + ed_Dept.Text + '-' + ed_OutYr.Text + '-' + ed_OutSeq.Text;
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;

   with ADOQuery9 do
   begin
      Active := False;
      SQL.Clear;
      Sql.BeginUpdate;
      SQL.ADD('Select            		');
      SQL.Add('      D.TOUT_CLS+D.DEPT_CD+''-''+D.YR+''-''+CONVERT(VARCHAR(4),D.SEQ) OUTNUM, ');
      SQL.Add('      D.SUB_DOC_NO DMD_NUM, ');
      SQL.ADD('      D.TOUT_CLS TOUT_CLS,            		');
      SQL.ADD('      A.DEPT_CD DEPT_CD,            		');
      SQL.ADD('      A.YR YR,         			              ');
      SQL.ADD('      A.SEQ SEQ,                   		  	');
      SQL.ADD('      A.LINE_NO LINE_NO,          		  	');
      SQL.ADD('		A.ASSET_CLS ASSET_CLS,        			');
      SQL.ADD('		A.MTR_CD MTR_CD,              			');
      SQL.ADD('		A.MTR_SUBCD MTR_SUBCD,        			');
      SQL.ADD('		A.QTY OUT_QTY,                 			');
      SQL.ADD('		A.DMD_QTY DMD_QTY,                 			');
      SQL.ADD('		D.EQUIP_MGTNO EQUIP_MGTNO,    			');
      SQL.ADD('		isnull(D.MTR_CNT,0) MTR_CNT,     		');
      SQL.ADD('		D.TOUT_DTE TOUT_DTE,          			');
      SQL.ADD('		D.RECE_DEPT_CD RECE_DEPT_CD,  			');
      SQL.ADD('		C.MTR_NM_KOR MTR_NM_KOR,          		');
      SQL.ADD('		isnull(C.MTR_NM_ENG2,C.MTR_NM_KOR) MTR_NM_ENG,  ');
      SQL.ADD('		C.FRM_CLS FRM_CLS,                 	');
      SQL.ADD('		C.DRUG_CLS DRUG_CLS,               	');
      SQL.ADD('		C.SZ SZ,                      			');
      SQL.ADD('		C.UNT UNT,                    			');
      SQL.ADD('		C.ACCT_CD ACCT_CD,               		');
      SQL.ADD('		D.GW_STEP GW_STEP,               		');
      SQL.ADD('		D.GW_DOCID GW_DOCID,               		');
      SQL.ADD('		'' '' StateFlag, '' '' SelectCd,		');
      SQL.ADD('  	isnull(B.B_M_STCK_QTY,0) CURR_STCK_QTY, ');
      SQL.ADD('  	CaOutNo = ''' + IndexA + '''');
      SQL.ADD('From GEMDPODT A, GEMTSTDT B, GEMTCDIT C, GEMDPOCT D	');
      SQL.ADD('Where A.ASSET_CLS = B.ASSET_CLS		');
      SQL.ADD('  And A.MTR_CD    = B.MTR_CD			 	');
      SQL.ADD('  And A.MTR_SUBCD = B.MTR_SUBCD		');
      SQL.ADD('  And A.ASSET_CLS = C.ASSET_CLS		');
      SQL.ADD('  And A.MTR_CD    = C.MTR_CD				');
      SQL.ADD('  And A.MTR_SUBCD = C.MTR_SUBCD  	');
      SQL.ADD('  And C.BUY_REQ_YN= ''Y''     			');
      SQL.ADD('  And A.TOUT_CLS  = D.TOUT_CLS			');
      SQL.ADD('  And A.DEPT_CD   = D.DEPT_CD			');
      SQL.ADD('  And A.YR        = D.YR					  ');
      SQL.ADD('  And A.SEQ       = D.SEQ					');
      SQL.ADD('  And A.TOUT_CLS = ''B''					  ');
      SQL.ADD('  And A.DEPT_CD  = ''' + ed_Dept.Text + '''');
      SQL.ADD('  And A.YR       = ''' + ed_OutYr.Text + '''');
      SQL.ADD('  And A.SEQ      = convert(integer, ''' + ed_OutSeq.Text + ''') ');
      SQL.ADD('  And B.DTE      = (select Max(AA.DTE)	');
      SQL.ADD('			               from GEMTSTDT AA		');
      SQL.ADD('		                 Where AA.ASSET_CLS = A.ASSET_CLS	');
      SQL.ADD('   			             And AA.MTR_CD    = A.MTR_CD		');
      SQL.ADD('   			             And AA.MTR_SUBCD = A.MTR_SUBCD	');
      SQL.ADD('			               And AA.DTE       <= D.TOUT_DTE )	');
      SQL.ADD('' + IndexF + '');
      Sql.EndUpdate;
      Open;
      if RecordCount < 1 then
      begin
         MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
         exit;
      end;
   end;

   GE1107R0 := TGE1107R0.Create(Application);     // with 재고량
   GE1107R1 := TGE1107R1.Create(Application);     // without 재고량

   GE1107R0.QuickRep1.DataSet := ADOQuery9;
   if rg_PrintOrder.ItemIndex = 2 then
      GE1107R0.QRGroup1.Expression := 'GE4102S0.ADOQuery9.DRUG_CLS'
   else
      GE1107R0.QRGroup1.Expression := 'GE4102S0.ADOQuery9.SUB_D0C_NO';
   GE1107R1.QuickRep1.DataSet := ADOQuery9;
   if rg_PrintOrder.ItemIndex = 2 then
      GE1107R1.QRGroup1.Expression := 'GE4102S0.ADOQuery9.DRUG_CLS'
   else
      GE1107R1.QRGroup1.Expression := 'GE4102S0.ADOQuery9.SUB_D0C_NO';

   GE1107R0.QRL1.Caption := stx_ReceDeptNm2.Caption + '(' + stx_ReceDept.Caption + ')';
   GE1107R0.QRL2.Caption := stx_OutDept.Caption + '(' + ed_Dept.Text + ')';
   GE1107R1.QRL1.Caption := stx_ReceDeptNm2.Caption + '(' + stx_ReceDept.Caption + ')';
   GE1107R1.QRL2.Caption := stx_OutDept.Caption + '(' + ed_Dept.Text + ')';

   for i := 0 to (GE1107R0.ComponentCount - 1) do
      if (GE1107R0.Components[i] is TQRDBText) then
         TQRDBText(GE1107R0.Components[i]).DataSet := ADOQuery9;
   for i := 0 to (GE1107R1.ComponentCount - 1) do
      if (GE1107R1.Components[i] is TQRDBText) then
         TQRDBText(GE1107R1.Components[i]).DataSet := ADOQuery9;
   case rg_PrintOrder2.ItemIndex of
      0:
         begin
            GE1107R0.QRDBT3.DataField := 'MTR_NM_ENG';
            GE1107R1.QRDBT3.DataField := 'MTR_NM_ENG';
         end;
      1:
         begin
            GE1107R0.QRDBT3.DataField := 'MTR_NM_KOR';
            GE1107R1.QRDBT3.DataField := 'MTR_NM_KOR';
         end;
   end;

   if TBitBtn(Sender).Name = 'bbt_Preview' then   // 미리보기 버튼 클릭...
   begin
      GE1107R0.QuickRep1.PreviewModal;            // 2 매
      //     GE1107R1.QuickRep1.PreviewModal;
   end
   else
      if Sender = bbt_Print then
   begin
      GE1107R0.QuickRep1.PrinterSettings.Copies := 1;
      GE1107R0.QuickRep1.Print;
      GE1107R1.QuickRep1.Print;
   end
   else
      if Sender = bbt_GWApprove then
   begin
      if SameText(Trim(ed_OutSeq.Text), EmptyStr) then
      begin
         ShowMessage('불출번호가 생성되지 않았습니다.' + #13#13 +
            '그룹웨어 결재요청은 저장후 작업하십시오.');
         Exit;
      end;

      // 연동문서 구분문자와 사용할 그룹웨어 URL주소, 인덱스, 데이터셋, 테이블명을 인수로 전달.
      GWFuncs.ReportSend2GW('WANT', 2, ADOQuery9, 'GEMDPOCT');
      Exit;
   end;

   GE1107R0.Close;
   GE1107R1.Close;
end;

procedure TGE4102S0.ed_DeptExit(Sender: TObject);
begin
   stx_OutDept.Caption := GetDeptNm(ed_Dept.Text);

end;

procedure TGE4102S0.ed_DeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      stx_OutDept.Caption := GetDeptNm(ed_Dept.Text);
end;

procedure TGE4102S0.CDSet_1AfterDelete(DataSet: TDataSet);
begin
   bbt_Select2Click(bbt_Save);                    // stringgrid 초기화
end;

procedure TGE4102S0.BitBtn3Click(Sender: TObject);
begin
   Close;
end;

procedure TGE4102S0.bbt_AllPrintClick(Sender: TObject);
begin

   if not (rbt_ReqNo.Checked) and not (rbt_ReqDept.Checked) and not (rbt_ReqDate.Checked) then
   begin
      MessageDlg('조회조건을 선택하십시요.!!', mtWarning, [mbOK], 0);
      Exit;
   end;

   if stx_SendDept.Caption = '' then
   begin
      MessageDlg('불출부서를 입력하십시요!!', mtWarning, [mbOK], 0);
      exit;
   end;

   ShowWait(7);
   Application.ProcessMessages;

   GE4102R0 := TGE4102R0.Create(Application);

   with GE4102R0 do
   begin
      //  QuickRep1.Prepare;
      with CDSet_PrintAll do
      begin
         Filtered := False;
         Filter := '';
         Active := False;
         Sql.Clear;
         Sql.Text := ' select A.DMD_CLS 	DMD_CLS, ' +
            '        A.DEPT_CD	DEPT_CD, ' +
            '        A.YR		YR,          ' +
            '        A.SEQ		SEQ,       ' +
            '        A.DMD_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||Convert(Varchar(05),A.SEQ) DMD_NO,' +
            '        B.LINE_NO	LINE_NO, ' +
            '        B.DMD_QTY	DMD_QTY, ' +
            '        A.RECE_DEPT_CD	RECE_DEPT_CD, ' +
            '        A.DMD_DTE	DMD_DTE, ' +
            '        A.TOUT_END_CD	TOUT_END_CD,' +
            '        B.ASSET_CLS	ASSET_CLS,' +
            '        B.MTR_CD	MTR_CD,    ' +
            '        B.MTR_SUBCD	MTR_SUBCD,' +
            '        C.MTR_NM_KOR	MTR_NM_KOR,' +
            '        C.MTR_NM_ENG2	MTR_NM_ENG2,' +
            '        C.SZ SZ,            ' +
            '        C.UNT	UNT          ' +
            ' from GEREQCMT A, GEREQDET B, GEMTCDIT C ' +
            ' Where A.DMD_CLS = B.DMD_CLS  ' +
            '  And  A.DEPT_CD = B.DEPT_CD  ' +
            '  And  A.YR      = B.YR       ' +
            '  And  A.SEQ     = B.SEQ      ' +
            '  And  B.ASSET_CLS = C.ASSET_CLS ' +
            '  And  B.MTR_CD    = C.MTR_CD    ' +
            '  And  B.MTR_SUBCD = C.MTR_SUBCD ' +
            '  And  A.TOUT_END_CD IS NULL     ' +
            '  And  C.BUY_REQ_YN   = ''Y''    ' +
            '  And  A.RECE_DEPT_CD = ''' + stx_SendDept.Caption + '''' +
            ' Order By DMD_NO,LINE_NO        ';
         Active := True;
         HideWait;
         if RecordCount < 1 then
         begin
            MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
            exit;
         end;
         if (rbt_ReqNo.Checked) then              // 청구번호
         begin
            Filter := 'DMD_CLS = ''E'
               + ''' And  DEPT_CD = ''' + combx_MgtDept.Text
               + ''' And  YR      = ''' + ed_ReqYr.Text
               + ''' And  SEQ  >= ' + trim(ned_ReqSeq.Text) // between ~ and
            + ' And  SEQ  <=  99999';
         end
         else
            if (rbt_ReqDept.Checked) then         // 청구부서
         begin
            Filter := 'DEPT_CD = ''' + combx_ReceDept.Text + '''';
         end;

         if (rbt_ReqDate.Checked) then            // 청구일자
         begin
            if (Filter <> '') then
               Filter := Filter + ' And ';
            Filter := Filter + 'DMD_DTE >= ''' + DateToStr(dtp_ReqFrom.Date)
               + ''' And DMD_DTE <=  ''' + DateToStr(dtp_ReqTo.Date) + '''';
         end;
         Filtered := True;
         //      HideWait;
         if RecordCount < 1 then
         begin
            MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
            exit;
         end;
      end;                                        // with end

      if TBitBtn(Sender).Name = 'Bbt_PreviewAll' then
         QuickRep1.PreviewModal
      else
         QuickRep1.Print;
      Free;
   end;                                           // with end

end;

procedure TGE4102S0.BitBtn9Click(Sender: TObject);
begin
   Close;
end;

procedure TGE4102S0.dtp_DteExit(Sender: TObject);
var
   TempMark: TBookMark;
begin
   //  MessageDlg('현재고량조회버튼을 클릭후 작업을 계속하십시요.!!', mtInformation, [mbOK],0);
end;

procedure TGE4102S0.sbt_SetCurrQtyClick(Sender: TObject);
begin
   SetCurrQty;
   //  dtp_DteExit(dtp_Dte);
end;

procedure TGE4102S0.CDSet_ReqSelectBeforePost(DataSet: TDataSet);
begin
   with DataSet do
   begin
      if (Trim(FieldByName('SelectCd').AsString) = '') and
         (FieldByName('OUT_QTY').AsFloat = 0) then
         Exit;

      { 불출수량<= 현재고량  &  불출수량<= 청구수량 }
      { 불출수량>= 현재고량 + 청구수량  &  불출수량>= 현재고량 + 청구수량 }
//      if not(((FieldByName('OUT_QTY').AsFloat) <= (FieldByName('CURR_STCK_QTY').AsFloat)) and
//         ((FieldByName('OUT_QTY').AsFloat) <= (FieldByName('DMD_QTY').AsFloat))) then
      if not ((FieldByName('OUT_QTY').AsFloat) <= (FieldByName('CURR_STCK_QTY').AsFloat +
         FieldByName('DMD_QTY').AsFloat)) then
      begin
         MessageDlg('불출수량이 현재고량또는 청구수량을 넘는지를 재확인하세요.!!', mtWarning,
            [mbOK], 0);
         dbgd_Out2.SelectedField := FieldByName('OUT_QTY');
         dbgd_Out2.SetFocus;
         Abort;
      end
      else
      begin                                       // 합계 = 불출수량 * 이동평균단가
         if (Trim(FieldByName('SelectCd').AsString) = '') then
            //불출수량이 존재할경우 선택하지 않아도..선택된것으로 수정  09-30
         begin
            if not (State in [dsInsert, dsEdit]) then
               Edit;
            FieldByName('SelectCd').AsString := 'Y';
         end;

      end;
   end;
end;

procedure TGE4102S0.FormDestroy(Sender: TObject);
begin
   GE4102S0 := nil;
end;

procedure TGE4102S0.PageControl1Change(Sender: TObject);
begin
   //   If PageControl1.ActivePageIndex = 0 Then
   //      bbt_Select1Click(Sender);
end;

procedure TGE4102S0.BitBtn1Click(Sender: TObject);
begin
   getSearchDateRange(Self.dtp_ReqFrom, dtp_ReqTo);
end;

procedure TGE4102S0.rbt_ReqDateClick(Sender: TObject);
begin
   dtp_ReqFrom.SetFocus;
end;

procedure TGE4102S0.dbgd_Out1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if (Sender as TDBGrid).DataSource.DataSet.FieldByName('GW_STEP').AsString = '1' then
  begin
    Case DataCol of
      0,1,2,3,4,5,7,8,9,10,11 :
            begin
              with (Sender as TDBGrid).Canvas do
              begin
                 Font.Color := $00B5A40F;
                 Font.Style := [fsbold] ;

                 FillRect(Rect);
                 TextOut(Rect.Left,Rect.Top,Column.Field.Text);
              end;
            end;
    end;

 end;

end;

end.

