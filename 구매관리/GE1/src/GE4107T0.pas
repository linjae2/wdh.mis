//--------------------------------------------------------------------------------//
//  Form Id     : GE4107S0
//  Description : 기타불출관리
//  Remark      : 물품코드조회 => 자산관리부재고원장과 조인해서 쿼리해옴.
//                불출의 종류 구분 조건:
//                 -> 물품에 대해 사용부서 재고원장테이블에 있는지 유무
//                      yes: 재고원장에 있다면 사용부서에서 재고를 관리하겠다는 의미이므로
//                          사용부서 재고원장테이블, 사용부서 일통계, 사용부서입고공통/명세테이블 UPDATE 함.)
//                         (주의) 사용부서 입고시 입고수량 =입고수량*사용부서 환산수량
//                      no :사용부서 재고원장에 없다면 자산관리부서테이블쪽만 UPDATE...
//               셋팅:
//               - 불출구분코드 : '2'로 셋팅(즉, 기타불출에 의한 불출인 경우)
//  Table       : 전표 번호,
//                이동평균단가,
//                자산관리부  불출 공통/명세,
//                자산관리부 재고원장,
//                자산관리부 일통계(32일자 UPDATE),
//                청구 공통/명세
//                전표테이블)회계),
//                불출전표(회계)
//                사용부서  입고 공통/명세, <- 사용부서에서 재고관리하는 경우
//                사용부서 재고원장,
//                사용부서 일통계(32일자 UPDATE),
//  DATE        : 1999, 4, 27
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE4107T0;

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
   Spin,
   DBSumLst,
   QRCTRLS,
   variants,
   ADODB;

type
   TGE4107S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      dbgd_ExtraOut: TDBGrid;
      Label12: TLabel;
      Label14: TLabel;
      Label15: TLabel;
      Label16: TLabel;
      Label17: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      BitBtn2: TBitBtn;
      bbt_Delete: TBitBtn;
      bbt_Save: TBitBtn;
      bbt_Close: TBitBtn;
      Panel2: TPanel;
      Label1: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      Label5: TLabel;
      dtp_Dte: TDateTimePicker;
      combx_ReceDept: TComboBox;
      stx_ReceDeptNm: TStaticText;
      Panel3: TPanel;
      Label24: TLabel;
      Label29: TLabel;
      Label31: TLabel;
      Label32: TLabel;
      stx_OutCls: TStaticText;
      ed_OutSeq: TEdit;
      ed_OutYr: TEdit;
      stx_OutDept: TStaticText;
      bbt_OutSearch: TBitBtn;
      DBNavigator1: TDBNavigator;
      stx_MtrCnt: TStaticText;
      Label2: TLabel;
      Combx_AsstCls: TComboBox;
      stx_AsstCls: TStaticText;
      DS_ExtraOut: TDataSource;
      sgd_Out: TStringGrid;
      bbt_Insert: TBitBtn;
      stx_Dept: TStaticText;
      pn_EquipNo: TPanel;
      Label23: TLabel;
      combx_EquipNo: TComboBox;
      stx_EquipNm: TStaticText;
      SpeedButton1: TSpeedButton;
      ed_Dept: TEdit;
      sbt_EquipQry: TSpeedButton;
      pn_EqNoQuery: TPanel;
      dg_EqNoQuery: TDBGrid;
      ed_EqNoQuery: TEdit;
      rg_EqNoQuery: TRadioGroup;
      bbt_EqNoSelect: TBitBtn;
      bbt_EqNoClose: TBitBtn;
      bbt_Query: TBitBtn;
      bbt_Print: TBitBtn;
      bbt_Preview: TBitBtn;
      rg_PrintOrder2: TRadioGroup;
      rg_PrintOrder: TRadioGroup;
      CDSet_ExtraOut: TADOQuery;
      CDSet_ExtraOutLINE_NO: TIntegerField;
      CDSet_ExtraOutASSET_CLS: TStringField;
      CDSet_ExtraOutMTR_CD: TStringField;
      CDSet_ExtraOutMTR_SUBCD: TStringField;
      CDSet_ExtraOutQTY: TFloatField;
      CDSet_ExtraOutEQUIP_MGTNO: TStringField;
      CDSet_ExtraOutMTR_CNT: TIntegerField;
      CDSet_ExtraOutTOUT_DTE: TStringField;
      CDSet_ExtraOutRECE_DEPT_CD: TStringField;
      CDSet_ExtraOutMTR_NM_KOR: TStringField;
      CDSet_ExtraOutSZ: TStringField;
      CDSet_ExtraOutUNT: TStringField;
      CDSet_ExtraOutACCT_CD: TStringField;
      CDSet_ExtraOutStateFlag: TStringField;
      CDSet_ExtraOutCURR_STCK_QTY: TFloatField;
      CDSet_ExtraOutMTR_NM_ENG: TStringField;
      CDSet_ExtraOutFRM_CLS: TStringField;
      CDSet_ExtraOutCaOutNo: TStringField;
      CDSet_ExtraOutDRUG_CLS: TStringField;
      CDSet_Cloned: TADOQuery;
      CDSet_MtrQry: TADOQuery;
      CDSet_MtrQry1: TADOQuery;
      CDSet_MtrQryASSET_CLS: TStringField;
      CDSet_MtrQryMTR_CD: TStringField;
      CDSet_MtrQryMTR_SUBCD: TStringField;
      CDSet_MtrQryACCT_CD: TStringField;
      CDSet_MtrQryVENDOR_CD: TStringField;
      CDSet_MtrQryMAKER_CD: TStringField;
      CDSet_MtrQryMTR_NM_KOR: TStringField;
      CDSet_MtrQrySZ: TStringField;
      CDSet_MtrQryUNT: TStringField;
      CDSet_MtrQryCURR_STCK_QTY: TFloatField;
      CDSet_MtrQry1ASSET_CLS: TStringField;
      CDSet_MtrQry1MTR_CD: TStringField;
      CDSet_MtrQry1MTR_SUBCD: TStringField;
      CDSet_MtrQry1ACCT_CD: TStringField;
      CDSet_MtrQry1VENDOR_CD: TStringField;
      CDSet_MtrQry1MAKER_CD: TStringField;
      CDSet_MtrQry1MTR_NM_KOR: TStringField;
      CDSet_MtrQry1SZ: TStringField;
      CDSet_MtrQry1UNT: TStringField;
      CDSet_MtrQry1CURR_STCK_QTY: TFloatField;
      CDSet_GetCurrQty: TADOQuery;
      CDSet_GetCurrQtyCURR_STCK_QTY: TFloatField;
      Memo1: TMemo;
      bbt_GWApprove: TBitBtn;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure combx_ReceDeptClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure Combx_AsstClsChange(Sender: TObject);
      procedure Combx_AsstClsClick(Sender: TObject);
      procedure combx_EquipNoClick(Sender: TObject);
      procedure combx_EquipNoKeyPress(Sender: TObject; var Key: Char);
      procedure dbgd_ExtraOutColExit(Sender: TObject);
      procedure dtp_DteChange(Sender: TObject);
      procedure bbt_OutSearchClick(Sender: TObject);
      procedure CDSet_ExtraOut_AfterOpen(DataSet: TDataSet);
      procedure bbt_CloseClick(Sender: TObject);
      procedure bbt_SaveClick(Sender: TObject);
      procedure bbt_InsertClick(Sender: TObject);
      procedure CDSet_ExtraOut_AfterEdit(DataSet: TDataSet);
      procedure CDSet_ExtraOut_BeforeInsert(DataSet: TDataSet);
      procedure combx_ReceDeptChange(Sender: TObject);
      procedure combx_EquipNoChange(Sender: TObject);
      procedure CDSet_ExtraOut_BeforeDelete(DataSet: TDataSet);
      procedure CDSet_ExtraOut_AfterDelete(DataSet: TDataSet);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure BitBtn2Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure dtp_DteEnter(Sender: TObject);
      procedure dbgd_ExtraOutKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButton1Click(Sender: TObject);
      procedure combx_ReceDeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormActivate(Sender: TObject);
      procedure ed_OutSeqKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed_DeptChange(Sender: TObject);
      procedure CDSet_ExtraOut_NewRecord(DataSet: TDataSet);
      procedure bbt_EqNoSelectClick(Sender: TObject);
      procedure bbt_QueryClick(Sender: TObject);
      procedure sbt_EquipQryClick(Sender: TObject);
      procedure ed_EqNoQueryKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dg_EqNoQueryDblClick(Sender: TObject);
      procedure bbt_EqNoCloseClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBNavigator1BeforeAction(Sender: TObject;
         Button: TNavigateBtn);
      procedure bbt_PreviewClick(Sender: TObject);
      procedure ed_DeptExit(Sender: TObject);
      procedure ed_DeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DS_ExtraOutStateChange(Sender: TObject);
      procedure CDSet_ExtraOut_backupBeforeCancel(DataSet: TDataSet);
      procedure dbgd_ExtraOutEnter(Sender: TObject);
      procedure CDSet_ExtraOutAfterPost(DataSet: TDataSet);
      procedure CDSet_ExtraOutBeforePost(DataSet: TDataSet);
   private
      { Private declarations }
      sAssetCls, sSubCd, sNewDte, sOldDte, OldToTMony: string; // insert시 생기는 공백을 채우기위한 변수선언
      iRecCount: Integer; // line_no 증가 위한 변수
      DateChangeTag: Integer; // 불출번호생성시에는 날짜 수정가능하지만, 일단생성되면 날짜변경 불가능 위한 태그

      ROW_CNT, TOUT_CLS, DEPT_CD, YR, SEQ, I_SLP_CLS, I_DEPT_CD, I_YR, RECE_DEPT_CD,
         TOUT_DTE, EQUIP_MGTNO, MTR_CNT, TOUT_CLS_CD, ID, USER_DATE,
         TOUT_NO, DTE: string;

      LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, QTY_MINUS,
         DMD_QTY, StateFlag, ACCT_CD: Variant;

      procedure VariantCreate(ROW_CNT: Integer);
      procedure StaticTextInit;
      procedure StringGridInit;
      function SetVariantData(DataSet: TADOQuery; ROW_CNT: Integer; SingleDelete: string): Boolean;

      function ReadyToGo(SingleDelete: string): Boolean; // true 그냥 Exit 했을때 if singleDelete = 'y' then 한줄 지우기
      function IsCodeValid: Boolean;
      function FlagClear1(DataSet: TDataSet; FlagField: string): Boolean;
      procedure dbgd_ExtraOut_Active_Procedure;
   public
      { Public declarations }
   end;

