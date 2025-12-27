{==============================================================================
   화일이름 : GE4104T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 등록관리 반납  관리
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4104T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, Spin, DBSumLst, ADODB, Variants;

type
  TGE4104S0 = class(TForm)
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
    Label7: TLabel;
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
    combx_Vendor: TComboBox;
    ed_Dept: TEdit;
    Label2: TLabel;
    combx_BackRsn: TComboBox;
    DBNavigator1: TDBNavigator;
    stx_SumMony: TStaticText;
    dbgd_BackOut: TDBGrid;
    DBSumList_Mony: TDBSumList;
    DS_BackOut: TDataSource;
    sgd_Out: TStringGrid;
    Label3: TLabel;
    Combx_AsstCls: TComboBox;
    stx_AsstCls: TStaticText;
    DS164: TDataSource;
    CDSet_BackOut: TADOQuery;
    CDSet_Cloned: TADOQuery;
    CDS164: TADOQuery;
    CDSet_MtrQry: TADOQuery;
    CDSet_BackOutLINE_NO: TIntegerField;
    CDSet_BackOutASSET_CLS: TStringField;
    CDSet_BackOutMTR_CD: TStringField;
    CDSet_BackOutMTR_SUBCD: TStringField;
    CDSet_BackOutQTY: TBCDField;
    CDSet_BackOutTOT_MONY: TBCDField;
    CDSet_BackOutMTR_CNT: TIntegerField;
    CDSet_BackOutPUTIN_DTE: TStringField;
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
    CDSet_BackOutCaOutNo: TStringField;
    CDSet_BackOutLuBackRsnNm: TStringField;
    CDSet_BackOutVENDOR_CD: TStringField;
    CDSet_BackOutMAKER_CD: TStringField;
    combx_vendornm: TComboBox;
    bbt_Preview: TBitBtn;
    bbt_Print: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_VendorKeyPress(Sender: TObject; var Key: Char);
    procedure combx_VendorExit(Sender: TObject);
    procedure Bbt_MtrSearchClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure dtp_DteChange(Sender: TObject);
    procedure dtp_DteEnter(Sender: TObject);
    procedure dbgd_BackOutColExit(Sender: TObject);
    procedure bbt_SearchClick(Sender: TObject);
    procedure Bbt_InsertClick(Sender: TObject);
    procedure Bbt_DeleteClick(Sender: TObject);
    procedure Bbt_SaveClick(Sender: TObject);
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
    procedure CDSet_BackOutAfterDelete(DataSet: TDataSet);
    procedure CDSet_BackOutAfterEdit(DataSet: TDataSet);
    procedure CDSet_BackOutAfterOpen(DataSet: TDataSet);
    procedure CDSet_BackOutBeforeCancel(DataSet: TDataSet);
    procedure CDSet_BackOutBeforeDelete(DataSet: TDataSet);
    procedure CDSet_BackOutBeforeInsert(DataSet: TDataSet);
    procedure CDSet_BackOutCalcFields(DataSet: TDataSet);
    procedure CDSet_BackOutNewRecord(DataSet: TDataSet);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure Combx_AsstClsEnter(Sender: TObject);
  private
    sAssetCls, sSubCd, sNewDte, sOldDte, OldToTMony : String;  // insert시 생기는 공백을 채우기위한 변수선언
    iRecCount : Integer;      // line_no 증가 위한 변수
    DateChangeTag : Integer;  // 반납   번호생성시에는 날짜 수정가능하지만, 일단생성되면 날짜변경 불가능 위한 태그

    ROW_CNT, PUTIN_CLS, DEPT_CD, YR, SEQ, I_SLP_CLS, I_DEPT_CD, I_YR, VENDOR_CD,
    PUTIN_DTE, MTR_CNT, TOT_MONY, PUTIN_CLS_CD, ID, USER_DATE,
    TOUT_NO, TOUT_NO_noseq, FIS_DTE, YR_MON, DTE, BACK_RSN : String;

    LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, QTY_MINUS, PRC, PUTIN_MONY, PUTIN_MONY_MINUS, MAKER_CD,
    StateFlag, ACCT_CD : Variant;


    procedure VariantCreate(ROW_CNT : Integer);
    procedure StaticTextInit;
    procedure StringGridInit;
    function  SetVariantData(DataSet : TADOQuery; ROW_CNT : Integer ; SingleDelete : String): Boolean;

    procedure QtyByAvePrc;
    function  ReadyToGo(SingleDelete:String): Boolean; // true 그냥 Exit 했을때 if singleDelete = 'y' then 한줄 지우기

    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4104S0: TGE4104S0;

implementation

uses GE8201T0, GeFunc, GEWait,ge1_t_02_c, DBT0 , DBT1, GE4103B1, GE4103B0;

{$R *.DFM}

procedure TGE4104S0.StringGridInit;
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

procedure TGE4104S0.StaticTextInit;
begin
  Combx_AsstCls.Text   := '1';
  combx_Vendor.Text    := '';
  combx_VendorNm.ItemIndex := -1;
end;

procedure TGE4104S0.VariantCreate(ROW_CNT : Integer);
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

function TGE4104S0.SetVariantData(DataSet : TADOQuery; ROW_CNT : Integer ; SingleDelete : String): Boolean;
var
  i, j : Integer;
begin
  with DataSet do
  begin
    if SingleDelete = 'N' then
      First;
      i := 0;
      for j := 0 to RecordCount -1 do
      begin
        LINE_NO[i]       := FieldByName('LINE_NO').AsString;
        ASSET_CLS[i]     := Combx_AsstCls.Text;
        MTR_CD[i]        := FieldByName('MTR_CD').AsString;
        MTR_SUBCD[i]     := FieldByName('MTR_SUBCD').AsString;


        if (FieldByName('QTY').AsFloat = 0) then
        begin
          MessageDlg(''''+'0'+''''+' 이 아닌 반납   수량을 입력하세요.!!', mtWarning, [mbOK],0);
          Result := False;
          exit;
        end;
        if dbgd_BackOut.Fields[10].AsString <> 'I' then
        begin
          { 반납   수량 수정여부 체크....(반납   수량-처음반납   수량 <>= 0 ?? }
          if (FieldByName('QTY').AsFloat - StrToFloat(sgd_Out.Cells[0,i+1])) = 0 then // 수정이 안된경우..
          begin
            QTY[i] := FieldByName('QTY').AsString;
            QTY_MINUS[i] := '0';
          end
          else        // 반납    수량이 수정이 된경우
          begin
            QTY_MINUS[i] := FloatToStr(FieldByName('QTY').AsFloat - StrToFloat(sgd_Out.Cells[0,i+1]));
            QTY[i] := FloatToStr(StrToFloat(QTY_MINUS[i])+ StrToFloat(sgd_Out.Cells[0,i+1]));
          end;

          if (FieldByName('Sum_mony').AsFloat - StrToFloat(sgd_Out.Cells[1,i+1])) = 0 then
          begin
            PUTIN_MONY[i]  := FieldByName('Sum_mony').AsString;
            PUTIN_MONY_MINUS[i]  := '0';
          end
          else
          begin
            PUTIN_MONY_MINUS[i]  := FloatToStr(FieldByName('Sum_mony').AsFloat - StrToFloat(sgd_Out.Cells[1,i+1]));
            PUTIN_MONY[i]  := FloatToStr(StrToFloat(PUTIN_MONY_MINUS[i])+ StrToFloat(sgd_Out.Cells[1,i+1]));
          end;
        end
        else
        begin
          { 반납   수량 수정여부 체크....(반납   수량-처음반납   수량 <>= 0 ?? }
          if (FieldByName('QTY').AsFloat = 0) then // 수정이 안된경우..
          begin
            QTY[i] := FieldByName('QTY').AsString;
            QTY_MINUS[i] := '0';
          end
          else        // 반납    수량이 수정이 된경우
          begin
            QTY_MINUS[i] := FloatToStr(FieldByName('QTY').AsFloat);
            QTY[i] := FloatToStr(StrToFloat(QTY_MINUS[i]));
          end;

          if (FieldByName('Sum_mony').AsFloat) = 0 then
          begin
            PUTIN_MONY[i]  := FieldByName('Sum_mony').AsString;
            PUTIN_MONY_MINUS[i]  := '0';
          end
          else
          begin
            PUTIN_MONY_MINUS[i]  := FloatToStr(FieldByName('Sum_mony').AsFloat);
            PUTIN_MONY[i]  := FloatToStr(StrToFloat(PUTIN_MONY_MINUS[i]));
          end;
        end;

        MAKER_CD[i]      := FieldByName('MAKER_CD').AsString;
        StateFlag[i]     := FieldByName('StateFlag').AsString;
        ACCT_CD[i]       := dbgd_BackOut.Fields[11].Value;
        PRC[i]       := dbgd_BackOut.Fields[7].Value;
        if singleDelete = 'N' then
          Next
        else
          exit;
        inc(i);
      end;
      Result := True;
  end;
end;


function TGE4104S0.ReadyToGo(SingleDelete:String): Boolean; // true 그냥 Exit 했을때 if singleDelete = 'y' then 한줄 지우기
var                                                                                // else 입고지시번호 홀랑 지우기
  YNum : Integer;
begin
  Result := True;
  with CDSet_BackOut do
  begin
    if RecordCount = 0 then
    begin
      MessageDlg('반납   할 물품을 입력하십시요.!!', mtWarning, [mbOK],0);
      Cancel;
      exit;
    end;
    if SingleDelete <>'Y' then  // 반납   번호삭제 및  SEQ 생성 , 수정
    begin
      First;
      ROW_CNT       := stx_MtrCnt.Caption ; // 물품건수와 동일함.(즉, 선택된 물품의 갯수= row_cnt)
    end else ROW_CNT  := '1' ;              // singleDelete인 경우

    if (ROW_CNT = '0') or (ROW_CNT = ' ') then
    begin
      MessageDlg('반납   할 물품을 입력하십시요.!!', mtWarning, [mbOK],0);
      exit;
    end;

    PUTIN_CLS      := 'C';
    DEPT_CD       := ed_Dept.Text;
    YR            := ed_Yr.Text;
    I_SLP_CLS     := PUTIN_CLS;
    I_DEPT_CD     := DEPT_CD;
    I_YR          := YR;
    SEQ           := ed_Seq.Text;

    VariantCreate(StrToInt(ROW_CNT));

    DTE           := FormatDateTime('YYYY-MM-DD',dtp_Dte.Date);
    VENDOR_CD     := combx_Vendor.Text;
    PUTIN_DTE      := DTE;
    MTR_CNT       := stx_MtrCnt.Caption;
    TOT_MONY      := CurrToStr(DBSumList_Mony.SumCollection.items[0].SumValue);
    BACK_RSN      := Copy(combx_BackRsn.Text,1,1);

    PUTIN_CLS_CD   := '';
    ID            := s_UserId;
    USER_DATE     := DateToStr(Date);

    TOUT_NO       := PUTIN_CLS+ ConCatDept(DEPT_CD) + YR + SEQ ;            // 반납   전표 <--  singleline Delete하기 위한 것
    TOUT_NO_noseq := PUTIN_CLS+ ConCatDept(DEPT_CD) + YR ; // 반납   번호생성시 반납   전표테이블 생성,수정용
    FIS_DTE       := copy(DTE,1,4)+copy(DTE,6,2)+copy(DTE,9,2);  // 반납   전표
    YR_MON        := Copy(DTE,1,7);                              // 물품재고현황일통계테이블->32일자 월통계 Update하기 위함
    if not(SetVariantData(CDSet_BackOut, StrToInt(ROW_CNT),SingleDelete)) then exit;
  end; // with cdset end...

  Result := False;
end;

// 조회시 반납   수량*단가 결과를 반납   금액란에 셋팅하는 루틴..
procedure TGE4104S0.QtyByAvePrc;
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

procedure TGE4104S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DM1.CDSet_Dept.Active := False;

  Action := caFree;
  GE4104S0 := nil;
end;

procedure TGE4104S0.BitBtn1Click(Sender: TObject);
begin
  release;
  GE4104S0 := nil;
end;

procedure TGE4104S0.FormCreate(Sender: TObject);
begin
  ShowWait(4);
  Application.ProcessMessages;

  dtp_Dte.Date := Date;
  sgd_Out.Cells[0,0] := '처음반납   수량';
  sgd_Out.Cells[1,0] := '처음합계';
  DateChangeTag := 0 ;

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

        combx_BackRsn.Items.Add(FieldbyName('CCD').AsString + ' ' + FieldbyName('CODNAME').AsString);
        Next;
      end;
    end;
  end;


   
  HideWait;
end;

procedure TGE4104S0.combx_VendorKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then  combx_VendorExit(Sender);
end;

procedure TGE4104S0.combx_VendorExit(Sender: TObject);
begin
   //2005-01-03
   setCombo_CODE(combx_VendorNm,combx_Vendor.Text);
end;

procedure TGE4104S0.Bbt_MtrSearchClick(Sender: TObject);
begin
  if (GE8201S0 = nil) then Application.CreateForm(TGE8201S0, GE8201S0)
                      else BringWindowToTop(GE8201S0.Handle);
  GE8201S0.hCallForm := Self.Handle;
end;

procedure TGE4104S0.FormActivate(Sender: TObject);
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

procedure TGE4104S0.dtp_DteChange(Sender: TObject);
var
  TempMark : TBookMark;
begin
  {반납   일자가 변경되면 바뀐 날짜에 해당하는 현재고량이 변경된다.}
  sNewDte := DateToStr(dtp_Dte.Date);
  ed_Yr.Text := Copy(DateToStr(dtp_Dte.Date),1,4);


  with CDSet_BackOut do
  begin
    if not Active then exit;
    if CDSet_BackOut.FieldByName('MTR_CD').AsString = '' then exit;
    Screen.Cursor := crHourGlass;
    TempMark := GetBookMark;
    First;

    while not EOF do
    begin
      //자산관리부서 물품기본정보 조회
      getMTR_INFO( CDSet_MtrQry
                  ,CDSet_BackOut.FieldByName('ASSET_CLS').AsString
                  ,CDSet_BackOut.FieldByName('MTR_CD').AsString
                  ,CDSet_BackOut.FieldByName('MTR_SUBCD').AsString
                  ,ed_Dept.Text
                  ,FormatDateTime('YYYY-MM-DD', dtp_Dte.Date) ) ;
      CDSet_BackOut.Edit;
      CDSet_BackOut.FieldByName('CURR_STCK_QTY').AsFloat  := CDSet_MtrQry.FieldByName('B_M_STCK_QTY').AsFloat ; // 현재고량

      Next;
    end;
    GotoBookmark(TempMark);
    FreeBookmark(TempMark);
    Screen.Cursor := crdefault;
  end;
end;

procedure TGE4104S0.dtp_DteEnter(Sender: TObject);
begin
  //  반납   번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
//  dtp_Dte.Enabled := not(DateChangeTag = 1);  //
end;

procedure TGE4104S0.dbgd_BackOutColExit(Sender: TObject);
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

   with CDSet_BackOut do
   begin
     case dbgd_BackOut.SelectedIndex of
       0..1 :     // 입력한 자료의 Duplication을 방지/감지하는 Routine ....
             if Trim(FieldByName('MTR_CD').AsString) = '' then
             begin
               MessageDlg('물품코드를 입력하십시요.!!', mtWarning, [mbOK],0);
               Cancel;
               exit;
             end
             else 
             begin
               sAssetCls := Combx_AsstCls.Text ;
               sMtrCd    := FieldByName('MTR_CD').AsString;
               if FieldByName('MTR_SUBCD').AsString = '' then
                 sSubCd    := '01'
               else
                 sSubCd    := FieldByName('MTR_SUBCD').AsString;
               Edit;
               FieldByName('MTR_SUBCD').AsString := sSubCd;

               CDSet_Cloned.Clone(CDSet_BackOut);   // 새로운 DataSet을 생성, 커서를 가짐.

               if  CDSet_Cloned.Locate('ASSET_CLS;MTR_CD;MTR_SUBCD', VarArrayOf([sAssetCls,sMtrCd,sSubCd]),[]) then
               begin
                 MessageDlg('물품코드가 이미 존재합니다.!!', mtWarning, [mbOK],0);
                 Edit;
                 Cancel;
                 dbgd_BackOut.SelectedIndex := 0;   // 커서의 위치를 맨앞으로 이동
                 exit;
               end;

               // 물품코드를 입력시 오른쪽 칼럼에 조회결과를 보여준다.
               if (FieldByName('MTR_CD').AsString <> '') then  // 물품코드필드 내용이 있는지 여부 체크..
               begin
                  //자산관리부서 물품기본정보 조회
                  getMTR_INFO( CDSet_MtrQry
                              ,Combx_AsstCls.Text 
                              ,sMtrCd
                              ,sSubCd
                              ,ed_Dept.Text
                              ,FormatDateTime('YYYY-MM-DD', dtp_Dte.Date) ) ;
                           
                  if CDSet_MtrQry.RecordCount < 1 then
                  begin
                    MessageDlg('물품코드가 존재하지 않습니다. 물품코드를 확인후 입력하세요.!!', mtWarning, [mbOK],0);
                    Cancel;
                    dbgd_BackOut.SelectedIndex := 0;   // 커서의 위치를 맨앞으로 이동
                    exit;
                  end;
                  Edit;
                  with dbgd_BackOut.Columns do
                  begin
                    FieldByName('MTR_NM_KOR').value      := CDSet_MtrQry.FieldByName('MTR_NM_KOR').value;
                    FieldByName('SZ').value              := CDSet_MtrQry.FieldByName('SZ').value;
                    FieldByName('UNT').value             := CDSet_MtrQry.FieldByName('UNT').value;
                    FieldByName('CURR_STCK_QTY').AsFloat := CDSet_MtrQry.FieldByName('B_M_STCK_QTY').AsFloat;
                    FieldByName('ACCT_CD').value         := CDSet_MtrQry.FieldByName('ACCT_CD').value;
                    FieldByName('AVE_PRC').AsFloat       := CDSet_MtrQry.FieldByName('LST_PRC').AsFloat;

                    (*최종 입고단가 구하기 위한 로직*)
                    CDSet_MtrQry.Close;
                    CDSet_MtrQry.SQL.Clear;
                    CDSet_MtrQry.SQL.Text :=
                             ' select A.SEQ , A.PRC  PRE_PRC                                                                    '
                           + '   from GEMDPIDT  A                                                                               '
                           + '       ,GEMDPICT  B                                                                               '
                           + '  where B.PUTIN_DTE = (select max(DTE)                                                            '
                           + '                         from GEMTSTDT  C                                                         '
                           + '                        where C.ASSET_CLS = A.ASSET_CLS                                           '
                           + '                          and C.MTR_CD    = A.MTR_CD                                              '
                           + '                          and C.MTR_SUBCD = A.MTR_SUBCD                                           '
                           + '                          and C.DTE      <= ''' + FormatDateTime('YYYY-MM-DD', dtp_Dte.Date) + ''''
                           + '                          and isnull(C.PUTIN_SUM_QTY, 0) > 0 )                                    '
                           + '    and B.PUTIN_CLS    = ''A''                                                                    '
                           + '    and B.DEPT_CD      = ''' + ed_Dept.Text                         + '''                         '
                           + '    and B.YR           = ''' + FormatDateTime('YYYY', dtp_Dte.Date) + '''                         '
                           + '    and A.PUTIN_CLS    = B.PUTIN_CLS                                                              '
                           + '    and A.DEPT_CD      = B.DEPT_CD                                                                '
                           + '    and A.YR           = B.YR                                                                     '
                           + '    and A.SEQ          = B.SEQ                                                                    '
                           + '    and A.ASSET_CLS = ''' + FieldByName('ASSET_CLS').AsString + '''                               '
                           + '    and A.MTR_CD    = ''' + FieldByName('MTR_CD').AsString    + '''                               '
                           + '    and A.MTR_SUBCD = ''' + FieldByName('MTR_SUBCD').AsString + '''                               '
                           + '  order by  A.SEQ Desc                                                                            ' ;

                      CDSet_MtrQry.Open;
                      if CDSet_MtrQry.RecordCount > 0 then
                         FieldByName('AVE_PRC').AsFloat  := CDSet_MtrQry.FieldByName('PRE_PRC').AsFloat;
                      CDSet_MtrQry.Close;   


                  end;
               end;
             end;
         6..7 :
             if (FieldByName('QTY').AsFloat <> 0) and (FieldByName('QTY').AsFloat > 0) then
             begin
               if FieldByName('StateFlag').AsString = 'I' then // {생성}
                 sCurrQty := '0'
               else
                 sCurrQty := sgd_Out.Cells[0,RecNo];

               { 반납   수량(처음) +현재고량 >= 변경된 수량 이어야함}
               if StrToFloat(sCurrQty)+(FieldByName('CURR_STCK_QTY').AsFloat) < (FieldByName('QTY').AsFloat) then
               begin
                   MessageDlg('반납   수량이 현재고수량을 초과합니다. '+#13+#13+' 수량을 다시 입력하십시요.!!', mtWarning, [mbOK],0);
                   dbgd_BackOut.SelectedIndex := 6;
                   FieldByName('QTY').AsFloat := 0;
               end
               else
               begin  //반납   금액 = 반납   수량 * 단가
                   FieldByName('Sum_mony').AsFloat := round(FieldByName('QTY').AsFloat* FieldByName('AVE_PRC').AsFloat);
                   Post;
                   SendMessage(dbgd_BackOut.handle, WM_KEYDOWN, VK_DOWN,1);
                   SendMessage(dbgd_BackOut.handle, WM_KEYDOWN, VK_HOME,1);
               end;
             end
             else begin
               MessageDlg(''''+'0'+''''+' 보다 큰 반납   수량를 입력하세요.!!', mtWarning, [mbOK],0);
               SendMessage(dbgd_BackOut.handle, WM_KEYDOWN, VK_Right,1);
               PostMessage(dbgd_BackOut.Handle,WM_KeyDown, Vk_Left,0);
             end;
     end; // case ends....
   end;  //end-with
end;

procedure TGE4104S0.bbt_SearchClick(Sender: TObject);
begin

   try
     if TBitBtn(Sender).Name = 'bbt_Search' then
     begin
       ShowWait(1);
       Application.ProcessMessages;
     end;
     stx_SumMony.Caption := '0';

     with CDSet_BackOut do
     begin
       Close;
       SQL.Clear;
       SQL.Text := SQL.Text
                 +#13#10 + '  Select                                                                                  '                          
                 +#13#10 + '        A.LINE_NO                          LINE_NO,                                       '
                 +#13#10 + '        A.ASSET_CLS                        ASSET_CLS,                                     '
                 +#13#10 + '        A.MTR_CD                           MTR_CD,                                        '
                 +#13#10 + '        A.MTR_SUBCD                        MTR_SUBCD,                                     '
                 +#13#10 + '        A.QTY                              QTY,                                           '
                 +#13#10 + '        isnull(D.TOT_MONY,0)               TOT_MONY,                                      '
                 +#13#10 + '        isnull(D.MTR_CNT,0)                MTR_CNT,                                       '
                 +#13#10 + '        D.PUTIN_DTE                        PUTIN_DTE,                                     '
                 +#13#10 + '        D.VENDOR_CD                        VENDOR_CD,                                     '
                 +#13#10 + '        C.MTR_NM_KOR                       MTR_NM_KOR,                                    '
                 +#13#10 + '        isnull(C.MTR_NM_ENG2,C.MTR_NM_KOR) MTR_NM_ENG,                                    '
                 +#13#10 + '        C.FRM_CLS                          FRM_CLS,                                       '
                 +#13#10 + '        C.DRUG_CLS                         DRUG_CLS,                                      '
                 +#13#10 + '        C.SZ                               SZ,                                            '
                 +#13#10 + '        C.UNT                              UNT,                                           '
                 +#13#10 + '        C.ACCT_CD                          ACCT_CD,                                       '
                 +#13#10 + '        A.MAKER_CD                         MAKER_CD,                                      '  
                 +#13#10 + '        convert(numeric(19,5),PRC)         AVE_PRC,                                       '
                 +#13#10 + '        convert(numeric(16,2),PUTIN_MONY)  Sum_mony,                                      '
                 +#13#10 + '        convert(varchar,'''')                StateFlag,                                   '
                 +#13#10 + '        (select B_M_STCK_QTY                                                              '
                 +#13#10 + '           from GEMTSTDT B                                                                '
                 +#13#10 + '          Where A.ASSET_CLS    = B.ASSET_CLS                                              '
                 +#13#10 + '            And A.MTR_CD       = B.MTR_CD                                                 '
                 +#13#10 + '            And A.MTR_SUBCD    = B.MTR_SUBCD                                              '
                 +#13#10 + '            And B.DTE          = (select Max(AA.DTE)                                      '
                 +#13#10 + '                                    from GEMTSTDT AA                                      '
                 +#13#10 + '                                   Where AA.ASSET_CLS  = A.ASSET_CLS                      '
                 +#13#10 + '                                     And AA.MTR_CD     = A.MTR_CD                         '
                 +#13#10 + '                                     And AA.MTR_SUBCD  = A.MTR_SUBCD                      '
                 +#13#10 + '                                     And AA.DTE       <= D.PUTIN_DTE ) )   CURR_STCK_QTY, '
                 +#13#10 + '        isnull(D.BACK_RSN,'' '')           BACK_RSN                                       '
                 +#13#10 + '  From GEMDPIDT A, GEMTCDIT C, GEMDPICT D                                                 '
                 +#13#10 + ' Where A.ASSET_CLS    = C.ASSET_CLS                                                       '
                 +#13#10 + '   And A.MTR_CD       = C.MTR_CD                                                          '
                 +#13#10 + '   And A.MTR_SUBCD    = C.MTR_SUBCD                                                       '
                 +#13#10 + '   And C.BUY_REQ_YN   = ''Y''                                                             '
                 +#13#10 + '   And A.PUTIN_CLS    = D.PUTIN_CLS                                                       '
                 +#13#10 + '   And A.DEPT_CD      = D.DEPT_CD                                                         '
                 +#13#10 + '   And A.YR           = D.YR                                                              '
                 +#13#10 + '   And A.SEQ          = D.SEQ                                                             '
                 +#13#10 + '   And A.PUTIN_CLS    = ''C''                                                             '
                 +#13#10 + '   And A.DEPT_CD      = :I_DEPT_CD                                                        '
                 +#13#10 + '   And A.YR           = :I_YR                                                             '
                 +#13#10 + '   And A.SEQ          = :I_SEQ                                                            '
                 +#13#10 + '   And D.BACK_RSN NOT IN (''1'',''2'')                                                    '
                 +#13#10 + '   And D.BACK_RSN IS NOT NULL                                                             ' ;


       Parameters.ParamByName('I_DEPT_CD').value  := ed_Dept.Text;
       Parameters.ParamByName('I_YR').value       := ed_Yr.Text;
       Parameters.ParamByName('I_SEQ').value      := StrToIntDef(ed_Seq.Text,0);
       Open;

       if (RecordCount < 1) then
       begin
         if  (TBitBtn(Sender).Name = 'bbt_Search') then
            MessageDlg('자료가 없습니다!!', mtInformation, [mbOK],0);
         StaticTextInit;
         ed_Seq.SelectAll;
         ed_Seq.SetFocus;
         exit;
       end;


       if FieldbyName('ASSET_CLS').AsString = '' then Combx_AsstCls.Text  := '1'
       else  Combx_AsstCls.Text  := FieldbyName('ASSET_CLS').AsString;
       Combx_AsstClsChange(Sender);
       combx_BackRsn.Text  := FieldByName('BACK_RSN').AsString + ' ' + FieldByName('LuBackRsnNm').AsString;
       combx_Vendor.Text := FieldByName('VENDOR_CD').AsString;
       setCombo_Code(combx_VendorNm, combx_Vendor.Text);

     end;

     StringGridInit;
     DateChangeTag := 1 ; // 반납   번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.

     if CDSet_BackOut.RecordCount > 0 then
     begin
       CDSet_BackOut.Last;
       iRecCount :=  CDSet_BackOut.FieldByName('LINE_NO').Value;
     end;
  finally
     if TBitBtn(Sender).Name = 'bbt_Search' then
     begin
       HideWait;
       Application.ProcessMessages;
     end;

  end;
end;

procedure TGE4104S0.Bbt_InsertClick(Sender: TObject);
begin
  StaticTextInit;
  ed_Seq.Text := '';
  bbt_SearchClick(Sender);
  CDSet_BackOut.Insert;
  stx_Dept.Caption := GetDeptNm(ed_Dept.Text);
  stx_MtrCnt.Caption := '0';
  DateChangeTag := 0 ; // 반납   번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
  dtp_Dte.Enabled := True;
end;

procedure TGE4104S0.Bbt_DeleteClick(Sender: TObject);
var
  rv : Longint;
begin
  if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(Date)), dtp_Dte.Date) then exit; // 마감일 채크
  if (Trim(ed_Seq.Text)= '') or (ed_Dept.Text = '') then
  begin
    MessageDlg('삭제할 반납    번호를 입력하십시요.!!', mtWarning, [mbOK],0);
    exit;
  end;
  if CDSet_BackOut.RecordCount = 0 then Exit;

  ReadyToGo('N'); // 반납   지시번호를 삭제함을 나타내는 flag(-'N')표시

  //삭제여부를 재확인한다.
  if MessageDlg('반납 번호를 정말로 삭제하시겠습니까?', mtConfirmation, [mbYes,mbNo],0) = mrYes then
  begin
    rv := ge1_t_02_034(ROW_CNT, PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO, False);
    if rv <= 0 then
      MessageDlg('삭제중 에러가 발생했습니다.!!', mtError, [mbOK],0)
    else
    begin
      MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
      StringGridInit;
      DateChangeTag := 0 ; // 입고번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
      dtp_Dte.Enabled := True;
      ed_Seq.Text := '';
      bbt_SearchClick(Sender);
    end;
  end;
end;

procedure TGE4104S0.Bbt_SaveClick(Sender: TObject);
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

  if combx_Vendor.Text = '' then
  begin
    MessageDlg('거래처를 입력하십시요.!!', mtWarning, [mbOK],0);
    combx_Vendor.SelectAll;
    combx_Vendor.SetFocus;
    exit;
  end;

  if Trim(combx_BackRsn.Text) = '' then
  begin
    MessageDlg('반납사유를 입력하십시요.!!', mtWarning, [mbOK],0);
    combx_BackRsn.SelectAll;
    combx_BackRsn.SetFocus;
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
   dbgd_BackOutColExit(Sender);
   if ReadyToGo('N') then Exit;

  // 기존 SEQ 수정, 삭제, 업데이트...
  if ed_Seq.Text <> '' then
  begin
    ShowWait(2);
    Application.ProcessMessages;
    rv := ge1_t_02_032(ROW_CNT, PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS,
                        MTR_CD, MTR_SUBCD, QTY, QTY_MINUS, PRC, PUTIN_MONY, PUTIN_MONY_MINUS, MAKER_CD,
                        StateFlag, ACCT_CD, VENDOR_CD, PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, ID,
                        USER_DATE,False );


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
    rv := ge1_t_02_031(ROW_CNT, PUTIN_CLS, DEPT_CD, YR, I_SLP_CLS, I_DEPT_CD,I_YR, LINE_NO,ASSET_CLS,
                       MTR_CD,MTR_SUBCD,QTY, PRC,PUTIN_MONY,MAKER_CD,StateFlag,ACCT_CD,VENDOR_CD,PUTIN_DTE,
                       TOT_MONY,MTR_CNT,'',ID,USER_DATE, BACK_RSN,False );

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

procedure TGE4104S0.DS_BackOutStateChange(Sender: TObject);
begin
{
  if CDSet_BackOut.RecordCount < 1 then Exit;
  if CDSet_BackOut.State = dsInsert then
  begin
    inc(iRecCount);
    CDSet_BackOut.FieldByName('LINE_NO').Value := iRecCount;
  end;
}
end;

procedure TGE4104S0.Combx_AsstClsChange(Sender: TObject);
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

procedure TGE4104S0.Combx_AsstClsClick(Sender: TObject);
begin
  Combx_AsstClsChange(Sender);
end;

procedure TGE4104S0.ed_DeptChange(Sender: TObject);
begin
  stx_Dept.Caption := GetDeptNm(ed_Dept.Text);
end;

procedure TGE4104S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if ActiveControl is TDBGrid then exit;
    SelectNext(ActiveControl as TWinControl, True,True);
  end;
end;

procedure TGE4104S0.dbgd_BackOutKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_ESCAPE then CDSet_BackOut.Cancel;
  if key = VK_RETURN then SendMessage(dbgd_BackOut.handle, WM_KEYDOWN, VK_TAB,0);
end;

procedure TGE4104S0.DBSumList_MonySumListChanged(Sender: TObject);
begin
  if not(CDSet_BackOut.Active) then exit;

  stx_SumMony.Caption := format('%m',[DBSumList_Mony.SumCollection.items[0].SumValue]);  // 합계금액
  stx_MtrCnt.Caption := IntToStr(CDSet_BackOut.RecordCount);
end;

procedure TGE4104S0.FormShow(Sender: TObject);
begin
  // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
  ed_Dept.Text := GetDept(s_UserId);
  ed_Yr.Text := Copy(DateToStr(dtp_Dte.Date),1,4);
  bbt_SearchClick(Sender);
end;

procedure TGE4104S0.DBNavigator1BeforeAction(Sender: TObject;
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

procedure TGE4104S0.CDSet_BackOutAfterDelete(DataSet: TDataSet);
begin
  //2004-07-08   bbt_SearchClick(bbt_Delete);
  QtyByAvePrc;           // 반납   수량*단가 결과를 반납   금액란에 셋팅하는 루틴.
  StringGridInit;
end;

procedure TGE4104S0.CDSet_BackOutAfterEdit(DataSet: TDataSet);
begin
  with CDSet_BackOut do
  begin
    if FieldByName('StateFlag').Value <>  'I' then
      FieldByName('StateFlag').Value := 'E' ;
  end;
end;

procedure TGE4104S0.CDSet_BackOutAfterOpen(DataSet: TDataSet);
begin
  if (CDSet_BackOut.RecordCount <= 0) then
    exit;

  if CDSet_BackOut.FieldByName('PUTIN_DTE').AsString <> '' then      // 처음에 date 를 가져올때...
    dtp_Dte.Date := StrToDate(CDSet_BackOut.FieldByName('PUTIN_DTE').AsString);
end;

procedure TGE4104S0.CDSet_BackOutBeforeCancel(DataSet: TDataSet);
begin
  if DataSet.State = dsInsert then  dec(iRecCount);
end;

procedure TGE4104S0.CDSet_BackOutBeforeDelete(DataSet: TDataSet);
var
  rv : longint;
begin
  if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(Date)), dtp_Dte.Date) then Abort; // 마감일 채크
  if CDSet_BackOut.FieldByName('StateFlag').AsString = 'I' then Exit;   //행추가한것은 그냥 디비삭제 없이 그리드만 Delete하면 된다. 2004-07-08

  if MessageDlg('물품코드 '+ ''''+CDSet_BackOut.FieldByName('MTR_CD').AsString+''''+' 의 반납 을 취소하시겠습니까?', mtWarning,[mbYES, mbNO],0)= mrYes then
  begin
    ReadyToGo('Y'); // singleline Delete 임을 나타내는 flag(-'Y')표시
    rv := ge1_t_02_033(ROW_CNT, PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS,
                       MTR_CD, MTR_SUBCD, QTY, QTY_MINUS, PRC, PUTIN_MONY, PUTIN_MONY_MINUS, MAKER_CD,
                       StateFlag, ACCT_CD, VENDOR_CD, PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, ID,
                       USER_DATE   , False);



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

procedure TGE4104S0.CDSet_BackOutBeforeInsert(DataSet: TDataSet);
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

procedure TGE4104S0.CDSet_BackOutCalcFields(DataSet: TDataSet);
begin
  CDSet_BackOut.FieldByName('CaOutNo').Value := 'B'+ '-'
                                                + ed_Dept.Text + '-'
                                                + ed_Yr.Text + '-'
                                                + ed_Seq.Text;
end;

procedure TGE4104S0.CDSet_BackOutNewRecord(DataSet: TDataSet);
begin
  with CDSet_BackOut do
  begin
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
    CDSet_BackOut.FieldByName('LINE_NO').Value := iRecCount;
  end;
end;

procedure TGE4104S0.bbt_PreviewClick(Sender: TObject);
begin
   if ed_Seq.Text = '' then
   begin
      MessageDlg('반납번호를 입력하십시요.!!', mtWarning, [mbOK],0);
      Exit;
   end;

   ShowWait(7);
   Application.ProcessMessages;

   GE4103R0 := TGE4103R0.Create(Application);
   GE4103R1 := TGE4103R1.Create(Application);
   GE4103R0.QRLabel2.Caption  := '◀ 반납불출(거래처) ▶';
   GE4103R1.QRLabel2.Caption  := GE4103R0.QRLabel2.Caption  ;


   if not(DM1.CDS164.Active) then DM1.CDS164.Open;


   with DM1.CDSet_Back do
   begin
      Close;

      SQL.Clear;
      SQL.Text := ' Select A.PUTIN_CLS                CLS,                            '
                + '        A.DEPT_CD                  MGT_DEPT,                       '
                + '        A.YR                       YR,                             '
                + '        A.SEQ                      SEQ,                            '
                + '        A.LINE_NO                  LINE_NO,                        '
                + '        A.ASSET_CLS                ASSET_CLS,                      '
                + '        A.MTR_CD                   MTR_CD,                         '
                + '        A.MTR_SUBCD                MTR_SUBCD,                      '
                + '        A.QTY                      QTY,                            '
                + '        D.PUTIN_DTE                DTE,                            '
                + '        D.VENDOR_CD                USE_DEPT,                       '
                + '        E.VENDOR_NM                USE_DEPT_NM,                    '
                + '        C.MTR_NM_KOR               MTR_NM_KOR,                     '
                + '        isnull(C.MTR_NM_ENG2,C.MTR_NM_KOR) MTR_NM_ENG2,            '
                + '        C.FRM_CLS                  FRM_CLS,                        '
                + '        C.DRUG_CLS                 DRUG_CLS,                       '
                + '        C.SZ                       SZ,                             '
                + '        C.UNT                      UNT,                            '
                + '        C.ACCT_CD                  ACCT_CD,                        '
                + '        isnull(B.B_M_STCK_QTY,0)   CURR_QTY,                       '
                + '        D.BACK_RSN                 BACK_RSN                        '
                + '  From  GEMDPIDT A, GEMTSTDT B, GEMTCDIT C, GEMDPICT D, GEVNDIFT E '
                + ' Where A.ASSET_CLS    = B.ASSET_CLS                                '
                + '   And A.MTR_CD       = B.MTR_CD                                   '
                + '   And A.MTR_SUBCD    = B.MTR_SUBCD                                '
                + '   And A.ASSET_CLS    = C.ASSET_CLS                                '
                + '   And A.MTR_CD       = C.MTR_CD                                   '
                + '   And A.MTR_SUBCD    = C.MTR_SUBCD                                '
                + '   And C.BUY_REQ_YN   = ''Y''                                      '
                + '   And A.PUTIN_CLS     = D.PUTIN_CLS                               '
                + '   And A.DEPT_CD      = D.DEPT_CD                                  '
                + '   And A.YR           = D.YR                                       '
                + '   And A.SEQ          = D.SEQ                                      '
                + '   And D.VENDOR_CD    = E.VENDOR_CD                                '
                + '   And A.PUTIN_CLS    = ''C''                                      '
                + '   And A.DEPT_CD      = :I_DEPT_CD                                 '
                + '   And A.YR           = :I_YR                                      '
                + '   And A.SEQ          = :I_SEQ                                     '
                + '   And B.DTE          = (select Max(AA.DTE)                        '
                + '                           from GEMTSTDT AA                        '
                + '                          Where  AA.ASSET_CLS  = A.ASSET_CLS       '
                + '                            And  AA.MTR_CD     = A.MTR_CD          '
                + '                            And  AA.MTR_SUBCD  = A.MTR_SUBCD       '
                + '                            And  AA.DTE       <= D.PUTIN_DTE )     '
                + '   And D.BACK_RSN IS NOT NULL                                      ';
      Parameters.ParamByName('I_DEPT_CD').value  := ed_Dept.Text;
      Parameters.ParamByName('I_YR').value       := ed_Yr.Text;
      Parameters.ParamByName('I_SEQ').value      := StrToIntDef(ed_Seq.Text,0);

      GE4103R0.QRLabel3.Enabled := True; {인수자}
      GE4103R1.QRLabel3.Enabled := True; {인수자}

      GE4103R0.QRLabel7.Enabled  := False; { 한줄 감추기}
      GE4103R0.QRLabel17.Enabled := False; { " }
      GE4103R0.QRShape12.Enabled := False; { " }
      GE4103R0.QRShape3.Enabled  := False; { " }
      GE4103R0.QRShape15.Enabled := False; { " }

      GE4103R1.QRLabel7.Enabled  := False; { 한줄 감추기}
      GE4103R1.QRLabel17.Enabled := False; { " }
      GE4103R1.QRShape12.Enabled := False; { " }
      GE4103R1.QRShape3.Enabled  := False; { " }
      GE4103R1.QRShape15.Enabled := False; { " }

      Open;

      HideWait;


      if RecordCount < 1 then
      begin
         MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
         exit;
      end;
      GE4103R0.QRGroup1.Expression := 'DM1.CDSet_Back.DTE';
      GE4103R1.QRGroup1.Expression := 'DM1.CDSet_Back.DTE';

   end;
   if TBitBtn(Sender).Name = 'bbt_Preview' then
   begin
      GE4103R0.QuickRep1.PreviewModal;
      GE4103R1.QuickRep1.PreviewModal;
   end
   else
   begin
      GE4103R0.QuickRep1.Print;
      GE4103R1.QuickRep1.Print;
   end;
   GE4103R0.Close;
   GE4103R1.Close;


end;

procedure TGE4104S0.Combx_AsstClsEnter(Sender: TObject);
begin
  //  반납   번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
  Combx_AsstCls.Enabled := not(DateChangeTag = 1);  //
end;

end.
