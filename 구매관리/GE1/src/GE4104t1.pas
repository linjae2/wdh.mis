{==============================================================================
   화일이름 : GE4104T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 등록관리 반납 불출관리
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4104T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, Spin,     DBSumLst,  
    ADODB, Variants;

type
  TGE4104S1 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    Label12: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Bbt_MtrSearch: TBitBtn;
    BitBtn3: TBitBtn;
    Bbt_Insert: TBitBtn;
    Bbt_Delete: TBitBtn;
    Bbt_Save: TBitBtn;
    Panel2: TPanel;
    Label1: TLabel;
    Label8: TLabel;
    Label5: TLabel;
    dtp_Dte: TDateTimePicker;
    stx_MtrCnt: TStaticText;
    stx_Dept: TStaticText;
    Panel8: TPanel;
    Label6: TLabel;
    Label10: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    StaticText7: TStaticText;
    ed_Seq: TEdit;
    ed_Yr: TEdit;
    bbt_Search: TBitBtn;
    ed_Dept: TEdit;
    Label2: TLabel;
    combx_BackRsn: TComboBox;
    DBNavigator1: TDBNavigator;
    stx_SumMony: TStaticText;
    dbgd_BackOut: TDBGrid;
    sgd_Out: TStringGrid;
    Label3: TLabel;
    Combx_AsstCls: TComboBox;
    stx_AsstCls: TStaticText;
    Bbt_Preview: TBitBtn;
    Label7: TLabel;
    SpeedButton1: TSpeedButton;
    combx_ReceDept: TComboBox;
    stx_ReceDeptNm: TStaticText;
    CDSet_GetCurrQty: TADOQuery;
    CDSet_MtrQry: TADOQuery;
    CDSet_GetAvePrc: TADOQuery;
    CDSet_Cloned: TADOQuery;
    CDSet_BackOut: TADOQuery;
    CDSet_BackOutCaOutNo: TStringField;
    CDSet_BackOutLuBackRsnNm: TStringField;
    CDSet_BackOutLINE_NO: TIntegerField;
    CDSet_BackOutASSET_CLS: TStringField;
    CDSet_BackOutMTR_CD: TStringField;
    CDSet_BackOutMTR_SUBCD: TStringField;
    CDSet_BackOutQTY: TBCDField;
    CDSet_BackOutTOT_MONY: TBCDField;
    CDSet_BackOutEQUIP_MGTNO: TStringField;
    CDSet_BackOutMTR_CNT: TIntegerField;
    CDSet_BackOutTOUT_DTE: TStringField;
    CDSet_BackOutRECE_DEPT_CD: TStringField;
    CDSet_BackOutMTR_NM_KOR: TStringField;
    CDSet_BackOutMTR_NM_ENG: TStringField;
    CDSet_BackOutFRM_CLS: TStringField;
    CDSet_BackOutDRUG_CLS: TStringField;
    CDSet_BackOutSZ: TStringField;
    CDSet_BackOutUNT: TStringField;
    CDSet_BackOutACCT_CD: TStringField;
    CDSet_BackOutAVE_PRC: TBCDField;
    CDSet_BackOutSum_mony: TBCDField;
    CDSet_BackOutStateFlag: TStringField;
    CDSet_BackOutCURR_STCK_QTY: TBCDField;
    CDSet_BackOutBACK_RSN: TStringField;
    DS_BackOut: TDataSource;
    CDS164: TADOQuery;
    DS164: TDataSource;
    ADOQuery1: TADOQuery;
    DBSumList_Mony: TDBSumList;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Bbt_MtrSearchClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure dtp_DteChange(Sender: TObject);
    procedure dtp_DteEnter(Sender: TObject);
    procedure dbgd_BackOutColExit(Sender: TObject);
    procedure bbt_SearchClick(Sender: TObject);
    procedure Bbt_InsertClick(Sender: TObject);
    procedure Bbt_DeleteClick(Sender: TObject);
    procedure Bbt_SaveClick(Sender: TObject);
    procedure CDSet_BackOutAfterDelete(DataSet: TDataSet);
    procedure CDSet_BackOutAfterEdit(DataSet: TDataSet);
    procedure CDSet_BackOutAfterOpen(DataSet: TDataSet);
    procedure CDSet_BackOutBeforeCancel(DataSet: TDataSet);
    procedure CDSet_BackOutBeforeDelete(DataSet: TDataSet);
    procedure CDSet_BackOutBeforeInsert(DataSet: TDataSet);
    procedure CDSet_BackOutCalcFields(DataSet: TDataSet);
    procedure CDSet_BackOutNewRecord(DataSet: TDataSet);
    procedure DS_BackOutStateChange(Sender: TObject);
    procedure Combx_AsstClsChange(Sender: TObject);
    procedure Combx_AsstClsClick(Sender: TObject);
    procedure ed_DeptChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbgd_BackOutKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBSumList_MonySumListChanged(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBNavigator1BeforeAction(Sender: TObject;
      Button: TNavigateBtn);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure combx_ReceDeptClick(Sender: TObject);
    procedure combx_ReceDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure combx_ReceDeptExit(Sender: TObject);
  private
    sAssetCls, sSubCd, sNewDte, sOldDte, OldToTMony : String;  // insert시 생기는 공백을 채우기위한 변수선언
    iRecCount : Integer;      // line_no 증가 위한 변수
    DateChangeTag : Integer;  // 불출번호생성시에는 날짜 수정가능하지만, 일단생성되면 날짜변경 불가능 위한 태그

    ROW_CNT, TOUT_CLS, DEPT_CD, YR, SEQ, I_SLP_CLS, I_DEPT_CD, I_YR, RECE_DEPT_CD,
    TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, ID, USER_DATE,
    TOUT_NO, TOUT_NO_noseq, FIS_DTE, YR_MON, DTE, BACK_RSN : String;

    LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, CURR_STCK_QTY, QTY, QTY_MINUS, TOUT_MONY,
    TOUT_MONY_MINUS, StateFlag, ACCT_CD, AVE_PRC : Variant;

    procedure VariantCreate(ROW_CNT : Integer);
    procedure StaticTextInit;
    procedure StringGridInit;
    function  SetVariantData(DataSet : TAdoQuery; ROW_CNT : Integer ; SingleDelete : String): Boolean;
    procedure GetAvePrc;
    procedure QtyByAvePrc;
    function  ReadyToGo(SingleDelete:String): Boolean; // true 그냥 Exit 했을때 if singleDelete = 'y' then 한줄 지우기
    function  IsCodeValid: Boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4104S1: TGE4104S1;

implementation

uses DBT1, DBT0, GE8201T0, GeFunc, GEWait, ge1_t_06_c,  GE4103T1,       //GE4103B0,
   GE8206T0;

{$R *.DFM}

procedure TGE4104S1.StringGridInit;
var
   i : Integer;
begin
   with sgd_Out, CDSet_BackOut do
   begin
     for i := 1 to (RowCount) do
     begin
      Cells[0,i] := '0';
      Cells[1,i] := '0';
     end;

     DisableControls;
     RowCount := CDSet_BackOut.RecordCount + 2;
     First;
     for i := 1 to (RecordCount) do
     begin
      if RecordCount = 0 then
      begin
        Cells[0,i] := '0';
        Cells[1,i] := '0';
      end
      else
      begin
        Cells[0,i] := FieldByName('QTY').Value;
        Cells[1,i] := FieldByName('Sum_mony').Value;
      end;
      Next;
     end;
     EnableControls;
   end;
end;

procedure TGE4104S1.StaticTextInit;
begin
   Combx_AsstCls.Text   := '1';
   combx_ReceDept.Text    := '';
   stx_ReceDeptNm.Caption := '';
//   stx_Dept.Caption     := '';
end;

procedure TGE4104S1.VariantCreate(ROW_CNT : Integer);
begin
   LINE_NO       := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   ASSET_CLS     := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   MTR_CD        := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   MTR_SUBCD     := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   CURR_STCK_QTY := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   QTY           := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   QTY_MINUS     := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   TOUT_MONY     := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   TOUT_MONY_MINUS := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   StateFlag     := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   ACCT_CD       := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   AVE_PRC       := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
end;

function TGE4104S1.SetVariantData(DataSet : TADOQuery; ROW_CNT : Integer ; SingleDelete : String): Boolean;
var
   i, j : Integer;
begin
   with DataSet do begin
     if SingleDelete = 'N' then
       First;
      i := 0;
      for j := 0 to RecordCount -1 do
      begin
        LINE_NO[i]       := FieldByName('LINE_NO').AsString;
        ASSET_CLS[i]     := Combx_AsstCls.Text;
        MTR_CD[i]        := FieldByName('MTR_CD').AsString;
        MTR_SUBCD[i]     := FieldByName('MTR_SUBCD').AsString;
        CURR_STCK_QTY[i] := FieldByName('CURR_STCK_QTY').AsString;

        if (FieldByName('QTY').AsFloat = 0) then
        begin
          MessageDlg(''''+'0'+''''+' 이 아닌 불출수량을 입력하세요.!!', mtWarning, [mbOK],0);
          Result := False;
          exit;
        end;
        if dbgd_BackOut.Fields[10].AsString <> 'I' then
        begin
           { 불출수량 수정여부 체크....(불출수량-처음불출수량 <>= 0 ?? }
           if (FieldByName('QTY').AsFloat - StrToFloat(sgd_Out.Cells[0,i+1])) = 0 then // 수정이 안된경우..
           begin
              QTY[i] := FieldByName('QTY').AsString;
              QTY_MINUS[i] := '0';
           end
           else        // 불출 수량이 수정이 된경우
           begin
              QTY_MINUS[i] := FloatToStr(FieldByName('QTY').AsFloat - StrToFloat(sgd_Out.Cells[0,i+1]));
              QTY[i] := FloatToStr(StrToFloat(QTY_MINUS[i])+ StrToFloat(sgd_Out.Cells[0,i+1]));
           end;

           if (FieldByName('Sum_mony').AsFloat - StrToFloat(sgd_Out.Cells[1,i+1])) = 0 then
           begin
              TOUT_MONY[i]  := FieldByName('Sum_mony').AsString;
              TOUT_MONY_MINUS[i]  := '0';
           end
           else
           begin
              TOUT_MONY_MINUS[i]  := FloatToStr(FieldByName('Sum_mony').AsFloat - StrToFloat(sgd_Out.Cells[1,i+1]));
              TOUT_MONY[i]  := FloatToStr(StrToFloat(TOUT_MONY_MINUS[i])+ StrToFloat(sgd_Out.Cells[1,i+1]));
           end;
        end
        else begin
           { 불출수량 수정여부 체크....(불출수량-처음불출수량 <>= 0 ?? }
           if (FieldByName('QTY').AsFloat = 0) then // 수정이 안된경우..
           begin
              QTY[i] := FieldByName('QTY').AsString;
              QTY_MINUS[i] := '0';
           end
           else        // 불출 수량이 수정이 된경우
           begin
              QTY_MINUS[i] := FloatToStr(FieldByName('QTY').AsFloat);
              QTY[i] := FloatToStr(StrToFloat(QTY_MINUS[i]));
           end;

           if (FieldByName('Sum_mony').AsFloat) = 0 then
           begin
              TOUT_MONY[i]  := FieldByName('Sum_mony').AsString;
              TOUT_MONY_MINUS[i]  := '0';
           end
           else
           begin
              TOUT_MONY_MINUS[i]  := FloatToStr(FieldByName('Sum_mony').AsFloat);
              TOUT_MONY[i]  := FloatToStr(StrToFloat(TOUT_MONY_MINUS[i]));
           end;
        end;

        StateFlag[i]     := FieldByName('StateFlag').AsString;
        ACCT_CD[i]       := dbgd_BackOut.Fields[11].Value;
        AVE_PRC[i]       := dbgd_BackOut.Fields[7].Value;
        if singleDelete = 'N' then
           Next
        else exit;
        inc(i);
      end;
      Result := True;
   end;
end;

procedure TGE4104S1.GetAvePrc;
begin
  // 이동평균단가구하는 루틴...
   with CDSet_BackOut do
   begin
       if not Active then exit;
       CDSet_GetAvePrc.Active := False;
       CDSet_GetAvePrc.SQL.Clear;
       CDSet_GetAvePrc.SQL.Text := ' Select A.OCC_DTE                A_OCC_DTE,             '
                                 + '       isnull(A.T_STCK,  0 )     A_T_STCK,              '
                                 + '       isnull(A.T_STCK_MONY, 0)  A_T_STCK_MONY,         '
                                 + '       isnull(A.AVE_PRC,0)       A_AVE_PRC              '
                                 + '  from GEMAVPRT A                                       '
                                 + ' Where A.ASSET_CLS = :I_ASSET_CLS                       '
                                 + '   And A.MTR_CD    = :I_MTR_CD                          '
                                 + '   And A.MTR_SUBCD = :I_MTR_SUBCD                       '
                                 + '   And A.OCC_DTE   = (Select max(AA.OCC_DTE)            '
                                 + '                       from  GEMAVPRT AA                '
                                 + '                      where  AA.ASSET_CLS = A.ASSET_CLS '
                                 + '                        And  AA.MTR_CD    = A.MTR_CD    '
                                 + '                        And  AA.MTR_SUBCD = A.MTR_SUBCD '
                                 + '                        And  AA.OCC_DTE  <= :I_OCC_DTE) ';
       with CDSet_GetAvePrc.Parameters do
       begin
         ParamByName('I_ASSET_CLS').Value := Combx_AsstCls.Text;
         ParamByName('I_MTR_CD').Value    := dbgd_BackOut.Fields[0].Text;
         ParamByName('I_MTR_SUBCD').Value := dbgd_BackOut.Fields[1].Text;
         ParamByName('I_OCC_DTE').Value   := FormatDateTime('YYYY-MM-DD',dtp_Dte.Date);
       end;
       CDSet_GetAvePrc.Active := True;
       CDSet_BackOut.Edit;
       if CDSet_GetAvePrc.RecordCount = 0 then
         dbgd_BackOut.Fields[7].Value := 0.0
       else
         dbgd_BackOut.Fields[7].Value := CDSet_GetAvePrc.FieldByName('A_AVE_PRC').Value ; //이동평균단가 셋팅
   end;
end;

function TGE4104S1.ReadyToGo(SingleDelete:String): Boolean; // true 그냥 Exit 했을때 if singleDelete = 'y' then 한줄 지우기
var                                                                                // else 입고지시번호 홀랑 지우기
   YNum : Integer;
begin
    Result := True;
    with CDSet_BackOut do
    begin
      if RecordCount = 0 then
      begin
        MessageDlg('불출할 물품을 입력하십시요.!!', mtWarning, [mbOK],0);
        Cancel;
        exit;
      end;
      if SingleDelete <>'Y' then  // 불출번호삭제 및  SEQ 생성 , 수정
      begin
        First;
        ROW_CNT       := stx_MtrCnt.Caption ; // 물품건수와 동일함.(즉, 선택된 물품의 갯수= row_cnt)
      end else ROW_CNT  := '1' ;              // singleDelete인 경우

      if (ROW_CNT = '0') or (ROW_CNT = ' ') then
      begin
        MessageDlg('불출할 물품을 입력하십시요.!!', mtWarning, [mbOK],0);
        exit;
      end;

      TOUT_CLS      := 'C';
      DEPT_CD       := ed_Dept.Text;
      YR            := ed_Yr.Text;
      I_SLP_CLS     := TOUT_CLS;
      I_DEPT_CD     := DEPT_CD;
      I_YR          := YR;
      SEQ           := ed_Seq.Text;

      VariantCreate(StrToInt(ROW_CNT));

      DTE           := DateToStr(dtp_Dte.Date);
      RECE_DEPT_CD  := combx_ReceDept.Text;
      TOUT_DTE      := DTE;
      MTR_CNT       := stx_MtrCnt.Caption;
      TOT_MONY      := CurrToStr(DBSumList_Mony.SumCollection.items[0].SumValue);
      BACK_RSN      := Copy(combx_BackRsn.Text,1,1);

      TOUT_CLS_CD   := '';
      ID            := s_UserId;
      USER_DATE     := DateToStr(Date);

      TOUT_NO       := TOUT_CLS+ ConCatDept(DEPT_CD) + YR + SEQ ;            // 불출전표 <--  singleline Delete하기 위한 것
      TOUT_NO_noseq := TOUT_CLS+ ConCatDept(DEPT_CD) + YR ; // 불출번호생성시 불출전표테이블 생성,수정용
      FIS_DTE       := copy(DTE,1,4)+copy(DTE,6,2)+copy(DTE,9,2);  // 불출전표
      YR_MON        := Copy(DTE,1,7);                              // 물품재고현황일통계테이블->32일자 월통계 Update하기 위함
      if not(SetVariantData(CDSet_BackOut, StrToInt(ROW_CNT),SingleDelete)) then exit;
    end; // with cdset end...

    Result := False;
end;


// 조회시 불출수량*이동평균단가 결과를 불출금액란에 셋팅하는 루틴..
procedure TGE4104S1.QtyByAvePrc;
begin
  with CDSet_BackOut do
  begin
    if not(Active) then exit;
    First;
    while not EOF do
    begin
      Edit;
      dbgd_BackOut.Fields[8].AsFloat := round(dbgd_BackOut.Fields[6].AsFloat * dbgd_BackOut.Fields[7].AsFloat);
      Next;
    end;
  end;
end;

//사용자가 입력한 코드가 유효한지 여부를 체크하는 함수
function TGE4104S1.IsCodeValid: Boolean;
begin
 Result := False;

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

procedure TGE4104S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.CDSet_Dept.Active := False;

   Action := caFree;
   GE4104S1 := nil;
end;

procedure TGE4104S1.BitBtn1Click(Sender: TObject);
begin
   release;
   GE4104S1 := nil;
end;

procedure TGE4104S1.FormCreate(Sender: TObject);
begin
  ShowWait(4);
  Application.ProcessMessages;

  dtp_Dte.Date := Date;
  sgd_Out.Cells[0,0] := '처음불출수량';
  sgd_Out.Cells[1,0] := '처음합계';
  DateChangeTag := 0 ;

  // 수신 부서
  with DM1.CDSet_Dept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_ReceDept.Items.Add(FieldbyName('DEPT_CD').AsString); // 수신 부서
      Next;
    end;
  end;

   {반납사유}
  with CDS164 do
  begin
     Close;
     Open;
     if combx_BackRsn.Items.Count <= 0 then
     begin
       First;
       while not EOF do
       begin
//         if (FieldbyName('CCD').AsString <> '1') and (FieldbyName('CCD').AsString <> '2') then
         combx_BackRsn.Items.Add(FieldbyName('CCD').AsString + ' ' + FieldbyName('CODNAME').AsString);
         Next;
       end;
     end;
  end;

  CDSet_BackOut.Close;
  CDSet_BackOut.Open;
  CDSet_BackOut.Insert;

  HideWait;
end;

procedure TGE4104S1.Bbt_MtrSearchClick(Sender: TObject);
begin
   if (GE8201S0 = nil) then Application.CreateForm(TGE8201S0, GE8201S0)
                       else BringWindowToTop(GE8201S0.Handle);
   GE8201S0.hCallForm := Self.Handle;

end;

procedure TGE4104S1.FormActivate(Sender: TObject);
var
   i, nPos : Integer;
   sSubCD, sAsset, sCD : String;
begin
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

      with CDSet_BackOut do begin
         Insert;
         FieldByName('ASSET_CLS').AsString := sAsset;
         FieldByName('MTR_CD').AsString    := sCD;
         FieldByName('MTR_SUBCD').AsString := sSubCD;
         dbgd_BackOutColExit(dbgd_BackOut);
         if (State = dsInsert) then Post;
      end;
   end;
end;

procedure TGE4104S1.dtp_DteChange(Sender: TObject);
var
  TempMark : TBookMark;
begin
 {불출일자가 변경되면 이동평균단가와 바뀐 날짜에 해당하는 현재고량이 변경된다.}
  sNewDte := DateToStr(dtp_Dte.Date);
  ed_Yr.Text := Copy(DateToStr(dtp_Dte.Date),1,4);

  { 이동평균단가구하는 루틴...}
   with CDSet_BackOut do
   begin
     if not Active then exit;
     if dbgd_BackOut.Fields[0].Text = '' then exit;
     Screen.Cursor := crHourGlass;
     TempMark := GetBookMark;
     First;

     while not EOF do
     begin
 {별도의 데이터셋 오픈하던것을  GetAvePrc와 중복되므로 프로시져를 호출하게 변경
       CDSet_GetAvePrc.Active := False;
       with EP_GetAvePrc.SelectRPC.Params do
       begin
         ParamByName('I_ASSET_CLS').Value := Combx_AsstCls.Text;
         ParamByName('I_MTR_CD').Value    := dbgd_BackOut.Fields[0].Text;
         ParamByName('I_MTR_SUBCD').Value := dbgd_BackOut.Fields[1].Text;
         ParamByName('I_OCC_DTE').Value   := FormatDateTime('YYYY-MM-DD',dtp_Dte.Date);
       end;
       CDSet_GetAvePrc.Active := True;



       // 구한 이동평균단가*불출수량을 불출금액란에 셋팅하는 루틴...
       CDSet_BackOut.Edit;
       dbgd_BackOut.Fields[7].Value := CDSet_GetAvePrc.FieldByName('A_AVE_PRC').Value ; //이동평균단가 셋팅
}
       GetAvePrc;  //구한 이동평균단가*불출수량을 불출금액란에 셋팅하는 루틴
       dbgd_BackOut.Fields[8].AsFloat := round(dbgd_BackOut.Fields[6].AsFloat * dbgd_BackOut.Fields[7].AsFloat); // 불출수량*이동평균단가계산결과를 불출금액란에 셋팅

       {특정시점의 현재고량 조회}
       CDSet_GetCurrQty.Active := False;

       CDSet_GetCurrQty.SQL.Clear;
       CDSet_GetCurrQty.SQL.Text := ' Select  isnull(A.B_M_STCK_QTY,0) CURR_STCK_QTY             '
                                  + '   From  GEMTSTDT A                                         '
                                  + '  Where  A.ASSET_CLS = :I_ASSET_CLS                         '
                                  + '    And  A.MTR_CD    = :I_MTR_CD                            '
                                  + '    And  A.MTR_SUBCD = :I_MTR_SUBCD                         '
                                  + '    And  A.DTE       = (select Max(AA.DTE)                  '
                                  + '                          from GEMTSTDT AA                  '
                                  + '                         Where AA.ASSET_CLS  = A.ASSET_CLS  '
                                  + '                           And AA.MTR_CD     = A.MTR_CD     '
                                  + '                           And AA.MTR_SUBCD  = A.MTR_SUBCD  '
                                  + '                           And AA.DTE       <= :I_DTE )     ';
       with CDSet_GetCurrQty.Parameters do
       begin
         ParamByName('I_ASSET_CLS').Value := FieldByName('ASSET_CLS').Value;
         ParamByName('I_MTR_CD').Value    := FieldByName('MTR_CD').Value;
         ParamByName('I_MTR_SUBCD').Value := FieldByName('MTR_SUBCD').Value;
         ParamByName('I_DTE').Value       := DateToStr(dtp_Dte.Date);
       end;
       CDSet_GetCurrQty.Active := True;
       CDSet_BackOut.Edit;
       dbgd_BackOut.Fields[5].Value  := CDSet_GetCurrQty.FieldByName('CURR_STCK_QTY').AsFloat ; // 현재고량
       Next;
     end;
     GotoBookmark(TempMark);
     FreeBookmark(TempMark);
     Screen.Cursor := crdefault;
   end;
end;

procedure TGE4104S1.dtp_DteEnter(Sender: TObject);
begin
 //  불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
  dtp_Dte.Enabled := not(DateChangeTag = 1);  //

end;

procedure TGE4104S1.dbgd_BackOutColExit(Sender: TObject);
var
 sAssetCls, sMtrCd,  A_ASSET_CLS,A_MTR_CD,A_MTR_SUBCD, sCurrQty : String;
 i : Integer;
begin
    // tab을 누르면 물품코드로 조회 및 금액계산하는 루틴...
    if CDSet_BackOut.State = dsBrowse then
    begin
      if dbgd_BackOut.SelectedIndex = 8 then
      begin
        if not(CDSet_BackOut.EOF) then
          SendMessage(dbgd_BackOut.handle, WM_KEYDOWN, VK_HOME,1)
        else Abort;
      end;
      exit;
    end;

    case dbgd_BackOut.SelectedIndex of
      0..1 :     // 입력한 자료의 Duplication을 방지/감지하는 Routine ....
          if Trim(dbgd_BackOut.Fields[0].text) = '' then
          begin
            MessageDlg('물품코드를 입력하십시요.!!', mtWarning, [mbOK],0);
            CDSet_BackOut.Cancel;
            exit;
          end
          else begin
             sAssetCls := Combx_AsstCls.Text ;
             sMtrCd    := dbgd_BackOut.Fields[0].text;
             if dbgd_BackOut.Fields[1].text = '' then
                sSubCd    := '01'
             else
                sSubCd    := dbgd_BackOut.Fields[1].text;
             CDSet_BackOut.Edit;
             dbgd_BackOut.Fields[1].text := sSubCd;

             CDSet_Cloned.Clone(CDSet_BackOut);   // 새로운 DataSet을 생성, 커서를 가짐.

             if  CDSet_Cloned.Locate('ASSET_CLS;MTR_CD;MTR_SUBCD', VarArrayOf([sAssetCls,sMtrCd,sSubCd]),[]) then
             begin
               MessageDlg('물품코드가 이미 존재합니다.!!', mtWarning, [mbOK],0);
               CDSet_BackOut.Edit;
               CDSet_BackOut.Cancel;
               dbgd_BackOut.SelectedIndex := 0;   // 커서의 위치를 맨앞으로 이동
               exit;
             end;

             // 물품코드를 입력시 오른쪽 칼럼에 조회결과를 보여준다.
             if (dbgd_BackOut.Fields[0].text <> '') then  // 물품코드필드 내용이 있는지 여부 체크..
             begin
                CDSet_MtrQry.Active := False;
                CDSet_MtrQry.SQL.Clear;
                CDSet_MtrQry.SQL.Text := ' Select                                                   '
                                       + '        A.ASSET_CLS              ASSET_CLS,               '
                                       + '        A.MTR_CD                 MTR_CD,                  '
                                       + '        A.MTR_SUBCD              MTR_SUBCD,               '
                                       + '        A.ACCT_CD                ACCT_CD,                 '
                                       + '        A.VENDOR_CD              VENDOR_CD,               '
                                       + '        A.MAKER_CD               MAKER_CD,                '
                                       + '        A.MTR_NM_KOR             MTR_NM_KOR,              '
                                       + '        A.SZ                     SZ,                      '
                                       + '        A.UNT                    UNT,                     '
                                       + '        isnull(B.B_M_STCK_QTY,0) CURR_STCK_QTY            '
                                       + '  From  GEMTCDIT A, GEMTSTDT B                            '
                                       + ' Where  A.ASSET_CLS   = B.ASSET_CLS                       '
                                       + '   And  A.MTR_CD      = B.MTR_CD                          '
                                       + '   And  A.MTR_SUBCD   = B.MTR_SUBCD                       '
                                       + '   And  A.ASSET_CLS   = :I_ASSET_CLS                      '
                                       + '   And  A.MTR_CD      = :I_MTR_CD                         '
                                       + '   And  A.MTR_SUBCD   = :I_MTR_SUBCD                      '
                                       + '   And  A.BUY_REQ_YN  = ''Y''                             '
                                       + '   And  B.DTE       = (select Max(AA.DTE)                 '
                                       + '                         from GEMTSTDT AA                 '
                                       + '                        Where AA.ASSET_CLS  = A.ASSET_CLS '
                                       + '                          And AA.MTR_CD     = A.MTR_CD    '
                                       + '                          And AA.MTR_SUBCD  = A.MTR_SUBCD '
                                       + '                          And AA.DTE       <= :I_DTE )    ';

                CDSet_MtrQry.Parameters.ParamByName('I_ASSET_CLS').value := Combx_AsstCls.Text ;
                CDSet_MtrQry.Parameters.ParamByName('I_MTR_CD').value    := sMtrCd;
                CDSet_MtrQry.Parameters.ParamByName('I_MTR_SUBCD').value := sSubCd;
                CDSet_MtrQry.Parameters.ParamByName('I_DTE').value    := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);

                CDSet_MtrQry.Active := True;

                if CDSet_MtrQry.RecNo < 1 then
                begin
                  CDSet_MtrQry.Active := False;
                  CDSet_MtrQry.SQL.clear;
                  CDSet_MtrQry.SQL.Text := ' select  ASSET_CLS,                               '
                                         + '         MTR_CD,                                  '
                                         + '         MTR_SUBCD,                               '
                                         + '         ACCT_CD,                                 '
                                         + '         VENDOR_CD,                               '
                                         + '         MAKER_CD,                                '
                                         + '         MTR_NM_KOR,                              '
                                         + '         SZ,                                      '
                                         + '         UNT,                                     '
                                         + '         convert(numeric(12,2),0.0) CURR_STCK_QTY '
                                         + '   from GEMTCDIT                                  '
                                         + '  Where BUY_REQ_YN   = ''Y''                      '
                                         + '    And  ASSET_CLS    = :I_ASSET_CLS              '
                                         + '    And  MTR_CD       = :I_MTR_CD                 '
                                         + '    And  MTR_SUBCD    = :I_MTR_SUBCD              ';


                  CDSet_MtrQry.Parameters.ParamByName('I_ASSET_CLS').value := Combx_AsstCls.Text ;
                  CDSet_MtrQry.Parameters.ParamByName('I_MTR_CD').value    := sMtrCd;
                  CDSet_MtrQry.Parameters.ParamByName('I_MTR_SUBCD').value := sSubCd;
                  CDSet_MtrQry.Active := True;
                  if CDSet_MtrQry.RecNo < 1 then
                  begin
                    MessageDlg('물품코드가 존재하지 않습니다. 물품코드를 확인후 입력하세요.!!', mtWarning, [mbOK],0);
                    CDSet_BackOut.Cancel;
                    dbgd_BackOut.SelectedIndex := 0;   // 커서의 위치를 맨앞으로 이동
                    exit;
                  end;
                end;
                CDSet_BackOut.Edit;
                with dbgd_BackOut.Columns do
                begin
                  Items[2].Field.Value := CDSet_MtrQry.FieldByName('MTR_NM_KOR').value;
                  Items[3].Field.Value := CDSet_MtrQry.FieldByName('SZ').value;
                  Items[4].Field.Value := CDSet_MtrQry.FieldByName('UNT').value;
                  Items[5].Field.Value := CDSet_MtrQry.FieldByName('CURR_STCK_QTY').AsFloat;
                  Items[11].Field.Value := CDSet_MtrQry.FieldByName('ACCT_CD').value;
                end;
                GetAvePrc; // 이동평균단가 셋팅을 위하여....
             end;
          end;
      6 :
          if (dbgd_BackOut.Fields[6].Text <> '') and (dbgd_BackOut.Fields[6].AsFloat > 0) then
          begin
            if dbgd_BackOut.Fields[10].Text = 'I' then // {생성}
              sCurrQty := '0'
            else
              sCurrQty := sgd_Out.Cells[0,CDSet_BackOut.RecNo];

               { 불출수량(처음) +현재고량 >= 변경된 수량 이어야함}
            if StrToFloat(sCurrQty)+(dbgd_BackOut.Fields[5].AsFloat) < (dbgd_BackOut.Fields[6].AsFloat) then
            begin
              MessageDlg('불출수량이 현재고수량을 초과합니다. '+#13+#13+' 수량을 다시 입력하십시요.!!', mtWarning, [mbOK],0);
              dbgd_BackOut.SelectedIndex := 6;
              dbgd_BackOut.Fields[6].AsFloat := 0;
            end
            else
            begin  //불출금액 = 불출수량 * 이동평균단가
              dbgd_BackOut.Fields[8].AsFloat := round(dbgd_BackOut.Fields[6].AsFloat* dbgd_BackOut.Fields[7].AsFloat);
              CDSet_BackOut.Post;
              SendMessage(dbgd_BackOut.handle, WM_KEYDOWN, VK_DOWN,1);
              SendMessage(dbgd_BackOut.handle, WM_KEYDOWN, VK_HOME,1);
            end;
          end
          else begin
             MessageDlg(''''+'0'+''''+' 보다 큰 불출수량를 입력하세요.!!', mtWarning, [mbOK],0);
             SendMessage(dbgd_BackOut.handle, WM_KEYDOWN, VK_Right,1);
             PostMessage(dbgd_BackOut.Handle,WM_KeyDown, Vk_Left,0);
          end;
    end; // case ends....
end;

procedure TGE4104S1.bbt_SearchClick(Sender: TObject);
begin
   if TBitBtn(Sender).Name = 'bbt_Search' then
   begin
      ShowWait(1);
      Application.ProcessMessages;
   end;
  stx_SumMony.Caption := '0';

  with CDSet_BackOut do
  begin
    Active := False;
    Close;
    SQL.Clear;
    SQL.Text := ' Select                                                      '
              + '        A.LINE_NO                          LINE_NO,          '
              + '        A.ASSET_CLS                        ASSET_CLS,        '
              + '        A.MTR_CD                           MTR_CD,           '
              + '        A.MTR_SUBCD                        MTR_SUBCD,        '
              + '        A.QTY                              QTY,              '
              + '        isnull(D.TOT_MONY,0)               TOT_MONY,         '
              + '        D.EQUIP_MGTNO                      EQUIP_MGTNO,      '
              + '        isnull(D.MTR_CNT,0)                MTR_CNT,          '
              + '        D.TOUT_DTE                         TOUT_DTE,         '
              + '        D.RECE_DEPT_CD                     RECE_DEPT_CD,     '
              + '        C.MTR_NM_KOR                       MTR_NM_KOR,       '
              + '        isnull(C.MTR_NM_ENG2,C.MTR_NM_KOR) MTR_NM_ENG,       '
              + '        C.FRM_CLS                          FRM_CLS,          '
              + '        C.DRUG_CLS                         DRUG_CLS,         '
              + '        C.SZ                               SZ,               '
              + '        C.UNT                              UNT,              '
              + '        C.ACCT_CD                          ACCT_CD,          '
              + '        convert(numeric(19,5),0.0)         AVE_PRC,          '
              + '        convert(numeric(16,2),0.0)         Sum_mony,         '
              + '        '' ''                              StateFlag,        '
              + '        isnull(B.B_M_STCK_QTY,0)           CURR_STCK_QTY,    '
              + '        isnull(D.BACK_RSN,'' '')           BACK_RSN          '
              + ' From   GEMDPODT A, GEMTSTDT B, GEMTCDIT C, GEMDPOCT D       '
              + ' Where A.ASSET_CLS    = B.ASSET_CLS                          '
              + '   And A.MTR_CD       = B.MTR_CD                             '
              + '   And A.MTR_SUBCD    = B.MTR_SUBCD                          '
              + '   And A.ASSET_CLS    = C.ASSET_CLS                          '
              + '   And A.MTR_CD       = C.MTR_CD                             '
              + '   And A.MTR_SUBCD    = C.MTR_SUBCD                          '
              + '   And C.BUY_REQ_YN   = ''Y''                                '
              + '   And A.TOUT_CLS     = D.TOUT_CLS                           '
              + '   And A.DEPT_CD      = D.DEPT_CD                            '
              + '   And A.YR           = D.YR                                 '
              + '   And A.SEQ          = D.SEQ                                '
              + '   And A.TOUT_CLS     = ''C''                                '
              + '   And A.DEPT_CD      = :I_DEPT_CD                           '
              + '   And A.YR           = :I_YR                                '
              + '   And A.SEQ          = :I_SEQ                               '
              + '   And B.DTE          = (select Max(AA.DTE)                  '
              + '                           from GEMTSTDT AA                  '
              + '                          Where AA.ASSET_CLS  = A.ASSET_CLS  '
              + '                            And AA.MTR_CD     = A.MTR_CD     '
              + '                            And AA.MTR_SUBCD  = A.MTR_SUBCD  '
              + '                            And  AA.DTE       <= D.TOUT_DTE )'
              + '   And D.BACK_RSN NOT IN (''1'',''2'')                       '
              + '   And D.BACK_RSN IS NOT NULL                                ';

    Parameters.ParamByName('I_DEPT_CD').value  := ed_Dept.Text;
    Parameters.ParamByName('I_YR').value       := ed_Yr.Text;
    Parameters.ParamByName('I_SEQ').value      := StrToIntDef(ed_Seq.Text,0);
    Active := True;
    if TBitBtn(Sender).Name = 'bbt_Search' then
       HideWait;
    iRecCount := 0;

    if (RecordCount < 1) and (TBitBtn(Sender).Name = 'bbt_Search') then
    begin
      Active := False;
     SQL.Clear;
      SQL.Text := ' select                                           '
                + '        A.LINE_NO                  LINE_NO,       ' 
                + '        A.ASSET_CLS                ASSET_CLS,     '
                + '        A.MTR_CD                   MTR_CD,        '
                + '        A.MTR_SUBCD                MTR_SUBCD,     '
                + '        isnull(A.QTY,0)            QTY,           '
                + '        B.RECE_DEPT_CD             RECE_DEPT_CD,  '
                + '        B.TOUT_DTE                 TOUT_DTE,      '
                + '        isnull(B.MTR_CNT,0)        MTR_CNT,       '
                + '        isnull(B.TOT_MONY,0)       TOT_MONY,      '
                + '        B.EQUIP_MGTNO              EQUIP_MGTNO,   '
                + '        C.MTR_NM_KOR               MTR_NM_KOR,    '
                + '        C.MTR_NM_ENG2              MTR_NM_ENG,    '                          
                + '        C.FRM_CLS                  FRM_CLS,       '                
                + '        C.DRUG_CLS                 DRUG_CLS,      '                 
                + '        C.SZ                       SZ,            '
                + '        C.UNT                      UNT,           '
                + '        C.ACCT_CD                  ACCT_CD,       '
                + '        convert(numeric(19,5),0.0) AVE_PRC,       '
                + '        convert(numeric(16,2),0.0) Sum_mony,      '
                + '        convert(numeric(12,2),0.0) CURR_STCK_QTY, '
                + '        '' ''                      StateFlag,     '
                + '        isnull(B.BACK_RSN,'' '')   BACK_RSN       '
                + '  from  GEMDPODT A, GEMDPOCT B, GEMTCDIT C        '
                + '  Where A.TOUT_CLS  = B.TOUT_CLS                  '
                + '   And  A.DEPT_CD   = B.DEPT_CD                   '
                + '   And  A.YR        = B.YR                        '
                + '   And  A.SEQ       = B.SEQ                       '
                + '   And  A.ASSET_CLS = C.ASSET_CLS                 '
                + '   And  A.MTR_CD    = C.MTR_CD                    '
                + '   And  A.MTR_SUBCD = C.MTR_SUBCD                 '
                + '   And  A.TOUT_CLS  = ''C''                       '
                + '   And  A.DEPT_CD   = :I_DEPT_CD                  '
                + '   And  A.YR        = :I_YR                       '
                + '   And  A.SEQ       = :I_SEQ                      '
                + '   And  B.BACK_RSN NOT IN (''1'',''2'')           '
                + '   And  B.BACK_RSN IS NOT NULL                    ';

      Parameters.ParamByName('I_DEPT_CD').value  := ed_Dept.Text;
      Parameters.ParamByName('I_YR').value       := ed_Yr.Text;
      Parameters.ParamByName('I_SEQ').value      := StrToIntDef(ed_Seq.Text,0);
      
      Active := True;
      if (RecordCount < 1) and ( TBitBtn(Sender).Name = 'bbt_Search') then
      begin
        MessageDlg('자료가 없습니다!!', mtInformation, [mbOK],0);
        StaticTextInit;
        ed_Seq.SelectAll;
        ed_Seq.SetFocus;
        exit;
      end;
    end;


    if FieldbyName('ASSET_CLS').AsString = '' then Combx_AsstCls.Text  := '1'
    else  Combx_AsstCls.Text  := FieldbyName('ASSET_CLS').AsString;
    Combx_AsstClsChange(Sender);
    combx_BackRsn.Text  := FieldByName('BACK_RSN').AsString + ' ' + FieldByName('LuBackRsnNm').AsString;
    combx_ReceDept.Text := FieldByName('RECE_DEPT_CD').AsString;
    combx_ReceDeptClick(Sender);
//    stx_Dept.Caption := GetDeptNm(ed_Dept.Text);
  end;

  dtp_DteChange(Sender); // 이동평균단가 셋팅을 위하여....
  QtyByAvePrc;           // 불출수량*이동평균단가 결과를 불출금액란에 셋팅하는 루틴.
  StringGridInit;
  FlagClear(CDSet_BackOut, 'StateFlag'); // 이동평균단가셋팅작업때문에 생긴 'E'를 제거하는 루틴.
  DateChangeTag := 1 ; // 불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.

  if CDSet_BackOut.RecordCount > 0 then
  begin
    CDSet_BackOut.Last;
    iRecCount :=  CDSet_BackOut.FieldByName('LINE_NO').Value;
  end;

end;

procedure TGE4104S1.Bbt_InsertClick(Sender: TObject);
begin
    StaticTextInit;
    ed_Seq.Text := '';
    bbt_SearchClick(Sender);
    CDSet_BackOut.Insert;
    stx_Dept.Caption := GetDeptNm(ed_Dept.Text);
    stx_MtrCnt.Caption := '0';
    DateChangeTag := 0 ; // 불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
    dtp_Dte.Enabled := True;
end;

procedure TGE4104S1.Bbt_DeleteClick(Sender: TObject);
var  rv : Longint;
begin
   if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(Date)), dtp_Dte.Date) then exit; // 마감일 채크
   if (Trim(ed_Seq.Text)= '') or (ed_Dept.Text = '') then
   begin
     MessageDlg('삭제할 반납불출번호를 입력하십시요.!!', mtWarning, [mbOK],0);
     exit;
   end;
   if CDSet_BackOut.RecordCount = 0 then Exit;

   ReadyToGo('N'); // 불출지시번호를 삭제함을 나타내는 flag(-'N')표시

   //삭제여부를 재확인한다.
   if MessageDlg('반납불출번호를 정말로 삭제하시겠습니까?', mtConfirmation, [mbYes,mbNo],0) = mrYes then
   begin
     rv := ge1_t_06_038(ROW_CNT, TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD,
                        TOUT_DTE, BACK_RSN, MTR_CNT, TOT_MONY, TOUT_CLS_CD,
                        ID, USER_DATE, TOUT_NO, FIS_DTE, YR_MON, LINE_NO,
                        ASSET_CLS, MTR_CD, MTR_SUBCD, CURR_STCK_QTY, QTY,
                        QTY_MINUS, TOUT_MONY, TOUT_MONY_MINUS, StateFlag, ACCT_CD, AVE_PRC );
     if rv <= 0 then
       MessageDlg('삭제중 에러가 발생했습니다.!!', mtError, [mbOK],0)
     else
     begin
       MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
       StringGridInit;
       DateChangeTag := 0 ; // 입고번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
       dtp_Dte.Enabled := True;
       ed_Seq.Text := '';
     end;
   end;

end;

procedure TGE4104S1.Bbt_SaveClick(Sender: TObject);
var
  rv : integer;
begin
    if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(Date)), dtp_Dte.Date) then exit; // 마감일 채크
    if not(CDSet_BackOut.Active) then exit;

    if Combx_AsstCls.Text = '' then
    begin
      MessageDlg('자산구분을 입력하십시요.!!', mtWarning, [mbOK],0);
      Combx_AsstCls.SelectAll;
      Combx_AsstCls.SetFocus;
      exit;
    end;

    if combx_ReceDept.Text = '' then
    begin
      MessageDlg('부서코드를 입력하십시요.!!', mtWarning, [mbOK],0);
      combx_ReceDept.SelectAll;
      combx_ReceDept.SetFocus;
      exit;
    end;

    if combx_BackRsn.Text = '' then
    begin
      MessageDlg('반납사유를 입력하십시요.!!', mtWarning, [mbOK],0);
      combx_BackRsn.SelectAll;
      combx_BackRsn.SetFocus;
      exit;
    end;

    if not(IsCodeValid) then exit;
    dbgd_BackOutColExit(Sender);
    if ReadyToGo('N') then Exit;

   // 기존 SEQ 수정, 삭제, 업데이트...
    if ed_Seq.Text <> '' then
    begin
      ShowWait(2);
      Application.ProcessMessages;
      rv := ge1_t_06_036(ROW_CNT, TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD,
                         TOUT_DTE, BACK_RSN, MTR_CNT, TOT_MONY, TOUT_CLS_CD,
                         ID, USER_DATE, TOUT_NO, FIS_DTE, YR_MON, LINE_NO,
                         ASSET_CLS, MTR_CD, MTR_SUBCD, CURR_STCK_QTY, QTY,
                         QTY_MINUS, TOUT_MONY, TOUT_MONY_MINUS, StateFlag, ACCT_CD, AVE_PRC );
      HideWait;

      if rv <= 0 then
         MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0)
      else
      begin
        MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
        bbt_SearchClick(Sender);
      end;
    end
    else  // 새로생성되는 SEQ....
    begin
      ShowWait(2);
      Application.ProcessMessages;

      rv := ge1_t_06_035(ROW_CNT, TOUT_CLS, DEPT_CD, YR, I_SLP_CLS, I_DEPT_CD, I_YR, RECE_DEPT_CD,
                         TOUT_DTE, BACK_RSN, MTR_CNT, TOT_MONY, TOUT_CLS_CD, ID, USER_DATE,
                         TOUT_NO_noseq, FIS_DTE, YR_MON, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
                         CURR_STCK_QTY, QTY, TOUT_MONY, StateFlag, ACCT_CD, AVE_PRC);
      HideWait;

      if rv <= 0 then
        MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0)
      else
      begin
        MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
        ed_Seq.Text := IntToStr(rv); // 새로운 Seq 부여
        bbt_SearchClick(Sender);
      end;
    end;