var
   GE4107S0: TGE4107S0;

implementation

uses DBT1,
   GE8206T0,
   GeFunc,
   DBT0,
   GEWait,
   GE8201T0,
   DBT2,
   ge1_t_03_c,
   GWFuncs,
   GE1107B0,
   GE1107B1;

{$R *.DFM}

//사용자가 입력한 코드가 유효한지 여부를 체크하는 함수

function TGE4107S0.IsCodeValid: Boolean;
begin
   Result := False;
   // 부서코드
   if combx_ReceDept.Text <> '' then
   begin
      if combx_ReceDept.Items.IndexOf(combx_ReceDept.Text) = -1 then
      begin
         ShowMessage('존재하지 않는 부서코드입니다. 확인후 다시 입력하세요!!');
         combx_ReceDept.SelectAll;
         combx_ReceDept.SetFocus;
         exit;
      end;
   end;
   Result := True;
end;

procedure TGE4107S0.StaticTextInit;
begin
   Combx_AsstCls.Text := '1';
   combx_ReceDept.Text := '';
   combx_EquipNo.Text := '';
   //    stx_AsstCls.Caption    := '';
   stx_ReceDeptNm.Caption := '';
   stx_EquipNm.Caption := '';
   stx_OutDept.Caption := '';
end;

procedure TGE4107S0.StringGridInit;
var
   i: Integer;
begin
   with sgd_Out, CDSet_ExtraOut do
   begin
      for i := 1 to (RowCount) do
      begin
         Cells[0, i] := '0';
      end;

      DisableControls;
      RowCount := CDSet_ExtraOut.RecordCount + 2;
      First;
      for i := 1 to (RecordCount) do
      begin
         if RecordCount = 0 then
         begin
            Cells[0, i] := '0';
         end
         else
         begin
            Cells[0, i] := FieldByName('QTY').Value;
         end;
         Next;
      end;
      EnableControls;
   end;
end;

procedure TGE4107S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   with DM0 do
   begin
      CDS153.Close;
   end;
   DM1.CDSet_Dept.Active := False;

   Action := caFree;
   GE4107S0 := nil;
end;

procedure TGE4107S0.VariantCreate(ROW_CNT: Integer);
begin
   LINE_NO := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
   ASSET_CLS := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
   MTR_CD := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
   MTR_SUBCD := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
   QTY := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
   QTY_MINUS := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
   DMD_QTY := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
   StateFlag := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
   ACCT_CD := VarArrayCreate([0, ROW_CNT - 1], VarOleStr); // 불출전표

end;

procedure TGE4107S0.combx_ReceDeptClick(Sender: TObject);
begin
   if combx_ReceDept.Text = '' then
      exit;

   with DM1 do
   begin
      CDSet_Eqal.Active := False;
      CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_ReceDept.Text;
      CDSet_Eqal.Active := True;
      stx_ReceDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
   end;
   dbgd_ExtraOut.SetFocus;
end;

procedure TGE4107S0.FormCreate(Sender: TObject);
begin
   ed_Dept.Text := s_DeptCd;
   ed_DeptExit(Sender);

   ShowWait(4);
   Application.ProcessMessages;

   dtp_Dte.Date := Date;
   sgd_Out.Cells[0, 0] := '처음불출수량';
   sgd_Out.Cells[1, 0] := '처음합계';
   DateChangeTag := 0;

   // 수신 부서
   with DM1.CDSet_Dept do
   begin
      if not (Active) then
         Open;
      First;
      while not EOF do
      begin
         combx_ReceDept.Items.Add(FieldbyName('DEPT_CD').AsString); // 수신 부서
         Next;
      end;
   end;

   HideWait;
end;

procedure TGE4107S0.Combx_AsstClsChange(Sender: TObject);
var
   TempMark: TBookMark;
begin
   if Combx_AsstCls.Text = '' then
      exit;
   case StrToInt(Combx_AsstCls.Text) of
      1: stx_AsstCls.Caption := '재고자산';
      2: stx_AsstCls.Caption := '유형자산';
      3: stx_AsstCls.Caption := '직접비용';
      4: stx_AsstCls.Caption := '부외자산';
   end;

   with CDSet_ExtraOut do
   begin
      if not (Active) then
         exit;

      TempMark := GetBookmark;
      First;
      DisableControls;

      while not EOF do
      begin
         Edit;
         if FieldByName('StateFlag').Value <> 'I' then
            FieldByName('StateFlag').Value := 'E';
         Next;
      end;
      EnableControls;
      GotoBookmark(TempMark);
      FreeBookmark(TempMark);
   end;
end;

procedure TGE4107S0.Combx_AsstClsClick(Sender: TObject);
begin
   Combx_AsstClsChange(Sender);
end;

procedure TGE4107S0.combx_EquipNoClick(Sender: TObject);
begin
   if trim(combx_EquipNo.Text) = '' then
      exit;
   with DM1.CDSet_CdQry do
   begin
      Active := False;
      DM1.CDSet_CdQry.Parameters.ParamByName('I_CODEGUBN').Value := '153';
      DM1.CDSet_CdQry.Parameters.ParamByName('I_CCD').Value := combx_EquipNo.Text;
      Active := True;
      stx_EquipNm.Caption := FieldByName('CODNAME').Value;
   end;

end;

procedure TGE4107S0.combx_EquipNoKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then
   begin
      combx_EquipNoClick(Sender);
      dbgd_ExtraOut.SetFocus;
   end;
end;

procedure TGE4107S0.dbgd_ExtraOutColExit(Sender: TObject);
var
   sAssetCls, sMtrCd, A_ASSET_CLS, A_MTR_CD, A_MTR_SUBCD, sCurrQty: string;
   i: Integer;
