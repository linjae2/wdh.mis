//--------------------------------------------------------------------------------//
//  Form Id     : GE9104S0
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
unit GE9104T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,     ImgList, NumEdit, QRCTRLS,
      ADODB,Variants;

type
  TGE9104S0 = class(TForm)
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
    Label1: TLabel;
    stx_SendDept: TStaticText;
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
    dtp_Dte: TDateTimePicker;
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
    Panel9: TPanel;
    dtp_ReqFrom: TDateTimePicker;
    dtp_ReqTo: TDateTimePicker;
    Label25: TLabel;
    chbx_Date: TCheckBox;
    Panel8: TPanel;
    rbt_ReqNo: TRadioButton;
    rbt_ReqDept: TRadioButton;
    Label2: TLabel;
    Label4: TLabel;
    Label7: TLabel;
    StaticText2: TStaticText;
    ed_ReqYr: TEdit;
    combx_MgtDept: TComboBox;
    Label28: TLabel;
    stx_ReceDeptNm: TStaticText;
    combx_ReceDept: TComboBox;
    bbt_Select2: TBitBtn;
    stx_ReceDept: TStaticText;
    DS_ReqSelect: TDataSource;
    DBNavigator1: TDBNavigator;
    sgd_Out: TStringGrid;
    Label8: TLabel;
    Label9: TLabel;
    stx_SumMony: TStaticText;
    stx_Dept: TStaticText;
    pn_EquipNo: TPanel;
    Label23: TLabel;
    combx_EquipNo: TComboBox;
    stx_EquipNm: TStaticText;
    ed_Dept: TEdit;
    ned_ReqSeq: TNumEdit;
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
    CDSet_ReqSelectTOUT_END_CD: TStringField;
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
    CDSet_ReqSelectAVE_PRC: TBCDField;
    CDSet_ReqSelectSum1: TBCDField;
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
    CDSet_GetAvePrc: TADOQuery;
    CDSet_GetAvePrcA_OCC_DTE: TStringField;
    CDSet_GetAvePrcA_T_STCK: TBCDField;
    CDSet_GetAvePrcA_T_STCK_MONY: TBCDField;
    CDSet_GetAvePrcA_AVE_PRC: TBCDField;
    CDSet_GetCurrQtyCURR_STCK_QTY: TBCDField;
    CDSet_GetDmdDte: TADOQuery;
    CDSet_ReqSelectCaMtrCd: TStringField;
    CDSet_ReqSelectLuDeptNm: TStringField;
    CDSet_ReqSelectCaOutNo: TStringField;
    CDSet_ReqSelectSEQ: TIntegerField;
    bbt_ReqPrint: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure CDSet_ReqNoQryCalcFields(DataSet: TDataSet);
    procedure bbt_Select1Click(Sender: TObject);
    procedure combx_ReceDeptClick(Sender: TObject);
    procedure combx_ReceDeptKeyPress(Sender: TObject; var Key: Char);
    procedure rbt_ReqNoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rbt_ReqDeptKeyDown(Sender: TObject; var Key: Word;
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
    procedure chbx_DateClick(Sender: TObject);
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
    procedure bbt_ReqPrintClick(Sender: TObject);
  private
     SelectAllFlag, SearchTag : Integer;
     sNewDte, sOldDte : String;
     DateChangeTag : Integer;  // 불출번호생성시에는 날짜 수정가능하지만, 일단생성되면 날짜변경 불가능 위한 태그

     ROW_CNT, DMD_CLS, DMD_CLS_DEPT_CD,DMD_CLS_YR, DMD_CLS_SEQ, TOUT_CLS, DEPT_CD, YR, I_SLP_CLS,
     I_DEPT_CD, I_YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, EQUIP_MGTNO, MTR_CNT, TOT_MONY,
     TOUT_CLS_CD, ID, USER_DATE, TOUT_END_CD_M, TOUT_NO, TOUT_NO_noseq, FIS_DTE, YR_MON : String;

     DTE : String;

     LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, CURR_STCK_QTY, TOUT_END_CD_D, QTY, QTY_MINUS, TOUT_MONY,
     TOUT_MONY_MINUS, DMD_QTY, StateFlag, ACCT_CD, AVE_PRC : Variant;
     procedure SetCurrQty;
     procedure StringGridInit;
     procedure StaticTextInit;
     procedure GetAvePrc;
     procedure QtyByAvePrc;
     procedure VariantCreate(ROW_CNT : Integer);
     function  SetVariantData(DataSet : TADOQuery; ROW_CNT : Integer ; SingleDelete : String): Boolean;
     function  ReadyToGo(SingleDelete:String): Boolean; // true 그냥 Exit 했을때 if singleDelete = 'y' then 한줄 지우기
     function  GetCount:Integer;
     function  GetTotal:Real;

    { Private declarations }
  public
     sDmdDte : String;
     { Public declarations }
  end;

var
  GE9104S0: TGE9104S0;

implementation

uses DBT1, GeFunc, GEgValue, DBT0, GEWait, ge1_t_07_c,Main,GE9104B0, GE9104B1, GE4102B0,
  GE9104T1;

{$R *.DFM}


procedure TGE9104S0.SetCurrQty;
var
  TempMark : TBookMark;
begin
 {불출일자가 변경되면 이동평균단가와 바뀐 날짜에 해당하는 현재고량이 변경된다.}
   ShowWait(6);   //'이동평균단가와 현재고량을 재계산하고 있습니다.'
   Application.ProcessMessages;

   with CDSet_ReqSelect do
   begin
     if not Active then begin
       HideWait;
       exit;
     end;
     DisableControls;
     TempMark := GetBookMark;
     First;
     while not EOF do
     begin
       {이동평균단가구하는 루틴...}
       CDSet_GetAvePrc.Active := False;
       with CDSet_GetAvePrc do
       begin
          SQL.Clear;
          SQL.ADD('Select A.OCC_DTE A_OCC_DTE,            ');
          SQL.ADD('    	 A.T_STCK A_T_STCK,              ');
          SQL.ADD('	     A.T_STCK_MONY A_T_STCK_MONY,    ');
          SQL.ADD('	     convert(numeric(19,5),A.AVE_PRC) A_AVE_PRC     ');
          SQL.ADD('from GEMAVPRT A                        ');
          SQL.ADD('Where A.ASSET_CLS = '''+CDSet_ReqSelect.FieldByName('ASSET_CLS').Value+'''');
          SQL.ADD('  And A.MTR_CD    = '''+CDSet_ReqSelect.FieldByName('MTR_CD').Value+'''');
          SQL.ADD('  And A.MTR_SUBCD = '''+CDSet_ReqSelect.FieldByName('MTR_SUBCD').Value+'''');
          SQL.ADD('  And A.OCC_DTE   = (Select max(AA.OCC_DTE)           ');
          SQL.ADD('                  	  from GEMAVPRT AA               ');
          SQL.ADD('                 	  where AA.ASSET_CLS= A.ASSET_CLS');
          SQL.ADD('            		        And AA.MTR_CD   = A.MTR_CD   	');
          SQL.ADD('            		        And AA.MTR_SUBCD= A.MTR_SUBCD	');
          SQL.ADD('            		        And AA.OCC_DTE  <= '''+FormatDateTime('YYYY-MM-DD', dtp_Dte.date)+''') ');
       end;
       CDSet_GetAvePrc.Active := True;
       CDSet_ReqSelect.Edit;
       dbgd_Out2.Fields[11].Value := CDSet_GetAvePrc.FieldByName('A_AVE_PRC').AsFloat ;
       dbgd_Out2.Fields[12].AsFloat := round(dbgd_Out2.Fields[9].AsFloat * dbgd_Out2.Fields[11].AsFloat); // 불출수량*이동평균단가계산결과를 불출금액란에 셋팅

       {특정시점의 현재고량 조회}
       CDSet_GetCurrQty.Active := False;
       with CDSet_GetCurrQty do
       begin
	        SQL.Clear;
          SQL.ADD('Select convert(numeric(12,2), isnull(A.STOCK_QTY,0)) CURR_STCK_QTY    ');
          SQL.ADD('From  GESSTMTT A                                          ');
          SQL.ADD('Where A.ASSET_CLS = '''+CDSet_ReqSelect.FieldByName('ASSET_CLS').Value+'''');
          SQL.ADD('  And A.MTR_CD    = '''+CDSet_ReqSelect.FieldByName('MTR_CD').Value+'''   ');
          SQL.ADD('  And A.MTR_SUBCD = '''+CDSet_ReqSelect.FieldByName('MTR_SUBCD').Value+'''');
          SQL.ADD('  And A.DTE       = (select Max(AA.DTE)                   ');
          SQL.ADD('			from GESSTMTT AA                  ');
          SQL.ADD('		       Where AA.ASSET_CLS= A.ASSET_CLS ');
          SQL.ADD('   			   And AA.MTR_CD   = A.MTR_CD    ');
          SQL.ADD('   			   And AA.MTR_SUBCD= A.MTR_SUBCD ');
          SQL.ADD('		    	   And AA.DTE    <= '''+FormatDateTime('YYYY-MM-DD',dtp_Dte.date)+''') ');
       End;
       CDSet_GetCurrQty.Active := True;
       CDSet_ReqSelect.Edit;
       dbgd_Out2.Fields[7].Value  := CDSet_GetCurrQty.FieldByName('CURR_STCK_QTY').AsFloat ; // 현재고량
       CDSet_ReqSelect.Next;
     end;
     GotoBookmark(TempMark);
     FreeBookmark(TempMark);
     EnableControls;
   end;
   HideWait;
end;

// 조회시 불출수량*이동평균단가 결과를 불출금액란에 셋팅하는 루틴..
procedure TGE9104S0.QtyByAvePrc;
begin
  with CDSet_ReqSelect do
  begin
    if not(Active) then exit;
    First;
    while not EOF do
    begin
      Edit;
      dbgd_Out2.Fields[12].AsFloat := round(dbgd_Out2.Fields[9].AsFloat * dbgd_Out2.Fields[11].AsFloat);
      Next;
    end;
  end;
end;


procedure TGE9104S0.GetAvePrc;
begin
  // 이동평균단가구하는 루틴...
   with CDSet_ReqSelect do
   begin
       if not Active then exit;
       CDSet_GetAvePrc.Active := False;
       with CDSet_GetAvePrc do
       begin
          SQL.Clear;
          SQL.ADD('Select A.OCC_DTE A_OCC_DTE,            ');
          SQL.ADD('    	 A.T_STCK A_T_STCK,              ');
          SQL.ADD('	     A.T_STCK_MONY A_T_STCK_MONY,    ');
          SQL.ADD('	     convert(numeric(19,5),A.AVE_PRC) A_AVE_PRC     ');
          SQL.ADD('from GEMAVPRT A                        ');
          SQL.ADD('Where A.ASSET_CLS = '''+CDSet_ReqSelect.FieldByName('ASSET_CLS').Value+'''          ');
          SQL.ADD('  And A.MTR_CD    = '''+CDSet_ReqSelect.FieldByName('MTR_CD').Value+'''');
          SQL.ADD('  And A.MTR_SUBCD = '''+CDSet_ReqSelect.FieldByName('MTR_SUBCD').Value+'''');
          SQL.ADD('  And A.OCC_DTE   = (Select max(AA.OCC_DTE)           ');
          SQL.ADD('                  	  from GEMAVPRT AA               ');
          SQL.ADD('                 	  where AA.ASSET_CLS= A.ASSET_CLS');
          SQL.ADD('            		        And AA.MTR_CD   = A.MTR_CD   	');
          SQL.ADD('            		        And AA.MTR_SUBCD= A.MTR_SUBCD	');
          SQL.ADD('            		        And AA.OCC_DTE  <= '''+FormatDateTime('YYYY-MM-DD', dtp_Dte.date)+''') ');
       end;
       CDSet_GetAvePrc.Active := True;
       CDSet_ReqSelect.Edit;
       if CDSet_GetAvePrc.RecordCount = 0 then
         dbgd_Out2.Fields[11].Value := 0
       else
         dbgd_Out2.Fields[11].Value := CDSet_GetAvePrc.FieldByName('A_AVE_PRC').Value ; //이동평균단가 셋팅
   end;

end;

// 금액의 합계
function  TGE9104S0.GetTotal:Real;
begin
  result := 0;

  with CdSet_2nd do
  begin
    if not(Active) then Exit;
    First;
    while not EOF do
    begin
      result := result + FieldByName('Sum1').AsFloat;
      Next;
    end;
  end;
end;


procedure TGE9104S0.StaticTextInit;
begin
 stx_MtrCnt.Caption  := ' ' ;
 stx_ReqDept.Caption := ' ' ;
 stx_ReqYr.Caption   := ' ' ;
 stx_ReqSeq.Caption  := ' ' ;
 stx_ReceDept.Caption := ' ' ;
 stx_ReceDeptNm2.Caption := ' ' ;
 stx_OutDept.Caption := ' ' ;
 stx_EquipNm.Caption := ' ' ;
end;

// 특정 칼럼에 특정 String이 들어있는 레코드의 갯수
function TGE9104S0.GetCount:Integer;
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

procedure TGE9104S0.StringGridInit;
var
   i : Integer;
begin
   with sgd_Out, CDSet_ReqSelect do
   begin
     for i := 1 to (RowCount) do
     begin
      Cells[0,i] := '0';
      Cells[1,i] := '0';
     end;

     DisableControls;
     RowCount := CDSet_ReqSelect.RecordCount + 2;
     First;
     for i := 1 to (RecordCount) do
     begin
      Cells[0,i] := FieldByName('OUT_QTY').AsString;
      Cells[1,i] := FieldByName('Sum1').AsString;
      Next;
     end;
     EnableControls;
   end;
end;

procedure TGE9104S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   with DM0 do
   begin
      CDS153.Close;
   end;
   Action := caFree;
   GE9104S0 := nil;
end;

procedure TGE9104S0.combx_MgtDeptClick(Sender: TObject);
begin
  with DM1.CDSet_Eqal do
  begin
    Active := False;
    Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
    Active := True;
  end;
end;

procedure TGE9104S0.combx_MgtDeptKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then Combx_MgtDeptClick(Sender);
end;

procedure TGE9104S0.FormCreate(Sender: TObject);
begin
  ShowWait(4);
  Application.ProcessMessages;

  dtp_ReqFrom.Date := Date;
  dtp_ReqTo.Date   := Date;
  dtp_Dte.Date     := Date;
  SelectAllFlag    := 0 ;
  SearchTag := 0;
  dtp_Dte.Date := Date;
  sgd_Out.Cells[0,0] := '처음불출수량';
  sgd_Out.Cells[1,0] := '처음합계';
  DateChangeTag := 0 ;
   with DM0 do
   begin
      with CDS153 do
      begin
         if not(Active) then
         begin
            Parameters.ParamByName('I_CODEGUBN').Value := '153';     // 장비 번호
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
      combx_MgtDept.Items.Add(FieldbyName('DEPT_CD').AsString);  // 청구번호의 부서코드
      Next;
    end;
  end;
  HideWait;
end;

procedure TGE9104S0.CDSet_ReqNoQryCalcFields(DataSet: TDataSet);
begin
  With DataSet do
  begin
    // 청구번호
    FieldByName('CaReqNo').Value := FieldByName('A_DMD_CLS').AsString
                                 +'-'+  FieldByName('A_DEPT_CD').AsString
                                 +'-'+  FieldByName('A_YR').AsString
                                 +'-'+  FieldByName('A_SEQ').AsString;
  end;

end;

procedure TGE9104S0.bbt_Select1Click(Sender: TObject);
begin
  if not(rbt_ReqNo.Checked) and not(rbt_ReqDept.Checked) and not(chbx_Date.Checked) then
  begin
   MessageDlg('조회조건을 선택하십시요.!!', mtWarning, [mbOK],0);
   Exit;
  end;

  if stx_SendDept.Caption = '' then
  begin
    MessageDlg('불출부서를 입력하십시요!!', mtWarning, [mbOK],0);
    HideWait;
    exit;
  end;

  with CDSet_ReqNoQry do
  begin
    Filtered := False;
    Filter := '';
    Active := False;
    Parameters.ParamByName('I_RECE_DEPT_CD').Value := stx_SendDept.Caption;
    Active := True;
//    HideWait;
    if RecordCount < 1 then
    begin
      MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
      exit;
    end;
    if (rbt_ReqNo.Checked) then   // 청구번호
    begin
      Filter := 'A_DMD_CLS = ''E'
              + ''' And  A_DEPT_CD = ''' + combx_MgtDept.Text
              + ''' And  A_YR      = ''' + ed_ReqYr.Text
              + ''' And  A_SEQ  >= ' + trim(ned_ReqSeq.Text)    // between ~ and
              + ' And  A_SEQ  <=  99999';
    end
    else if (rbt_ReqDept.Checked) then  // 청구부서
    begin
      Filter := 'A_DEPT_CD = ''' + combx_ReceDept.Text+ ''''  ;
    end;

    if (chbx_Date.Checked) then // 청구일자
    begin
       if (Filter <> '') then Filter := Filter + ' And ';
       Filter :=  Filter + 'A_DMD_DTE >= ''' + FormatDateTime('YYYY-MM-DD', dtp_ReqFrom.date)
              + ''' And A_DMD_DTE <=  ''' + FormatDateTime('YYYY-MM-DD',dtp_ReqTo.Date) +'''' ;
    end;
    Filtered := True;

    if RecordCount < 1 then
    begin
      MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
      exit;
    end;
//    stx_ReqDeptNm.Caption  := FieldByName('LuReqDeptNm').Value ;
  end;
end;

procedure TGE9104S0.combx_ReceDeptClick(Sender: TObject);
begin
  with DM1 do
  begin
    CDSet_Eqal.Active := False;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_ReceDept.Text;
    CDSet_Eqal.Active := True;
    stx_ReceDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;
end;


procedure TGE9104S0.combx_ReceDeptKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    Combx_ReceDeptClick(Sender);
end;

procedure TGE9104S0.rbt_ReqNoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_ESCAPE then
    rbt_ReqNo.Checked := False;

end;

procedure TGE9104S0.rbt_ReqDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if key = VK_ESCAPE then
    rbt_ReqDept.Checked := False;
end;

procedure TGE9104S0.bbt_ReqSelectClick(Sender: TObject);
begin
   {불출하는 일자에 해당하는 현재고량을 조회한다.}
  StaticTextInit;
  Bbt_Delete.Visible := False;
  DBNavigator1.VisibleButtons := [nbFirst,nbPrior,nbNext,nbLast, nbEdit,nbCancel,nbPost] ;
  bbt_SelectAll.Enabled := True;

  if not(CDSet_ReqNoQry.Active) then exit;

  ShowWait(1);
  Application.ProcessMessages;

  with CDSet_ReqSelect do
  begin
    Active := False;
    SQL.Clear;
    SQL.ADD(' Select A.DEPT_CD DEPT_CD,      ');
	  SQL.ADD('    A.YR YR,                    ');
    SQL.ADD('    A.SEQ SEQ,                  ');
    SQL.ADD('    A.LINE_NO LINE_NO,          ');
    SQL.ADD('    A.ASSET_CLS ASSET_CLS,      ');
    SQL.ADD('  	 A.MTR_CD MTR_CD,            ');
    SQL.ADD('    A.MTR_SUBCD MTR_SUBCD,      ');
    SQL.ADD('    isnull(A.DMD_QTY,0) DMD_QTY,');
    SQL.ADD('    isnull(A.TOUT_ACCU_QTY,0) TOUT_ACCU_QTY,');
    SQL.ADD('    A.TOUT_END_CD TOUT_END_CD,  ');
    SQL.ADD(' 	 C.MTR_NM_KOR MTR_NM_KOR,    ');
    SQL.ADD('    C.MTR_NM_ENG2 MTR_NM_ENG,   ');
    SQL.ADD('    C.SZ SZ,                    ');
    SQL.ADD('    C.UNT UNT,                  ');
    SQL.ADD('    C.FRM_CLS FRM_CLS,          ');
    SQL.ADD('    C.DRUG_CLS DRUG_CLS,        ');
    SQL.ADD('    C.CASE_UNT CASE_UNT,        ');
    SQL.ADD(' 	 C.ACCT_CD ACCT_CD,          ');
    SQL.ADD('    Convert(integer, D.MTR_CNT) MTR_CNT,  ');
    SQL.ADD('    convert(numeric(12,2),0) OUT_QTY,  ');
    SQL.ADD('	  '' '' SelectCd,   '' '' StateFlag,  ');
    SQL.ADD('   '' '' EQUIP_MGTNO,Convert(Varchar(10),'''') TOUT_DTE, ');
    SQL.ADD('	  '' '' SUB_DOC_NO,	'' '' RECE_DEPT_CD,  ');
    SQL.ADD('   convert(numeric(19,5),0) AVE_PRC,    ');
    SQL.ADD('	  convert(numeric(16,2),0) Sum1,      ');
    SQL.ADD('   convert(numeric(12,2),0) CURR_STCK_QTY ');
    SQL.ADD(' From GEREQDET A, GEMTCDIT C,GEREQCMT D ');
    SQL.ADD(' Where A.ASSET_CLS = C.ASSET_CLS');
    SQL.ADD('  And A.MTR_CD    = C.MTR_CD  ');
    SQL.ADD('  And A.MTR_SUBCD = C.MTR_SUBCD  ');
    SQL.ADD('  And C.BUY_REQ_YN= ''Y'' ');
    SQL.ADD('  And D.PREORDER_YN = ''Y'' ');
    SQL.ADD('  And A.DMD_CLS = D.DMD_CLS');
    SQL.ADD('  And A.DEPT_CD = D.DEPT_CD ');
    SQL.ADD('  And A.YR      = D.YR    ');
    SQL.ADD('  And A.SEQ     = D.SEQ  ');
    SQL.ADD('  And A.DMD_CLS = '''+CDSet_ReqNoQry.FieldByName('A_DMD_CLS').AsString+'''');
    SQL.ADD('  And A.DEPT_CD = '''+CDSet_ReqNoQry.FieldByName('A_DEPT_CD').AsString+''' ');
    SQL.ADD('  And A.YR      = '''+CDSet_ReqNoQry.FieldByName('A_YR').AsString+'''');
    SQL.ADD('  And A.SEQ     = convert(integer, '''+CDSet_ReqNoQry.FieldByName('A_SEQ').AsString+''') ');
    Active := True;
    if RecordCount < 1 then  // 일통계에 물품이 존재하지 않는 경우...
    begin
       MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
      exit;
    end;
    stx_ReqDept.Caption   := FieldByName('DEPT_CD').AsString;
    stx_ReqYr.Caption     := FieldByName('YR').AsString;
    stx_ReqSeq.Caption    := FieldByName('SEQ').AsString;
    stx_ReceDept.Caption  := FieldByName('DEPT_CD').AsString;
    stx_ReceDeptNm2.Caption := FieldByName('LuDeptNm').AsString;
    stx_OutDept.Caption   := GetDeptNm(ed_Dept.Text);
    combx_EquipNo.Text    := FieldByName('EQUIP_MGTNO').AsString;
  end;

  SearchTag := 0;
  PageControl1.ActivePage := TabSheet3;
  HideWait;

  SetCurrQty;
//  dtp_DteChange(Sender); // 이동평균단가 셋팅을 위하여....
//  dtp_DteExit(dtp_Dte);
  StringGridInit;  //  이동평균단가*수량 결과를 셋팅함...
  DateChangeTag := 0 ; // 불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
  dtp_Dte.Enabled := True;
  ed_OutSeq.Text := '';
end;

procedure TGE9104S0.bbt_Select2Click(Sender: TObject);
begin
  bbt_SelectAll.Enabled := False;

  if TBitBtn(Sender).Name = 'bbt_Select2' then
  begin
    ShowWait(1);
    Application.ProcessMessages;
  end;
  stx_SumMony.Caption := '0';

   {불출번호의 불출일자에 해당하는 현재고량을 조회한다.}
  StaticTextInit;
  Bbt_Delete.Visible := True;
  DBNavigator1.VisibleButtons := [nbFirst,nbPrior,nbNext,nbLast,nbDelete,nbEdit,nbCancel,nbPost] ;

  with CDSet_ReqSelect do
  begin
    Active := False;
    SQL.Clear;
    SQL.Add( ' Select A.DEPT_CD                             DEPT_CD,                ' );
    SQL.Add( '        A.YR                                  YR,                     ' );
    SQL.Add( '        A.SEQ                                 SEQ,                    ' );
    SQL.Add( '        A.LINE_NO                             LINE_NO,                ' );
    SQL.Add( '        A.ASSET_CLS                           ASSET_CLS,              ' );
    SQL.Add( '        A.MTR_CD                              MTR_CD,                 ' );
    SQL.Add( '        A.MTR_SUBCD                           MTR_SUBCD,              ' );
    SQL.Add( '        A.QTY                                 OUT_QTY,                ' );
    SQL.Add( '        A.DMG_QTY                             DMD_QTY,                ' );
    SQL.Add( '        '' ''                                 EQUIP_MGTNO,            ' );
    SQL.Add( '        IsNull(D.MTR_CNT,0)                   MTR_CNT,                ' );
    SQL.Add( '        D.TOUT_DTE                            TOUT_DTE,               ' );
    SQL.Add( '        D.SUB_DOC_NO                          SUB_DOC_NO,             ' );
    SQL.Add( '        '' ''                                 SelectCd,               ' );
    SQL.Add( '        '' ''                                 StateFlag,              ' );
    SQL.Add( '        D.RECE_DEPT_CD                        RECE_DEPT_CD,           ' );
    SQL.Add( '        C.MTR_NM_KOR                          MTR_NM_KOR,             ' );
    SQL.Add( '        Isnull(C.MTR_NM_ENG2,C.MTR_NM_KOR)    MTR_NM_ENG,             ' );
    SQL.Add( '        C.SZ                                  SZ,                     ' );
    SQL.Add( '        C.FRM_CLS                             FRM_CLS,                ' );
    SQL.Add( '        C.DRUG_CLS                            DRUG_CLS,               ' );
    SQL.Add( '        C.UNT                                 UNT,                    ' );
    SQL.Add( '        C.CASE_UNT                            CASE_UNT,               ' );
    SQL.Add( '        C.ACCT_CD                             ACCT_CD,                ' );
    SQL.Add( '        convert(numeric(12,2),0)              TOUT_ACCU_QTY,          ' );
    SQL.Add( '        '' ''                                 TOUT_END_CD,            ' );
    SQL.Add( '        convert(numeric(16,5),0)              AVE_PRC,                ' );
    SQL.Add( '        convert(numeric(16,2),0)              Sum1,                   ' );
    SQL.Add( '        convert(numeric(12,2),STOCK_QTY)      CURR_STCK_QTY           ' );
    SQL.Add( '      From GESOTDET A,GESSTMTT B, GEMTCDIT C, GESOTCMT D              ' );
    SQL.Add( '      Where A.ASSET_CLS    = B.ASSET_CLS                              ' );
    SQL.Add( '        And A.MTR_CD       = B.MTR_CD                                 ' );
    SQL.Add( '        And A.MTR_SUBCD    = B.MTR_SUBCD                              ' );
    SQL.Add( '        And A.ASSET_CLS    = C.ASSET_CLS                              ' );
    SQL.Add( '        And A.MTR_CD       = C.MTR_CD                                 ' );
    SQL.Add( '        And A.MTR_SUBCD    = C.MTR_SUBCD                              ' );
    SQL.Add( '        And C.BUY_REQ_YN   = ''Y''                                    ' );
    SQL.Add( '        And A.PRE_TOUT_CD  = D.PRE_TOUT_CD                            ' );
    SQL.Add( '        And A.DEPT_CD      = D.DEPT_CD                                ' );
    SQL.Add( '        And A.YR           = D.YR                                     ' );
    SQL.Add( '        And A.SEQ          = D.SEQ                                    ' );
    SQL.Add( '        And A.PRE_TOUT_CD  = ''J''                                    ' );
    SQL.Add( '        And A.DEPT_CD      = '''+ed_Dept.Text+'''                     ' );
    SQL.Add( '        And A.YR           = '''+ed_OutYr.Text+'''                    ' );
    SQL.Add( '        And A.SEQ          = convert(integer, '''+ed_OutSeq.Text+''') ' );
    SQL.Add( '        And B.DTE          = (select Max(AA.DTE)                      ' );
    SQL.Add( '                                from GESSTMTT AA                      ' );
    SQL.Add( '                               Where AA.ASSET_CLS = A.ASSET_CLS       ' );
    SQL.Add( '                                 And AA.MTR_CD    = A.MTR_CD          ' );
    SQL.Add( '                                 And AA.MTR_SUBCD = A.MTR_SUBCD       ' );
    SQL.Add( '                                 And AA.DTE       <= D.TOUT_DTE )     ' );
    Active := True;
    if TBitBtn(Sender).Name = 'bbt_Select2' then
    begin
      HideWait;
    end;
    if RecordCount < 1 then
    begin
      MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
      ed_OutSeq.SelectAll;
      ed_OutSeq.SetFocus;
      exit;
    end;

    stx_ReqDept.Caption := DeleteBar(Copy(FieldByName('SUB_DOC_NO').AsString,2,5));
    stx_ReqYr.Caption   := Copy(FieldByName('SUB_DOC_NO').AsString,7,4);
    stx_ReqSeq.Caption  := Copy(FieldByName('SUB_DOC_NO').AsString,11,5);
    stx_ReceDept.Caption:= stx_ReqDept.Caption;
    combx_EquipNo.Text  := FieldByName('EQUIP_MGTNO').AsString;
    if stx_ReceDept.Caption <> '' then
      stx_ReceDeptNm2.Caption := GetDeptNm(stx_ReceDept.Caption); // DBT1.pas
    stx_OutDept.Caption := GetDeptNm(ed_Dept.Text);
  end;
  SearchTag := 1;
  stx_MtrCnt.Caption  := IntToStr(CDSet_ReqSelect.RecordCount);
  stx_SumMony.Caption := format('%m',[GetTotal]);  // 합계금액
  stx_OutDept.Caption := GetDeptNm(ed_Dept.Text);

//  dtp_DteExit(Sender); // 이동평균단가 셋팅을 위하여....
  dtp_DteChange(Sender); // 이동평균단가 셋팅을 위하여....
  QtyByAvePrc;           // 불출수량*이동평균단가 결과를 불출금액란에 셋팅하는 루틴.
  StringGridInit;        // 불출수량과 계산된 불출금액을 셋팅함
  FlagClear(CDSet_ReqSelect, 'StateFlag'); // 이동평균단가셋팅작업때문에 생긴 'E'를 제거하는 루틴.
  DateChangeTag := 1 ; // 불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
end;

procedure TGE9104S0.dtp_DteChange(Sender: TObject);
var
  TempMark : TBookMark;
begin
  sbt_SetCurrQty.Visible := True;
(* 원래영
 {불출일자가 변경되면 이동평균단가와 바뀐 날짜에 해당하는 현재고량이 변경된다.}
   ShowWait(6);   //'이동평균단가와 현재고량을 재계산하고 있습니다.'
   Application.ProcessMessages;

   with CDSet_ReqSelect do
   begin
     if not Active then begin
       HideWait;
       exit;
     end;
     DisableControls;
     TempMark := GetBookMark;
     First;
     while not EOF do
     begin
       {이동평균단가구하는 루틴...}
       CDSet_GetAvePrc.Active := False;
       with EP_GetAvePrc.SelectRPC.Params do
       begin
         ParamByName('I_ASSET_CLS').Value := CDSet_ReqSelect.FieldByName('ASSET_CLS').Value;
         ParamByName('I_MTR_CD').Value    := CDSet_ReqSelect.FieldByName('MTR_CD').Value;
         ParamByName('I_MTR_SUBCD').Value := CDSet_ReqSelect.FieldByName('MTR_SUBCD').Value;
         ParamByName('I_OCC_DTE').Value   := DateToStr(dtp_Dte.Date);
       end;
       CDSet_GetAvePrc.Active := True;
       CDSet_ReqSelect.Edit;
       dbgd_Out2.Fields[11].Value := CDSet_GetAvePrc.FieldByName('A_AVE_PRC').AsFloat ;
       dbgd_Out2.Fields[12].AsFloat := round(dbgd_Out2.Fields[9].AsFloat * dbgd_Out2.Fields[11].AsFloat); // 불출수량*이동평균단가계산결과를 불출금액란에 셋팅

       {특정시점의 현재고량 조회}
       CDSet_GetCurrQty.Active := False;
       with EP_GetCurrQty.SelectRPC.Params do
       begin
         ParamByName('I_ASSET_CLS').Value := CDSet_ReqSelect.FieldByName('ASSET_CLS').Value;
         ParamByName('I_MTR_CD').Value    := CDSet_ReqSelect.FieldByName('MTR_CD').Value;
         ParamByName('I_MTR_SUBCD').Value := CDSet_ReqSelect.FieldByName('MTR_SUBCD').Value;
         ParamByName('I_DTE').Value       := DateToStr(dtp_Dte.Date);
       end;
       CDSet_GetCurrQty.Active := True;
       CDSet_ReqSelect.Edit;
       dbgd_Out2.Fields[7].Value  := CDSet_GetCurrQty.FieldByName('CURR_STCK_QTY').AsFloat ; // 현재고량
       Next;
     end;
     GotoBookmark(TempMark);
     FreeBookmark(TempMark);
     EnableControls;
   end;
   HideWait;
*)
end;

procedure TGE9104S0.CDSet_ReqSelectAfterOpen(DataSet: TDataSet);
begin
   if (CDSet_ReqSelect.RecordCount <= 0) then  exit;
//   if CDSet_ReqSelect.FieldByName('TOUT_DTE').AsString <> '' then      // 처음에 date 를 가져올때...
//      dtp_Dte.Date := StrToDate(CDSet_ReqSelect.FieldByName('TOUT_DTE').AsString);
    sOldDte := FormatDateTime('YYYY-MM-DD',dtp_Dte.Date); // 요구날짜의 변경유무를 확인하기위해 먼저 변수에 넣어둠.
end;

procedure TGE9104S0.bbt_SelectAllClick(Sender: TObject);
var
 tImg : TBitmap;
begin
   tImg := TBitmap.Create;
   if not(CDSet_ReqSelect.Active) then exit;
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
             if FieldByName('CURR_STCK_QTY').Value < FieldByName('DMD_QTY').Value  then
               FieldByName('OUT_QTY').Value := FieldByName('CURR_STCK_QTY').Value
             else
               FieldByName('OUT_QTY').Value := FieldByName('DMD_QTY').Value ;
             dbgd_Out2.Fields[12].AsFloat := round(dbgd_Out2.Fields[9].AsFloat * dbgd_Out2.Fields[11].AsFloat); // 합계=불출수량*이동평균단가
             FieldByName('TOUT_END_CD').Value := 'Y';
             Post;
           end;
         end;
         Next;
       end;
     end;
     bbt_SelectAll.Caption := '전체선택ON';
     SelectAllFlag := 1;
   end
   else  // 전체 선택을 해제하는 루틴....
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
         FieldByName('OUT_QTY').Value  := 0 ;
         dbgd_Out2.Fields[12].Value    := 0 ;
         FieldByName('TOUT_END_CD').Value := '';
         Next;
       end;
     end;
     bbt_SelectAll.Caption := '전체선택OFF';
     SelectAllFlag := 0;
   end;
   tImg.Free;

end;

procedure TGE9104S0.dbgd_Out2ColExit(Sender: TObject);
begin
  // tab을 누르면 불출수량<= 청구수량 and 불출수량<= 현 재고량   체크하는 루틴...
  if CDSet_ReqSelect.State = dsBrowse then
  begin
     if dbgd_Out2.SelectedIndex = 10 then
     begin
       if not(CDSet_ReqSelect.EOF) then
       begin
         SendMessage(dbgd_Out2.handle, WM_KEYDOWN, VK_HOME,1);
       end
       else Abort;
     end;
     exit;
   end;

  case dbgd_Out2.SelectedIndex of
    9 : begin
          {불출번호생성시 청구수량 100 % 불출시 '상태'란에 'Y'로 셋팅, 100%에 못미치는 경우 'N', else ''로 셋팅 }
          if SearchTag = 0 then
          begin
            if (dbgd_Out2.Fields[9].AsFloat) > 0 then
            begin
              if dbgd_Out2.Fields[9].AsFloat = dbgd_Out2.Fields[8].AsFloat then  // 청구수량 100 % 불출
                 dbgd_Out2.Fields[10].Value := 'Y'
              else
                 dbgd_Out2.Fields[10].Value := '';
            end
            else begin
              MessageDlg('0 보다 큰 수량을 입력하십시요!!', mtWarning, [mbOK],0);
              exit;
            end;
          end;
           { 불출수량<= 현재고량  &  불출수량<= 청구수량 }
          if not(((dbgd_Out2.Fields[9].AsFloat) <= (dbgd_Out2.Fields[7].AsFloat)) and
             ((dbgd_Out2.Fields[9].AsFloat) <= (dbgd_Out2.Fields[8].AsFloat))) then
          begin
            MessageDlg('불출수량이 현재고량또는 청구수량을 넘는지를 재확인하세요.!!', mtWarning, [mbOK],0);
            dbgd_Out2.SelectedIndex := 9;
          end
          else
          begin  // 합계 = 불출수량 * 이동평균단가
            GetAvePrc; // 이동평균단가 셋팅을 위하여....
            dbgd_Out2.Fields[12].AsFloat := round(dbgd_Out2.Fields[9].AsFloat * dbgd_Out2.Fields[11].AsFloat);
            SendMessage(dbgd_Out2.handle, WM_KEYDOWN, VK_HOME,1);
          end;
        end;
  end; // case ends....

end;

procedure TGE9104S0.CDSet_ReqSelectAfterPost(DataSet: TDataSet);
begin
   // 합계금액 및물품건수를 보여주는 루틴...
  if not(CDSet_ReqSelect.Active) then exit;

//  CDSet_2nd.Data := CDSet_ReqSelect.Data ;
  CDSet_2nd.Clone(CDSet_ReqSelect);

  case SearchTag of
    0 : begin // 청구번호  조회 클릭시...선택 y인 것의 갯수
          stx_MtrCnt.Caption  := IntToStr(GetCount);
          stx_SumMony.Caption := FloatToStr(SelectedSum(CDSet_2nd, 'SelectCd', 'Y', 'Sum1')); // 선택칼럼이 'Y'인 것들의 합계금액.. dbt1.pas...
        end;
    1 : begin // 불출번호 조회 클릭시
          stx_MtrCnt.Caption  := IntToStr(CDSet_ReqSelect.RecordCount);
          stx_SumMony.Caption := FloatToStr(GetTotal);  // 합계금액
        end;
  end;
 //  CDSet_2nd.EmptyDataSet;

end;

procedure TGE9104S0.combx_EquipNoClick(Sender: TObject);
begin
  with DM1.CDSet_CdQry do
  begin
    Active := False;
    Parameters.ParamByName('I_CODEGUBN').Value := '153';
    Parameters.ParamByName('I_CCD').Value := GE9104S0.combx_EquipNo.Text;
    Active := True;
    stx_EquipNm.Caption := FieldByName('A_CODNAME').Value;
  end;
end;

procedure TGE9104S0.combx_EquipNoKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    combx_EquipNoClick(Sender);
end;

procedure TGE9104S0.VariantCreate(ROW_CNT : Integer);
begin
   LINE_NO       := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   ASSET_CLS     := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   MTR_CD        := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   MTR_SUBCD     := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   CURR_STCK_QTY := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   TOUT_END_CD_D := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   QTY           := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   QTY_MINUS     := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   TOUT_MONY     := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   TOUT_MONY_MINUS := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   DMD_QTY       := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   StateFlag     := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   ACCT_CD       := VarArrayCreate([0, ROW_CNT -1], VarOleStr);    // 불출전표
   AVE_PRC       := VarArrayCreate([0, ROW_CNT -1], VarOleStr);    // 불출전표

end;

//procedure TGE9104S0.SetVariantData(DataSet : TClientDataSet; ROW_CNT : Integer ; SingleDelete : String);
function TGE9104S0.SetVariantData(DataSet : TADOQuery; ROW_CNT : Integer ; SingleDelete : String): Boolean;
var
   i, j : Integer;
begin
   Result := False;

   with DataSet do
   begin
     DisableControls;
     if SingleDelete = 'N' then First;

      i := 0;
      for j := 0 to RecordCount -1 do
      begin
        if SingleDelete = 'N' then
          if (SearchTag = 0 ) and (FieldByName('SelectCd').AsString <> 'Y') then  // SEQ 생성시 필요한 루틴
          begin
            Next;  // 청구번호조회시 선택 된 항목 즉 SelectCd= 'Y'인 것만 저장함
            Continue;
          end;

        LINE_NO[i]       := FieldByName('LINE_NO').AsString;
        ASSET_CLS[i]     := FieldByName('ASSET_CLS').AsString;
        MTR_CD[i]        := FieldByName('MTR_CD').AsString;
        MTR_SUBCD[i]     := FieldByName('MTR_SUBCD').AsString;
        CURR_STCK_QTY[i] := FieldByName('CURR_STCK_QTY').AsString;
          case SearchTag of
            0 : begin
                  if FieldByName('OUT_QTY').AsString = '0' then
                  begin
                    MessageDlg(''''+'0'+''''+' 이 아닌 불출수량을 입력하세요.!!', mtWarning, [mbOK],0);
                    Result := False;
                    EnableControls;
                    exit;
                  end;
                  QTY[i]   := FieldByName('OUT_QTY').AsString;
                  QTY_MINUS[i]   := '0';
                  TOUT_MONY[i]  := FieldByName('Sum1').AsString;
                  TOUT_MONY_MINUS[i]  := '0';
                end;
            1 : begin
                  { 불출번호생성후 조회해서 수정하는 경우,
                    즉 불출수량을 0으로 셋팅하는 경우  청구명세의 불출완료여부는 'Y'-> ''로 셋팅
                    if 불출수량= 0 then TOUT_END_CD = '' else TOUT_END_CD   := '' ...check안하기로 함 99.6.18.  }
                  if FieldByName('OUT_QTY').AsString = '0' then
                    TOUT_END_CD_D[i] := ''
                  else
                    TOUT_END_CD_D[i] := '';

                  { 불출수량 수정여부 체크....(불출수량-처음불출수량 <>= 0 ?? }
                  if (FieldByName('OUT_QTY').AsFloat - StrToFloat(sgd_Out.Cells[0,i+1])) = 0 then // 수정이 안된경우..
                  begin
                     QTY[i] := FieldByName('OUT_QTY').AsString;
                     QTY_MINUS[i] := '0';
                  end
                  else        // 불출 수량이 수정이 된경우
                  begin
                     QTY_MINUS[i] := FloatToStr(FieldByName('OUT_QTY').AsFloat - StrToFloat(sgd_Out.Cells[0,i+1]));
                     QTY[i] := FloatToStr(StrToFloat(QTY_MINUS[i])+ StrToFloat(sgd_Out.Cells[0,i+1]));
                  end;

                  if (FieldByName('Sum1').AsFloat - StrToFloat(sgd_Out.Cells[1,i+1])) = 0 then
                  begin
                     TOUT_MONY[i]  := FieldByName('Sum1').AsString;
                     TOUT_MONY_MINUS[i]  := '0';
                  end
                  else
                  begin
                     TOUT_MONY_MINUS[i]  := FloatToStr(FieldByName('Sum1').AsFloat - StrToFloat(sgd_Out.Cells[1,i+1]));
                     TOUT_MONY[i]  := FloatToStr(StrToFloat(TOUT_MONY_MINUS[i])+ StrToFloat(sgd_Out.Cells[1,i+1]));
                  end;

                end;
          end;
        DMD_QTY[i]       := FieldByName('DMD_QTY').AsString;
        StateFlag[i]     := 'E'; //FieldByName('StateFlag').AsString;
        ACCT_CD[i]       := FieldByName('ACCT_CD').AsString;
        AVE_PRC[i]       := dbgd_Out2.Fields[11].Value;
        if singleDelete = 'N' then
           Next
        else begin
          EnableControls;
          exit;
        end;
        inc(i);
      end;
      EnableControls;
      Result := True;
   end;
end;

function TGE9104S0.ReadyToGo(SingleDelete:String): Boolean; // true 그냥 Exit 했을때 if singleDelete = 'y' then 한줄 지우기
var                                                                                // else 입고지시번호 홀랑 지우기
   YNum: Integer;
begin
    Result := True;
    with CDSet_ReqSelect do
    begin
      if RecordCount = 0 then exit;
      if SingleDelete <>'Y' then  // 불출번호삭제 및  SEQ 생성 , 수정
      begin
        First;
        ROW_CNT       := stx_MtrCnt.Caption ; // 물품건수와 동일함.(즉, 선택된 물품의 갯수= row_cnt)
      end else ROW_CNT  := '1' ; // singleDelete인 경우

      if (ROW_CNT = '0') or (ROW_CNT = ' ') then
      begin
        MessageDlg('불출할 물품을 선택하십시요.!!', mtWarning, [mbOK],0);
        exit;
      end;

      DMD_CLS         := 'E' ;                      // 청구테이블 Update용
      DMD_CLS_DEPT_CD := stx_ReqDept.Caption ;      // 청구테이블 Update용
      DMD_CLS_YR      := stx_ReqYr.Caption ;        // 청구테이블 Update용
      DMD_CLS_SEQ     := stx_ReqSeq.Caption ;       // 청구테이블 Update용
      TOUT_CLS      := 'J';
      DEPT_CD       := ed_Dept.Text;
      YR            := ed_OutYr.Text;
      I_SLP_CLS     := TOUT_CLS;
      I_DEPT_CD     := DEPT_CD;
      I_YR          := YR;
      SEQ           := ed_OutSeq.Text;

      VariantCreate(StrToInt(ROW_CNT));

      DTE           := DateToStr(dtp_Dte.Date);
      RECE_DEPT_CD  := stx_ReceDept.Caption ;
      SUB_DOC_NO    := DMD_CLS+ConCatDept(DMD_CLS_DEPT_CD)+DMD_CLS_YR+DMD_CLS_SEQ;

      TOUT_DTE      := DTE;
      EQUIP_MGTNO   := combx_EquipNo.Text;
      MTR_CNT       := stx_MtrCnt.Caption;
      TOT_MONY := stx_SumMony.Caption;

      TOUT_CLS_CD   := '1'; // 청구에 의한 불출인 경우
      ID            := s_UserId;
      USER_DATE     := DateToStr(Date);

       // 불출완료상태의 갯수가 한개라도 있으면 청구 공통의 불출완료여부는 'Y'로 셋팅됨. <--SEQ 생성시에만 적용되는 루틴
      if singleDelete = 'N' then
      begin
        YNum := StrToInt(stx_MtrCnt.Caption);
        if YNum = 0 then TOUT_END_CD_M   := ''   // 전혀 불출이 안된경우 ...청구 공통의 불출완료여부 update
        else if (YNum = CDSet_ReqSelect.RecordCount) then
          TOUT_END_CD_M   := 'Y'  // 청구수량과 품목이 100% 불출시; 공통의 불출완료여부 update
        else if YNum < CDSet_ReqSelect.RecordCount then
          TOUT_END_CD_M   := 'N';   // 청구수량과 품목이 100% 미불출시
       end;
      TOUT_NO_noseq := TOUT_CLS+ ConCatDept(DEPT_CD) + YR ; // 불출번호생성시 불출전표 테이블 생성,수정 용
      TOUT_NO       := TOUT_CLS+ ConCatDept(DEPT_CD) + YR + SEQ ;              // 불출전표 <--  singleline Delete하기 위한 것
      FIS_DTE       := copy(DTE,1,4)+copy(DTE,6,2)+copy(DTE,9,2);  // 불출전표
      YR_MON        := Copy(DTE,1,7);                              // 물품재고현황일통계테이블->32일자 월통계 Update하기 위함

//      if not(SetVariantData(CDSet_ReqSelect,StrToInt(ROW_CNT),SingleDelete)) then exit;
      if not(SetVariantData(CDSet_ReqSelect, StrToInt(ROW_CNT),SingleDelete)) then exit;
    end; // with cdset end...

    Result := False;
end;

procedure TGE9104S0.bbt_SaveClick(Sender: TObject);
var
  rv : integer;
begin
    if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(Date)), dtp_Dte.Date) then exit; // 마감일 채크
    if not(CDSet_ReqSelect.Active) then exit;

    if ReadyToGo('N') then Exit;

   // 기존 SEQ 수정, 삭제, 업데이트...
    if ed_OutSeq.Text <> '' then
    begin
      ShowWait(2);
      Application.ProcessMessages;

      rv := ge1_t_07_028(ROW_CNT, DMD_CLS, DMD_CLS_DEPT_CD, DMD_CLS_YR, DMD_CLS_SEQ,
                         TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO,
                         TOUT_DTE, EQUIP_MGTNO, MTR_CNT, TOT_MONY, TOUT_CLS_CD,
                         ID, USER_DATE, TOUT_END_CD_M, TOUT_NO, FIS_DTE, YR_MON,
                         LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, CURR_STCK_QTY,
                         TOUT_END_CD_D, QTY, QTY_MINUS, TOUT_MONY, TOUT_MONY_MINUS, DMD_QTY, StateFlag, ACCT_CD, AVE_PRC );
      HideWait;
      if rv <= 0 then
        MessageDlg('에러가 발생했습니다.', mtError, [mbOK],0)
      else if rv = 1 then
      begin
        MessageDlg('변경사항이 저장되었습니다.', mtInformation, [mbOK],0);
        bbt_Select2Click(bbt_Save);// stringgrid 초기화
      end;
    end
    else  // 새로생성되는 SEQ....
    begin
      ShowWait(2);
      Application.ProcessMessages;
      rv := ge1_t_07_027(ROW_CNT, DMD_CLS, DMD_CLS_DEPT_CD, DMD_CLS_YR, DMD_CLS_SEQ,
                         TOUT_CLS, DEPT_CD,YR, I_SLP_CLS, I_DEPT_CD, I_YR,RECE_DEPT_CD,
                         SUB_DOC_NO, TOUT_DTE, EQUIP_MGTNO, MTR_CNT, TOT_MONY,
                         TOUT_CLS_CD, ID, USER_DATE, TOUT_END_CD_M, TOUT_NO_noseq, FIS_DTE,
                         YR_MON, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, CURR_STCK_QTY,
                         TOUT_END_CD_D, QTY, TOUT_MONY,  DMD_QTY, StateFlag, ACCT_CD, AVE_PRC);
      HideWait;
      if rv <= 0 then
        MessageDlg('에러가 발생했습니다.', mtError, [mbOK],0)
      else
      begin
        MessageDlg('성공적으로 반영되었습니다.', mtInformation, [mbOK],0);
        ed_OutSeq.Text := inttostr(rv); // 새로운 Seq 부여
        bbt_Select2Click(bbt_Save);// stringgrid 초기화
      end;
    end;
end;

procedure TGE9104S0.CDSet_ReqSelectBeforeDelete(DataSet: TDataSet);
var
 rv : longint;
begin
  if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(Date)), dtp_Dte.Date) then Abort; // 마감일 채크
  if MessageDlg('물품코드 '+ ''''+dbgd_Out2.Fields[2].Text+''''+' 의 불출을 취소하시겠습니까?', mtWarning,[mbYES, mbNO],0)= mrYes then
  begin
    ReadyToGo('Y'); // singleline Delete 임을 나타내는 flag(-'Y')표시

    rv := ge1_t_07_029(ROW_CNT, DMD_CLS, DMD_CLS_DEPT_CD, DMD_CLS_YR, DMD_CLS_SEQ,
                       TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO,
                       TOUT_DTE, EQUIP_MGTNO, MTR_CNT, TOT_MONY, TOUT_CLS_CD,
                       ID, USER_DATE, TOUT_END_CD_M, TOUT_NO, FIS_DTE, YR_MON,
                       LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, CURR_STCK_QTY,
                       TOUT_END_CD_D, QTY, QTY_MINUS, TOUT_MONY, TOUT_MONY_MINUS,
                       DMD_QTY, StateFlag, ACCT_CD, AVE_PRC );
   if rv <= 0 then
    begin
      MessageDlg('삭제가 되지 않았습니다.', mtWarning, [mbOK],0);
      Abort;
    end
    else
    begin
      MessageDlg('성공적으로 삭제되었습니다.', mtInformation, [mbOK],0);
    end;
  end
  else Abort;
end;

procedure TGE9104S0.bbt_DeleteClick(Sender: TObject);
var
  rv : Integer;
begin
   if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(Date)), dtp_Dte.Date) then exit; // 마감일 채크
   if (Trim(ed_OutSeq.Text)= '') then
   begin
     MessageDlg('삭제할 불출번호를 입력하십시요.!!', mtWarning, [mbOK],0);
     exit;
   end;
   if CDSet_ReqSelect.RecordCount = 0 then Exit;

   ReadyToGo('N'); // 불출지시번호를 삭제함을 나타내는 flag(-'N')표시

   //삭제여부를 재확인한다.
   if MessageDlg('불출번호를 정말로 삭제하시겠습니까?', mtConfirmation, [mbYes,mbNo],0) = mrYes then
   begin
     rv := ge1_t_07_030(ROW_CNT, DMD_CLS, DMD_CLS_DEPT_CD, DMD_CLS_YR, DMD_CLS_SEQ,
                        TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO,
                        TOUT_DTE, EQUIP_MGTNO, MTR_CNT, TOT_MONY, TOUT_CLS_CD,
                        ID, USER_DATE, TOUT_END_CD_M, TOUT_NO, FIS_DTE, YR_MON,
                        LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, CURR_STCK_QTY,
                        TOUT_END_CD_D, QTY, QTY_MINUS, TOUT_MONY, TOUT_MONY_MINUS,
                        DMD_QTY, StateFlag, ACCT_CD, AVE_PRC );
     if rv <= 0 then
     begin
       MessageDlg('삭제중 에러가 발생했습니다.', mtError, [mbOK],0);
       CDSet_ReqSelect.Cancel;
     end
     else
     begin
       MessageDlg('삭제가 성공적으로 이뤄졌습니다.', mtInformation, [mbOK],0);
       StringGridInit;
       DateChangeTag := 0 ; // 불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
       dtp_Dte.Enabled := True;
       ed_OutSeq.Text := '';
     end;
   end;
end;

procedure TGE9104S0.dbgd_Out2EditButtonClick(Sender: TObject);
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
           if FieldByName('CURR_STCK_QTY').Value < FieldByName('DMD_QTY').Value  then
             FieldByName('OUT_QTY').Value  := FieldByName('CURR_STCK_QTY').Value
           else
             FieldByName('OUT_QTY').Value  := FieldByName('DMD_QTY').Value ;
         end
         else begin
           MessageDlg('현재고량이 '+''''+ '0' + ''''+' 이므로 불출할 수 없습니다.!!', mtWarning, [mbOK],0);
           FieldByName('SelectCd').Value := '';
         end;
       end;
    end
    else begin
      FieldByName('SelectCd').Value := '';
      FieldByName('OUT_QTY').Value  := 0;
    end;
    Post;
  end;

end;

procedure TGE9104S0.FormShow(Sender: TObject);
begin
  // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
  ed_Dept.Text := GetDept(s_UserId);
  stx_SendDept.Caption := GetDept(s_UserId);
  stx_SendDept.Caption := GetDept(s_UserId);
  PageControl1.ActivePage := TabSheet2;
  ed_OutYr.Text := Copy(DateToStr(dtp_Dte.Date),1,4);
  ed_ReqYr.Text := Copy(DateToStr(dtp_ReqTo.Date),1,4);

  (*2004-08-25*)
  pn_EquipNo.Visible := False;
  bbt_AllPrint.Visible := False;
  Bbt_PreviewAll.Visible := False;

end;

procedure TGE9104S0.dtp_DteEnter(Sender: TObject);
begin
 //  불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
  dtp_Dte.Enabled := not(DateChangeTag = 1);  //

end;

procedure TGE9104S0.dbgd_Out2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_ESCAPE then CDSet_ReqSelect.Cancel;
  if key = VK_RETURN then SendMessage(dbgd_Out2.handle, WM_KEYDOWN, VK_TAB,0);
end;

procedure TGE9104S0.ed_OutSeqKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then bbt_Select2Click(bbt_Select2);
end;

procedure TGE9104S0.ed_DeptChange(Sender: TObject);
begin
   stx_SendDept.Caption := ed_Dept.Text;

   if ed_Dept.Text = 'BE' then pn_EquipNo.Visible := True
                          else pn_EquipNo.Visible := False;

end;

procedure TGE9104S0.rbt_ReqNoClick(Sender: TObject);
begin
  combx_MgtDept.SelectAll;
  combx_MgtDept.SetFocus;
end;

procedure TGE9104S0.rbt_ReqDeptClick(Sender: TObject);
begin
  combx_ReceDept.SelectAll;
  combx_ReceDept.SetFocus;
end;

procedure TGE9104S0.dbgd_Out2DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if DataCol = 0 then
  begin
    if dbgd_Out2.Fields[7].AsFloat < dbgd_Out2.Fields[8].AsFloat then
    begin
     dbgd_Out2.Canvas.Font.Color := clRed;
     dbgd_Out2.Canvas.TextRect(Rect,Rect.Left+12,Rect.Top+3,Column.Field.Text);
    end;
  end;
end;

procedure TGE9104S0.chbx_DateClick(Sender: TObject);
begin
  dtp_ReqFrom.SetFocus;
end;

procedure TGE9104S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if ActiveControl is TDBGrid then exit;
    SelectNext(ActiveControl as TWinControl, True,True);
  end;

end;

procedure TGE9104S0.DBNavigator1BeforeAction(Sender: TObject;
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

procedure TGE9104S0.bbt_PreviewClick(Sender: TObject);
var i : Integer;
   IndexF,IndexA :String;
   ADOQuery9 : TADOQuery;
begin

     case rg_PrintOrder.ItemIndex of
   0 : begin
       IndexF := 'Order BY ACCT_CD,FRM_CLS,MTR_CD';
       case rg_PrintOrder2.ItemIndex of
       0 : IndexF := 'Order BY ACCT_CD,FRM_CLS,MTR_CD,MTR_NM_ENG';
       1 : IndexF := 'Order BY ACCT_CD,FRM_CLS,MTR_CD,MTR_NM_KOR';
       end;
   end;
   1 : begin
       IndexF := 'Order BY LINE_NO';
       case rg_PrintOrder2.ItemIndex of
       0 : IndexF := 'Order BY LINE_NO,MTR_NM_ENG';
       1 : IndexF := 'Order BY LINE_NO,MTR_NM_KOR';
       end
   end;
   2:  begin
       IndexF := 'Order BY DRUG_CLS';
       case rg_PrintOrder2.ItemIndex of
       0 : IndexF := 'Order BY DRUG_CLS,MTR_NM_ENG';
       1 : IndexF := 'Order BY DRUG_CLS,MTR_NM_KOR';
       end
   end;
   end;


  IndexA := 'J-'+ed_Dept.Text+'-'+ed_OutYr.Text+'-'+ed_OutSeq.Text;
  ADOQuery9 := TADOQuery.Create(Application);
  ADOQuery9.Connection := DM0.ADOConnection1;

  with ADOQuery9 do
  begin
     Active := False;
     SQL.Clear;
     SQL.Clear;                                                                     
     SQL.Add( ' Select A.DEPT_CD                             DEPT_CD,           '); 
     SQL.Add( '        A.YR                                  YR,                '); 
     SQL.Add( '        A.SEQ                                 SEQ,               '); 
     SQL.Add( '        A.LINE_NO                             LINE_NO,           '); 
     SQL.Add( '        A.ASSET_CLS                           ASSET_CLS,         '); 
     SQL.Add( '        A.MTR_CD                              MTR_CD,            '); 
     SQL.Add( '        A.MTR_SUBCD                           MTR_SUBCD,         '); 
     SQL.Add( '        A.QTY                                 OUT_QTY,           ');
     SQL.Add( '        A.DMG_QTY                             DMD_QTY,           ');
     SQL.Add( '        isnull(D.TOT_MONY,0)                  TOT_MONY,          '); 
     SQL.Add( '        '' ''                                 EQUIP_MGTNO,       '); 
     SQL.Add( '        isnull(D.MTR_CNT,0)                   MTR_CNT,           '); 
     SQL.Add( '        D.TOUT_DTE                            TOUT_DTE,          '); 
     SQL.Add( '        D.RECE_DEPT_CD                        RECE_DEPT_CD,      '); 
     SQL.Add( '        C.MTR_NM_KOR                          MTR_NM_KOR,        '); 
     SQL.Add( '        isnull(C.MTR_NM_ENG2,C.MTR_NM_KOR)    MTR_NM_ENG,        ');
     SQL.Add( '        C.FRM_CLS                             FRM_CLS,           '); 
     SQL.Add( '        C.DRUG_CLS                            DRUG_CLS,          '); 
     SQL.Add( '        C.SZ                                  SZ,                '); 
     SQL.Add( '        C.UNT                                 UNT,               '); 
     SQL.Add( '        C.ACCT_CD                             ACCT_CD,           '); 
     SQL.Add( '        '' ''                                 TOUT_END_CD,       '); 
     SQL.Add( '        convert(numeric(19,5),0)              AVE_PRC,           ');
     SQL.Add( '        convert(numeric(16,2),0)              Sum1,              ');
     SQL.Add( '        '' ''                                 StateFlag,         ');
     SQL.Add( '        '' ''                                 SelectCd,          '); 
     SQL.Add( '        isnull(B.STOCK_QTY,0)                 CURR_STCK_QTY,     ');
     SQL.Add( '        '''+IndexA+'''                        CaOutNo            ');
     SQL.Add( ' From GESOTDET A, GESSTMTT B, GEMTCDIT C, GESOTCMT D             ');
     SQL.Add( ' Where A.ASSET_CLS   = B.ASSET_CLS                               ');
     SQL.Add( '   And A.MTR_CD      = B.MTR_CD                                  ');
     SQL.Add( '   And A.MTR_SUBCD   = B.MTR_SUBCD                               ');
     SQL.Add( '   And A.ASSET_CLS   = C.ASSET_CLS                               ');
     SQL.Add( '   And A.MTR_CD      = C.MTR_CD                                  ');
     SQL.Add( '   And A.MTR_SUBCD   = C.MTR_SUBCD                               ');
     SQL.Add( '   And C.BUY_REQ_YN  = ''Y''                                     ');
     SQL.Add( '   And A.PRE_TOUT_CD = D.PRE_TOUT_CD                             ');
     SQL.Add( '   And A.DEPT_CD     = D.DEPT_CD                                 ');
     SQL.Add( '   And A.YR          = D.YR                                      '); 
     SQL.Add( '   And A.SEQ         = D.SEQ                                     '); 
     SQL.Add( '   And A.PRE_TOUT_CD = ''J''                                     '); 
     SQL.Add( '   And A.DEPT_CD     = '''+ed_Dept.Text+'''                      ');
     SQL.Add( '   And A.YR          = '''+ed_OutYr.Text+'''                     ');
     SQL.Add( '   And A.SEQ         = convert(integer, '''+ed_OutSeq.Text+''')  ');
     SQL.Add( '   And B.DTE         = (select Max(AA.DTE)                       ');
     SQL.Add( '                               from GESSTMTT AA                  ');
     SQL.Add( '                              Where AA.ASSET_CLS = A.ASSET_CLS   '); 
     SQL.Add( '                        And AA.MTR_CD    = A.MTR_CD              '); 
     SQL.Add( '                        And AA.MTR_SUBCD = A.MTR_SUBCD           ');
     SQL.Add( '                                And AA.DTE       <= D.TOUT_DTE ) ');	
     SQL.ADD(''+IndexF+'');
     Active := True;
     if RecordCount < 1 then
     begin
       MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
       exit;
     end;
   end;

   GE9104R0 := TGE9104R0.Create(Application);  // with 재고량
   GE9104R1 := TGE9104R1.Create(Application);  // without 재고량

   GE9104R0.QuickRep1.DataSet := ADOQuery9;
   if rg_PrintOrder.ItemIndex = 2 then
     GE9104R0.QRGroup1.Expression := 'GE9104S0.ADOQuery9.DRUG_CLS'
   else
     GE9104R0.QRGroup1.Expression := 'GE9104S0.ADOQuery9.SUB_D0C_NO';
     
   GE9104R1.QuickRep1.DataSet := ADOQuery9;
   if rg_PrintOrder.ItemIndex= 2 then
     GE9104R1.QRGroup1.Expression := 'GE9104S0.ADOQuery9.DRUG_CLS'
   else
     GE9104R1.QRGroup1.Expression := 'GE9104S0.ADOQuery9.SUB_D0C_NO';

   GE9104R0.QRL1.Caption := stx_ReceDeptNm2.Caption+'('+stx_ReceDept.Caption+')';
   GE9104R0.QRL2.Caption := stx_OutDept.Caption+'('+ed_Dept.Text+')';
   GE9104R1.QRL1.Caption := stx_ReceDeptNm2.Caption+'('+stx_ReceDept.Caption+')';
   GE9104R1.QRL2.Caption := stx_OutDept.Caption+'('+ed_Dept.Text+')';

    
   for i := 0 to (GE9104R0.ComponentCount - 1) do
      if (GE9104R0.Components[i] is TQRDBText) then
         TQRDBText(GE9104R0.Components[i]).DataSet := ADOQuery9;
   for i := 0 to (GE9104R1.ComponentCount - 1) do
      if (GE9104R1.Components[i] is TQRDBText) then
         TQRDBText(GE9104R1.Components[i]).DataSet := ADOQuery9;

   case rg_PrintOrder2.ItemIndex of
     0 : begin
           GE9104R0.QRDBT3.DataField := 'MTR_NM_ENG';
           GE9104R1.QRDBT3.DataField := 'MTR_NM_ENG';
         end;
     1 : begin
           GE9104R0.QRDBT3.DataField := 'MTR_NM_KOR';
           GE9104R1.QRDBT3.DataField := 'MTR_NM_KOR';
         end;
   end;

  if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
  begin
     GE9104R0.QuickRep1.PreviewModal; // 2 매
     GE9104R1.QuickRep1.PreviewModal;
  end
  else
  begin
     GE9104R0.QuickRep1.Print;
     GE9104R1.QuickRep1.Print;
  end;

   GE9104R0.Close;
   GE9104R1.Close;
end;

procedure TGE9104S0.ed_DeptExit(Sender: TObject);
begin
  stx_OutDept.Caption := GetDeptNm(ed_Dept.Text);

end;

procedure TGE9104S0.ed_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then stx_OutDept.Caption := GetDeptNm(ed_Dept.Text);
end;

procedure TGE9104S0.CDSet_1AfterDelete(DataSet: TDataSet);
begin
   bbt_Select2Click(bbt_Save);// stringgrid 초기화
end;

procedure TGE9104S0.BitBtn3Click(Sender: TObject);
begin
  Close;
end;

procedure TGE9104S0.bbt_AllPrintClick(Sender: TObject);
begin

  if not(rbt_ReqNo.Checked) and not(rbt_ReqDept.Checked) and not(chbx_Date.Checked) then
  begin
   MessageDlg('조회조건을 선택하십시요.!!', mtWarning, [mbOK],0);
   Exit;
  end;

  if stx_SendDept.Caption = '' then
  begin
    MessageDlg('불출부서를 입력하십시요!!', mtWarning, [mbOK],0);
    exit;
  end;

  ShowWait(7);
  Application.ProcessMessages;

  GE4102R0 := TGE4102R0.Create(Application);

  with GE4102R0 do
  begin
    with CDSet_PrintAll do
    begin
      Filtered := False;
      Filter := '';
      Active := False;
      Sql.Clear;
      Sql.Text := ' select A.DMD_CLS 	DMD_CLS, '+
	                '        A.DEPT_CD	DEPT_CD, '+
	                '        A.YR		YR,          '+
	                '        A.SEQ		SEQ,       '+
	                '        A.DMD_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||Convert(Varchar(05),A.SEQ) DMD_NO,'+
	                '        B.LINE_NO	LINE_NO, '+
	                '        B.DMD_QTY	DMD_QTY, '+
	                '        A.RECE_DEPT_CD	RECE_DEPT_CD, '+
	                '        A.DMD_DTE	DMD_DTE, '+
	                '        A.TOUT_END_CD	TOUT_END_CD,'+
	                '        B.ASSET_CLS	ASSET_CLS,'+
	                '        B.MTR_CD	MTR_CD,    '+
	                '        B.MTR_SUBCD	MTR_SUBCD,'+
	                '        C.MTR_NM_KOR	MTR_NM_KOR,'+
	                '        C.MTR_NM_ENG2	MTR_NM_ENG2,'+
	                '        C.SZ SZ,            '+
	                '        C.UNT	UNT          '+
	                ' from GEREQCMT A, GEREQDET B, GEMTCDIT C '+
	                ' Where A.DMD_CLS = B.DMD_CLS  '+
	                '  And  A.DEPT_CD = B.DEPT_CD  '+
	                '  And  A.YR      = B.YR       '+
	                '  And  A.SEQ     = B.SEQ      '+
	                '  And  B.ASSET_CLS = C.ASSET_CLS '+
	                '  And  B.MTR_CD    = C.MTR_CD    '+
	                '  And  B.MTR_SUBCD = C.MTR_SUBCD '+
	                '  And  A.TOUT_END_CD IS NULL     '+
                 '  And  A.PREORDER_YN  = ''Y''    '+
	                '  And  C.BUY_REQ_YN   = ''Y''    '+
	                '  And  A.RECE_DEPT_CD = '''+stx_SendDept.Caption+''''+
	                ' Order By DMD_NO,LINE_NO        ';
      Active := True;
      HideWait;
      if RecordCount < 1 then
      begin
        MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
        exit;
      end;
      if (rbt_ReqNo.Checked) then   // 청구번호
      begin
        Filter := 'DMD_CLS = ''E'
                + ''' And  DEPT_CD = ''' + combx_MgtDept.Text
                + ''' And  YR      = ''' + ed_ReqYr.Text
                + ''' And  SEQ  >= ' + trim(ned_ReqSeq.Text)    // between ~ and
                + ' And  SEQ  <=  99999';
      end
      else if (rbt_ReqDept.Checked) then  // 청구부서
      begin
        Filter := 'DEPT_CD = ''' + combx_ReceDept.Text+ ''''  ;
      end;

      if (chbx_Date.Checked) then // 청구일자
      begin
         if (Filter <> '') then Filter := Filter + ' And ';
         Filter :=  Filter + 'DMD_DTE >= ''' + DateToStr(dtp_ReqFrom.Date)
                + ''' And DMD_DTE <=  ''' + DateToStr(dtp_ReqTo.Date) +'''' ;
      end;
      Filtered := True;
//      HideWait;
      if RecordCount < 1 then
      begin
        MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
        exit;
      end;
    end; // with end

    if TBitBtn(Sender).Name = 'Bbt_PreviewAll' then
      QuickRep1.PreviewModal
    else
      QuickRep1.Print;
      Free;
  end; // with end

end;

procedure TGE9104S0.BitBtn9Click(Sender: TObject);
begin
  Close;
end;

procedure TGE9104S0.dtp_DteExit(Sender: TObject);
var
  TempMark : TBookMark;
begin
  MessageDlg('현재고량조회버튼을 클릭후 작업을 계속하십시요.!!', mtInformation, [mbOK],0);
end;

procedure TGE9104S0.sbt_SetCurrQtyClick(Sender: TObject);
begin
  SetCurrQty;
//  dtp_DteExit(dtp_Dte);
end;

procedure TGE9104S0.bbt_ReqPrintClick(Sender: TObject);
begin
  if GE9104S1 = nil then Application.CreateForm(TGE9104S1, GE9104S1)
  else BringWindowToTop(GE9104S1.Handle);
  GE9104S1.ed_MgtDept.Text := stx_SendDept.Caption ;
end;

end.


