//--------------------------------------------------------------------------------//
//  Form Id     : GE4106S0
//  Description : 기타 입고관리
//  Remark      : 단가 계산=> 금액/수량의 계산값을 셋팅함.
//                거래처코드 => 입고번호생성후 조회 후 수정할때 거래처코드를 변경불가... 
//                입고구분코드 = 1(무상) or 9(기타)
//                물품조회 : 거래처와 상관없음.
//  Table       : 전표 번호,
//                거래처별 통계,
//                이동평균단가,
//                자산관리부 입고 공통/명세,
//                자산관리부 재고원장,
//                자산관리부 일통계(32일자 UPDATE),
//                예산추산지출(회계)
//  DATE        : 1999, 4, 24
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE4106T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, Spin, DBSumLst,   ADODB,
      Variants;

type
  TGE4106S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    Label12: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    bbt_MtrSearch: TBitBtn;
    bbt_Delete: TBitBtn;
    bbt_Save: TBitBtn;
    BitBtn3: TBitBtn;
    Panel2: TPanel;
    Label1: TLabel;
    Label13: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label6: TLabel;
    stx_InDeptNm: TStaticText;
    dtp_Dte: TDateTimePicker;
    stx_SumMony: TStaticText;
    stx_MtrCnt: TStaticText;
    Label5: TLabel;
    bbt_InSearch: TBitBtn;
    Panel3: TPanel;
    Label10: TLabel;
    Label11: TLabel;
    Label20: TLabel;
    Label23: TLabel;
    stx_PutinCls: TStaticText;
    ed_InSeq: TEdit;
    ed_InYr: TEdit;
    combx_Vendor: TComboBox;
    DBSumList_Mony: TDBSumList;
    bbt_Insert: TBitBtn;
    DBNavigator1: TDBNavigator;
    Label2: TLabel;
    Combx_AsstCls: TComboBox;
    stx_AsstCls: TStaticText;
    DS_MtrQry: TDataSource;
    DS_ExtraIn: TDataSource;
    combx_PutinCls: TComboBox;
    sgd_ExtraIn: TStringGrid;
    stx_Dept: TStaticText;
    ed_Dept: TEdit;
    dbgd_In: TDBGrid;
    CDSet_ExtraIn: TADOQuery;
    CDSet_MtrQry: TADOQuery;
    CDSet_Cloned: TADOQuery;
    Bbt_Preview: TBitBtn;
    bbt_Print: TBitBtn;
    CDSet_ExtraInA_LINE_NO: TIntegerField;
    CDSet_ExtraInA_ASSET_CLS: TStringField;
    CDSet_ExtraInA_MTR_CD: TStringField;
    CDSet_ExtraInA_MTR_SUBCD: TStringField;
    CDSet_ExtraInC_MTR_NM_KOR: TStringField;
    CDSet_ExtraInC_SZ: TStringField;
    CDSet_ExtraInC_UNT: TStringField;
    CDSet_ExtraInC_ACCT_CD: TStringField;
    CDSet_ExtraInQTY: TBCDField;
    CDSet_ExtraInPRC: TBCDField;
    CDSet_ExtraInPUTIN_MONY: TBCDField;
    CDSet_ExtraInA_MAKER_CD: TStringField;
    CDSet_ExtraInB_VENDOR_CD: TStringField;
    CDSet_ExtraInB_PUTIN_DTE: TStringField;
    CDSet_ExtraInTOT_MONY: TBCDField;
    CDSet_ExtraInMTR_CNT: TIntegerField;
    CDSet_ExtraInB_PUTIN_CLS_CD: TStringField;
    CDSet_ExtraInSLP_YN: TStringField;
    CDSet_ExtraInStateFlag: TStringField;
    CDSet_ExtraInCURR_QTY: TBCDField;
    CDSet_ExtraInMoreThanCurrFlag: TStringField;
    cbUsedDept_IN: TCheckBox;
    CDSet_ExtraInIP_SEQ: TIntegerField;
    combx_vendornm: TComboBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn4Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DBSumList_MonySumListChanged(Sender: TObject);
    procedure Combx_AsstClsChange(Sender: TObject);
    procedure Combx_AsstClsClick(Sender: TObject);
    procedure dbgd_InColExit(Sender: TObject);
    procedure bbt_MtrSearchClick(Sender: TObject);
    procedure bbt_InsertClick(Sender: TObject);
    procedure bbt_InSearchClick(Sender: TObject);
    procedure combx_PutinClsClick(Sender: TObject);
    procedure combx_PutinClsKeyPress(Sender: TObject; var Key: Char);
    procedure BitBtn3Click(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure combx_VendorChange(Sender: TObject);
    procedure combx_PutinClsChange(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbgd_InKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure combx_VendorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_InSeqKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dtp_DteEnter(Sender: TObject);
    procedure combx_VendorEnter(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormActivate(Sender: TObject);
    procedure DBNavigator1BeforeAction(Sender: TObject;
      Button: TNavigateBtn);
    procedure ed_DeptExit(Sender: TObject);
    procedure ed_DeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet_ExtraIn1AfterDelete(DataSet: TDataSet);
    procedure CDSet_ExtraInAfterDelete(DataSet: TDataSet);
    procedure CDSet_ExtraInAfterEdit(DataSet: TDataSet);
    procedure CDSet_ExtraInAfterOpen(DataSet: TDataSet);
    procedure CDSet_ExtraInBeforeDelete(DataSet: TDataSet);
    procedure CDSet_ExtraInBeforeInsert(DataSet: TDataSet);
    procedure CDSet_ExtraInNewRecord(DataSet: TDataSet);
    procedure CDSet_ExtraInBeforePost(DataSet: TDataSet);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure combx_VendorExit(Sender: TObject);
    procedure combx_vendornmClick(Sender: TObject);
    procedure dtp_DteChange(Sender: TObject);
  private
    sAssetCls, sNewDte, sOldDte, OldToTMony : String;  // insert시 생기는 공백을 채우기위한 변수선언
    iRecCount : Integer;      // line_no 증가 위한 변수
    DateChangeTag : Integer;  // 입고번호생성시에는 날짜 수정가능하지만, 일단생성되면 날짜변경 불가능 위한 태그
    VendorChangeTag : Integer;

    LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, QTY_MINUS, PRC, PUTIN_MONY, PUTIN_MONY_MINUS, MAKER_CD,
    StateFlag, ACCT_CD : Variant;

    ROW_CNT, PUTIN_CLS, DEPT_CD, YR, I_SLP_CLS, I_DEPT_CD, I_YR, SEQ, VENDOR_CD, PUTIN_DTE,
    TOT_MONY, MTR_CNT, PUTIN_CLS_CD, ID, USER_DATE, PUTIN_SUM_QTY, LST_PUTIN_DTE, BUD_SEQ_NO,
    DTE, PUTIN_NO: string;

    procedure StringGridInit;
    procedure VariantCreate(ROW_CNT : Integer);
    function  SetVariantData(DataSet : TADOQuery; ROW_CNT : Integer ; SingleDelete : String): Boolean;
    function  ReadyToGo(SingleDelete:String): Boolean; // true 그냥 Exit 했을때 if singleDelete = 'y' then 한줄 지우기
    function  YCount2(DataSet : TADOQuery; Field, Search : String):Integer;

  public
    { Public declarations }
  end;

var
  GE4106S0: TGE4106S0;

implementation

uses  DBT1, ge1_t_02_c, GeFunc, GEgValue, DBT0, GEWait, GE8201T0, GE4101B0;  //GE8204T0,

{$R *.DFM}

// 특정 칼럼에 특정 String이 들어있는 레코드의 갯수와 조건에 따른 수행 함수
function TGE4106S0.YCount2(DataSet : TADOQuery; Field, Search : String):Integer;
var
 TempMark : TBookMark;
begin
  result := 0;
  with DataSet do
  begin
    First;
    while not EOF do
    begin
      if FieldByName(Field).AsString = Search then
      begin
        Edit;
        dbgd_In.Columns[0].Font.Color := clRed;
//        FieldByName('SelectCd').Value := '->';
        result := result + 1;
        Post;
      end;
      Next;
    end;
  end;
end;

procedure TGE4106S0.StringGridInit;
var
   i : Integer;
begin
   with sgd_ExtraIn, CDSet_ExtraIn do
   begin
     for i := 1 to (RowCount) do
     begin
      Cells[0,i] := '0';
      Cells[1,i] := '0';
      Cells[2,i] := '0';
     end;

     DisableControls;
     RowCount := CDSet_ExtraIn.RecordCount + 2;
     First;
     for i := 1 to (RecordCount) do
     begin
      Cells[0,i] := FieldByName('QTY').Value;
      Cells[1,i] := FieldByName('PRC').Value;
      Cells[2,i] := FieldByName('PUTIN_MONY').Value;
      Next;
     end;
     EnableControls;
   end;
end;


procedure TGE4106S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   with DM0 do
   begin
      CDS177.Close;
   end;
   DM1.CDSet_VendorNm.Active := False;

   Action := caFree;
   GE4106S0 := nil;
end;

function TGE4106S0.SetVariantData(DataSet : TADOQuery; ROW_CNT : Integer ; SingleDelete : String): Boolean;
var
   i, j : Integer;
begin
    Result := False;

    with DataSet do begin
      if SingleDelete = 'N' then  First;
      i := 0;
      for j := 0 to RecordCount -1 do
      begin
        LINE_NO[i]       := FieldByName('A_LINE_NO').AsString;
        ASSET_CLS[i]     := Combx_AsstCls.Text;//FieldByName('A_ASSET_CLS').AsString;
        MTR_CD[i]        := FieldByName('A_MTR_CD').AsString;
        MTR_SUBCD[i]     := FieldByName('A_MTR_SUBCD').AsString;

        if dbgd_In.Fields[11].AsString <> 'I' then
        begin
           if (FieldByName('QTY').AsFloat - StrToFloat(sgd_ExtraIn.Cells[0,i+1])) = 0 then // 수정이 안된경우..
           begin
              QTY[i] := FieldByName('QTY').AsString;
              QTY_MINUS[i]    := '0';
           end
           else
           begin
              QTY_MINUS[i] := FloatToStr(FieldByName('QTY').AsFloat - StrToFloat(sgd_ExtraIn.Cells[0,i+1]));
              QTY[i] := FloatToStr(StrToFloat(sgd_ExtraIn.Cells[0,i+1]) + StrToFloat(QTY_MINUS[i])); // 변경된 수량
           end;

           PRC[i] := FieldByName('PRC').AsString;

           if (FieldByName('PUTIN_MONY').AsFloat - StrToFloat(sgd_ExtraIn.Cells[2,i+1])) = 0 then
           begin
              PUTIN_MONY[i]  := FieldByName('PUTIN_MONY').AsString;
              PUTIN_MONY_MINUS[i]  := '0';
           end
           else
           begin
              PUTIN_MONY_MINUS[i]  := FloatToStr(FieldByName('PUTIN_MONY').AsFloat - StrToFloat(sgd_ExtraIn.Cells[2,i+1]));// 변경된 금액
              PUTIN_MONY[i]  := FloatToStr(StrToFloat(sgd_ExtraIn.Cells[2,i+1]) + StrToFloat(PUTIN_MONY_MINUS[i]));
           end;
        end
        else begin  {처음으로 입고번호를 생성하는 경우-> stringGrid에는 값이 ''이므로 }
             if (FieldByName('QTY').AsFloat) = 0 then // 수정이 안된경우..
             begin
                QTY[i] := FieldByName('QTY').AsString;
                QTY_MINUS[i]    := '0';
             end
             else
             begin
                QTY_MINUS[i] := FloatToStr(FieldByName('QTY').AsFloat);
                QTY[i] := StrToFloat(QTY_MINUS[i]); // 변경된 수량
             end;

             PRC[i] := FieldByName('PRC').AsString;

             if (FieldByName('PUTIN_MONY').AsFloat) = 0 then
             begin
                PUTIN_MONY[i]  := FieldByName('PUTIN_MONY').AsString;
                PUTIN_MONY_MINUS[i]  := '0';
             end
             else
             begin
                PUTIN_MONY_MINUS[i]  := FloatToStr(FieldByName('PUTIN_MONY').AsFloat);// 변경된 금액
                PUTIN_MONY[i]  := StrToFloat(PUTIN_MONY_MINUS[i]);
             end;
        end;

        if (QTY[i] = '0') then
        begin
          MessageDlg(''''+'0'+''''+' 이 아닌 입고수량를 입력하세요.!!', mtWarning, [mbOK],0);
          Result := False;
          exit;
        end;

{        if (PRC[i] = '0') then
        begin
          MessageDlg(''''+'0'+''''+' 이 아닌 단가를 입력하세요.!!', mtWarning, [mbOK],0);
          Result := False;
          exit;
        end;
}
        MAKER_CD[i]      := FieldByName('A_MAKER_CD').AsString;
        StateFlag[i]     := FieldByName('StateFlag').AsString;
        ACCT_CD[i]       := FieldByName('C_ACCT_CD').AsString;
        if singleDelete = 'N' then
           Next
        else exit;
        inc(i);
      end;
      Result := True;

    end;
end;

procedure TGE4106S0.VariantCreate(ROW_CNT : Integer);
begin
   LINE_NO       := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   ASSET_CLS     := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   MTR_CD        := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   MTR_SUBCD     := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   QTY           := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   QTY_MINUS     := VarArrayCreate([0, ROW_CNT -1], VarOleStr); // 변경된 금액
   PRC           := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   PUTIN_MONY    := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   PUTIN_MONY_MINUS := VarArrayCreate([0, ROW_CNT -1], VarOleStr); // 변경된 금액
   MAKER_CD      := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   StateFlag     := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   ACCT_CD       := VarArrayCreate([0, ROW_CNT -1], VarOleStr);    // 예산추산지출테이블
end;

function TGE4106S0.ReadyToGo(SingleDelete:String): Boolean; // true 그냥 Exit 했을때 if singleDelete = 'y' then 한줄 지우기
begin
    Result := True;
    with CDSet_ExtraIn do
    begin
      if RecordCount = 0 then
      begin
        MessageDlg('입고할 물품을 입력하십시요.!!', mtWarning, [mbOK],0);
        Cancel;
        exit;
      end;
      if SingleDelete <>'Y' then  // 입고지시번호삭제 및  SEQ 생성 , 수정
      begin
        First;
        ROW_CNT       := stx_MtrCnt.Caption ; // 물품건수와 동일함.(즉, 선택된 물품의 갯수= row_cnt)
      end else ROW_CNT  := '1' ; // singleDelete인 경우

      if (ROW_CNT = '0') or (ROW_CNT = ' ') then
      begin
        MessageDlg('입고할 물품을 입력하십시요!!', mtWarning, [mbOK],0);
        exit;
      end;

      PUTIN_CLS     := 'A';
      DEPT_CD       := ed_Dept.Text;
      YR            := ed_InYr.Text;
      I_SLP_CLS     := PUTIN_CLS;
      I_DEPT_CD     := DEPT_CD;
      I_YR          := YR;
      SEQ           := ed_InSeq.Text;

      VariantCreate(StrToInt(ROW_CNT));

      DTE           := DateToStr(dtp_Dte.Date);
      VENDOR_CD     := combx_Vendor.Text;
      PUTIN_DTE     := DTE;

      TOT_MONY := CurrToStr(DBSumList_Mony.SumCollection.items[0].SumValue);

      MTR_CNT       := stx_MtrCnt.Caption;
      if combx_PutinCls.Text = '기 타' then
         PUTIN_CLS_CD  := '9'
      else if combx_PutinCls.Text = '무 상' then
         PUTIN_CLS_CD  := '1';

      ID            := s_UserId;
      USER_DATE     := DateToStr(Date);

      if not(SetVariantData(CDSet_ExtraIn, StrToInt(ROW_CNT),SingleDelete)) then exit;

    end; // with cdset end...

    Result := False;
end;

procedure TGE4106S0.BitBtn4Click(Sender: TObject);
begin
{LCN
   if GE8204S0 = nil then
      Application.CreateForm
      (TGE8204S0, GE8204S0);
}
end;

procedure TGE4106S0.FormCreate(Sender: TObject);
begin
  ShowWait(4);
  Application.ProcessMessages;

  dtp_Dte.Date := Date;

  sgd_ExtraIn.Cells[0,0] := '처음입고수량';
  sgd_ExtraIn.Cells[1,0] := '처음단가';
  sgd_ExtraIn.Cells[2,0] := '처음금액';
  DateChangeTag := 0 ;
  VendorChangeTag := 0;

  // 거래처 코드
  //2005-01-03
  Combx_Vendor.Clear;
  Combx_Vendornm.Clear;
  with DM1.CDSet_VendorNm do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      Combx_Vendor.Items.Add(FieldbyName('VENDOR_CD').AsString);
      addCombo_CODE(combx_vendornm,
                    FieldByName('VENDOR_NM').AsString,
                    FieldByName('VENDOR_CD').AsString);
      Next;
    end;
  end;
 {LCN
  CDSet_ExtraIn.Close;
  CDSet_ExtraIn.Open;
  CDSet_ExtraIn.Insert;
}
  HideWait;
end;

procedure TGE4106S0.DBSumList_MonySumListChanged(Sender: TObject);
begin
  if not(CDSet_ExtraIn.Active) then exit;

  stx_SumMony.Caption := format('%m',[DBSumList_Mony.SumCollection.items[0].SumValue]);  // 합계금액
  stx_MtrCnt.Caption := IntToStr(CDSet_ExtraIn.RecordCount);

end;

procedure TGE4106S0.Combx_AsstClsChange(Sender: TObject);
var
 TempMark : TBookMark;
begin
  if Combx_AsstCls.Text = '' then exit;
  case StrToInt(Combx_AsstCls.Text) of
    1 : stx_AsstCls.Caption := '재고자산';
    2 : stx_AsstCls.Caption := '유형자산';
    3 : stx_AsstCls.Caption := '부외자산';
    4 : stx_AsstCls.Caption := '직접비용';
  end;

  with CDSet_ExtraIn do
  begin
   if not(Active) then
    exit;

   TempMark := GetBookmark;
   First;
   DisableControls;
     while not EOF do
     begin
       Edit;
       if FieldByName('StateFlag').Value <>  'I' then
       FieldByName('StateFlag').Value := 'E' ;
       Next;
     end;
   EnableControls;
   GotoBookmark(TempMark);
   FreeBookmark(TempMark);
  end;

end;

procedure TGE4106S0.Combx_AsstClsClick(Sender: TObject);
begin
  Combx_AsstClsChange(Sender);
end;

procedure TGE4106S0.dbgd_InColExit(Sender: TObject);
var
 sAssetCls, sMtrCd, sSubCd, A_ASSET_CLS,A_MTR_CD,A_MTR_SUBCD : String;
 i : Integer;
begin
    // tab을 누르면 물품코드로 조회 및 금액계산하는 루틴...
    if CDSet_ExtraIn.State = dsBrowse then
    begin
      if dbgd_In.SelectedIndex = 7 then
      begin
        if not(CDSet_ExtraIn.EOF) then
        begin
          SendMessage(dbgd_In.handle, WM_KEYDOWN, VK_HOME,1);
        end
        else Abort;
      end;
      exit;
    end;

    case dbgd_In.SelectedIndex of
      0..1 :     // 입력한 자료의 Duplication을 방지/감지하는 Routine ....
             if Trim(dbgd_In.Fields[0].text) = '' then
             begin
               MessageDlg('물품코드를 입력하십시요.!!', mtWarning, [mbOK],0);
               CDSet_ExtraIn.Cancel;
               exit;
             end
             else begin
               sAssetCls := Combx_AsstCls.Text ;
               sMtrCd    := dbgd_In.Fields[0].text;
               if dbgd_In.Fields[1].text = '' then
                  sSubCd    := '01'
               else
                  sSubCd    := dbgd_In.Fields[1].text;
               CDSet_ExtraIn.Edit;
               dbgd_In.Fields[1].text := sSubCd;

               CDSet_Cloned.Clone(CDSet_ExtraIn);   // 새로운 DataSet을 생성, 커서를 가짐.

               if  CDSet_Cloned.Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD', VarArrayOf([sAssetCls,sMtrCd,sSubCd]),[]) then
               begin
                 MessageDlg('물품코드가 이미 존재합니다.!!', mtWarning, [mbOK],0);
                 CDSet_ExtraIn.Edit;
                 CDSet_ExtraIn.Cancel;
                 dbgd_In.SelectedIndex := 0;   // 커서의 위치를 맨앞으로 이동
                 exit;
               end;

               // 물품코드를 입력시 오른쪽 칼럼에 조회결과를 보여준다.
               if (dbgd_In.Fields[0].text <> '') then  // 물품코드필드 내용이 있는지 여부 체크..
               begin

                  with CDSet_MtrQry do
                  begin
                    Active := False;
                    SQL.Clear;
                    SQL.Text := ' select ASSET_CLS      ,                 '
                              + '        MTR_CD         ,                 '
                              + '        MTR_SUBCD      ,                 '
                              + '        MTR_NM_KOR     ,                 '
                              + '        SZ             ,                 '
                              + '        UNT            ,                 '
                              + '        ACCT_CD        ,                 '
                              + '        MAKER_CD       ,                 '
                              + '        isnull(LST_PRC,0)   LST_PRC      '
                              + '   from GEMTCDIT                         '
                              + '  where ASSET_CLS    = :I_ASSET_CLS      '
                              + '   and  MTR_CD       = :I_MTR_CD         '
                              + '   and  MTR_SUBCD    = :I_MTR_SUBCD      '
                              + '   and  BUY_REQ_YN   = ''Y''             '
                              + '   and  MGT_DEPT     = ''' + ed_Dept.Text + ''' ';   //2004-09-30 관리부서 관리물품만 입고되게 수정



                    Parameters.ParamByName('I_ASSET_CLS').value := Combx_AsstCls.Text ;
                    Parameters.ParamByName('I_MTR_CD').value    := dbgd_In.Fields[0].text;
                    Parameters.ParamByName('I_MTR_SUBCD').value := dbgd_In.Fields[1].text;
                    Active := True;
                  end;


                //  DBGrid의 한 컬럼에서 물품코드를 입력하면 다음 컬럼들에서 그 조회결과를 display 함.
                  if CDSet_MtrQry.RecNo = 1 then
                  begin
                    CDSet_MtrQry.Edit;
                    with dbgd_In.Columns do
                    begin
                      Items[2].Field.Value := CDSet_MtrQry.FieldByName('MTR_NM_KOR').value;
                      Items[3].Field.Value := CDSet_MtrQry.FieldByName('SZ').value;
                      Items[4].Field.Value := CDSet_MtrQry.FieldByName('UNT').value;
                     // Items[6].Field.Value := CDSet_MtrQry.FieldByName('LST_PRC').value; // 단가는 금액/수량으로 계산됨
                      Items[8].Field.Value := CDSet_MtrQry.FieldByName('ACCT_CD').value;
                      Items[9].Field.Value := CDSet_MtrQry.FieldByName('MAKER_CD').value;
                    end;
                  end
                  else
                  begin
                    MessageDlg('해당 거래처에 물품코드가 존재하지 않습니다' +#13+#13+' 확인 후 다시 입력하십시요.!!', mtWarning, [mbOK],0);
                    CDSet_ExtraIn.Cancel;
                    dbgd_In.SelectedIndex := 0;   // 커서의 위치를 맨앞으로 이동
                    exit;
                  end;
               end;
             end;
        5 :  if (dbgd_In.Fields[5].text <> '') and (dbgd_In.Fields[5].AsFloat > 0) then
             begin
               SendMessage(dbgd_In.handle, WM_KEYDOWN, VK_TAB,1);
               if (dbgd_In.Fields[5].AsFloat > dbgd_In.Fields[12].AsFloat) then  // 입고량<현재고량(가장최근) ? 삭제시에 쓰임
                 dbgd_In.Fields[13].Value := 'Y'
               else
                 dbgd_In.Fields[13].Value := '';
                 dbgd_In.Columns.Items[7].Field.Value := (dbgd_In.Fields[6].AsFloat / dbgd_In.Fields[5].AsFloat);                 
             end
             else begin
               MessageDlg(''''+'0'+''''+' 이 아닌 입고수량을 입력하세요.!!', mtWarning, [mbOK],0);
               SendMessage(dbgd_In.handle, WM_KEYDOWN, VK_End,1);
               for i := 0 to 2 do  SendMessage(dbgd_In.Handle,WM_KeyDown, Vk_Left,0);
               PostMessage(dbgd_In.Handle,WM_KeyDown, Vk_Right,0);
             end;
        6 :  // 단가 = 금액/입고수량
             if (dbgd_In.Fields[6].text <> '') {and (dbgd_In.Fields[6].AsFloat > 0)} then
             begin
               if dbgd_In.Fields[5].AsFloat > 0 then
                  dbgd_In.Columns.Items[7].Field.Value := (dbgd_In.Fields[6].AsFloat / dbgd_In.Fields[5].AsFloat);
               if (dbgd_In.Fields[5].AsFloat > dbgd_In.Fields[12].AsFloat) then  // 입고량<현재고량(가장최근) ? 삭제시에 쓰임
                 dbgd_In.Fields[13].Value := 'Y'
               else
                 dbgd_In.Fields[13].Value := '';
               CDSet_ExtraIn.Post;
               SendMessage(dbgd_In.handle, WM_KEYDOWN, VK_DOWN,1);
               PostMessage(dbgd_In.handle, WM_KEYDOWN, VK_HOME,1);
             end
             else begin
//                MessageDlg(''''+'0'+''''+' 이 아닌 금액을 입력하세요.!!', mtWarning, [mbOK],0);
                MessageDlg('금액을 입력하세요.!!', mtWarning, [mbOK],0);
                SendMessage(dbgd_In.handle, WM_KEYDOWN, VK_End,1);
                PostMessage(dbgd_In.Handle,WM_KeyDown, Vk_Left,0);
             end;
    end; // case ends....


end;

procedure TGE4106S0.bbt_MtrSearchClick(Sender: TObject);
begin
   if (GE8201S0 = nil) then Application.CreateForm(TGE8201S0, GE8201S0)
                       else BringWindowToTop(GE8201S0.Handle);
   GE8201S0.hCallForm := Self.Handle;
end;

procedure TGE4106S0.bbt_InsertClick(Sender: TObject);
begin
    ed_InSeq.Text := '';
    bbt_InSearchClick(Sender);
    CDSet_ExtraIn.Insert; // insert mode 로 전환 ..
    combx_PutinCls.Text := '기 타';
    Combx_AsstCls.Text  := '1';
    combx_Vendor.Text   := '';
    combx_VendorNm.ItemIndex := -1;
    stx_MtrCnt.Caption  := '0';
    stx_SumMony.Caption := '0';
    stx_AsstCls.Caption := '';

    stx_InDeptNm.Caption := GetDeptNm(ed_Dept.Text);

    DateChangeTag := 0 ; // 입고번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
    VendorChangeTag := 0 ;
    
    dtp_Dte.Enabled := True;
    combx_Vendor.Enabled := True;
end;

procedure TGE4106S0.bbt_InSearchClick(Sender: TObject);
begin
   (* 2004-04-10LCN 추가 아무것도 없이 조회할때는 입고일자.거래처수정가능하도록 *)
   DateChangeTag   := 0 ; // 입고번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
   VendorChangeTag := 0 ;
//   cbUsedDept_IN.Enabled := True;                                   //2004-08-18
    stx_SumMony.Caption := '0';

    if TBitBtn(Sender).Name = 'bbt_InSearch' then
    begin
       ShowWait(1);
       Application.ProcessMessages;
    end;

    with CDSet_ExtraIn do
    begin
      Active := False;
      SQL.Clear;
      SQL.Text := ' select  A.LINE_NO                         A_LINE_NO           , '
                + '         A.ASSET_CLS                       A_ASSET_CLS         , '
                + '         A.MTR_CD                          A_MTR_CD            , '
                + '         A.MTR_SUBCD                       A_MTR_SUBCD         , '
                + '         C.MTR_NM_KOR                      C_MTR_NM_KOR        , '
                + '         C.SZ                              C_SZ                , '
                + '         C.UNT                             C_UNT               , '
                + '         C.ACCT_CD                         C_ACCT_CD           , '
                + '         isnull(A.QTY ,0)                  QTY                 , '
                + '         isnull(A.PRC ,0)                  PRC                 , '
                + '         isnull(A.PUTIN_MONY,0)            PUTIN_MONY          , '
                + '         A.MAKER_CD                        A_MAKER_CD          , '
                + '         B.VENDOR_CD                       B_VENDOR_CD         , '
                + '         B.PUTIN_DTE                       B_PUTIN_DTE         , '
                + '         isnull(B.TOT_MONY,0)              TOT_MONY            , '
                + '         isnull(B.MTR_CNT ,0)              MTR_CNT             , '
                + '         B.PUTIN_CLS_CD                    B_PUTIN_CLS_CD      , '
                + '         B.SLP_YN                          SLP_YN              , '
                + '         '' ''                             StateFlag           , '
                + '         isnull(D.B_M_STCK_QTY,0)          CURR_QTY            , '
                + '         case sign(A.QTY-D.B_M_STCK_QTY)                         '
                + '             when 1 then ''Y''                                   '
                + '             else        ''N''                                   '
                + '         end                               MoreThanCurrFlag,     '
                +  '       B.IP_SEQ                              IP_SEQ               '   //2004-08-18 IP_SEQ사용부서입고번호 추가                
                + '   from GEMDPIDT A, GEMDPICT B,                                  '
                + '        GEMTCDIT C, GEMTSTDT D                                   '
                + '  Where A.PUTIN_CLS     = B.PUTIN_CLS                            '
                + '    and A.DEPT_CD       = B.DEPT_CD                              '
                + '    and A.YR            = B.YR                                   '
                + '    and A.SEQ           = B.SEQ                                  '
                + '    and A.ASSET_CLS     = C.ASSET_CLS                            '
                + '    and A.MTR_CD        = C.MTR_CD                               '
                + '    and A.MTR_SUBCD     = C.MTR_SUBCD                            '
                + '    and A.ASSET_CLS    *= D.ASSET_CLS                            '
                + '    and A.MTR_CD       *= D.MTR_CD                               '
                + '    and A.MTR_SUBCD    *= D.MTR_SUBCD                            '
                + '    and B.PUTIN_CLS_CD  IN (''1'',''9'')                         '
                + '    and C.BUY_REQ_YN    = ''Y''                                  '
                + '    and A.PUTIN_CLS     =:I_PUTIN_CLS                            '
                + '    and A.DEPT_CD       =:I_DEPT_CD                              '
                + '    and A.YR            =:I_YR                                   '
                + '    and A.SEQ           =:I_SEQ                                  '
                + '    and B.PUTIN_DTE    *= D.DTE                                  '
                + ' order by A.LINE_NO                                              ';


      Parameters.ParamByName('I_PUTIN_CLS').value := 'A';
      Parameters.ParamByName('I_DEPT_CD').value   := ed_Dept.Text;
      Parameters.ParamByName('I_YR').value        := ed_InYr.Text;
      Parameters.ParamByName('I_SEQ').value       := StrToIntDef(ed_InSeq.Text,0);

      Active := True;
      if TBitBtn(Sender).Name = 'bbt_InSearch' then
      begin
        HideWait;
        Application.ProcessMessages ;
      end;

      iRecCount := 0;

      if (RecordCount < 1)  then
      begin
        if  (TBitBtn(Sender).Name = 'bbt_InSearch') then
           MessageDlg('자료가 없습니다.', mtInformation, [mbOK],0);
        ed_InSeq.SelectAll;
        ed_InSeq.SetFocus;
        exit;
      end;

      

      if FieldByName('SLP_YN').AsString = 'Y' then begin
        MessageDlg('회계 처리된 내용이므로 변경이 안됩니다.!!.', mtInformation, [mbOK],0);
        Bbt_Delete.Visible   := False;
        bbt_Save.Visible     := False;
        DBNavigator1.Enabled := False;
      end
     else begin
        Bbt_Delete.Visible   := True;
        bbt_Save.Visible     := True;
        DBNavigator1.Enabled := True;
      end;

      cbUsedDept_IN.Checked := (FieldByName('IP_SEQ').AsInteger > 0);   //2004-08-18
//      cbUsedDept_IN.Enabled := False;                                   //2004-08-18


        // 처음에 data 를 display 하는 루틴
      combx_Vendor.Text := FieldbyName('B_VENDOR_CD').AsString; //콤보텍스트에 1이 나오면 그에 해당하는 내용이 오른쪽에 보이게 하기 위한 루틴1.
      setCombo_code(combx_VendorNm, combx_Vendor.Text);
      Combx_AsstCls.Text  := FieldbyName('A_ASSET_CLS').AsString;
      Combx_AsstClsChange(Sender);//Combx_AsstCls.SetFocus;
      if FieldbyName('B_PUTIN_CLS_CD').AsString = '9' then
        combx_PutinCls.Text := '기 타'
      else if FieldbyName('B_PUTIN_CLS_CD').AsString = '1' then
        combx_PutinCls.Text := '무 상';
      combx_PutinClsClick(Sender);//combx_PutinCls.SetFocus;
      stx_InDeptNm.Caption := GetDeptNm(ed_Dept.Text);

        // 출력순서 정하기 order by
      if RecordCount > 0 then
      begin

        { insert할때 line_no 증가위해 체크하기위한 것. }
        Last;
        iRecCount :=  FieldByName('A_LINE_NO').Value;

      end;
    end;
    StringGridInit;
    DateChangeTag := 1 ; // 입고번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
    VendorChangeTag := 1;
end;

procedure TGE4106S0.combx_PutinClsClick(Sender: TObject);
begin
   dbgd_In.SetFocus;
{  if combx_PutinCls.Text = '' then exit;

  with DM1.CDSet_CdQry do
  begin
    Active := False;
    DM1.EP_CdQry.SelectRPC.Params.ParamByName('I_CODEGUBN').Value := '177'; // 입고구분 코드
    DM1.EP_CdQry.SelectRPC.Params.ParamByName('I_CCD').Value := GE4106S0.combx_PutinCls.Text;
    Active := True;
    showmessage(FieldByName('A_CODNAME').AsString);
    stx_PutinClsNm.Caption := FieldByName('A_CODNAME').Value;
  end;
}
end;

procedure TGE4106S0.combx_PutinClsKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    combx_PutinClsClick(Sender);
end;

procedure TGE4106S0.BitBtn3Click(Sender: TObject);
begin
  close;
end;

procedure TGE4106S0.bbt_SaveClick(Sender: TObject);
var
  rv : integer;
begin
    if not (cbUsedDept_IN.Visible) then cbUsedDept_IN.Checked := False;  //2004-09-30
    if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(Date)), dtp_Dte.Date) then exit; // 마감일 채크
    if not(CDSet_ExtraIn.Active) then exit;
    if Trim(combx_Vendor.Text) = '' then
    begin
      MessageDlg('거래처코드를 입력하십시요.!!', mtWarning, [mbOK],0);
      combx_Vendor.SelectAll;
      combx_Vendor.SetFocus;
      exit;
    end;

    //2004-07-12 거래처 잘못입력한것 체크
    if (Trim(combx_Vendor.Text) <> '') and (combx_vendornm.Text =  '') then
    begin
      MessageDlg('거래처코드 입력오류입니다.', mtWarning, [mbOK],0);
      combx_Vendor.SelectAll;
      combx_Vendor.SetFocus;
      exit;
    end;


    dbgd_InColExit(Sender);
    if ReadyToGo('N') then Exit;

       //2005-01-28
   ShowWait(2);
   Application.ProcessMessages;
   rv := crtGEMTINIT(Copy(PUTIN_DTE,1,7), DEPT_CD);
   HideWait;
    if rv <> 1 then
    begin
      MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0);
      exit;
    end       ;    
   // 기존 SEQ 수정, 삭제, 업데이트...
    if ed_InSeq.Text <> '' then
    begin
      ShowWait(2);
      Application.ProcessMessages;
      rv := ge1_t_02_032(ROW_CNT, PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS,
                        MTR_CD, MTR_SUBCD, QTY, QTY_MINUS, PRC, PUTIN_MONY, PUTIN_MONY_MINUS, MAKER_CD,
                        StateFlag, ACCT_CD, VENDOR_CD, PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, ID,
                        USER_DATE,(cbUsedDept_IN.Checked ));
      HideWait;


      if rv <= 0 then
      begin
         MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0);
         exit;
      end;
    end
    else  // 새로생성되는 SEQ....
    begin
      (*사용부서 자체 입고처리 재확인*)
      if (cbUsedDept_IN.Visible ) and
         (cbUsedDept_IN.Checked ) then
      begin
         if MessageDlg('자체사용부서입고처리를 하시겠습니까?', mtConfirmation, [mbYes,mbNo],0) = mrNo then
            cbUsedDept_IN.Checked := False;
      end;


      ShowWait(2);
      Application.ProcessMessages;
      rv := ge1_t_02_031(ROW_CNT, PUTIN_CLS, DEPT_CD, YR, I_SLP_CLS, I_DEPT_CD, I_YR, LINE_NO, ASSET_CLS,
                         MTR_CD, MTR_SUBCD, QTY,  PRC, PUTIN_MONY,  MAKER_CD,
                         StateFlag, ACCT_CD, VENDOR_CD, PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, ID,
                         USER_DATE, '', (cbUsedDept_IN.Checked ) );
      HideWait;

      if rv <= 0 then
      begin
        MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0);
        Exit;
      end;

      ed_InSeq.Text := inttostr(rv); // 새로운 Seq 부여


    end;


    MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
    bbt_InSearchClick(Sender); // stringgrid의 처음데이타를 초기화
end;

procedure TGE4106S0.combx_VendorChange(Sender: TObject);
var
 TempMark : TBookMark;
begin
  with CDSet_ExtraIn do
  begin
   if not(Active) then
    exit;

   TempMark := GetBookmark;
   First;
   DisableControls;
     while not EOF do
     begin
       Edit;
       if FieldByName('StateFlag').Value <>  'I' then
       FieldByName('StateFlag').Value := 'E' ;
       Next;
     end;
   EnableControls;
   GotoBookmark(TempMark);
   FreeBookmark(TempMark);
  end;

end;

procedure TGE4106S0.combx_PutinClsChange(Sender: TObject);
var
 TempMark : TBookMark;
begin
  with CDSet_ExtraIn do
  begin
   if not(Active) then
    exit;

   TempMark := GetBookmark;
   First;
   DisableControls;
     while not EOF do
     begin
       Edit;
       if FieldByName('StateFlag').Value <>  'I' then
       FieldByName('StateFlag').Value := 'E' ;
       Next;
     end;
   EnableControls;
   GotoBookmark(TempMark);
   FreeBookmark(TempMark);
  end;


end;

procedure TGE4106S0.bbt_DeleteClick(Sender: TObject);
var
  rv, YNum : Integer;
begin
   if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(Date)), dtp_Dte.Date) then exit; // 마감일 채크

   if (Trim(ed_InSeq.Text)= '') or (ed_Dept.Text = '') then
   begin
     MessageDlg('삭제할 입고번호를 입력하십시요.!!', mtWarning, [mbOK],0);
     exit;
   end;
   if CDSet_ExtraIn.RecordCount = 0 then Exit;

   ReadyToGo('N'); // 입고지시번호를 삭제함을 나타내는 flag(-'N')표시

   YNum := YCount2(CDSet_ExtraIn,'MoreThanCurrFlag','Y');
   if YNum > 0 then
   begin
     MessageDlg('현재고량이 부족한 물품코드가 존재하기에 입고번호를 삭제하실 수 없습니다.!!', mtError, [mbOK],0);
     if s_UserId <> '36014' then exit;
   end;

   //삭제여부를 재확인한다.
   if MessageDlg('입고지시번호를 정말로 삭제하시겠습니까?', mtConfirmation, [mbYes,mbNo],0) = mrYes then
   begin
      rv := ge1_t_02_034(ROW_CNT, PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO ,(cbUsedDept_IN.Checked ));
      if rv <= 0 then
        MessageDlg('삭제중 에러가 발생했습니다.!!', mtWarning, [mbOK],0)
      else
      begin
        MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
        bbt_InSearchClick(Sender);  // stringgrid의 처음데이타를 초기화
        DateChangeTag := 0 ; // 입고번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
        VendorChangeTag := 0 ;
        dtp_Dte.Enabled := True;
        combx_Vendor.Enabled := True;
        ed_InSeq.Text := '';
      end;
   end;


end;

procedure TGE4106S0.FormShow(Sender: TObject);
begin
  // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
  ed_Dept.Text := GetDept(s_UserId);
  ed_DeptExit(Sender);
  bbt_InsertClick(Sender);
  ed_InYr.Text := Copy(DateToStr(dtp_Dte.Date),1,4);
end;

procedure TGE4106S0.dbgd_InKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_ESCAPE then CDSet_ExtraIn.Cancel;
  if key = VK_RETURN then
  begin
    SendMessage(dbgd_In.handle, WM_KEYDOWN, VK_TAB,0);
    Key := 0;
  end;
end;

procedure TGE4106S0.combx_VendorKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then combx_VendorExit(Sender);
end;

procedure TGE4106S0.ed_InSeqKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = Vk_Return then
   begin
    bbt_InSearchClick(bbt_InSearch);
    Key := 0;
   end;
end;

procedure TGE4106S0.dtp_DteEnter(Sender: TObject);
begin
 //  입고번호를 생성할때는 날짜입력가능, but 조회시(=DateChangeTag = 1)에는 날짜수정불가능.
//    dtp_Dte.Enabled := not(DateChangeTag = 1);  //
end;

procedure TGE4106S0.combx_VendorEnter(Sender: TObject);
begin
    combx_Vendor.Enabled := not(VendorChangeTag = 1);  //
end;

procedure TGE4106S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if ActiveControl is TDBGrid then exit;
    SelectNext(ActiveControl as TWinControl, True,True);
  end;
end;

procedure TGE4106S0.FormActivate(Sender: TObject);
var
   i, nPos : Integer;
   sSubCD, sAsset, sCD : String;
begin
   if (GE8201S0 = nil) or (Self.Handle <> GE8201S0.hCallForm) then Exit;

   try
      CDSet_ExtraIn.BeforePost := nil;
      for i := 0 to (GE8201S0.slMarkItem.Count - 1) do
      begin    // 담아온 내용을 수행
         sSubCD := GE8201S0.slMarkItem.Strings[i];              // 자산구분을 가져온다.
         nPos   := Pos(':', sSubCD);
         sAsset := Copy(sSubCD, 1, (nPos - 1));
         Delete(sSubCD, 1, nPos);

         nPos   := Pos(':', sSubCD);               // 물품코드 7자리
         sCD    := Copy(sSubCD, 1, (nPos - 1));
         Delete(sSubcd, 1, nPos);
         // 0:0:0 이므로 나머지는 자동으로 부코드로 들어간다.

         with CDSet_ExtraIn do
         begin

            Insert;
            FieldByName('A_ASSET_CLS').AsString := sAsset;
            FieldByName('A_MTR_CD').AsString    := sCD;
            FieldByName('A_MTR_SUBCD').AsString := sSubCD;
            dbgd_InColExit(dbgd_In);
            if (State = dsInsert) then Post;
         end;
      end;
   finally
      CDSet_ExtraIn.BeforePost := CDSet_ExtraInBeforePost;
   end;
end;

procedure TGE4106S0.DBNavigator1BeforeAction(Sender: TObject;
  Button: TNavigateBtn);
begin
  if Button = nbDelete then
  begin
    if CDSet_ExtraIn.RecordCount = 1 then
    begin
      Bbt_DeleteClick(Sender);
      Abort;
    end;
  end;

end;

procedure TGE4106S0.ed_DeptExit(Sender: TObject);
begin
    stx_InDeptNm.Caption := GetDeptNm(ed_Dept.Text);
    cbUsedDept_IN.Visible := (ed_Dept.Text = gsPHM);    //2004-08-18
end;

procedure TGE4106S0.ed_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then     stx_InDeptNm.Caption := GetDeptNm(ed_Dept.Text);

end;

procedure TGE4106S0.CDSet_ExtraIn1AfterDelete(DataSet: TDataSet);
begin
   bbt_InSearchClick(bbt_MtrSearch);  // stringgrid의 처음데이타를 초기화
end;

procedure TGE4106S0.CDSet_ExtraInAfterDelete(DataSet: TDataSet);
begin
//2004-07-08   bbt_InSearchClick(bbt_MtrSearch);  // stringgrid의 처음데이타를 초기화
    DBSumList_MonySumListChanged(nil);
    StringGridInit;

end;

procedure TGE4106S0.CDSet_ExtraInAfterEdit(DataSet: TDataSet);
begin
  with CDSet_ExtraIn do
  begin
    if FieldByName('StateFlag').Value <>  'I' then
       FieldByName('StateFlag').Value := 'E' ;
  end;
end;

procedure TGE4106S0.CDSet_ExtraInAfterOpen(DataSet: TDataSet);
begin
   if (CDSet_ExtraIn.RecordCount <= 0) then
     exit;

   if CDSet_ExtraIn.FieldByName('B_PUTIN_DTE').AsString <> '' then      // 처음에 date 를 가져올때...
      dtp_Dte.Date := StrToDate(CDSet_ExtraIn.FieldByName('B_PUTIN_DTE').AsString);

   sOldDte := DateToStr(dtp_Dte.Date); // 날짜의 변경유무를 확인하기위해 먼저 변수에 넣어둠.

end;

procedure TGE4106S0.CDSet_ExtraInBeforeDelete(DataSet: TDataSet);
var
 rv : longint;
begin
  if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(Date)), dtp_Dte.Date) then Abort; // 마감일 채크
  if dbgd_In.Fields[13].Text = 'Y' then
  begin
//    MessageDlg('현재고량이 부족하여 삭제하실 수 없습니다.!!', mtError, [mbOK],0);
//    Abort ;
  end;
  
  if CDSet_ExtraIn.FieldByName('StateFlag').AsString = 'I' then Exit;   //행추가한것은 그냥 디비삭제 없이 그리드만 Delete하면 된다. 2004-07-08

  if MessageDlg('물품코드 '+ ''''+dbgd_In.Fields[0].Text+''''+' 의 입고를 취소하시겠습니까?', mtWarning,[mbYES, mbNO],0)= mrYes then
  begin
    ReadyToGo('Y'); // singleline Delete 임을 나타내는 flag(-'Y')표시

    rv := ge1_t_02_033(ROW_CNT, PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS,
                       MTR_CD, MTR_SUBCD, QTY, QTY_MINUS, PRC, PUTIN_MONY, PUTIN_MONY_MINUS, MAKER_CD,
                       StateFlag, ACCT_CD, VENDOR_CD, PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, ID,
                       USER_DATE  ,(cbUsedDept_IN.Checked ) );
    if rv <= 0 then
    begin
      MessageDlg('삭제중 에러가 발생했습니다.!!', mtError, [mbOK],0);
      Abort;
    end
    else
    begin
      MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
//        bbt_InSearchClick(bbt_InSearch);  // stringgrid의 처음데이타를 초기화
    end;
  end
  else abort;
end;

procedure TGE4106S0.CDSet_ExtraInBeforeInsert(DataSet: TDataSet);
begin
  if CDSet_ExtraIn.RecordCount <= 0 then  // null 이 들어가는 것 방지
     ed_InSeq.Text := '' ;

  if ed_InSeq.Text <> ''  then
  begin  { Query 후 line 추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 1 }
    CDSet_ExtraIn.First;
    sAssetCls  := Combx_AsstCls.Text ;

  end
  else   { Query 하지 않고 막바로 추가 버튼 클릭하여 SEQ 생성할때... 루틴 1' }
  begin
    CDSet_ExtraIn.First;
    sAssetCls  := Combx_AsstCls.Text ;
  end;

  sOldDte := DateToStr(dtp_Dte.Date); { 요구날짜의 변경유무를 확인하기위해 먼저 변수에 넣어둠. }
  SendMessage(dbgd_In.Handle, WM_KEYDOWN, VK_HOME,1);
end;

procedure TGE4106S0.CDSet_ExtraInNewRecord(DataSet: TDataSet);
begin
 with CDSet_ExtraIn do
  begin
    Edit;

    {추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 2 }
    if ed_InSeq.Text <> '' then
    begin
      FieldByName('A_ASSET_CLS').Value := Combx_AsstCls.Text;
    end
    else  {SEQ를 신규로 생성하는 경우.}
    begin
      FieldByName('A_ASSET_CLS').Value := Combx_AsstCls.Text;
    end;
    FieldByName('StateFlag').Value := 'I' ; // insert 될때 Flag 을 삽입...
   end;
end;

procedure TGE4106S0.CDSet_ExtraInBeforePost(DataSet: TDataSet);
begin
   with CDSet_ExtraIn do begin
      if (FieldByName('QTY').AsFloat <= 0) or (FieldByName('QTY').IsNull) then begin
         MessageDlg('수량을 입력하십시오.!!', mtWarning, [mbOK],0);
         dbgd_In.SelectedField := FieldByName('QTY');
         dbgd_In.SetFocus;
         Abort;
      end;
      if (FieldByName('PUTIN_MONY').AsFloat <= 0) or (FieldByName('QTY').IsNull) then begin
         MessageDlg('금액을 입력하십시오.!!', mtWarning, [mbOK],0);
         dbgd_In.SelectedField := FieldByName('PUTIN_MONY');
         dbgd_In.SetFocus;
         Abort;
      end;

      //2004-09-14
      FieldByName('PRC').AsFloat :=   FieldByName('PUTIN_MONY').AsFloat / FieldByName('QTY').AsFloat;

      if  FieldByName('StateFlag').Value <> 'I' then Exit;
      // insert 될때 Flag 을 삽입...
      {추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 2 }
      if ed_InSeq.Text <> '' then
      begin
        FieldByName('A_ASSET_CLS').Value := Combx_AsstCls.Text;
      end
      else  {SEQ를 신규로 생성하는 경우.}
      begin
        FieldByName('A_ASSET_CLS').Value := Combx_AsstCls.Text;
      end;

      inc(iRecCount);
      CDSet_ExtraIn.FieldByName('A_LINE_NO').Value := iRecCount;
    end;
end;

procedure TGE4106S0.Bbt_PreviewClick(Sender: TObject);
var
rv, date, BIZSNO, PRESI, ADDR, PHONE1 :String;
begin
  { 연결작업시... }
  if (Trim(ed_InSeq.Text) = '') or (ed_Dept.Text= '') then begin
     MessageDlg('입고번호를 입력하십시요.!!', mtWarning, [mbOK],0);
     exit;
  end;

  GE4101R0 := TGE4101R0.Create(Application);

  with GE4101R0.CDSet1  do
   begin
     Active         := False;
     SQL.Clear;
     SQL.Text := '  SELECT Distinct                                                         '
               + '         B.PUTIN_DTE                                        PUTIN_DTE   , '
               + '         C.ACCT_CD                                          ACCT_CD     , '
               + '         A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD   MTR_CD      , '
               + '         A.LINE_NO                                          LINE_NO     , '
               + '         A.EDI_NO                                           EDI_NO      , '
               + '         C.MTR_NM_KOR                                       MTR_NM_KOR  , '
               + '         C.MTR_NM_ENG2                                      MTR_NM_ENG2 , '
               + '         C.SZ                                               SZ          , '
               + '         C.UNT                                              UNT         , '
               + '         C.CASE_UNT                                         CASE_UNT    , '
               + '         A.QTY * ( case C.CONV_QTY                                        '
               + '                       when 0 then  1                                     '
               + '                       else   isnull(C.CONV_QTY,1)                        '
               + '                    end   )                                 QTY         , '
               + '         case C.CONV_QTY                                                  '
               + '             when 0  then  1                                              '
               + '             else    isnull(C.CONV_QTY,1)                                 '
               + '           end                                              CONV_QTY    , '
               + '         A.PRC / ( case C.CONV_QTY                                        '
               + '                     when 0 then  1                                       '
               + '                     else   isnull(C.CONV_QTY,1)                          '
               + '                    end )                                   PRC         , '
               + '         isnull(A.PUTIN_MONY,0)                             MONY        , '
               + '         B.TOT_MONY                                         TOT_MONY    , '
               + '         ''''                                               SUB_DOC_NO  , '
               + '         B.PUTIN_CLS||''-''||B.DEPT_CD||''-''||B.YR||''-''||convert(varchar,B.SEQ)  IN_NO       , '
               + '         round(B.TOT_MONY/1.1, 0)                                                   SUM09       , '
               + '         B.TOT_MONY- round(B.TOT_MONY/1.1, 0)                                       SUM01       , '
               + '         B.VENDOR_CD                     VENDOR_CD   , '
               + '         F.VENDOR_NM                     VENDOR_NM   , '
               + '         F.ADDR                          ADDR        , '
               + '         F.BIZSNO                        BIZSNO      , '
               + '         F.PHONE1                        PHONE       , '
               + '         F.PRESI                         PRESI       , '
               + '         G.CODNAME||''  ''||F.ACCNO      ACCNO         '
               + ' FROM    GEMDPIDT    A  ,                '
               + '         GEMDPICT    B  ,                '
               + '         GEMTCDIT    C  ,                '
               + '         GEVNDIFT    F  ,                '
               + '         (select CCD, CODNAME            '
               + '            from CCCODEST G              '
               + '           where CODEGUBN = ''107'' ) G  '
               + ' WHERE   B.PUTIN_CLS     =  A.PUTIN_CLS  '
               + ' AND     B.DEPT_CD       =  A.DEPT_CD    '
               + ' AND     B.YR            =  A.YR         '
               + ' AND     B.SEQ           =  A.SEQ        '
               + ' AND     C.ASSET_CLS     =  A.ASSET_CLS  '
               + ' AND     C.MTR_CD        =  A.MTR_CD     '
               + ' AND     C.MTR_SUBCD     =  A.MTR_SUBCD  '
               + ' AND     C.BUY_REQ_YN    =  ''Y''        '
               + ' AND     B.VENDOR_CD     =  F.VENDOR_CD  '
               + ' AND     G.CCD           =* F.BNK_CD     '
               + ' AND     A.PUTIN_CLS     =  :PUIN_CLS    '
               + ' AND     A.DEPT_CD       =  :DEPT_CD     '
               + ' AND     A.YR            =  :YR          '
               + ' AND     A.SEQ           =  :SEQ         '
               + ' Group   By B.PUTIN_DTE ,  C.ACCT_CD  ,  A.ASSET_CLS , A.MTR_CD     , A.MTR_SUBCD,  '
               + '            A.EDI_NO    ,  A.LINE_NO  ,  C.MTR_NM_KOR, C.MTR_NM_ENG2, C.SZ       ,  '
               + '            C.UNT       ,  C.CASE_UNT ,  A.QTY       , C.CONV_QTY   , A.PRC      ,  '
               + '            A.PUTIN_MONY,  B.VENDOR_CD,  F.VENDOR_NM , F.ADDR       , F.PHONE1   ,  '
               + '            PRESI       ,  F.BIZSNO   ,  B.TOT_MONY  , B.SUB_DOC_NO , B.PUTIN_CLS,  '
               + '            B.DEPT_CD   ,  B.YR       ,  B.SEQ       , G.CODNAME    , F.ACCNO       '
               + ' order by  A.LINE_NO                                                                ';

     Parameters.ParamByName('PUIN_CLS').value := 'A';
     Parameters.ParamByName('DEPT_CD').value := ed_Dept.Text;
     Parameters.ParamByName('YR').value      := ed_InYr.Text;
     Parameters.ParamByName('SEQ').value     := StrToInt(ed_InSeq.Text);
     Active         := True;

     if  RecordCount < 1 then begin
        MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
        exit;
     end;

   end;
//사업자 등록번호 기타등등
   date := GE4101R0.CDSet1.FieldByName('PUTIN_DTE').AsString;
   rv := BizInfo(date, BIZSNO, PRESI, ADDR, PHONE1);
   GE4101R0.QRLabel19.Caption := BIZSNO;
   GE4101R0.QRLabel50.Caption := ADDR;
   GE4101R0.QRLb4.Caption := PRESI;
   GE4101R0.QRLabel57.Caption := PHONE1;
    

   // 미리보기 버튼 클릭...
   if TBitBtn(Sender).Name = 'Bbt_Preview' then GE4101R0.QuickRep1.PreviewModal
                                           else GE4101R0.QuickRep1.Print;

    GE4101R0.Close;
end;

procedure TGE4106S0.combx_VendorExit(Sender: TObject);
begin
   //2005-01-03
   setCombo_CODE(combx_VendorNm,combx_Vendor.Text);
end;

procedure TGE4106S0.combx_vendornmClick(Sender: TObject);
begin
  //2005-01-03
  combx_Vendor.ItemIndex   := combx_Vendor.Items.IndexOf(getCombo_CODE(combx_VendorNm));
end;

procedure TGE4106S0.dtp_DteChange(Sender: TObject);
begin
   sNewDte := FormatDateTime('YYYY-MM-DD',dtp_Dte.Date);
   ed_InYr.Text := FormatDateTime('YYYY', dtp_Dte.Date);
end;

end.