end;

procedure TGE4104S1.CDSet_BackOutAfterDelete(DataSet: TDataSet);
begin
   bbt_SearchClick(bbt_Delete);
end;

procedure TGE4104S1.CDSet_BackOutAfterEdit(DataSet: TDataSet);
begin
  with CDSet_BackOut do
  begin
    if FieldByName('StateFlag').Value <>  'I' then
       FieldByName('StateFlag').Value := 'E' ;
  end;
end;

procedure TGE4104S1.CDSet_BackOutAfterOpen(DataSet: TDataSet);
begin
   if (CDSet_BackOut.RecordCount <= 0) then
     exit;

   if CDSet_BackOut.FieldByName('TOUT_DTE').AsString <> '' then      // 처음에 date 를 가져올때...
      dtp_Dte.Date := StrToDate(CDSet_BackOut.FieldByName('TOUT_DTE').AsString);

end;

procedure TGE4104S1.CDSet_BackOutBeforeCancel(DataSet: TDataSet);
begin
   if DataSet.State = dsInsert then  dec(iRecCount);
end;

procedure TGE4104S1.CDSet_BackOutBeforeDelete(DataSet: TDataSet);
var
 rv : longint;
begin
  if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(Date)), dtp_Dte.Date) then Abort; // 마감일 채크
  if MessageDlg('물품코드 '+ ''''+dbgd_BackOut.Fields[0].Text+''''+' 의 반납불출을 취소하시겠습니까?', mtWarning,[mbYES, mbNO],0)= mrYes then
  begin
    ReadyToGo('Y'); // singleline Delete 임을 나타내는 flag(-'Y')표시
    rv := ge1_t_06_037(ROW_CNT, TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD,
                       TOUT_DTE, BACK_RSN, MTR_CNT, TOT_MONY, TOUT_CLS_CD,
                       ID, USER_DATE, TOUT_NO, FIS_DTE, YR_MON, LINE_NO,
                       ASSET_CLS, MTR_CD, MTR_SUBCD, CURR_STCK_QTY, QTY,
                       QTY_MINUS, TOUT_MONY, TOUT_MONY_MINUS, StateFlag, ACCT_CD, AVE_PRC );

    if rv <= 0 then
    begin
      MessageDlg('삭제중 에러가 발생했습니다.!!', mtError, [mbOK],0);
      Abort;
    end
    else
    begin
      MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
    end;
  end
  else abort;
end;

procedure TGE4104S1.CDSet_BackOutBeforeInsert(DataSet: TDataSet);
begin
  if CDSet_BackOut.RecordCount <= 0 then  // null 이 들어가는 것 방지
     ed_Seq.Text := '' ;

  if ed_Seq.Text <> ''  then
  begin  { Query 후 line 추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 1 }
    CDSet_BackOut.First;
    sAssetCls  := Combx_AsstCls.Text ;
  end
  else   { Query 하지 않고 막바로 추가 버튼 클릭하여 SEQ 생성할때... 루틴 1' }
  begin
    CDSet_BackOut.First;
    sAssetCls  := Combx_AsstCls.Text ;
  end;
     //Home키가 눌린 것처럼 message를 보낸다.
  SendMessage(dbgd_BackOut.Handle, WM_KEYDOWN, VK_HOME,1);


end;

procedure TGE4104S1.CDSet_BackOutCalcFields(DataSet: TDataSet);
begin
  CDSet_BackOut.FieldByName('CaOutNo').Value := 'B'+ '-'
                                                + ed_Dept.Text + '-'
                                                + ed_Yr.Text + '-'
                                                + ed_Seq.Text;

end;

procedure TGE4104S1.CDSet_BackOutNewRecord(DataSet: TDataSet);
begin
 with CDSet_BackOut do
  begin
    Edit;

    {추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 2 }
    if ed_Seq.Text <> '' then
    begin
      FieldByName('ASSET_CLS').Value := Combx_AsstCls.Text;
    end
    else  {SEQ를 신규로 생성하는 경우.}
    begin
      FieldByName('ASSET_CLS').Value := Combx_AsstCls.Text;
    end;
    FieldByName('StateFlag').Value := 'I' ; // insert 될때 Flag 을 삽입...
    inc(iRecCount);
    FieldByName('LINE_NO').Value := iRecCount;
   end;
end;

procedure TGE4104S1.DS_BackOutStateChange(Sender: TObject);
begin
{
  if CDSet_BackOut.State = dsInsert then
  begin
    inc(iRecCount);
    CDSet_BackOut.FieldByName('LINE_NO').Value := iRecCount;
  end;
 }
end;

procedure TGE4104S1.Combx_AsstClsChange(Sender: TObject);
var
 TempMark : TBookMark;
begin
  if Combx_AsstCls.Text = '' then exit;
  case StrToInt(Combx_AsstCls.Text) of
    1 : stx_AsstCls.Caption := '재고자산';
    2 : stx_AsstCls.Caption := '유형자산';
    3 : stx_AsstCls.Caption := '직접비용';
    4 : stx_AsstCls.Caption := '부외자산';
  end;

  with CDSet_BackOut do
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

procedure TGE4104S1.Combx_AsstClsClick(Sender: TObject);
begin
  Combx_AsstClsChange(Sender);
end;

procedure TGE4104S1.ed_DeptChange(Sender: TObject);
begin
  stx_Dept.Caption := GetDeptNm(ed_Dept.Text);
end;

procedure TGE4104S1.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if ActiveControl is TDBGrid then exit;
    SelectNext(ActiveControl as TWinControl, True,True);
  end;

end;

procedure TGE4104S1.dbgd_BackOutKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_ESCAPE then CDSet_BackOut.Cancel;
  if key = VK_RETURN then SendMessage(dbgd_BackOut.handle, WM_KEYDOWN, VK_TAB,0);
end;

procedure TGE4104S1.DBSumList_MonySumListChanged(Sender: TObject);
begin
  if not(CDSet_BackOut.Active) then exit;

  stx_SumMony.Caption := format('%m',[DBSumList_Mony.SumCollection.items[0].SumValue]);  // 합계금액
  stx_MtrCnt.Caption := IntToStr(CDSet_BackOut.RecordCount);

end;

procedure TGE4104S1.FormShow(Sender: TObject);
begin
  // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
  ed_Dept.Text := GetDept(s_UserId);
  ed_Yr.Text := Copy(DateToStr(dtp_Dte.Date),1,4);
end;

procedure TGE4104S1.DBNavigator1BeforeAction(Sender: TObject;
  Button: TNavigateBtn);
begin
  if Button = nbDelete then
  begin
    if CDSet_BackOut.RecordCount = 1 then
    begin
      Bbt_DeleteClick(Sender);
      Abort;
    end;
  end;
end;

procedure TGE4104S1.Bbt_PreviewClick(Sender: TObject);
begin
   if GE4103S1 = nil then
      Application.CreateForm(TGE4103S1, GE4103S1)
   else
      BringWindowToTop(GE4103S1.Handle);
end;

procedure TGE4104S1.SpeedButton1Click(Sender: TObject);
begin
  Application.CreateForm(TGE8206S0, GE8206S0);
  GE8206S0.ShowModal;
  combx_ReceDept.Text    := sDeptCd;
  stx_ReceDeptNm.Caption := sDeptNm;
  GE8206S0.Free;
end;

procedure TGE4104S1.combx_ReceDeptClick(Sender: TObject);
begin
  if combx_ReceDept.Text = '' then exit;

  with DM1 do
  begin
    CDSet_Eqal.Active := False;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_ReceDept.Text;
    CDSet_Eqal.Active := True;
    stx_ReceDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;

end;

procedure TGE4104S1.combx_ReceDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
  begin
    combx_ReceDeptClick(Sender);
    if ed_Dept.Text <> '' then
      dbgd_BackOut.SetFocus
  end;

end;

procedure TGE4104S1.combx_ReceDeptExit(Sender: TObject);
begin
  if not(IsCodeValid) then exit;  // 부서코드 유효여부 체크 루틴
  if combx_ReceDept.Text = '' then stx_ReceDeptNm.Caption := '';
  combx_ReceDeptClick(Sender);

end;

end.