begin
   // tab을 누르면 물품코드로 조회 및 금액계산하는 루틴...
   if CDSet_ExtraOut.State = dsBrowse then
   begin
      if dbgd_ExtraOut.SelectedIndex = 7 then
      begin
         if not (CDSet_ExtraOut.EOF) then
            SendMessage(dbgd_ExtraOut.handle, WM_KEYDOWN, VK_HOME, 1)
         else
            Abort;
      end;
      exit;
   end;

   case dbgd_ExtraOut.SelectedIndex of
      0..1: // 입력한 자료의 Duplication을 방지/감지하는 Routine ....
         if Trim(CDSet_ExtraOut.FieldByName('MTR_CD').AsString) = '' then
         begin
            MessageDlg('물품코드를 입력하십시요.!!', mtWarning, [mbOK], 0);
            CDSet_ExtraOut.Cancel;
            exit;
         end
         else
         begin
            sAssetCls := Combx_AsstCls.Text;
            sMtrCd := CDSet_ExtraOut.FieldByName('MTR_CD').AsString;
            if CDSet_ExtraOut.FieldByName('MTR_SUBCD').AsString = '' then
               sSubCd := '01'
            else
               sSubCd := CDSet_ExtraOut.FieldByName('MTR_SUBCD').AsString;
            CDSet_ExtraOut.Edit;
            CDSet_ExtraOut.FieldByName('MTR_SUBCD').AsString := sSubCd;

            CDSet_Cloned.Clone(CDSet_ExtraOut); // 새로운 DataSet을 생성, 커서를 가짐.

            if CDSet_Cloned.Locate('ASSET_CLS;MTR_CD;MTR_SUBCD', VarArrayOf([sAssetCls, sMtrCd, sSubCd]), []) then
            begin
               MessageDlg('물품코드가 이미 존재합니다.!!', mtWarning, [mbOK], 0);
               CDSet_ExtraOut.Edit;
               CDSet_ExtraOut.Cancel;
               dbgd_ExtraOut.SelectedIndex := 0; // 커서의 위치를 맨앞으로 이동
               exit;
            end;
            // 물품코드를 입력시 오른쪽 칼럼에 조회결과를 보여준다.
            if (CDSet_ExtraOut.FieldByName('MTR_CD').AsString <> '') then // 물품코드필드 내용이 있는지 여부 체크..
            begin
               with CDSet_MtrQry do
               begin
                  Active := False;
                  SQL.Clear;
                  SQL.ADD('Select                                         ');
                  SQL.ADD('		A.ASSET_CLS ASSET_CLS,        	           ');
                  SQL.ADD('		A.MTR_CD MTR_CD,                           ');
                  SQL.ADD('		A.MTR_SUBCD MTR_SUBCD,                     ');
                  SQL.ADD('		A.ACCT_CD ACCT_CD,                         ');
                  SQL.ADD('		A.VENDOR_CD VENDOR_CD,                     ');
                  SQL.ADD('		A.MAKER_CD MAKER_CD,                       ');
                  SQL.ADD('		A.MTR_NM_KOR MTR_NM_KOR,                   ');
                  SQL.ADD('		A.SZ SZ,                                   ');
                  SQL.ADD('		A.UNT UNT,                                 ');
                  SQL.ADD('   	convert(numeric(12,2),B.B_M_STCK_QTY) CURR_STCK_QTY     ');
                  SQL.ADD('From 	GEMTCDIT A, GEMTSTDT B                   ');
                  SQL.ADD('Where A.ASSET_CLS = B.ASSET_CLS                ');
                  SQL.ADD(' And  A.MTR_CD    = B.MTR_CD                   ');
                  SQL.ADD(' And  A.MTR_SUBCD = B.MTR_SUBCD                ');
                  SQL.ADD(' And  A.ASSET_CLS = ''' + Combx_AsstCls.Text + ''' ');
                  SQL.ADD(' And  A.MTR_CD    = ''' + sMtrCd + '''           ');
                  SQL.ADD(' And  A.MTR_SUBCD = ''' + sSubCd + '''           ');
                  SQL.ADD(' And  A.BUY_REQ_YN= ''Y''                    ');
                  SQL.ADD(' And  A.MGT_DEPT  = ''' + ed_Dept.Text + '''   ');
                     //2004-09-30관리부서 관리물품만 가능하도록 수정
                  SQL.ADD(' And  B.DTE       =(select Max(AA.DTE)        ');
                  SQL.ADD('			              from GEMTSTDT AA       ');
                  SQL.ADD('		                Where AA.ASSET_CLS = A.ASSET_CLS  ');
                  SQL.ADD('   			              And AA.MTR_CD    = A.MTR_CD     ');
                  SQL.ADD('   			              And AA.MTR_SUBCD = A.MTR_SUBCD  ');
                  SQL.ADD('			                And AA.DTE   <= ''' + FormatDateTime('YYYY-MM-DD', dtp_Dte.date) +
                     ''' )');
                  Active := True;
               end;
               if CDSet_MtrQry.RecordCount < 1 then
               begin
                  with CDSet_MtrQry1 do
                  begin
                     Active := False;
                     SQL.Clear;
                     SQL.ADD(' select ASSET_CLS,MTR_CD,MTR_SUBCD,ACCT_CD,');
                     SQL.ADD('		VENDOR_CD,MAKER_CD,MTR_NM_KOR,SZ,UNT,   ');
                     SQL.ADD(' 	convert(numeric(12,2),0) CURR_STCK_QTY  ');
                     SQL.ADD(' from GEMTCDIT         ');
                     SQL.ADD('  Where BUY_REQ_YN   = ''Y'' ');
                     SQL.ADD('   And  ASSET_CLS = ''' + Combx_AsstCls.Text + ''' ');
                     SQL.ADD('   And  MTR_CD    = ''' + sMtrCd + '''   ');
                     SQL.ADD('   And  MTR_SUBCD = ''' + sSubCd + '''   ');
                     SQL.ADD('   And  MGT_DEPT  = ''' + ed_Dept.Text + '''   ');
                        //2004-09-30관리부서 관리물품만 가능하도록 수정
                     Active := True;
                  end;
                  if CDSet_MtrQry1.RecNo < 1 then
                  begin
                     MessageDlg('물품코드가 존재하지 않습니다. 물품코드를 확인후 입력하세요.!!', mtWarning, [mbOK], 0);
                     CDSet_ExtraOut.Cancel;
                     dbgd_ExtraOut.SelectedIndex := 0; // 커서의 위치를 맨앞으로 이동
                     exit;
                  end;
               end;
               CDSet_ExtraOut.Edit; //장

               if CDSet_MtrQry.RecordCount > 0 then
               begin
                  with CDSet_ExtraOut do
                  begin
                     FieldByName('MTR_NM_KOR').AsString   := CDSet_MtrQry.FieldByName('MTR_NM_KOR').value;
                     FieldByName('SZ').AsString           := CDSet_MtrQry.FieldByName('SZ').AsString;
                     FieldByName('UNT').AsString          := CDSet_MtrQry.FieldByName('UNT').AsString;
                     FieldByName('CURR_STCK_QTY').AsFloat := CDSet_MtrQry.FieldByName('CURR_STCK_QTY').AsFloat;
                     FieldByName('ACCT_CD').AsString      := CDSet_MtrQry.FieldByName('ACCT_CD').AsString;
                  end
               end
               else if CDSet_MtrQry1.RecordCount > 0 then
                  with CDSet_ExtraOut do
                  begin
                     FieldByName('MTR_NM_KOR').AsString  := CDSet_MtrQry1.FieldByName('MTR_NM_KOR').AsString;
                     FieldByName('SZ').AsString          := CDSet_MtrQry1.FieldByName('SZ').AsString;
                     FieldByName('UNT').AsString         := CDSet_MtrQry1.FieldByName('UNT').AsString;
                     FieldByName('CURR_STCK_QTY').AsFloat:= CDSet_MtrQry1.FieldByName('CURR_STCK_QTY').AsFloat;
                     FieldByName('ACCT_CD').AsString     := CDSet_MtrQry1.FieldByName('ACCT_CD').AsString;
                  end;
            end;
         end;
      //          end;
      6:
         if (CDSet_ExtraOut.FieldByName('QTY').AsFloat <> 0) then
         begin
            if CDSet_ExtraOut.FieldByName('StateFlag').AsString = 'I' then // 생성
               sCurrQty := '0'
            else
               sCurrQty := sgd_Out.Cells[0, CDSet_ExtraOut.RecNo];

            // 불출수량(처음) +현재고량 >= 변경된 수량 이어야함
            if StrToFloat(sCurrQty) + (CDSet_ExtraOut.FieldByName('CURR_STCK_QTY').AsFloat) <
               (CDSet_ExtraOut.FieldByName('QTY').AsFloat) then
            begin
               MessageDlg('불출수량이 현재고수량을 초과합니다. ' + #13 + #13 + ' 수량을 다시 입력하십시요.!!',
                  mtWarning, [mbOK], 0);
               dbgd_ExtraOut.SelectedField := CDSet_ExtraOut.FieldByName('QTY');
               CDSet_ExtraOut.FieldByName('QTY').AsFloat := 0;
            end
            else
            begin
               SendMessage(dbgd_ExtraOut.handle, WM_KEYDOWN, VK_DOWN, 1);
               SendMessage(dbgd_ExtraOut.handle, WM_KEYDOWN, VK_HOME, 1);
            end;
         end

         else
         begin
            MessageDlg('''' + '0' + '''' + ' 보다 큰 불출수량를 입력하세요.!!', mtWarning, [mbOK], 0);
            SendMessage(dbgd_ExtraOut.handle, WM_KEYDOWN, VK_End, 1); //장
            PostMessage(dbgd_ExtraOut.Handle, WM_KeyDown, Vk_Left, 0); //장
         end;
   end; // case ends....
end;

procedure TGE4107S0.dtp_DteChange(Sender: TObject);
var
   TempMark: TBookMark;
begin
   {불출일자가 변경되면 이동평균단가와 바뀐 날짜에 해당하는 현재고량이 변경된다.}
   sNewDte := FormatDateTime('YYYY-MM-DD', dtp_Dte.date);
   ed_OutYr.Text := Copy(FormatDateTime('YYYY-MM-DD', dtp_Dte.date), 1, 4);

   with CDSet_ExtraOut do
   begin
      if not Active then
         exit;
      if CDSet_ExtraOut.FieldByName('MTR_CD').AsString = '' then
         exit;
      Screen.Cursor := crHourGlass;
      TempMark := GetBookMark;
      First;
      DisableControls;
      while not CDSet_ExtraOut.EOF do
      begin
         //   특정시점의 현재고량 조회
         with CDSet_GetCurrQty do
         begin
            Active := False;
            SQL.Clear;
            SQL.ADD('Select convert(numeric(12,2), isnull(A.B_M_STCK_QTY,0)) CURR_STCK_QTY    ');
            SQL.ADD('From  GEMTSTDT A                                          ');
            SQL.ADD('Where A.ASSET_CLS = ''' + CDSet_ExtraOut.FieldByName('ASSET_CLS').AsString + '''');
            SQL.ADD('  And A.MTR_CD    = ''' + CDSet_ExtraOut.FieldByName('MTR_CD').AsString + '''   ');
            SQL.ADD('  And A.MTR_SUBCD = ''' + CDSet_ExtraOut.FieldByName('MTR_SUBCD').AsString + '''');
            SQL.ADD('  And A.DTE       = (select Max(AA.DTE)                   ');
            SQL.ADD('			from GEMTSTDT AA                  ');
            SQL.ADD('		       Where AA.ASSET_CLS= A.ASSET_CLS ');
            SQL.ADD('   			   And AA.MTR_CD   = A.MTR_CD    ');
            SQL.ADD('   			   And AA.MTR_SUBCD= A.MTR_SUBCD ');
            SQL.ADD('		    	   And AA.DTE    <= ''' + FormatDateTime('YYYY-MM-DD', dtp_Dte.date) + ''') ');
            Active := True;
         end;

         CDSet_ExtraOut.Edit;
         CDSet_ExtraOut.FieldByName('CURR_STCK_QTY').AsFloat := CDSet_GetCurrQty.FieldByName('CURR_STCK_QTY').AsFloat;
            // 현재고량
         CDSet_ExtraOut.Next;
      end;
      GotoBookmark(TempMark);
      FreeBookmark(TempMark);
      Screen.Cursor := crdefault;
      CDSet_ExtraOut.First;
      CDSet_ExtraOut.EnableControls;
   end;
end;

procedure TGE4107S0.bbt_OutSearchClick(Sender: TObject);
begin
   DateChangeTag := 0; // 출고번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.

   with CDSet_ExtraOut do
   begin
      Active := False;
      SQL.Clear;
      SQL.ADD('Select A.LINE_NO LINE_NO,          			');
      SQL.ADD('		A.ASSET_CLS ASSET_CLS,        			');
      SQL.ADD('		A.MTR_CD MTR_CD,              			');
      SQL.ADD('		A.MTR_SUBCD MTR_SUBCD,        			');
      SQL.ADD('		A.QTY QTY,                    			');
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
      SQL.ADD('		'' '' StateFlag,                 		');
      SQL.ADD('  	isnull(B.B_M_STCK_QTY,0) CURR_STCK_QTY		');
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
      SQL.ADD('   and D.SUB_DOC_NO is  null                     ');
      SQL.ADD('  And B.DTE      = (select Max(AA.DTE)	');
      SQL.ADD('			               from GEMTSTDT AA		');
      SQL.ADD('		                 Where AA.ASSET_CLS = A.ASSET_CLS	');
      SQL.ADD('   			             And AA.MTR_CD    = A.MTR_CD		');
      SQL.ADD('   			             And AA.MTR_SUBCD = A.MTR_SUBCD	');
      SQL.ADD('			               And AA.DTE       <= D.TOUT_DTE )	');

      SQLWriter(CDSet_ExtraOut);

      Open;

      iRecCount := 0;
      DateChangeTag := 1; // 불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.

      if (CDSet_ExtraOut.RecordCount < 1) and (TBitBtn(Sender).Name = 'bbt_OutSearch') then
      begin //조회된 데이터가 없을때
         Close;
         SQL.Clear;
         SQL.ADD(' select	A.LINE_NO LINE_NO,        ');
         SQL.ADD('		A.ASSET_CLS ASSET_CLS,        ');
         SQL.ADD('		A.MTR_CD MTR_CD,              ');
         SQL.ADD('		A.MTR_SUBCD MTR_SUBCD,        ');
         SQL.ADD('		isnull(A.QTY,0) QTY,          ');
         SQL.ADD('		B.RECE_DEPT_CD RECE_DEPT_CD,  ');
         SQL.ADD('		B.TOUT_DTE TOUT_DTE,          ');
         SQL.ADD('		isnull(B.MTR_CNT,0) MTR_CNT,  ');
         SQL.ADD('		B.EQUIP_MGTNO EQUIP_MGTNO,    ');
         SQL.ADD('		C.MTR_NM_KOR MTR_NM_KOR,      ');
         SQL.ADD('		C.MTR_NM_ENG2 MTR_NM_ENG,     ');
         SQL.ADD('		C.FRM_CLS FRM_CLS,            ');
         SQL.ADD('		C.DRUG_CLS DRUG_CLS,          ');
         SQL.ADD('		C.SZ SZ,                      ');
         SQL.ADD('		C.UNT UNT,                    ');
         SQL.ADD('		C.ACCT_CD ACCT_CD,            ');
         SQL.ADD('		convert(numeric(12,2),0) CURR_STCK_QTY,        ');
         SQL.ADD('		'' '' StateFlag               ');
         SQL.ADD(' from GEMDPODT A, GEMDPOCT B, GEMTCDIT C   ');
         SQL.ADD('  Where A.TOUT_CLS = B.TOUT_CLS           ');
         SQL.ADD('   And  A.DEPT_CD  = B.DEPT_CD            ');
         SQL.ADD('   And  A.YR       = B.YR                 ');
         SQL.ADD('   And  A.SEQ      = B.SEQ                ');
         SQL.ADD('   And  A.ASSET_CLS = C.ASSET_CLS         ');
         SQL.ADD('   And  A.MTR_CD    = C.MTR_CD            ');
         SQL.ADD('   And  A.MTR_SUBCD = C.MTR_SUBCD         ');
         SQL.ADD('   And  A.TOUT_CLS = ''B''                ');
         SQL.ADD('   And  A.DEPT_CD  = ''' + ed_Dept.Text + ''' ');
         SQL.ADD('   And  A.YR       = ''' + ed_OutYr.Text + '''');
         SQL.ADD('   and  B.SUB_DOC_NO is  null                     ');
         SQL.ADD('   And  A.SEQ  = convert(integer, ''' + ed_OutSeq.Text + ''')');

         SQLWriter(CDSet_ExtraOut);

         Open;
         if CDSet_ExtraOut.RecordCount < 1 then
         begin
            MessageDlg('자료가 없습니다!!', mtInformation, [mbOK], 0);
            DateChangeTag := 0; // 불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
            StaticTextInit;
            ed_OutSeq.SelectAll;
            ed_OutSeq.SetFocus;
         end;
      end; // if end

      if FieldbyName('ASSET_CLS').AsString = '' then
         Combx_AsstCls.Text := '1'
      else
         Combx_AsstCls.Text := FieldbyName('ASSET_CLS').AsString;
      Combx_AsstClsChange(Sender);
      combx_EquipNo.Text := FieldByName('EQUIP_MGTNO').AsString;
      combx_EquipNoClick(Sender);
      combx_ReceDept.Text := FieldByName('RECE_DEPT_CD').AsString;
      combx_ReceDeptClick(Sender);
      stx_OutDept.Caption := GetDeptNm(ed_Dept.Text);
   end;

   dtp_DteChange(Sender); // 이동평균단가 셋팅을 위하여....
   StringGridInit;
   //장   FlagClear1(CDSet_ExtraOut, 'StateFlag'); // 이동평균단가셋팅작업때문에 생긴 'E'를 제거하는 루틴.
   FlagClear(CDSet_ExtraOut, 'StateFlag'); // 이동평균단가셋팅작업때문에 생긴 'E'를 제거하는 루틴.

   // Sequence 수정 (JJY)
   if CDSet_ExtraOut.RecordCount > 0 then
   begin
      CDSet_ExtraOut.DisableControls;
      CDSet_ExtraOut.Last;
      iRecCount := CDSet_ExtraOut.FieldByName('LINE_NO').Value;
      CDSet_ExtraOut.EnableControls;
   end;
end;

procedure TGE4107S0.CDSet_ExtraOut_AfterOpen(DataSet: TDataSet);
begin
   if (CDSet_ExtraOut.RecordCount <= 0) then
      exit;
   if CDSet_ExtraOut.FieldByName('TOUT_DTE').AsString <> '' then // 처음에 date 를 가져올때...
      dtp_Dte.Date := StrToDate(CDSet_ExtraOut.FieldByName('TOUT_DTE').AsString);
   sOldDte := FormatDateTime('YYYY-MM-DD', dtp_Dte.date); // 요구날짜의 변경유무를 확인하기위해 먼저 변수에 넣어둠.
end;

procedure TGE4107S0.bbt_CloseClick(Sender: TObject);
begin
   close;
end;

function TGE4107S0.SetVariantData(DataSet: TADOQuery; ROW_CNT: Integer; SingleDelete: string): Boolean;
var
   i, j: Integer;
begin
   with DataSet do
   begin
      if SingleDelete = 'N' then
         First;
      i := 0;
      for j := 0 to RecordCount - 1 do
      begin
         LINE_NO[i] := FieldByName('LINE_NO').AsString;
         ASSET_CLS[i] := Combx_AsstCls.Text;
         MTR_CD[i] := FieldByName('MTR_CD').AsString;
         MTR_SUBCD[i] := FieldByName('MTR_SUBCD').AsString;
         DMD_QTY[i] := '0';

         if (FieldByName('QTY').AsFloat = 0) then
         begin
            MessageDlg('''' + '0' + '''' + ' 이 아닌 불출수량을 입력하세요.!!', mtWarning, [mbOK], 0);
            Result := False;
            exit;
         end;
         if CDSet_ExtraOut.FieldByName('StateFlag').AsString <> 'I' then //수정일경우
         begin
            { 불출수량 수정여부 체크....(불출수량-처음불출수량 <>= 0 ?? }
            if (FieldByName('QTY').AsFloat - StrToFloat(sgd_Out.Cells[0, i + 1])) = 0 then // 수정이 안된경우..
            begin
               QTY[i] := FieldByName('QTY').AsString;
               QTY_MINUS[i] := '0';
            end
            else // 불출 수량이 수정이 된경우
            begin
               QTY_MINUS[i] := FloatToStr(FieldByName('QTY').AsFloat - StrToFloat(sgd_Out.Cells[0, i + 1]));
               QTY[i] := FloatToStr(StrToFloat(QTY_MINUS[i]) + StrToFloat(sgd_Out.Cells[0, i + 1]));
            end;

         end
         else
         begin // 추가일경우
            { 불출수량 수정여부 체크....(불출수량-처음불출수량 <>= 0 ?? }
            if (FieldByName('QTY').AsFloat = 0) then // 수정이 안된경우..
            begin
               QTY[i] := FieldByName('QTY').AsString;
               QTY_MINUS[i] := '0';
            end
            else // 불출 수량이 수정이 된경우
            begin
               QTY_MINUS[i] := FloatToStr(FieldByName('QTY').AsFloat);
               QTY[i] := FloatToStr(StrToFloat(QTY_MINUS[i]));
            end;

         end;

         StateFlag[i] := FieldByName('StateFlag').AsString;
         ACCT_CD[i] := FieldByName('ACCT_CD').AsString;

         if singleDelete = 'N' then
         begin
            Next;
         end
         else
         begin
            Result := True;
            exit;
         end;
         inc(i);
      end;
      Result := True;
   end;
end;

function TGE4107S0.ReadyToGo(SingleDelete: string): Boolean;
   // true 그냥 Exit 했을때 if singleDelete = 'y' then 한줄 지우기
var // else 입고지시번호 홀랑 지우기
   YNum: Integer;
begin
   Result := True;

   with CDSet_ExtraOut do
   begin
      if RecordCount = 0 then
      begin
         MessageDlg('불출할 물품을 입력하십시요.!!', mtWarning, [mbOK], 0);
         Cancel;
         exit;
      end;
      if SingleDelete <> 'Y' then // 불출번호삭제 및  SEQ 생성 , 수정
      begin
         First;
         ROW_CNT := stx_MtrCnt.Caption; // 물품건수와 동일함.(즉, 선택된 물품의 갯수= row_cnt)
      end
      else
         ROW_CNT := '1'; // singleDelete인 경우

      if (ROW_CNT = '0') or (ROW_CNT = ' ') then
      begin
         MessageDlg('불출할 물품을 입력하십시요.!!', mtWarning, [mbOK], 0);
         exit;
      end;

      TOUT_CLS := 'B';
      DEPT_CD := ed_Dept.Text;
      YR := ed_OutYr.Text;
      I_SLP_CLS := TOUT_CLS;
      I_DEPT_CD := DEPT_CD;
      I_YR := YR;
      SEQ := ed_OutSeq.Text;

      VariantCreate(StrToInt(ROW_CNT));

      DTE := FormatDateTime('YYYY-MM-DD', dtp_Dte.date);
      RECE_DEPT_CD := combx_ReceDept.Text;
      TOUT_DTE := DTE;
      EQUIP_MGTNO := combx_EquipNo.Text;
      MTR_CNT := stx_MtrCnt.Caption;
      TOUT_CLS_CD := '2'; // 기타불출에 의한 경우
      ID := s_UserId;
      USER_DATE := FormatDateTime('YYYY-MM-DD', dtp_Dte.date);

      TOUT_NO := TOUT_CLS + ConCatDept(DEPT_CD) + YR + SEQ; // 불출전표 <--  singleline Delete하기 위한 것
      if not (SetVariantData(CDSet_ExtraOut, StrToInt(ROW_CNT), SingleDelete)) then
         exit;
   end; // with cdset end...
   Result := False;
end;

procedure TGE4107S0.bbt_SaveClick(Sender: TObject);
var
   rv: integer;
begin
     if EndDayCheck(EndDay(ed_Dept.Text, FormatDateTime('YYYY-MM-DD', dtp_Dte.date)), dtp_Dte.Date) then
        Exit; // 마감일 채크

     if not (CDSet_ExtraOut.Active) then
        Exit;

     if Combx_AsstCls.Text = '' then begin
        MessageDlg('자산구분을 입력하십시요.!!', mtWarning, [mbOK], 0);
        Combx_AsstCls.SelectAll;
        Combx_AsstCls.SetFocus;
        Exit;
     end;

     if combx_ReceDept.Text = '' then begin
        MessageDlg('수신부서를 입력하십시요.!!', mtWarning, [mbOK], 0);
        combx_ReceDept.SelectAll;
        combx_ReceDept.SetFocus;
        Exit;
     end;
     

     if not (IsCodeValid) then
        Exit; // 부서 코드유효여부 체크 루틴

     //저장시 번호관리테이블과 불출공통에 저장안되고 명세 테이블에만
     // 저장되던오류 해결위해 주석처리함 2004.10.19(강대인)
     //dbgd_ExtraOutColExit(Sender);
     if ReadyToGo('N') then
        Exit;

     //2005-01-28
     rv := crtGEMTINIT(Copy(TOUT_DTE, 1, 7), DEPT_CD);
     if rv <> 1 then begin
        MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK], 0);
        Exit;
     end;

     // 기존 SEQ 수정, 삭제, 업데이트...
     if Trim(ed_OutSeq.Text) <> '' then begin
        ShowWait(2);
        Application.ProcessMessages;
        // 부서청구건을 불출하는 화면이 아닌경우.
        // GW_STEP, GW_DOCID는 구분자 A값과 함수호출부분 추적을 위한값을 DOCID에 넣어준다.
        rv := ge1_t_03_028(ROW_CNT, '', '', '', '', TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, '',
                           TOUT_DTE, EQUIP_MGTNO, MTR_CNT, TOUT_CLS_CD,
                           ID, USER_DATE, TOUT_NO, '0', 'GE4107S0.bbt_Save',
                           LINE_NO,
                           ASSET_CLS, MTR_CD, MTR_SUBCD, QTY,
                           QTY_MINUS, DMD_QTY, StateFlag, ACCT_CD);
        HideWait;
        if rv <= 0 then begin
           MessageDlg('에러가 발생했습니다.!!(수정)', mtError, [mbOK], 0);
           Exit;
        end;
     end

     else begin // 새로생성되는 SEQ....
          ShowWait(2);
          Application.ProcessMessages;
          // 부서청구건을 불출하는 화면이 아닌경우.
          // GW_STEP, GW_DOCID는 구분자 A값과 함수호출부분 추적을 위한값을 DOCID에 넣어준다.
          rv := ge1_t_03_027(ROW_CNT, '', '', '', '', TOUT_CLS, DEPT_CD, YR, I_SLP_CLS,
                             I_DEPT_CD, I_YR, RECE_DEPT_CD, '',
                             TOUT_DTE, EQUIP_MGTNO, MTR_CNT, TOUT_CLS_CD, ID, USER_DATE, '0', 'GE4107S0.bbt_Save',
                             LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
                             QTY, DMD_QTY, StateFlag, ACCT_CD);
          HideWait;
          if rv <= 0 then begin
             MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK], 0);
             Exit;
          end;

          ed_OutSeq.Text := inttostr(rv); // 새로운 Seq 부여
     end;

     MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
     
     bbt_OutSearchClick(Sender);
end;

procedure TGE4107S0.bbt_InsertClick(Sender: TObject);
begin
   StaticTextInit;

   ed_OutSeq.Text := '';
   //bbt_OutSearchClick(Sender);

   stx_OutDept.Caption := GetDeptNm(ed_Dept.Text);
   stx_MtrCnt.Caption := '0';

   DateChangeTag := 0; // 불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
   dtp_Dte.Enabled := True;

   if CDSet_ExtraOUt.Active = false then
      dbgd_ExtraOut_Active_Procedure;

   //CDSet_ExtraOut.Insert;
   //dbgd_ExtraOut.Fields[8].Text := 'I';

   // 신규일때 LineNo 초기화 (JJY)
   iRecCount := 0;
   //dbgd_ExtraOutEnter(Sender);
   bbt_OutSearchClick(Sender);
   //dbgd_ExtraOut_Active_Procedure;

   CDSet_ExtraOut.Append;
   dbgd_ExtraOut.Fields[8].Text := 'I';

   dbgd_ExtraOut.SelectedIndex := 0;
   dbgd_ExtraOut.SetFocus;
end;

procedure TGE4107S0.CDSet_ExtraOut_AfterEdit(DataSet: TDataSet);
begin
   with CDSet_ExtraOut do
   begin
      if FieldByName('StateFlag').Value <> 'I' then
         FieldByName('StateFlag').Value := 'E';
   end;

end;

procedure TGE4107S0.CDSet_ExtraOut_BeforeInsert(DataSet: TDataSet);
begin
   if CDSet_ExtraOut.RecordCount <= 0 then // null 이 들어가는 것 방지
      ed_OutSeq.Text := '';

   if ed_OutSeq.Text <> '' then
   begin { Query 후 line 추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 1 }
      CDSet_ExtraOut.First;
      sAssetCls := Combx_AsstCls.Text;
   end
   else { Query 하지 않고 막바로 추가 버튼 클릭하여 SEQ 생성할때... 루틴 1' }
   begin
      CDSet_ExtraOut.First;
      sAssetCls := Combx_AsstCls.Text;
   end;
   sOldDte := DateToStr(dtp_Dte.Date); { 요구날짜의 변경유무를 확인하기위해 먼저 변수에 넣어둠. }
   //Home키가 눌린 것처럼 message를 보낸다.
   SendMessage(dbgd_ExtraOut.Handle, WM_KEYDOWN, VK_HOME, 1);
end;

procedure TGE4107S0.combx_ReceDeptChange(Sender: TObject);
begin
   if not CDSet_ExtraOut.Active then
      Exit;

   with CDSet_ExtraOut do
   begin
      //    DisableControls;
      First;
      while not EOF do
      begin
         Edit;
         if FieldByName('StateFlag').Value <> 'I' then
            FieldByName('StateFlag').Value := 'E';
         Next;
      end;
      //    EnableControls;
   end;
end;

procedure TGE4107S0.combx_EquipNoChange(Sender: TObject);
var
   TempMark: TBookMark;
begin
   with CDSet_ExtraOut do
   begin
      if not (Active) then
         exit;
      TempMark := GetBookmark;
      First;
      DisableControls;
      while not EOF do
      begin
         Edit;
         if FieldByName('StateFlag').Value <> 'I' then
            FieldByName('StateFlag').Value := 'E';
         Next;
      end;
      EnableControls;
      GotoBookmark(TempMark);
      FreeBookmark(TempMark);
   end;
end;

procedure TGE4107S0.CDSet_ExtraOut_BeforeDelete(DataSet: TDataSet);
var
   rv: longint;
begin
   if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(Date)), dtp_Dte.Date) then
      Abort; // 마감일 채크

   if CDSet_ExtraOut.FieldByName('StateFlag').AsString = 'I' then
      Exit; //행추가한것은 그냥 디비삭제 없이 그리드만 Delete하면 된다. 2004-07-08

   if MessageDlg('물품코드 ' + '''' + dbgd_ExtraOut.Fields[0].Text + '''' + ' 의 불출을 취소하시겠습니까?', mtWarning,
      [mbYES, mbNO], 0) = mrYes then
   begin
      ReadyToGo('Y'); // singleline Delete 임을 나타내는 flag(-'Y')표시
      rv := ge1_t_03_029(ROW_CNT, '', '', '', '', TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, '',
         TOUT_DTE, EQUIP_MGTNO, MTR_CNT, TOUT_CLS_CD,
         ID, USER_DATE, TOUT_NO, LINE_NO,
         ASSET_CLS, MTR_CD, MTR_SUBCD, QTY,
         QTY_MINUS, DMD_QTY, StateFlag, ACCT_CD);
      if rv <= 0 then
      begin
         MessageDlg('삭제중 에러가 발생했습니다.!!', mtError, [mbOK], 0);
         Abort;
      end
      else
      begin
         MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
         // 다시 조회 (JJY)
         bbt_OutSearchClick(nil);
      end;
   end
   else
      abort;
end;

procedure TGE4107S0.CDSet_ExtraOut_AfterDelete(DataSet: TDataSet);
begin
   StringGridInit;
end;

procedure TGE4107S0.bbt_DeleteClick(Sender: TObject);
var
   rv: Integer;
begin

   if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(Date)), dtp_Dte.Date) then
      exit; // 마감일 채크
   if (Trim(ed_OutSeq.Text) = '') or (ed_Dept.Text = '') then
   begin
      MessageDlg('삭제할 불출번호를 입력하십시요.!!', mtWarning, [mbOK], 0);
      exit;
   end;
   if CDSet_ExtraOut.RecordCount = 0 then
      Exit;

   ReadyToGo('N'); // 불출지시번호를 삭제함을 나타내는 flag(-'N')표시

   //삭제여부를 재확인한다.
   if MessageDlg('불출번호를 정말로 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      //라인별삭제루틴으로 변경되는것을 막기위해 주석처리함 2004.10.19(강대인)
      //CDSet_ExtraOut.Delete;
      rv := ge1_t_03_030(ROW_CNT, '', '', '', '', TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, '',
         TOUT_DTE, EQUIP_MGTNO, MTR_CNT, TOUT_CLS_CD,
         ID, USER_DATE, TOUT_NO, LINE_NO,
         ASSET_CLS, MTR_CD, MTR_SUBCD, QTY,
         QTY_MINUS, DMD_QTY, StateFlag, ACCT_CD);
      if rv <= 0 then
         MessageDlg('삭제중 에러가 발생했습니다.!!', mtError, [mbOK], 0)
      else
      begin
         MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
         StringGridInit;
         DateChangeTag := 0; // 입고번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
         dtp_Dte.Enabled := True;
         ed_OutSeq.Text := '';
         // 다시 조회 (JJY)
         bbt_OutSearchClick(Sender);
      end;
   end;
end;

procedure TGE4107S0.BitBtn2Click(Sender: TObject);
begin
   if CDSet_ExtraOut.State in [DsInsert, DsEdit] then
      CDSet_ExtraOut.Cancel;
   if (GE8201S0 = nil) then
      Application.CreateForm(TGE8201S0, GE8201S0)
   else
      BringWindowToTop(GE8201S0.Handle);
   GE8201S0.hCallForm := Self.Handle;
end;

procedure TGE4107S0.FormShow(Sender: TObject);
begin
   // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
 //  ed_Dept.Text := GetDept(' ');

   if s_UserID = 'BE' then // 의공학과인 경우만 장비번호를 보여준다.
      pn_EquipNo.Visible := True
   else
      pn_EquipNo.Visible := False;
   ed_OutYr.Text := Copy(DateToStr(dtp_Dte.Date), 1, 4);
end;

procedure TGE4107S0.dtp_DteEnter(Sender: TObject);
begin
   //  불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
   dtp_Dte.Enabled := not (DateChangeTag = 1); //
end;

procedure TGE4107S0.dbgd_ExtraOutKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = VK_ESCAPE then
      CDSet_ExtraOut.Cancel;
   if key = VK_RETURN then
      SendMessage(dbgd_ExtraOut.handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGE4107S0.SpeedButton1Click(Sender: TObject);
begin
   Application.CreateForm(TGE8206S0, GE8206S0);
   GE8206S0.ShowModal;
   combx_ReceDept.Text := sDeptCd;
   stx_ReceDeptNm.Caption := sDeptNm;
end;

procedure TGE4107S0.combx_ReceDeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = VK_RETURN then
   begin
      combx_ReceDeptClick(Sender);
      if ed_Dept.Text <> '' then
      begin
         dbgd_ExtraOut_Active_Procedure;
         dbgd_ExtraOut.SelectedIndex := 0;
         dbgd_ExtraOut.SetFocus
      end;
   end;
end;

procedure TGE4107S0.FormActivate(Sender: TObject);
var
   i, nPos: Integer;
   sSubCD, sAsset, sCD: string;
begin
   if (GE8206S0 <> nil) then
   begin
      combx_ReceDept.Text := sDeptCd;
      stx_ReceDeptNm.Caption := sDeptNm;
   end;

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

   if (GE8201S0 = nil) or (Self.Handle <> GE8201S0.hCallForm) then
      Exit;

   for i := 0 to (GE8201S0.slMarkItem.Count - 1) do
   begin // 담아온 내용을 수행
      sSubCD := GE8201S0.slMarkItem.Strings[i]; // 자산구분을 가져온다.
      nPos := Pos(':', sSubCD);
      sAsset := Copy(sSubCD, 1, (nPos - 1));
      Delete(sSubCD, 1, nPos);

      nPos := Pos(':', sSubCD); // 물품코드 7자리
      sCD := Copy(sSubCD, 1, (nPos - 1));
      Delete(sSubcd, 1, nPos);
      // 0:0:0 이므로 나머지는 자동으로 부코드로 들어간다.

      with CDSet_ExtraOut do
      begin
         //Append;
         Edit;
         FieldByName('ASSET_CLS').AsString := sAsset;
         FieldByName('MTR_CD').AsString := sCD;
         FieldByName('MTR_SUBCD').AsString := sSubCD;
         dbgd_ExtraOutColExit(dbgd_ExtraOut);
         if (State = dsInsert) then
            Post;
      end;
   end;
end;

procedure TGE4107S0.ed_OutSeqKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      bbt_OutSearchClick(bbt_OutSearch);
end;

procedure TGE4107S0.ed_DeptChange(Sender: TObject);
begin

   if ed_Dept.Text = 'BE' then
      pn_EquipNo.Visible := True
   else
      pn_EquipNo.Visible := False;

end;

procedure TGE4107S0.CDSet_ExtraOut_NewRecord(DataSet: TDataSet);
begin
   with CDSet_ExtraOut do
   begin
      {추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 2 }
      if ed_OutSeq.Text <> '' then
      begin
         FieldByName('ASSET_CLS').Value := Combx_AsstCls.Text;
      end
      else {SEQ를 신규로 생성하는 경우.}
      begin
         FieldByName('ASSET_CLS').Value := Combx_AsstCls.Text;
      end;
      FieldByName('StateFlag').Value := 'I'; // insert 될때 Flag 을 삽입...

      // LineNo 수정 JJY
      inc(iRecCount);
      FieldByName('LINE_NO').Value := iRecCount;
   end;
end;

procedure TGE4107S0.bbt_EqNoSelectClick(Sender: TObject);
begin
   combx_EquipNo.Text := dg_EqNoQuery.Fields[0].Value;
   stx_EquipNm.Caption := dg_EqNoQuery.Fields[1].Value;
   pn_EqNoQuery.Visible := False;

end;

procedure TGE4107S0.bbt_QueryClick(Sender: TObject);
begin

   with DM1 do
      case rg_EqNoQuery.ItemIndex of
         0: // 코드(번호)로 조회
            begin
               CDSet_CdQry.Active := False;
               CDSet_CdQry.Parameters.ParamByName('I_CODEGUBN').value := '153'; // 고정자산 관리번호
               CDSet_CdQry.Parameters.ParamByName('I_CCD').value := ed_EqNoQuery.Text;
               dg_EqNoQuery.DataSource := DS_CdQry;
               CDSet_CdQry.Active := True;
               if CDSet_CdQry.RecordCount < 1 then
               begin
                  MessageDlg('자료가 없습니다.', mtInformation, [mbOK], 0);
                  exit;
               end;
            end;
         1: // 코드명 으로 조회
            begin
               CDSet_CdNmQry.Active := False;
               CDSet_CdNmQry.Parameters.ParamByName('I_CODEGUBN').value := '153'; // 고정자산 관리번호
               CDSet_CdNmQry.Parameters.ParamByName('I_CODNAME').value := '%' + ed_EqNoQuery.Text + '%';
               dg_EqNoQuery.DataSource := DS_CdNmQry;
               CDSet_CdNmQry.Active := True;
               if CDSet_CdNmQry.RecordCount < 1 then
               begin
                  MessageDlg('자료가 없습니다.', mtInformation, [mbOK], 0);
                  exit;
               end;
            end;
      end;

end;

procedure TGE4107S0.sbt_EquipQryClick(Sender: TObject);
begin
   pn_EqNoQuery.Visible := True;
   pn_EqNoQuery.Top := 84;
   pn_EqNoQuery.Left := 404;
end;

procedure TGE4107S0.ed_EqNoQueryKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      bbt_QueryClick(Sender);
end;

procedure TGE4107S0.dg_EqNoQueryDblClick(Sender: TObject);
begin
   bbt_EqNoSelectClick(Sender);
end;

procedure TGE4107S0.bbt_EqNoCloseClick(Sender: TObject);
begin
   pn_EqNoQuery.Visible := False;

end;

procedure TGE4107S0.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
   begin
      if ActiveControl is TDBGrid then
         exit;
      SelectNext(ActiveControl as TWinControl, True, True);
   end;
end;

procedure TGE4107S0.DBNavigator1BeforeAction(Sender: TObject;
   Button: TNavigateBtn);
begin
   if Button = nbDelete then
   begin
      if CDSet_ExtraOut.RecordCount = 1 then
      begin
         Bbt_DeleteClick(Sender);
         Abort;
      end;
   end;

end;

procedure TGE4107S0.bbt_PreviewClick(Sender: TObject);
var
   i: Integer;
   IndexF, IndexA: string;
   ADOQuery9: TADOQuery;
begin
   case rg_PrintOrder.ItemIndex of
      0:
         begin
            IndexF := 'Order BY ACCT_CD,FRM_CLS,MTR_CD';
            case rg_PrintOrder2.ItemIndex of
               0: IndexF := 'Order BY ACCT_CD,FRM_CLS,MTR_CD,MTR_NM_ENG';
               1: IndexF := 'Order BY ACCT_CD,FRM_CLS,MTR_CD,MTR_NM_KOR';
            end;
         end;
      1:
         begin
            IndexF := 'Order BY LINE_NO';
            case rg_PrintOrder2.ItemIndex of
               0: IndexF := 'Order BY LINE_NO,MTR_NM_ENG';
               1: IndexF := 'Order BY LINE_NO,MTR_NM_KOR';
            end
         end;
      2:
         begin
            IndexF := 'Order BY DRUG_CLS';
            case rg_PrintOrder2.ItemIndex of
               0: IndexF := 'Order BY DRUG_CLS,MTR_NM_ENG';
               1: IndexF := 'Order BY DRUG_CLS,MTR_NM_KOR';
            end
         end;
   end;

   IndexA := 'B-' + ed_Dept.Text + '-' + ed_OutYr.Text + '-' + ed_OutSeq.Text;
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      Active := False;
      SQL.Clear;
      {
            SQL.Add('   D.TOUT_CLS+D.DEPT_CD+''-''+D.YR+''-''+CONVERT(VARCHAR(4),D.SEQ) OUTNUM, ');
            SQL.Add('   D.SUB_DOC_NO DMD_NUM, ');
            SQL.ADD('   D.TOUT_CLS TOUT_CLS,            		');
            SQL.ADD('   A.DEPT_CD DEPT_CD,            		');
            SQL.ADD('   A.YR YR,         			              ');
            SQL.ADD('   A.SEQ SEQ,                   		  	');
            SQL.ADD('   A.LINE_NO LINE_NO,          		  	');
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
      }

      SQL.ADD('Select   ');
      SQL.Add('   D.TOUT_CLS+D.DEPT_CD+''-''+D.YR+''-''+CONVERT(VARCHAR(4),D.SEQ) OUTNUM, '); //
      SQL.Add('   D.SUB_DOC_NO DMD_NUM, '); //
      SQL.ADD('   D.TOUT_CLS TOUT_CLS,            		'); //
      SQL.ADD('   A.DEPT_CD DEPT_CD,            		'); //
      SQL.ADD('   A.YR YR,         			              '); //
      SQL.ADD('   A.SEQ SEQ,                   		  	'); //
      SQL.ADD('   A.LINE_NO LINE_NO,          			');
      SQL.ADD('		A.ASSET_CLS ASSET_CLS,        			');
      SQL.ADD('		A.MTR_CD MTR_CD,              			');
      SQL.ADD('		A.MTR_SUBCD MTR_SUBCD,        			');
      SQL.ADD('		isnull(A.QTY,0) OUT_QTY,            ');
      SQL.ADD('		ISNULL(A.QTY,0) QTY,                ');
      SQL.ADD('		ISNULL(A.DMD_QTY,0) DMD_QTY,        '); //
      SQL.ADD('		D.EQUIP_MGTNO EQUIP_MGTNO,    			');
      SQL.ADD('		isnull(D.MTR_CNT,0) MTR_CNT,     		');
      SQL.ADD('		D.TOUT_DTE TOUT_DTE,          			');
      SQL.ADD('		D.RECE_DEPT_CD RECE_DEPT_CD,  			');
      SQL.ADD('		'' '' LU_DEPT_NM,  			');
      SQL.ADD('		'' '' LU_RECE_DEPT_NM ,  			');
      SQL.ADD('		C.MTR_NM_KOR MTR_NM_KOR,          		');
      SQL.ADD('		isnull(C.MTR_NM_ENG2,C.MTR_NM_KOR) MTR_NM_ENG,  ');
      SQL.ADD('		C.FRM_CLS FRM_CLS,                 	');
      SQL.ADD('		C.DRUG_CLS DRUG_CLS,               	');
      SQL.ADD('		C.SZ SZ,                      			');
      SQL.ADD('		C.UNT UNT,                    			');
      SQL.ADD('		C.ACCT_CD ACCT_CD,               		'); //
      SQL.ADD('		D.GW_STEP GW_STEP,               		'); //
      SQL.ADD('		D.GW_DOCID GW_DOCID,               		');
      //SQL.ADD('		'' '' StateFlag,                 		');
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
      Active := True;
      if ADOQuery9.RecordCount < 1 then
      begin
         MessageDlg('자료가 없습니다!!', mtInformation, [mbOK], 0);
         Exit;
      end;
   end;

   GE1107R0 := TGE1107R0.Create(Application); // with 재고량
   GE1107R1 := TGE1107R1.Create(Application); // without 재고량

   GE1107R0.QuickRep1.DataSet := ADOQuery9;
   if rg_PrintOrder.ItemIndex = 2 then
      GE1107R0.QRGroup1.Expression := 'GE4107S0.ADOQuery9.DRUG_CLS'
   else
      GE1107R0.QRGroup1.Expression := 'GE4107S0.ADOQuery9.TOUT_DTE';
   GE1107R1.QuickRep1.DataSet := ADOQuery9;
   if rg_PrintOrder.ItemIndex = 2 then
      GE1107R1.QRGroup1.Expression := 'GE4107S0.ADOQuery9.DRUG_CLS'
   else
      GE1107R1.QRGroup1.Expression := 'GE4107S0.ADOQuery9.TOUT_DTE';

   for i := 0 to (GE1107R0.ComponentCount - 1) do
      if (GE1107R0.Components[i] is TQRDBText) then
         TQRDBText(GE1107R0.Components[i]).DataSet := ADOQuery9;
   for i := 0 to (GE1107R1.ComponentCount - 1) do
      if (GE1107R1.Components[i] is TQRDBText) then
         TQRDBText(GE1107R1.Components[i]).DataSet := ADOQuery9;
   GE1107R0.QRDBT7.DataField := 'QTY';
   GE1107R1.QRDBT7.DataField := 'QTY';
   GE1107R0.QRL1.Caption := stx_ReceDeptNm.Caption + '(' + combx_ReceDept.Text + ')';
   GE1107R0.QRL2.Caption := stx_OutDept.Caption + '(' + ed_Dept.Text + ')';
   GE1107R1.QRL1.Caption := stx_ReceDeptNm.Caption + '(' + combx_ReceDept.Text + ')';
   GE1107R1.QRL2.Caption := stx_OutDept.Caption + '(' + ed_Dept.Text + ')';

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
   if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
   begin
      GE1107R0.QuickRep1.Preview; // 2 매
      GE1107R1.QuickRep1.Preview;
   end
   else if Sender = bbt_Print then
   begin
      GE1107R0.QuickRep1.Print; // 2 매
      GE1107R1.QuickRep1.Print;
   end
   else if Sender = bbt_GWApprove then
   begin
      if SameText(Trim(ed_OutSeq.Text), EmptyStr) then
      begin
         ShowMessage('불출번호가 생성되지 않았습니다.' + #13#13 +
            '그룹웨어 결재요청은 저장후 작업하십시오.');
         Exit;
      end;

      // 연동문서 구분문자와 사용할 그룹웨어 URL주소, 인덱스, 데이터셋, 테이블명을 인수로 전달.
      GWFuncs.ReportSend2GW('WANT2', 1, ADOQuery9, 'GEMDPOCT');
      Exit;
   end;

   GE1107R0.Free;
   GE1107R1.Free;
   //  newDataSet := nil;
   //  newDataSet.Free;
end;

procedure TGE4107S0.ed_DeptExit(Sender: TObject);
begin
   stx_OutDept.Caption := GetDeptNm(ed_Dept.Text);
end;

procedure TGE4107S0.ed_DeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_Return then
      stx_OutDept.Caption := GetDeptNm(ed_Dept.Text);
end;

procedure TGE4107S0.DS_ExtraOutStateChange(Sender: TObject);
begin
   if CDSet_ExtraOut.State = dsInsert then
   begin
      CDSet_ExtraOut.FieldByName('LINE_NO').Value := iRecCount;
   end;
   if CDSet_ExtraOut.State in [DsInsert, DsEdit] then
      bbt_Insert.Enabled := False
   else
      bbt_Insert.Enabled := True;

end;

procedure TGE4107S0.CDSet_ExtraOut_backupBeforeCancel(DataSet: TDataSet);
begin
   if DataSet.State = dsInsert then
      dec(iRecCount);
end;

function TGE4107S0.FlagClear1(DataSet: TDataSet; FlagField: string): Boolean;
begin
   Result := False;
   with DataSet do
   begin
      DisableControls;
      First;
      while not (EOF) do
      begin
         Edit;
         Fields[Dataset.FieldByName(FlagField).Index].Value := '';
         Next;
      end;
      EnableControls;
   end;
end;

procedure TGE4107S0.dbgd_ExtraOutEnter(Sender: TObject);
begin
   {     with CDSet_ExtraOut do
        begin
             Active := False;
             SQL.Clear;
             SQL.ADD('Select A.LINE_NO LINE_NO,          			');
             SQL.ADD('		A.ASSET_CLS ASSET_CLS,        			');
             SQL.ADD('		A.MTR_CD MTR_CD,              			');
             SQL.ADD('		A.MTR_SUBCD MTR_SUBCD,        			');
             SQL.ADD('		A.QTY QTY,                    			');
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
             SQL.ADD('		'' '' StateFlag,                 		');
             SQL.ADD('  	isnull(B.B_M_STCK_QTY,0) CURR_STCK_QTY		');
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
             Active := True;
        end;
        //  CDSet_ExtraOut.Insert;
       }
end;

procedure TGE4107S0.dbgd_ExtraOut_Active_Procedure;
begin
   with CDSet_ExtraOut do
   begin
      Active := False;
      SQL.Clear;
      SQL.ADD('Select A.LINE_NO LINE_NO,          			');
      SQL.ADD('		A.ASSET_CLS ASSET_CLS,        			');
      SQL.ADD('		A.MTR_CD MTR_CD,              			');
      SQL.ADD('		A.MTR_SUBCD MTR_SUBCD,        			');
      SQL.ADD('		A.QTY QTY,                    			');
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
      SQL.ADD('		'' '' StateFlag,                 		');
      SQL.ADD('  	isnull(B.B_M_STCK_QTY,0) CURR_STCK_QTY		');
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
      Active := True;
   end;
   //  CDSet_ExtraOut.Insert;
end;

procedure TGE4107S0.CDSet_ExtraOutAfterPost(DataSet: TDataSet);
begin
   stx_MtrCnt.Caption := IntToStr(CDSet_ExtraOut.RecordCount);
end;

procedure TGE4107S0.CDSet_ExtraOutBeforePost(DataSet: TDataSet);
begin
   if CDSet_ExtraOut.State in [DsInsert, DsEdit] then
   begin
      if Trim(CDSet_ExtraOut.FieldByName('MTR_CD').AsString) = '' then
         CDSet_ExtraOut.Delete;
   end;
end;

end.

