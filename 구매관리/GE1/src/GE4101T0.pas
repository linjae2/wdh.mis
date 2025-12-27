//--------------------------------------------------------------------------------//
//  Form Id     : GE4101S0
//  Description : 등록관리 입고관리
//  Remark      : 계약/납품지시번호에 다수의 입고번호생성가능.(입고완료여부와 미입고량으로 구분함)
//                선택할때,if 완료= 'Y' and 미입고량= 0 then 선택 불가능.
//                if 계약지시수량=입고누적수량 then 입고완료여부(명세)를 Y로 셋팅.
//                if 입고완료여부(명세)가 모두 'Y'일때, 계/납지시공통에 'Y'로, 입고전표에 COMP_YN = 'Y'로 세팅.
//                계약번호시.. 구매요구명세자산Table의 고정자산관리번호를 계약/납품지시명세Table에 셋팅해준다
//                선택->저장버튼->입고번호생성(신규)=> 모두 table에 insert만 일어난다.
//                입고번호 삭제시 ... 계납지시공통 Y-> ''로 update...
//                이동평균단가계산시...자산관리부재고원장의 재고단가 update...
//                단가, 발주수량 => Box단위,
//                입고수량, 미입고량=> 최소단위(재고단위)
//                입고구분코드 = ''
//  Table       : 전표 번호,
//                거래처별 통계,
//                이동평균단가,
//                자산관리부 입고 공통/명세,
//                자산관리부 재고원장,
//                자산관리부 일통계(32일자 UPDATE),
//                계약/납품지시 공통(-입고번호)/명세(-입고누적수량,입고완료여부),
//                예산추산지출(회계),
//  DATE        : 1999, 4, 10
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE4101T0;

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
    ImgList,
    Menus,
    ADODB,
    Variants,
    Ora,
    math;

type
    TGE4101S0 = class(TForm)
        Panel7: TPanel;
        Panel1: TPanel;
        BitBtn1: TBitBtn;
        bbt_Save: TBitBtn;
        dbgd_In: TDBGrid;
        Label12: TLabel;
        Label14: TLabel;
        Label15: TLabel;
        Label16: TLabel;
        Label17: TLabel;
        Label18: TLabel;
        Label19: TLabel;
        BitBtn2: TBitBtn;
        Bbt_Preview: TBitBtn;
        Panel2: TPanel;
        Label1: TLabel;
        Label13: TLabel;
        Label7: TLabel;
        Label8: TLabel;
        Label6: TLabel;
        Label20: TLabel;
        Label21: TLabel;
        Label22: TLabel;
        stx_InDeptNm: TStaticText;
        stx_VendorNm: TStaticText;
        dtp_Dte: TDateTimePicker;
        stx_SumMony: TStaticText;
        stx_MtrCnt: TStaticText;
        stx_Vendor: TStaticText;
        Combx_ConSendDept: TComboBox;
        ed_Seq: TEdit;
        bbt_InSearch: TBitBtn;
        stx_ConSend: TStaticText;
        sbt_Send: TSpeedButton;
        Panel3: TPanel;
        Label9: TLabel;
        Label2: TLabel;
        Label3: TLabel;
        stx_PutinCls: TStaticText;
        Label23: TLabel;
        ed_InSeq: TEdit;
        ed_InYr: TEdit;
        ed_Yr: TEdit;
        DBNavigator1: TDBNavigator;
        Bbt_Delete: TBitBtn;
        Bbt_ConSendSearch: TBitBtn;
        DS_ConSendNo: TDataSource;
        bbt_SelectAll: TBitBtn;
        ImageList1: TImageList;
        sgd_In: TStringGrid;
        ImageN: TImage;
        ImageY: TImage;
        stx_Dept: TStaticText;
        ed_Dept: TEdit;
        PopupMenu1: TPopupMenu;
        copymenu: TMenuItem;
        Pastemenu: TMenuItem;
        pn_AClicked: TPanel;
        pn_RClicked: TPanel;
        CDSet_ConSendNo: TADOQuery;
        CDSet_Cloned: TADOQuery;
        CDSet_2nd: TADOQuery;
        CDSet_ConSendNoA_DEPT_CD: TStringField;
        CDSet_ConSendNoA_LINE_NO: TIntegerField;
        CDSet_ConSendNoA_ASSET_CLS: TStringField;
        CDSet_ConSendNoA_MTR_CD: TStringField;
        CDSet_ConSendNoA_MTR_SUBCD: TStringField;
        CDSet_ConSendNoC_MTR_NM_KOR: TStringField;
        CDSet_ConSendNoC_SZ: TStringField;
        CDSet_ConSendNoC_UNT: TStringField;
        CDSet_ConSendNoCASE_UNT: TStringField;
        CDSet_ConSendNoA_CONT_POINT_QTY: TBCDField;
        CDSet_ConSendNoA_ACCT_CD: TStringField;
        CDSet_ConSendNoNON_IN_QTY: TBCDField;
        CDSet_ConSendNoA_PUTIN_SUM_QTY: TBCDField;
        CDSet_ConSendNoB_CONT_EDTE: TStringField;
        CDSet_ConSendNoB_CONT_DTE: TStringField;
        CDSet_ConSendNoA_PRC: TBCDField;
        CDSet_ConSendNoA_MAKER_CD: TStringField;
        CDSet_ConSendNoEDI_NO: TStringField;
        CDSet_ConSendNoA_LST_PUTIN_DTE: TStringField;
        CDSet_ConSendNoB_VENDOR_CD: TStringField;
        CDSet_ConSendNoA_PUTIN_END_YN: TStringField;
        CDSet_ConSendNoSUB_DOC_NO: TStringField;
        CDSet_ConSendNoSelectCd: TStringField;
        CDSet_ConSendNoSum_mony: TBCDField;
        CDSet_ConSendNoCONV_QTY: TBCDField;
        CDSet_ConSendNoQTY: TBCDField;
        CDSet_ConSendNoB_PUTIN_DTE: TStringField;
        CDSet_ConSendNoB_SEND_DEPT_CD: TStringField;
        CDSet_ConSendNoSLP_YN: TStringField;
        CDSet_ConSendNoFXASSET_MGTNO: TStringField;
        CDSet_ConSendNoStateFlag: TStringField;
        CDSet_ConSendNoBUD_AGRE_YN: TStringField;
        CDSet_ConSendNoDEPT_CD_CHK: TStringField;
        CDSet_ConSendNoREQ_DEPT_CD: TStringField;
        CDSet_ConSendNoLuInDeptNm: TStringField;
        CDSet_ConSendNoLuVendorNm: TStringField;
        Bbt_Transmit: TBitBtn;
        Bbt_Cancle: TBitBtn;
        ed_Trans_Result: TStaticText;
        Label11: TLabel;
        cbUsedDept_IN: TCheckBox;
        CDSet_ConSendNoIP_SEQ: TIntegerField;
        CDSet_ConSendNoEZTRAN: TStringField;
        CDSet_ConSendNoB_CONT_CLS: TStringField;
        Memo1: TMemo;
        CDSet_ConSendNoB_VENDOR_NM: TStringField;
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure BitBtn1Click(Sender: TObject);
        procedure Bbt_PreviewClick(Sender: TObject);
        procedure sbt_SendClick(Sender: TObject);
        procedure Combx_ConSendDeptClick(Sender: TObject);
        procedure FormCreate(Sender: TObject);
        procedure Bbt_ConSendSearchClick(Sender: TObject);
        procedure bbt_SelectAllClick(Sender: TObject);
        procedure dbgd_InColExit(Sender: TObject);
        procedure bbt_InSearchClick(Sender: TObject);
        procedure bbt_SaveClick(Sender: TObject);
        procedure dtp_DteChange(Sender: TObject);
        procedure PutEndYnCheck(DataSet: TDataSet; DBgrid: TDBGrid; ConField, ResField: string);
        procedure Bbt_DeleteClick(Sender: TObject);
        procedure DS_ConSendNoDataChange(Sender: TObject; Field: TField);
        procedure DS_ConSendNoStateChange(Sender: TObject);
        procedure dbgd_InKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure combx_InDeptClick(Sender: TObject);
        procedure dbgd_InEditButtonClick(Sender: TObject);
        procedure FormShow(Sender: TObject);
        procedure ed_SeqKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure ed_InSeqKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure dtp_DteEnter(Sender: TObject);
        procedure FormKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure copymenuClick(Sender: TObject);
        procedure PastemenuClick(Sender: TObject);
        procedure ed_YrChange(Sender: TObject);
        procedure DBNavigator1BeforeAction(Sender: TObject;
            Button: TNavigateBtn);
        procedure bbt_ClearClick(Sender: TObject);
        procedure ed_DeptExit(Sender: TObject);
        procedure ed_DeptKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure CDSet_ConSendNoAfterDelete(DataSet: TDataSet);
        procedure CDSet_ConSendNoAfterEdit(DataSet: TDataSet);
        procedure CDSet_ConSendNoAfterOpen(DataSet: TDataSet);
        procedure CDSet_ConSendNoAfterPost(DataSet: TDataSet);
        procedure CDSet_ConSendNoBeforeCancel(DataSet: TDataSet);
        procedure CDSet_ConSendNoBeforeDelete(DataSet: TDataSet);
        procedure Bbt_TransmitClick(Sender: TObject);
        procedure Bbt_CancleClick(Sender: TObject);
        procedure CDSet_ConSendNoBeforePost(DataSet: TDataSet);
    private
        slFieldList: TStringList;
        Cnt: Integer;
        Total: Real;
        DateChangeTag: Integer; // 입고번호생성시에는 날짜 수정가능하지만, 일단생성되면 날짜변경 불가능 위한 태그
        iRecCount: Integer; // line_no 증가 위한 변수
        LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, CONT_POINT_QTY, QTY, QTY_MINUS, PRC, PUTIN_MONY, PUTIN_MONY_MINUS,
            PUTIN_END_YN, MAKER_CD,
            StateFlag, ACCT_CD, FXASSET_MGTNO, CONV_QTY, EZTRAN, B_CONT_DTE, B_CONT_CLS: Variant;

        ROW_CNT, CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ, PUTIN_CLS, DEPT_CD, YR, I_SLP_CLS,
            I_DEPT_CD, I_YR, SEQ, SEND_DEPT_CD, VENDOR_CD, SUB_DOC_NO, PUTIN_DTE,
            TOT_MONY, MTR_CNT, PUTIN_CLS_CD, ID, USER_DATE, SEND_END_CD, COMP_YN,
            PUTIN_SUM_QTY, LST_PUTIN_DTE, YR_MON, DELAY_DAYS, PLACE, BUD_SEQ_NO, BUD_DTE, REGDTE, FIS_YR,
            COST_UNT, FIS_MONTH, DTE, PUTIN_NO, BUY_REQ_NO: string;
        A_PUTIN_END_YN, PUTIN_NO_noseq: string;

        procedure StringGridInit;
        function GetCount: Integer;
        function GetTotal: Real;
        function SetVariantData(DataSet: TADOQuery; ROW_CNT: Integer; SingleDelete: string): Boolean;
        function ReadyToGo(SingleDelete: string): Boolean;
        procedure VariantCreate(ROW_CNT: Integer);
        procedure StaticTextInit;
        function PutinEndCheck(RecNo: Integer): Boolean;
        function DigitOnly(Curr: string): string;
        procedure CopyRecord(DataSet: TADOQuery);
        procedure PasteRecord(DataSet: TADOQuery);
        function YCount2(DataSet: TADOQuery; Field, Search: string): Integer;
        procedure getEzSend;
      { Private declarations }
    public
        ConSendFlag: Integer; // 계약/납품지시버튼 토글
        SelectAllFlag: Integer; // 전체선택 버튼 토글
        SearchTag: Integer; // 물품건수 check (0 = 계약/납품지시번호조회, 1 = 입고지시번호조회시)
        Ynum: Integer;
        dPUTIN_CLS, dDEPT_CD, dYR, dSEQ, dLINE_NO, dBUD_DTE, dStateFlag: string; // delete 함수를 위한 변수
        sNewDte, sOldDte: string;
        aField: Variant; // 레코드 복사 & 붙이기...
        fConvQty: Real;

        slFieldsItem: TStringList;

      { Public declarations }
    end;

var
    GE4101S0: TGE4101S0;

implementation

uses GE4101B0,
    DBT1,
    ge1_t_02_c,
    GeFunc,
    DBT0,
    GEWait,
    GECommon,
    GegValue,
    ge1_ez_module;

{$R *.DFM}

(*EZ전송여부 체크*)

procedure TGE4101S0.getEzSend;
var
    lsKind: string;
    lsStep: string;
    OraQuery1: TOraQuery;
begin
    try
        lsKind := '';
        OraQuery1 := TOraQuery.Create(Application);
        try
            OraQuery1.Connection := DM0.OraSession1;
            with OraQuery1 do
            begin
                Close;
                lsStep := '입고 전송 성공 여부 Check ';
                SQL.Clear;
                SQL.Text := ' SELECT TR_KIND                 KIND     '
                    + '   FROM MIS_INVOICE                      '
                    + '  WHERE TR_NO =                          '
                    + '               ( SELECT MAX(TR_NO) TR_NO '
                    + '                   FROM MIS_INVOICE      '
                    + '                  WHERE PUTIN_CLS  =  ''' + stx_PutinCls.Caption + ''''
                    + '                    AND DEPT_CD    =  ''' + ed_Dept.Text + ''''
                    + '                    AND YR         =  ''' + ed_InYr.Text + ''''
                    + '                    AND SEQ        =  ''' + ed_InSeq.Text + ''''
                    + '                ) ';

                OPEN;
                lsKind := FieldByName('KIND').AsString;
            end;
        except
            on E: Exception do
            begin
                if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
                ShowMessage(lsStep + E.Message);
                Exit;
            end;
        end;

        if lsKind = 'I' then
        begin
            ed_Trans_Result.Caption := '전송';
            Bbt_Transmit.Enabled := False;
            Bbt_Cancle.Enabled := True;
        end
        else if lsKind = 'D' then
        begin
            ed_Trans_Result.Caption := '미전송';
            Bbt_Transmit.Enabled := True;
            Bbt_Cancle.Enabled := False;
        end
        else
        begin
            ed_Trans_Result.Caption := '';
            Bbt_Transmit.Enabled := True;
            Bbt_Cancle.Enabled := True;
        end;
    finally
        OraQuery1.Close;
        OraQuery1.Free;
    end;
end;

// 특정 칼럼에 특정 String이 들어있는 레코드의 갯수와 조건에 따른 수행 함수

function TGE4101S0.YCount2(DataSet: TADOQuery; Field, Search: string): Integer;
var
    TempMark: TBookMark;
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
                FieldByName('SelectCd').AsString := '->';
                result := result + 1;
                Post;
            end;
            Next;
        end;
    end;
end;

procedure TGE4101S0.CopyRecord(DataSet: TADOQuery);
var
    i, j: Integer;
    sFieldData: Variant;
    sTmp: string;
begin
    slFieldList.Clear;
    with DataSet do
    begin
        DisableControls;
        First;
        while not (EOF) do
        begin
            if (DataSet.FieldByName('SelectCd').AsString = 'Y') then
            begin
                sTmp := '';
                for i := 0 to (DataSet.FieldCount - 1) do
                    sTmp := sTmp + DataSet.Fields[i].AsString + '@';

                slFieldList.Add(sTmp);
            end; { if end }
            Next;
        end; { while end }
        EnableControls;
    end; { with end }
    Pastemenu.Enabled := True;
end;

procedure TGE4101S0.PasteRecord(DataSet: TADOQuery);
var
    i, j, nPos: Integer;
    sTmp, sAsset, sMtr, sSub: string;
begin
    CDSet_Cloned.Clone(DataSet);

    for i := 0 to (slFieldList.Count - 1) do
    begin
        sTmp := slFieldList.Strings[i];
        nPos := Pos('@', sTmp);
        sAsset := Copy(sTmp, 1, (nPos - 1));
        Delete(sTmp, 1, nPos);

        nPos := Pos('@', sTmp);
        sMtr := Copy(sTmp, 1, (nPos - 1));
        Delete(sTmp, 1, nPos);

        nPos := Pos('@', sTmp);
        sSub := Copy(sTmp, 1, (nPos - 1));
        Delete(sTmp, 1, nPos);

      {중복코드 체크 루틴}
        if CDSet_Cloned.Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD', VarArrayOf([sAsset, sMtr, sSub]), []) then
            Continue;

        DataSet.Append;
        inc(iRecCount);
        DataSet.Fields[0].AsString := sAsset;
        DataSet.Fields[1].AsString := sMtr;
        DataSet.Fields[2].AsString := sSub;

        for j := 3 to (DataSet.FieldCount - 1) do
        begin
            nPos := Pos('@', sTmp);
            sSub := Copy(sTmp, 1, (nPos - 1));
            Delete(sTmp, 1, nPos);
            if (DataSet.Fields[j].Name = 'CDSet_ConSendNoSelectCd') then
                Continue;

            try
                case DataSet.Fields[j].DataType of
                    ftString: DataSet.Fields[j].AsString := sSub;
                    ftInteger: DataSet.Fields[j].AsInteger := StrToInt(sSub);
                    ftFloat: DataSet.Fields[j].AsFloat := StrToFloat(sSub);
                    ftCurrency: DataSet.Fields[j].AsCurrency := StrToCurr(sSub);
                else
                    begin
                        DataSet.Cancel;
                        ShowMessage('no DataType');
                        Exit;
                    end;
                end; { case end }
            except
                DataSet.Fields[j].AsInteger := 0;
            end;
        end; { for end }

        DataSet.FieldByName('StateFlag').AsString := 'I'; // insert 될때 Flag 을 삽입...
        DataSet.FieldByName('A_LINE_NO').AsInteger := iRecCount; // insert 될때 Flag 을 삽입...
        DataSet.Post;
    end; { for end }
end;

function TGE4101S0.DigitOnly(Curr: string): string;
var
    i, Len: Integer;
begin
    Result := '';
    Len := Length(Curr);
    for i := 0 to Len do
        if Curr[i] in ['0'..'9'] then
            Result := Result + Curr[i]
        else
            Continue;
end;

function TGE4101S0.PutinEndCheck(RecNo: Integer): Boolean;
var
    fQtyCheck: Real;
begin
    result := False;
    if not (CDSet_ConSendNo.Active) then
        exit;

    fQtyCheck := round(dbgd_In.Fields[8].AsFloat - StrToFloat(sgd_In.Cells[0, RecNo])
        - dbgd_In.Fields[10].AsFloat); // 발주수량-입고누적수량-입고수량 <>= 0 ?
    if fQtyCheck = 0 then
        result := True
    else
        result := False;
end;

procedure TGE4101S0.StringGridInit;
var
    i: Integer;
begin
    with sgd_In, CDSet_ConSendNo do
    begin
        for i := 1 to (RowCount) do
        begin
            Cells[0, i] := '0';
            Cells[1, i] := '0';
            Cells[2, i] := '0';
            Cells[3, i] := '0';
        end;

        DisableControls;
        RowCount := CDSet_ConSendNo.RecordCount + 2;
        First;
        for i := 1 to (RecordCount) do
        begin
            Cells[0, i] := FieldByName('A_PUTIN_SUM_QTY').AsString;
            Cells[1, i] := FieldByName('QTY').AsString;
            Cells[2, i] := FieldByName('A_PRC').AsString;
            Cells[3, i] := FieldByName('Sum_mony').AsString;
            Next;
        end;
        EnableControls;
    end;
end;

procedure TGE4101S0.StaticTextInit;
begin
    stx_MtrCnt.Caption := ' ';
    stx_SumMony.Caption := ' ';
    stx_Vendor.Caption := ' ';
    stx_VendorNm.Caption := ' ';
    stx_InDeptNm.Caption := ' ';
end;

// 금액의 합계

function TGE4101S0.GetTotal: Real;
begin
    result := 0;

    with CdSet_2nd do
    begin
        if not (Active) then
            Exit;
        First;
        while not EOF do
        begin
            result := result + FieldByName('Sum_mony').AsFloat;
            Next;
        end;
    end;
end;

// 특정 칼럼에 특정 String이 들어있는 레코드의 갯수

function TGE4101S0.GetCount: Integer;
begin
    result := 0;
    with CdSet_2nd do
    begin
        DisableControls;
        First;
        while not EOF do
        begin
            if FieldByName('SelectCd').AsString = 'Y' then
                result := result + 1;
            Next;
        end;
        EnableControls;
    end;
end;

procedure TGE4101S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    DM1.CDSet_VendorNm.Active := False; // lookupfield 용
    DM1.CDSet_Dept.Active := False;
    slFieldList.Free;
    CDSet_ConSendNo.Close;
    Action := caFree;
    GE4101S0 := nil;
end;

procedure TGE4101S0.BitBtn1Click(Sender: TObject);
begin
    close;
end;

procedure TGE4101S0.Bbt_PreviewClick(Sender: TObject);
var
    rv, date, BIZSNO, PRESI, ADDR, PHONE1: string;
begin
   { 연결작업시... }
    if (Trim(ed_InSeq.Text) = '') or (ed_Dept.Text = '') then
    begin
        MessageDlg('입고번호를 입력하십시요.!!', mtWarning, [mbOK], 0);
        exit;
    end;

    GE4101R0 := TGE4101R0.Create(Application);

    with GE4101R0.CDSet1 do
    begin
        Active := False;
        SQL.clear;
        SQL.Text := ' select distinct                                       '
            + '  B.PUTIN_DTE                        PUTIN_DTE,        '
            + '  C.ACCT_CD                          ACCT_CD,          '
            + '  A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD   MTR_CD      , '
            + '  A.LINE_NO                          LINE_NO,          '
            + '  A.EDI_NO                           EDI_NO,           '
            + '  C.MTR_NM_KOR                       MTR_NM_KOR,       '
            + '  C.MTR_NM_ENG2                      MTR_NM_ENG2,      '
            + '  C.SZ                               SZ,               '
            + '  C.UNT                              UNT,              '
            + '  E.CASE_UNT                         CASE_UNT,         '
            + '  A.QTY*isnull(E.CONV_QTY,1)         QTY,              '
            + '  isnull(E.CONV_QTY,1)               CONV_QTY,         '
            + '  A.PRC/isnull(E.CONV_QTY,1)         PRC,              '
            + '  isnull(A.PUTIN_MONY,0)             MONY,             '
            + '  B.TOT_MONY                         TOT_MONY,         '
            + '  substring(B.SUB_DOC_NO,1,1)||''-''||substring(B.SUB_DOC_NO,2,5)||''-''||substring(B.SUB_DOC_NO,7,4)||''-''||substring(B.SUB_DOC_NO,11,5) '
            + '                                                                SUB_DOC_NO, '
            + '  B.PUTIN_CLS||''-''||B.DEPT_CD||''-''||B.YR||''-''||CONVERT(VARCHAR,B.SEQ) IN_NO,  '
            + '  ROUND(B.TOT_MONY*0.9,0)                              SUM09,  '
            + '  B.TOT_MONY-ROUND(B.TOT_MONY*0.9,0)                   SUM01,  '
            + '  B.VENDOR_CD                        VENDOR_CD,              '
            + '  F.VENDOR_NM                        VENDOR_NM,              '
            + '  F.ADDR                             ADDR,                   '
            + '  F.BIZSNO                           BIZSNO,                 '
            + '  F.PHONE1                           PHONE,                  '
            + '  F.PRESI                            PRESI,                   '
            + '  G.CODNAME||''  ''||F.ACCNO                                  ACCNO '
            + '  from GEMDPIDT A, GEMDPICT B, GEMTCDIT C, GECDCMNT D, GECDDETT E, GEVNDIFT F, '
            + '         (select CCD, CODNAME            '
            + '            from CCCODEST G              '
            + '           where CODEGUBN = ''107'' ) G  '
            + '  Where A.PUTIN_CLS = B.PUTIN_CLS                                                  '
            + '   And  A.DEPT_CD   = B.DEPT_CD                                                    '
            + '   And  A.YR        = B.YR                                                         '
            + '   And  A.SEQ       = B.SEQ                                                        '
            + '   And  A.ASSET_CLS = C.ASSET_CLS                                                  '
            + '   And  A.MTR_CD    = C.MTR_CD                                                     '
            + '   And  A.MTR_SUBCD = C.MTR_SUBCD                                                  '
            + '   And  C.BUY_REQ_YN   = ''Y''                                                     '
            + '   And  D.CONT_SEND_CD = E.CONT_SEND_CD                                            '
            + '   And  D.DEPT_CD      = E.DEPT_CD                                                 '
            + '   And  D.YR           = E.YR                                                      '
            + '   And  D.SEQ          = E.SEQ                                                     '
            + '   And  A.ASSET_CLS = E.ASSET_CLS                                                  '
            + '   And  A.MTR_CD    = E.MTR_CD                                                     '
            + '   And  A.MTR_SUBCD = E.MTR_SUBCD                                                  '
            + '   And  E.CONT_SEND_CD = substring(B.SUB_DOC_NO,1,1)                               '
            + '   And  E.DEPT_CD   = rtrim(Str_replace(substring(B.SUB_DOC_NO,2,5),''-'','' ''))  '
            + '   And  E.YR        = substring(B.SUB_DOC_NO,7,4)                                  '
            + '   And  E.SEQ       = convert(numeric(4), (substring(B.SUB_DOC_NO,11,5)))          '
            + '   And  B.VENDOR_CD = F.VENDOR_CD                                                  '
            + '   AND  G.CCD      =* F.BNK_CD                                                     '
            + '   And  A.PUTIN_CLS = ''A''                                                        '
            + '   And  A.DEPT_CD   = :I_DEPT_CD                                                   '
            + '   And  A.YR        = :I_YR                                                        '
            + '   And  A.SEQ       = :I_SEQ                                                       '
            + ' order by  A.LINE_NO                                                                ';
        Parameters.ParamByName('I_DEPT_CD').value := ed_Dept.Text;
        Parameters.ParamByName('I_YR').value := ed_Yr.Text;
        Parameters.ParamByName('I_SEQ').value := StrToIntDef(ed_InSeq.Text, 0);

        Active := True;

    end;
    if GE4101R0.CDSet1.RecordCount < 1 then
    begin
        MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
        exit;
    end;
   //사업자 등록번호 기타등등
    date := GE4101R0.CDSet1.FieldByName('PUTIN_DTE').AsString;
    rv := BizInfo(date, BIZSNO, PRESI, ADDR, PHONE1);
    GE4101R0.QRLabel19.Caption := BIZSNO;
    GE4101R0.QRLabel50.Caption := ADDR;
    GE4101R0.QRLb4.Caption := PRESI;
    GE4101R0.QRLabel57.Caption := PHONE1;

    if TBitBtn(Sender).Name = 'Bbt_Preview' then // 미리보기 버튼 클릭...
        GE4101R0.QuickRep1.PreviewModal
    else
        GE4101R0.QuickRep1.Print;

    GE4101R0.Close;

end;

procedure TGE4101S0.sbt_SendClick(Sender: TObject);
begin
    if ConSendFlag = 0 then
    begin
        sbt_Send.Caption := '계약 번호';
        stx_ConSend.Caption := 'N'; // 계약
      //2005-01-03 계약번호일경우 Default로 구매담당부서가 나오도록
      //  Combx_ConSendDept.Text := ed_Dept.Text;
        Combx_ConSendDept.Text := gsPU;
        ConSendFlag := 1;
    end
    else
    begin
        sbt_Send.Caption := '납품지시번호';
        stx_ConSend.Caption := 'R'; // 납품
        Combx_ConSendDept.Text := ed_Dept.Text; // 납품지시부서와 입고부서는 동일함
        ConSendFlag := 0;
    end;
end;

procedure TGE4101S0.Combx_ConSendDeptClick(Sender: TObject);
begin
    with DM1.CDSet_Eqal do
    begin
        Active := False;
        Parameters.ParamByName('DEPTCD').Value := Combx_ConSendDept.Text;
        Active := True;
    end;

    cbUsedDept_IN.Visible := (Combx_ConSendDept.Text = gsPHM); //2004-08-18

end;

procedure TGE4101S0.FormCreate(Sender: TObject);
begin
    ShowWait(4);
    Application.ProcessMessages;

    dtp_Dte.Date := Date;
    ConSendFlag := 0; // 계약/납품지시번호 구별하기 위한 플래그
    SelectAllFlag := 0;
    SearchTag := 0;
    DateChangeTag := 0;
    copymenu.Enabled := False;
    Pastemenu.Enabled := False;
    slFieldsItem := TStringList.Create;
    slFieldList := TStringList.Create;

    with sgd_In, CDSet_ConSendNo do
    begin
        Cells[0, 0] := '입고누적수량';
        Cells[1, 0] := '처음입고수량';
        Cells[2, 0] := '처음단가';
        Cells[3, 0] := '처음합계';
    end;

    with DM1.CDSet_onlyMgtDept do
    begin
        if not (Active) then
            Open;
        First;
        while not EOF do
        begin
            Combx_ConSendDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
            Next;
        end;
    end;

    with DM0.CDS177 do
    begin
        if not (Active) then
        begin
            Parameters.ParamByName('I_CODEGUBN').Value := '177'; // 입고구분
            Open;
        end;
    end;

    DM1.CDSet_VendorNm.Active := False; // lookupfield 용
    DM1.CDSet_VendorNm.Active := True;

    HideWait;
end;

// 계약/납품지시번호 조회시 입고완료여부가 'Y'인 것은 ReadOnly = True;

procedure TGE4101S0.PutEndYnCheck(DataSet: TDataSet; DBgrid: TDBGrid; ConField, ResField: string);
begin
    with DBgrid, DataSet do
    begin
        First;
        while not EOF do
        begin
            if FieldByName(ConField).AsString = 'Y' then
            begin
                FieldByName(ResField).ReadOnly := True;
                Options := Options - [dgEditing];
            end
            else
            begin
                FieldByName(ResField).ReadOnly := False;
                Options := Options + [dgEditing];
            end;
            Next;
        end;
    end;
end;

procedure TGE4101S0.Bbt_ConSendSearchClick(Sender: TObject);
var
    i: Integer;
    v_Seq: Integer;
begin
    DateChangeTag := 0; // 입고번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
    pn_RClicked.Visible := (SearchTag = 0);
    pn_AClicked.Visible := (SearchTag = 1);
    cbUsedDept_IN.Enabled := True; //2004-08-18

   //2005-02-14   dtp_Dte.Enabled := True;

    if Trim(ed_Seq.Text) = '' then
        exit;

    //2020.09.14  납품지시번호 조회 후 저장시 seq 앞에 0을 넣어 저장할 경우 납품지시대비 입고현황 조회시 에러 발생에 따른 조치 Start
    //겨남이가 그 어려운걸 해냄.
    if Trim(ed_Seq.Text) <> '' then
    begin
        ed_Seq.Text := IntToStr(StrToIntDef(ed_Seq.Text, 0));
    end;
    //2020.09.14  납품지시번호 조회 후 저장시 seq 앞에 0을 넣어 저장할 경우 납품지시대비 입고현황 조회시 에러 발생에 따른 조치 End..    

    StaticTextInit;
    stx_SumMony.Caption := '0';
    Bbt_Delete.Visible := False;
    bbt_SelectAll.Enabled := True;
    DBNavigator1.VisibleButtons := [nbFirst, nbPrior, nbNext, nbLast, nbEdit, nbCancel, nbPost]; // Line삭제 불가

    if TBitBtn(Sender).Name = 'Bbt_ConSendSearch' then
    begin
        ShowWait(1);
        Application.ProcessMessages;
    end;

    with CDSet_ConSendNo do
    begin

        CDSet_ConSendNo.Active := False;
        SQL.Clear;
        SQL.Text := ' SELECT      A.DEPT_CD               A_DEPT_CD           , '
            + #13#10 + '         A.LINE_NO               A_LINE_NO           , '
            + #13#10 + '         A.ASSET_CLS             A_ASSET_CLS         , '
            + #13#10 + '         A.MTR_CD                A_MTR_CD            , '
            + #13#10 + '         A.MTR_SUBCD             A_MTR_SUBCD         , '
            + #13#10 + '         C.MTR_NM_KOR            C_MTR_NM_KOR        , '
            + #13#10 + '         C.SZ                    C_SZ                , '
            + #13#10 + '         C.UNT                   C_UNT               , '
            + #13#10 + '         A.CASE_UNT              CASE_UNT            , '
            + #13#10 + '         isnull(A.CONT_POINT_QTY,0) A_CONT_POINT_QTY , '
            + #13#10 + '         A.ACCT_CD               A_ACCT_CD           , '
            + #13#10 + '         isnull(A.CONT_POINT_QTY,0) - isnull(A.PUTIN_SUM_QTY,0) NON_IN_QTY      , '
            + #13#10 + '         isnull(A.PUTIN_SUM_QTY,0)                              A_PUTIN_SUM_QTY , '
            + #13#10 + '         B.CONT_EDTE             B_CONT_EDTE         , '
            + #13#10 + '         B.CONT_DTE              B_CONT_DTE          , '
            + #13#10 + '         B.CONT_CLS              B_CONT_CLS          , '
            + #13#10 + '         isnull(A.PRC,0)         A_PRC               , '
            + #13#10 + '         A.MAKER_CD              A_MAKER_CD          , '
            + #13#10 + '         C.EDI_NO                EDI_NO              , '
            + #13#10 + '         A.LST_PUTIN_DTE         A_LST_PUTIN_DTE     , '
            + #13#10 + '         B.VENDOR_CD             B_VENDOR_CD         , '
            + #13#10 + '         D.VENDOR_NM             B_VENDOR_NM         , '
            + #13#10 + '         A.PUTIN_END_YN          A_PUTIN_END_YN      , '
            + #13#10 + '         ''''                    SUB_DOC_NO          , '
            + #13#10 + '         ''''                    SelectCd            , '
            + #13#10 + '         isnull(A.MONY,0)        Sum_mony            , '
            + #13#10 + '         isnull(A.CONV_QTY,1)    CONV_QTY            , '
            + #13#10 + '         CONVERT(numeric(12,2), 0.0)  QTY            , '
            + #13#10 + '         ''''                    B_PUTIN_DTE         , '
            + #13#10 + '         ''''                    B_SEND_DEPT_CD      , '
            + #13#10 + '         ''''                    SLP_YN              , '
            + #13#10 + '         A.FXASSET_MGTNO         FXASSET_MGTNO       , '
            + #13#10 + '         ''''                    StateFlag           , '
            + #13#10 + '         isnull(B.BUD_AGRE_YN, ''N'') BUD_AGRE_YN    , '
            + #13#10 + '         B.DEPT_CD               DEPT_CD_CHK         , '
            + #13#10 + '         B.REQ_DEPT_CD           REQ_DEPT_CD         , '
            + #13#10 + '         A.EZTRAN                EZTRAN              , '
            + #13#10 + '         null                    IP_SEQ                ' //2004-08-18 IP_SEQ사용부서입고번호 추가
            + #13#10 + ' FROM    GECDDETT   A                                  '
            + #13#10 + '        ,GECDCMNT   B                                  '
            + #13#10 + '        ,GEMTCDIT   C                                  '
            + #13#10 + '        ,GEVNDIFT   D                                  '
            + #13#10 + ' WHERE   A.CONT_SEND_CD  = B.CONT_SEND_CD              '
            + #13#10 + ' AND     A.DEPT_CD       = B.DEPT_CD                   '
            + #13#10 + ' AND     A.YR            = B.YR                        '
            + #13#10 + ' AND     A.SEQ           = B.SEQ                       '
            + #13#10 + ' AND     A.ASSET_CLS     = C.ASSET_CLS                 '
            + #13#10 + ' AND     A.MTR_CD        = C.MTR_CD                    '
            + #13#10 + ' AND     B.VENDOR_CD     = D.VENDOR_CD                 '
            + #13#10 + ' AND     A.MTR_SUBCD     = C.MTR_SUBCD                 '
            + #13#10 + ' AND     C.BUY_REQ_YN    = ''Y''                       '
            + #13#10 + ' AND     A.CONT_SEND_CD  = :I_CONT_SEND_CD             '
            + #13#10 + ' AND     A.DEPT_CD       = :I_DEPT_CD                  '
            + #13#10 + ' AND     A.YR            = :I_YR                       '
            + #13#10 + ' AND     A.SEQ           = :I_SEQ                      ';

        Parameters.ParamByName('I_CONT_SEND_CD').value := stx_ConSend.Caption;
      // 'R' or 'N' ... 버튼Caption에 따라 토글됨.
        Parameters.ParamByName('I_DEPT_CD').value := Combx_ConSendDept.Text;
        Parameters.ParamByName('I_YR').value := ed_Yr.Text;
        Parameters.ParamByName('I_SEQ').value := StrToIntDef(ed_Seq.Text, 0);

        Active := True;
    end;
    HideWait;

    if CDSet_ConSendNo.RecordCount < 1 then
    begin
        MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
        ed_Seq.SelectAll;
        ed_Seq.SetFocus;
        exit;
    end;

    SearchTag := 0;
    StringGridInit;
    CDSet_ConSendNo.Edit;
   //   PutEndYnCheck(CDSet_ConSendNo, dbgd_In,'A_PUTIN_END_YN','SelectCd');  지우지 말것

    ed_InSeq.Text := '';
    copymenu.Enabled := True;
   // Pastemenu.Enabled := False;

end;

procedure TGE4101S0.bbt_SelectAllClick(Sender: TObject);
var
    tImg: TBitmap;
   // fConvQty : Real;
begin
    tImg := TBitmap.Create;
    if not (CDSet_ConSendNo.Active) then
        exit;
   //  전체 선택할때, if 입고완료= 'Y' then 선택 불가능.

    if SelectAllFlag = 0 then
    begin
        ImageList1.GetBitmap(0, tImg);
        bbt_SelectAll.Glyph := tImg;
        with CDSet_ConSendNo do
        begin
            First;
            while not EOF do
            begin
                if (FieldByName('A_PUTIN_END_YN').AsString <> 'Y') then
                begin
                    Edit;
                    if FieldByName('NON_IN_QTY').AsInteger > 0 then
                    begin
                        FieldByName('SelectCd').AsString := 'Y';
                        FieldByName('QTY').AsInteger := FieldByName('NON_IN_QTY').AsInteger;

                        dbgd_In.Fields[13].AsFloat := round(dbgd_In.Fields[11].AsFloat
                            * (dbgd_In.Fields[12].AsFloat)); // 입고수량 * 단가 = 금액

                  {                if PutinEndCheck(RecNo) then // 미입고량=입고량 ?
                     FieldByName('A_PUTIN_END_YN').Value := 'Y'
                   else
                     FieldByName('A_PUTIN_END_YN').Value := ' ';
               }
                    end;
                end;
                Next;
            end;
        end;
        bbt_SelectAll.Caption := '전체선택ON';
        SelectAllFlag := 1;
    end
    else // 전체 선택을 해제하는 루틴....
    begin
        ImageList1.GetBitmap(1, tImg);
        bbt_SelectAll.Glyph := tImg;
        with CDSet_ConSendNo do
        begin
            First;
            while not EOF do
            begin
                Edit;
            {         if FieldByName('SelectCd').ReadOnly then
                     begin
                       MessageDlg('입고완료된 물품이므로 수정이 불가능합니다.!!', mtWarning, [mbOK],0);
                       FieldByName('SelectCd').ReadOnly := False;
                       FieldByName('SelectCd').Value := 'N/A';
            //           FieldByName('SelectCd').ReadOnly := True;
                       Next;
                     end;
                     Edit; }
                FieldByName('SelectCd').AsString := ' ';
                FieldByName('QTY').AsInteger := 0;
                FieldByName('Sum_mony').AsFloat := 0;
                FieldByName('A_PUTIN_END_YN').AsString := ' ';
                Next;
            end;
        end;
        bbt_SelectAll.Caption := '전체선택OFF';
        SelectAllFlag := 0;
    end;
    tImg.Free;
end;

procedure TGE4101S0.dbgd_InColExit(Sender: TObject);
var
    fQty, fConvQty, fQtyCheck: Real;

    CurrRecNo: Integer;
begin
   {  if SearchTag = 0 then
         dbgd_In.Columns[0].ReadOnly := (dbgd_In.DataSource.DataSet.FieldByName('A_PUTIN_END_YN').AsString = 'Y');
    }
     // tab을 누르면 물품코드로 조회 및 금액계산하는 루틴...
    if CDSet_ConSendNo.State = dsBrowse then
    begin
        if dbgd_In.SelectedIndex = 13 then
        begin
            if not (CDSet_ConSendNo.EOF) then
            begin
                SendMessage(dbgd_In.handle, WM_KEYDOWN, VK_HOME, 1);
            end
            else
                Abort;
        end;
        exit;
    end;

    CurrRecNo := CDSet_ConSendNo.RecNo;

    case dbgd_In.SelectedIndex of
        11..12:
            if (dbgd_In.Fields[11].text <> '') then
            begin
                CDSet_ConSendNo.Edit;

                fConvQty := dbgd_In.Fields[8].AsFloat; // 환산수량
                fQty := dbgd_In.Fields[11].AsFloat; // 입고수량

                if dbgd_In.Fields[17].AsString <> 'I' then
                begin
                    fQtyCheck := (dbgd_In.Fields[9].AsFloat) // 미입고량= (발주수량*환산수량)-입고누적수량-입고수량
                        - StrToFloat(sgd_In.Cells[0, CurrRecNo]) // 입고누적수량
                        - dbgd_In.Fields[11].AsFloat; // 입고수량(재고단위) = 입고수량(재고단위)
                end
                else
                begin // 복사 되는 부분 인 경우
                    fQtyCheck := (dbgd_In.Fields[9].AsFloat) // 미입고량= (발주수량*환산수량)-입고누적수량-입고수량
                        - dbgd_In.Fields[11].AsFloat; // 입고수량(재고단위) = 입고수량(재고단위)
                end;

                if fQtyCheck = 0 then
                begin
                    CDSet_ConSendNo.FieldByName('A_PUTIN_END_YN').AsString := 'Y';
                    dbgd_In.Fields[11].AsFloat := fQty; // 입고수량(->최소단위=재고단위)
                    dbgd_In.Fields[13].AsFloat := round(fQty * (dbgd_In.Fields[12].AsFloat));
               // 입고수량(재고단위) * (단가)= 금액
                end
                else if (fQtyCheck < 0) and (SearchTag = 0) then
                begin
                    MessageDlg('입력한 입고수량이 미입고수량을 초과합니다.!!', mtWarning, [mbOK], 0);
                    CDSet_ConSendNo.FieldByName('A_PUTIN_END_YN').AsString := ''; // 'Y'를 초기화(->'')
                    SendMessage(dbgd_In.handle, WM_KEYDOWN, VK_Left, 1);
                    PostMessage(dbgd_In.handle, WM_KEYDOWN, VK_Right, 0);
                end
                else
                begin
                    CDSet_ConSendNo.FieldByName('A_PUTIN_END_YN').AsString := ''; // 'Y'를 초기화(->'')
               { 단가, 발주수량 => Box단위,
                 입고수량, 미입고량=> 최소단위(재고단위) }
                    dbgd_In.Fields[11].AsFloat := fQty; // 입고수량(->최소단위=재고단위)
                    dbgd_In.Fields[13].AsFloat := round(fQty * (dbgd_In.Fields[12].AsFloat));
               // 입고수량(재고단위) * (단가)= 금액
                end;
                CDSet_ConSendNo.Post;
                SendMessage(dbgd_In.handle, WM_KEYDOWN, VK_DOWN, 1);
                PostMessage(dbgd_In.handle, WM_KEYDOWN, VK_HOME, 0);
            end;
    end; // case ends....

end;

procedure TGE4101S0.bbt_InSearchClick(Sender: TObject);
var
    i: Integer;
begin
    SearchTag := 1;
    DateChangeTag := 1; // 입고번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
   //2005-02-14   dtp_Dte.Enabled := False; // 사용불가능 (조회)
    pn_AClicked.Visible := (SearchTag = 1);
    pn_RClicked.Visible := (SearchTag = 0);

    if Trim(ed_InSeq.Text) = '' then
    begin
        MessageDlg('입고번호를 입력하십시요.!!', mtWarning, [mbOK], 0);
        exit;
    end;
    StaticTextInit;
    stx_SumMony.Caption := '0';
    Bbt_Delete.Visible := True;
    bbt_SelectAll.Enabled := False;
    DBNavigator1.VisibleButtons := [nbFirst, nbPrior, nbNext, nbLast, nbDelete, nbEdit, nbPost, nbCancel];

    if TBitBtn(Sender).Name = 'bbt_InSearch' then
    begin
        ShowWait(1);
        Application.ProcessMessages;
    end;
    with CDSet_ConSendNo do
    begin
        Active := False;
        SQL.clear;
        SQL.Add(' select distinct                                                   ');
        SQL.Add('        A.DEPT_CD                             A_DEPT_CD        ,   ');
        SQL.Add('        A.LINE_NO                             A_LINE_NO        ,   ');
        SQL.Add('        A.ASSET_CLS                           A_ASSET_CLS      ,   ');
        SQL.Add('        A.MTR_CD                              A_MTR_CD         ,   ');
        SQL.Add('        A.MTR_SUBCD                           A_MTR_SUBCD      ,   ');
        SQL.Add('        C.MTR_NM_KOR                          C_MTR_NM_KOR     ,   ');
        SQL.Add('        C.SZ                                  C_SZ             ,   ');
        SQL.Add('        C.UNT                                 C_UNT            ,   ');
        SQL.Add('        C.ACCT_CD                             A_ACCT_CD        ,   ');
        SQL.Add('        A.CONT_POINT_QTY/ (case when isnull(E.CONV_QTY,0) = 0 then 1 else E.CONV_QTY end) A_CONT_POINT_QTY ,   ');
      //SQL.Add('        A.CONT_POINT_QTY/ E.CONV_QTY A_CONT_POINT_QTY ,   '   );
        SQL.Add('        A.CONT_POINT_QTY - E.PUTIN_SUM_QTY * E.CONV_QTY  NON_IN_QTY , ');
        SQL.Add('        A.QTY / (case when isnull(E.CONV_QTY,0) = 0 then 1 else E.CONV_QTY end)  QTY              ,   ');
      //SQL.Add('        A.QTY / E.CONV_QTY                    QTY              ,   '  );
        SQL.Add('        CASE WHEN isnull(E.CONV_QTY,1) = 0 THEN 1 ELSE isnull(E.CONV_QTY,1) END CONV_QTY         ,   ');
      //SQL.Add('        isnull(RTRIM(E.CONV_QTY),1)                  CONV_QTY         ,   ');
        SQL.Add('        isnull(E.PUTIN_SUM_QTY,0)             A_PUTIN_SUM_QTY  ,   ');
        SQL.Add('        A.PRC*isnull(CASE WHEN isnull(E.CONV_QTY,1) = 0 THEN 1 ELSE isnull(E.CONV_QTY,1) END,1)            A_PRC            ,   ');
        SQL.Add('        isnull(A.PUTIN_MONY,0)                Sum_mony         ,   ');
        SQL.Add('        A.MAKER_CD                            A_MAKER_CD       ,   ');
        SQL.Add('        A.EDI_NO                              EDI_NO           ,   ');
        SQL.Add('        B.PUTIN_DTE                           B_PUTIN_DTE      ,   ');
        SQL.Add('        B.VENDOR_CD                           B_VENDOR_CD      ,   ');
        SQL.Add('        G.VENDOR_NM                           B_VENDOR_NM      ,   ');
        SQL.Add('        B.SEND_DEPT_CD                        B_SEND_DEPT_CD   ,   ');
        SQL.Add('        B.SLP_YN                              SLP_YN           ,   ');
        SQL.Add('        B.SUB_DOC_NO                          SUB_DOC_NO       ,   ');
        SQL.Add('        '' ''                                 SelectCd         ,   ');
        SQL.Add('        '' ''                                 A_LST_PUTIN_DTE  ,   ');
        SQL.Add('        D.CONT_EDTE                           B_CONT_EDTE      ,   ');
        SQL.Add('        D.CONT_DTE                            B_CONT_DTE       ,   ');
        SQL.Add('        D.CONT_CLS                            B_CONT_CLS       ,   ');
        SQL.Add('        E.PUTIN_END_YN                        A_PUTIN_END_YN   ,   ');
        SQL.Add('        E.CASE_UNT                            CASE_UNT         ,   ');
        SQL.Add('        A.FXASSET_MGTNO                       FXASSET_MGTNO    ,   ');
        SQL.Add('        '' ''                                 StateFlag        ,   ');
        SQL.Add('       isnull(D.BUD_AGRE_YN, ''N'')          BUD_AGRE_YN      ,   ');
        SQL.Add('       D.DEPT_CD                             DEPT_CD_CHK      ,   ');
        SQL.Add('       D.REQ_DEPT_CD                         REQ_DEPT_CD      ,   ');
        SQL.Add('       A.EZTRAN                              EZTRAN           ,   ');
        SQL.Add('       B.IP_SEQ                              IP_SEQ               ');
      //2004-08-18 IP_SEQ사용부서입고번호 추가                                    );
        SQL.Add('   from GEMDPIDT A, GEMDPICT B, GEMTCDIT C,                        ');
        SQL.Add('           GECDCMNT D, GECDDETT E,GEVNDIFT G                       ');
        SQL.Add('  Where A.PUTIN_CLS    = B.PUTIN_CLS                               ');
        SQL.Add('   And  A.DEPT_CD      = B.DEPT_CD                                 ');
        SQL.Add('   And  A.YR           = B.YR                                      ');
        SQL.Add('   And  A.SEQ          = B.SEQ                                     ');
        SQL.Add('   And  A.ASSET_CLS    = C.ASSET_CLS                               ');
        SQL.Add('   And  A.MTR_CD       = C.MTR_CD                                  ');
        SQL.Add('   And  A.MTR_SUBCD    = C.MTR_SUBCD                               ');
        SQL.Add('   And  C.BUY_REQ_YN   = ''Y''                                     ');
        SQL.Add('   And  D.CONT_SEND_CD = E.CONT_SEND_CD                            ');
        SQL.Add('   And  D.DEPT_CD      = E.DEPT_CD                                 ');
        SQL.Add('   And  D.YR           = E.YR                                      ');
        SQL.Add('   And  D.SEQ          = E.SEQ                                     ');
        SQL.Add('   And  A.ASSET_CLS    = E.ASSET_CLS                               ');
        SQL.Add('   And  A.MTR_CD       = E.MTR_CD                                  ');
        SQL.Add('   And  A.MTR_SUBCD    = E.MTR_SUBCD                               ');
        SQL.Add('   AND  B.VENDOR_CD    = G.VENDOR_CD                               ');
        SQL.Add('   And  E.CONT_SEND_CD = substring(B.SUB_DOC_NO,1,1)               ');
        SQL.Add('   And  E.DEPT_CD      = rtrim(Str_replace(substring(B.SUB_DOC_NO,2,5),''-'','' '')) ');
        SQL.Add('   And  E.YR           = substring(B.SUB_DOC_NO,7,4)               ');
        SQL.Add('   And  E.SEQ          = convert(numeric(4), (substring(B.SUB_DOC_NO,11,5))) ');
        SQL.Add('   AND  E.LINE_NO      = A.LINE_NO                                 '); //2005-02-03        );
        SQL.Add('   And  isnull(B.PUTIN_CLS_CD, '' '') = '' ''                      ');
        SQL.Add('   And  A.PUTIN_CLS    = ''A''                                     ');
        SQL.Add('   And  A.DEPT_CD      = :I_DEPT_CD                                ');
        SQL.Add('   And  A.YR           = :I_YR                                     ');
        SQL.Add('   And  A.SEQ          = :I_SEQ                                    ');

        Parameters.ParambyName('I_DEPT_CD').Value := ed_Dept.Text;
        Parameters.ParamByName('I_YR').value := ed_InYr.Text;
        Parameters.ParamByName('I_SEQ').value := StrToInt(ed_InSeq.Text);
        Memo1.Text := Sql.Text;
        Active := True;
        if TBitBtn(Sender).Name = 'bbt_InSearch' then
        begin
            HideWait;
        end;

        if RecordCount < 1 then
        begin
            MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
            ed_InSeq.SelectAll;
            ed_InSeq.SetFocus;
            exit;
        end;
      //전송CHECK
       //@EX연결@
       // getEzSend;

        if FieldByName('SLP_YN').AsString = 'Y' then
        begin
            MessageDlg('회계 처리된 내용이므로 변경이 안됩니다.!!.', mtInformation, [mbOK], 0);
            Bbt_Delete.Visible := False;
            bbt_Save.Visible := False;
            DBNavigator1.Enabled := False;
        end
        else
        begin
            Bbt_Delete.Visible := True;
            bbt_Save.Visible := True;
            DBNavigator1.Enabled := True;
        end;
        StringGridInit;
        stx_ConSend.Caption := Copy(FieldByName('SUB_DOC_NO').AsString, 1, 1);
        if stx_ConSend.Caption = 'R' then
            sbt_Send.Caption := '납품지시번호'
        else
            sbt_Send.Caption := '계약 번호';
        Combx_ConSendDept.Text := DeleteBar(Copy(FieldByName('SUB_DOC_NO').AsString, 2, 5));
        ed_Yr.Text := Copy(FieldByName('SUB_DOC_NO').AsString, 7, 4);
        ed_Seq.Text := Copy(FieldByName('SUB_DOC_NO').AsString, 11, 5);

        cbUsedDept_IN.Checked := (FieldByName('IP_SEQ').AsInteger > 0); //2004-08-18
        cbUsedDept_IN.Enabled := False; //2004-08-18

        Edit;
        FlagClear(CDSet_ConSendNo, 'StateFlag');

        copymenu.Enabled := False;

      // insert할때 line_no 증가위해 체크하기위한 것.
        iRecCount := 0;
        if RecordCount > 0 then
        begin
            Last;
            iRecCount := FieldByName('A_LINE_NO').AsInteger;
        end;
    end; // with end
end;

function TGE4101S0.SetVariantData(DataSet: TADOQuery; ROW_CNT: Integer; SingleDelete: string): Boolean;
var
    j, i: Integer;
begin
    Result := False;

    with DataSet do
    begin
        DisableControls;
        if SingleDelete = 'N' then
        begin
            First;
        end;

        i := 0;
        for j := 0 to RecordCount - 1 do
        begin
            if SingleDelete = 'N' then
                if (SearchTag = 0) and (FieldByName('SelectCd').AsString <> 'Y') then // SEQ 생성시 필요한 루틴
                begin
                    Next; // 계/납번호조회시 선택 된 항목 즉 SelectCd= 'Y'인 것만 저장함
                    Continue;
                end;

            fConvQty := FieldByName('CONV_QTY').AsFloat;
            if (fConvQty <= 1) then
                fConvQty := 1;

            LINE_NO[i] := FieldByName('A_LINE_NO').AsString;
            ASSET_CLS[i] := FieldByName('A_ASSET_CLS').AsString;
            MTR_CD[i] := FieldByName('A_MTR_CD').AsString;
            MTR_SUBCD[i] := FieldByName('A_MTR_SUBCD').AsString;
            CONT_POINT_QTY[i] := FloatToStr(FieldByName('A_CONT_POINT_QTY').AsFloat * fConvQty);
            EZTRAN[i] := FieldByName('EZTRAN').AsString;
            B_CONT_DTE[i] := FieldByName('B_CONT_DTE').AsString;
            B_CONT_CLS[i] := FieldByName('B_CONT_CLS').AsString;

            case SearchTag of
                0:
                    begin // 입고 생성
                        QTY[i] := FloatToStr(FieldByName('QTY').AsFloat * fConvQty);
                        QTY_MINUS[i] := '0';
                        PRC[i] := FloatToStr(FieldByName('A_PRC').AsFloat / fConvQty);
                        PUTIN_MONY[i] := FieldByName('Sum_mony').AsString;
                        PUTIN_MONY_MINUS[i] := '0';
                    end;
                1:
                    begin // 입고번호 조회 후 수정
                        if dbgd_In.Fields[17].AsString <> 'I' then
                        begin
                            if (FieldByName('QTY').AsFloat - StrToFloat(sgd_In.Cells[1, i + 1])) = 0 then // 수정이 안된경우..
                            begin
                                QTY[i] := FloatToStr(FieldByName('QTY').AsFloat * fConvQty);
                                QTY_MINUS[i] := '0';
                            end
                            else // 수정이 된경우
                            begin
                                QTY_MINUS[i] := FloatToStr((FieldByName('QTY').AsFloat - StrToFloat(sgd_In.Cells[1, i + 1])) *
                                    fConvQty);
                                QTY[i] := FloatToStr((StrToFloat(QTY_MINUS[i]) + StrToFloat(sgd_In.Cells[1, i + 1])) *
                                    fConvQty);
                            end;
                     (*
                                          if (FieldByName('A_PRC').Value - StrToFloat(sgd_In.Cells[2, i + 1])) = 0 then // 수정이 안된경우..
                                             PRC[i] := FieldByName('A_PRC').AsFloat / fConvQty // 단가는 최소단위로 저장
                                          else
                                             PRC[i] := FloatToStr((FieldByName('A_PRC').AsFloat - StrToFloat(sgd_In.Cells[2, i + 1])) / fConvQty);
                                                                                             *)//입력한 단가를 가져가면 안되는감..근데 왜 계산을 하고 지랄이지..정말 알수가 없어염...
                            PRC[i] := FloatToStr(FieldByName('A_PRC').AsFloat);

                            if (FieldByName('Sum_mony').AsFloat - StrToFloat(sgd_In.Cells[3, i + 1])) = 0 then
                            begin
                                PUTIN_MONY_MINUS[i] := '0';
                                PUTIN_MONY[i] := FloatToStr(FieldByName('Sum_mony').AsFloat);
                            end
                            else // 변경된 후....
                            begin
                                PUTIN_MONY_MINUS[i] := FloatToStr(FieldByName('Sum_mony').AsFloat - StrToFloat(sgd_In.Cells[3, i
                                    + 1]));
                                PUTIN_MONY[i] := FloatToStr(StrToFloat(PUTIN_MONY_MINUS[i]) + StrToFloat(sgd_In.Cells[3, i +
                                    1])); //변경된 금액= 변경금액+처음금액
                            end;
                        end
                        else
                        begin // 레코드 복사해서 넣는 경우
                            if FieldByName('QTY').AsFloat = 0 then // 수정이 안된경우..
                            begin
                                QTY[i] := FloatToStr(FieldByName('QTY').AsFloat * fConvQty);
                                QTY_MINUS[i] := '0';
                            end
                            else // 수정이 된경우
                            begin
                                QTY_MINUS[i] := FloatToStr(FieldByName('QTY').AsFloat * fConvQty);
                                QTY[i] := FloatToStr(FieldByName('QTY').AsFloat * fConvQty);
                            end;
                     (*
                                          if FieldByName('A_PRC').AsFloat = 0 then // 수정이 안된경우..
                                             PRC[i] := FloatToStr(FieldByName('A_PRC').AsFloat / fConvQty)
                                          else
                                             PRC[i] := FloatToStr(FieldByName('A_PRC').AsFloat / fConvQty);
                     *)
                            PRC[i] := FloatToStr(FieldByName('A_PRC').AsFloat);
                            if (FieldByName('Sum_mony').AsFloat) = 0 then
                            begin
                                PUTIN_MONY_MINUS[i] := '0';
                                PUTIN_MONY[i] := FloatToStr(FieldByName('Sum_mony').AsFloat);
                            end
                            else // 변경된 후....
                            begin
                                PUTIN_MONY_MINUS[i] := FloatToStr(FieldByName('Sum_mony').AsFloat);
                                PUTIN_MONY[i] := PUTIN_MONY_MINUS[i]; //변경된 금액= 변경금액+처음금액
                            end;
                        end;
                    end;
            end;


            if (QTY[i] = '0') or (PRC[i] = '0') then
            begin
                MessageDlg('''' + '0' + '''' + ' 이 아닌 입고수량 또는 단가를 입력하세요.!!', mtWarning, [mbOK], 0);
                Result := False;
                EnableControls;
                exit;
            end;


            MAKER_CD[i] := FieldByName('A_MAKER_CD').AsString;
            StateFlag[i] := FieldByName('StateFlag').AsString;
            ACCT_CD[i] := FieldByName('A_ACCT_CD').AsString;
            FXASSET_MGTNO[i] := FieldByName('FXASSET_MGTNO').AsString;
            PUTIN_END_YN[i] := FieldByName('A_PUTIN_END_YN').AsString;

            if FieldByName('CONV_QTY').AsFloat < 1 then
                CONV_QTY[i] := '1'
            else
                CONV_QTY[i] := FieldByName('CONV_QTY').AsString;
            if singleDelete = 'N' then
                Next
            else
            begin
                EnableControls;
                exit;
            end;
            Inc(i);

        end;
        EnableControls;
        Result := True;
    end;
end;

procedure TGE4101S0.VariantCreate(ROW_CNT: Integer);
begin

    LINE_NO := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
    ASSET_CLS := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
    MTR_CD := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
    MTR_SUBCD := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
    CONT_POINT_QTY := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
    QTY := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
    QTY_MINUS := VarArrayCreate([0, ROW_CNT - 1], VarOleStr); //변경된 수량
    PRC := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
    PUTIN_MONY := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
    PUTIN_MONY_MINUS := VarArrayCreate([0, ROW_CNT - 1], VarOleStr); // 변경된 금액
    MAKER_CD := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
    StateFlag := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
    FXASSET_MGTNO := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
    ACCT_CD := VarArrayCreate([0, ROW_CNT - 1], VarOleStr); // 예산추산지출테이블
    PUTIN_END_YN := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
    CONV_QTY := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
    EZTRAN := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
    B_CONT_DTE := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);
    B_CONT_CLS := VarArrayCreate([0, ROW_CNT - 1], VarOleStr);

end;

function TGE4101S0.ReadyToGo(SingleDelete: string): Boolean;
// true 그냥 Exit 했을때 if singleDelete = 'y' then 한줄 지우기
var // else 입고지시번호 홀랑 지우기
    YNum: Integer;
begin
    Result := True;
    with CDSet_ConSendNo do
    begin
        if RecordCount = 0 then
            exit;
        if SingleDelete <> 'Y' then // 입고지시번호삭제 및  SEQ 생성 , 수정
        begin
            First;
            ROW_CNT := stx_MtrCnt.Caption; // 물품건수와 동일함.(즉, 선택된 물품의 갯수= row_cnt)
        end
        else
            ROW_CNT := '1'; // singleDelete인 경우

        if (ROW_CNT = '0') or (ROW_CNT = ' ') then
        begin
            MessageDlg('입고할 물품을 선택하십시요.!!', mtWarning, [mbOK], 0);
            exit;
        end;

        CONT_SEND_CD := stx_ConSend.Caption; // 계납테이블 Update용
        CONT_SEND_DEPT_CD := Combx_ConSendDept.Text; // 계납테이블 Update용
        CONT_SEND_YR := ed_Yr.Text; // 계납테이블 Update용
        CONT_SEND_SEQ := ed_Seq.Text;
        PUTIN_CLS := 'A';
        DEPT_CD := ed_Dept.Text;
        YR := ed_InYr.Text;
        I_SLP_CLS := PUTIN_CLS;
        I_DEPT_CD := DEPT_CD;
        I_YR := YR;
        SEQ := ed_InSeq.Text;

        VariantCreate(StrToInt(ROW_CNT));

        DTE := DateToStr(dtp_Dte.Date);
        SEND_DEPT_CD := Combx_ConSendDept.Text;
        VENDOR_CD := stx_Vendor.Caption;
        SUB_DOC_NO := stx_ConSend.Caption + ConCatDept(CONT_SEND_DEPT_CD) + ed_Yr.Text + ed_Seq.Text;
        PUTIN_DTE := DTE;

        TOT_MONY := DigitOnly(stx_SumMony.Caption);

      // 지체일자=입고일자-계약일자
        if round(dtp_Dte.Date - StrToDate(FieldByName('B_CONT_EDTE').AsString)) <= 0 then
            DELAY_DAYS := '0'
        else
            DELAY_DAYS := IntToStr(round(dtp_Dte.Date - StrToDate(FieldByName('B_CONT_EDTE').AsString)));
      // 지체일자=입고일자-계약일자

// 지체상금 := 계약금액*지체일수*(1.5/1000) <-- 처음 입고번호생성시만 입력...
        PLACE := FloatToStr(RoundTo(StrToFloat(TOT_MONY) * StrToInt(DELAY_DAYS) * (1.5 / 1000), -2));
      // 계약금액에 대한 지체상환금을 물림.

        MTR_CNT := stx_MtrCnt.Caption;
        PUTIN_CLS_CD := ''; //DBText1.Field.Text;
        ID := s_UserId;
        USER_DATE := DateToStr(Date);

      // 계약/납품지시공통 테이블 update

        PUTIN_NO_noseq := stx_PutinCls.Caption + ConCatDept(DEPT_CD) + YR; // 생성시
        BUY_REQ_NO := stx_PutinCls.Caption + ConCatDept(DEPT_CD) + YR + SEQ;
      // 예산추산지출 <--  singleline Delete하기 위한 것

   // 납품지시번호의 모든 물품이 입고완료된 경우(즉, 모든 완료칼럼이 'Y'로 셋팅된 경우)
   // 납품완료여부가(계납공통테이블) 'Y'로 셋팅하는 루틴.<-- SEQ 생성시에만 적용되는 루틴
        if singleDelete = 'N' then
        begin
            YNum := YCount(CDSet_2nd, 'A_PUTIN_END_YN', 'Y');
            if (YNum = RecordCount) then
            begin
                SEND_END_CD := 'Y'; // 계약/납품지시공통 테이블 update
            end
            else if (YNum > 0) and (YNum < RecordCount) then
            begin
                SEND_END_CD := 'N'; // 계약/납품지시공통 테이블 update
            end
            else
                SEND_END_CD := '';
        end;

        LST_PUTIN_DTE := DTE; // 계약/납품지시명세 테이블 update
        YR_MON := Copy(DTE, 1, 7); // 거래처별 통계
      // 예산추산지출 Table Insert 변수
        BUD_DTE := copy(DTE, 1, 4) + copy(DTE, 6, 2) + copy(DTE, 9, 2); // 1999-12-31(string)을 19991231로 바꿈.
        REGDTE := copy(USER_DATE, 1, 4) + copy(USER_DATE, 6, 2) + copy(USER_DATE, 9, 2);
      // 1999-12-31(string)을 19991231로 바꿈.
        FIS_YR := Copy(USER_DATE, 1, 4);
        COST_UNT := ed_Dept.Text;
        if COST_UNT = '' then
        begin
            MessageDlg('입고부서코드를 입력하십시요!!', mtWarning, [mbOK], 0);
            Result := True;
            exit;
        end;
        FIS_MONTH := Copy(USER_DATE, 6, 2);

        if not (SetVariantData(CDSet_ConSendNo, StrToInt(ROW_CNT), SingleDelete)) then
            exit;
    end; // with cdset end...
    Result := False;
end;

procedure TGE4101S0.bbt_SaveClick(Sender: TObject);
var
  rv, k, rvus: integer;
begin
  if not (cbUsedDept_IN.Visible) then
    cbUsedDept_IN.Checked := False; //2004-09-30

    if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(Date)), dtp_Dte.Date) then
      exit; // 마감일 채크

    with CDSet_ConSendNo do begin
      if not (Active) then exit;

          {입고일자 >= 발행일자 이어야 함}
          {
          if FieldByName('B_CONT_DTE').AsString <> '' then
             if dtp_Dte.Date - FieldByName('B_CONT_DTE').AsDateTime < 0 then begin
                MessageDlg('입고는 발행일자(' + FieldByName('B_CONT_DTE').AsString + ')보다 나중에 이뤄져야 합니다..!!', mtWarning, [mbOK], 0);
                Exit;
             end;
          }
    end;

    // 그리드의 데이터를 Variants 배열변수에 담는다.
    if ReadyToGo('N') then Exit;

     //2005-01-28
     ShowWait(2);
     Application.ProcessMessages;
     
     rv := crtGEMTINIT(Copy(PUTIN_DTE, 1, 7), DEPT_CD);

     HideWait;
     if rv <> 1 then begin
        MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK], 0);
        exit;
     end;

     // 기존 SEQ 수정, 삭제, 업데이트...
     if ed_InSeq.Text <> '' then begin
        (*2004-07-02 수정전 EZ전송체크 후에 해야함*)
        if ed_Trans_Result.Caption = '전송' then begin
           MessageDlg('기전송된 자료가 있습니다. 전송취소를 먼저 해주시기 바랍니다. !!', mtError, [mbOK], 0);
           exit;
        end;

        rv := ge1_t_02_024(ROW_CNT, CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ,
                           PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS,
                           MTR_CD, MTR_SUBCD, CONT_POINT_QTY, QTY, QTY_MINUS, PRC, PUTIN_MONY, PUTIN_MONY_MINUS, MAKER_CD,
                           StateFlag, FXASSET_MGTNO, ACCT_CD, PUTIN_END_YN, SEND_DEPT_CD,
                           VENDOR_CD, SUB_DOC_NO, PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, ID,
                           USER_DATE, SEND_END_CD, LST_PUTIN_DTE, YR_MON,
                           DELAY_DAYS, PLACE, BUD_DTE, REGDTE, FIS_YR, COST_UNT, FIS_MONTH, PUTIN_NO_noseq, CONV_QTY, EZTRAN, B_CONT_DTE,
                           B_CONT_CLS, (cbUsedDept_IN.Checked));
        if cbUsedDept_IN.Checked then begin
           // 재고재계산 로직을 이곳에 붙인다...
           // 2006-09-14
           for k := 0 to StrToint(ROW_CNT) - 1 do begin
               if (Trim(MTR_CD[k]) <> '') and (Trim(StateFlag[k]) <> '') then begin
                  rvus := SetStock_GEUSLTDT(MTR_CD[k], FormatDateTime('YYYY-MM-DD', dtp_Dte.Date), DEPT_CD);
               end;
           end;
        end;

        HideWait;
        if rv <= 0 then begin
           MessageDlg('저장중 에러가 발생했습니다.', mtError, [mbOK], 0);
           Exit;
        end;
     end

     else begin // 새로생성되는 SEQ....
          (*사용부서 자체 입고처리 재확인*)
          if (cbUsedDept_IN.Visible) and (cbUsedDept_IN.Checked) then begin
             if MessageDlg('자체사용부서입고처리를 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
                cbUsedDept_IN.Checked := False;
          end;

          rv := ge1_t_02_023(ROW_CNT, CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ,
                             PUTIN_CLS, DEPT_CD, YR, I_SLP_CLS, I_DEPT_CD, I_YR, LINE_NO, ASSET_CLS,
                             MTR_CD, MTR_SUBCD, CONT_POINT_QTY, QTY, PRC, PUTIN_MONY, MAKER_CD,
                             StateFlag, FXASSET_MGTNO, ACCT_CD, PUTIN_END_YN, SEND_DEPT_CD,
                             VENDOR_CD, SUB_DOC_NO, PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, ID,
                             USER_DATE, SEND_END_CD, LST_PUTIN_DTE, YR_MON,
                             DELAY_DAYS, PLACE, BUD_DTE, REGDTE, FIS_YR, COST_UNT, FIS_MONTH, PUTIN_NO_noseq, CONV_QTY, EZTRAN, B_CONT_DTE,
                             B_CONT_CLS, (cbUsedDept_IN.Checked));
          if cbUsedDept_IN.Checked then begin
             // 재고재계산 로직을 이곳에 붙인다...
             // 2006-09-14
             for k := 0 to StrToint(ROW_CNT) - 1 do begin
                 if (Trim(MTR_CD[k]) <> '') and (Trim(StateFlag[k]) <> '') then begin
                    rvus := SetStock_GEUSLTDT(MTR_CD[k], FormatDateTime('YYYY-MM-DD', dtp_Dte.Date), DEPT_CD);
                 end;
             end;
          end;

          HideWait;

          if rv <= 0 then begin
             MessageDlg('저장중 에러가 발생했습니다.', mtError, [mbOK], 0);
             Exit;
          end;
          ed_InSeq.Text := inttostr(rv); // 새로운 Seq 부여
     end;

     MessageDlg('변경사항이 저장되었습니다.', mtInformation, [mbOK], 0);
     bbt_InSearchClick(Sender);
end;

procedure TGE4101S0.dtp_DteChange(Sender: TObject);
begin
    if SearchTag = 0 then
        sNewDte := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date)
    else
        sNewDte := soldDte;
    ed_InYr.Text := FormatDateTime('YYYY', dtp_Dte.Date);
end;

procedure TGE4101S0.Bbt_DeleteClick(Sender: TObject);
var
    rv, YNum: Integer;
begin
    if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(Date)), dtp_Dte.Date) then
        exit; // 마감일 채크

    if (Trim(ed_InSeq.Text) = '') or (ed_Dept.Text = '') then
    begin
        MessageDlg('삭제할 입고번호를 입력하십시요.!!', mtWarning, [mbOK], 0);
        exit;
    end;
    if CDSet_ConSendNo.RecordCount = 0 then
        Exit;

    if ReadyToGo('N') then
        Exit; // 입고지시번호를 삭제함을 나타내는 flag(-'N')표시

   (*2004-07-02 삭제전 EZ전송체크 후에 해야함*)
    if ed_Trans_Result.Caption = '전송' then
    begin
        MessageDlg('기전송된 자료가 있습니다. 전송취소를 먼저 해주시기 바랍니다. !!', mtError, [mbOK], 0);
        exit;
    end;

   //삭제여부를 재확인한다.
    if MessageDlg('입고지시번호를 정말로 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
        rv := ge1_t_02_026(ROW_CNT, CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ,
            PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS,
            MTR_CD, MTR_SUBCD, CONT_POINT_QTY, QTY, QTY_MINUS, PRC, PUTIN_MONY, PUTIN_MONY_MINUS, MAKER_CD,
            StateFlag, FXASSET_MGTNO, ACCT_CD, PUTIN_END_YN, SEND_DEPT_CD,
            VENDOR_CD, SUB_DOC_NO, PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, ID,
            USER_DATE, SEND_END_CD, LST_PUTIN_DTE, YR_MON, DELAY_DAYS, PLACE,
            BUD_DTE, BUY_REQ_NO, CONV_QTY, (cbUsedDept_IN.Checked));

        if rv <= 0 then
            MessageDlg('삭제중 에러가 발생했습니다.', mtError, [mbOK], 0)
        else
        begin
            MessageDlg('성공적으로 삭제되었습니다.', mtInformation, [mbOK], 0);
            bbt_InSearchClick(Sender); // stringGrid의 data를 초기화하기 위함.
            DateChangeTag := 0; // 입고번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
         //2005-02-14         dtp_Dte.Enabled := True;
            ed_InSeq.Text := '';
        end;
    end;
end;

procedure TGE4101S0.DS_ConSendNoDataChange(Sender: TObject; Field: TField);
begin
   {   // 계납지시번호조회시 이미 입고완료된 품목은 입고번호생성시 제외시키는 루틴...
     if SearchTag = 0 then
        dbgd_In.Columns[0].ReadOnly := (dbgd_In.DataSource.DataSet.FieldByName('A_PUTIN_END_YN').AsString = 'Y');
   }
end;

procedure TGE4101S0.DS_ConSendNoStateChange(Sender: TObject);
begin
   {
     if CDSet_ConSendNo.State = dsInsert then
     begin
       inc(iRecCount);
       CDSet_ConSendNo.FieldByName('A_LINE_NO').Value := iRecCount;
     end;  }
   {   // 계납지시번호조회시 이미 입고완료된 품목은 입고번호생성시 제외시키는 루틴...
       if SearchTag = 0 then
          dbgd_In.Columns[0].ReadOnly := (dbgd_In.DataSource.DataSet.FieldByName('A_PUTIN_END_YN').AsString = 'Y');
    }
end;

procedure TGE4101S0.dbgd_InKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
   {   // 계납지시번호조회시 이미 입고완료된 품목은 입고번호생성시 제외시키는 루틴...
     if (Key = vk_Up) or (Key = vk_Down) then
        if SearchTag = 0 then
          dbgd_In.Columns[0].ReadOnly := (dbgd_In.DataSource.DataSet.FieldByName('A_PUTIN_END_YN').AsString = 'Y');
   }
    if key = VK_ESCAPE then
        CDSet_ConSendNo.Cancel;

    if key in [VK_RETURN] then
        SendMessage(dbgd_In.handle, WM_KEYDOWN, VK_TAB, 0);
   //  if key in [VK_UP ]then SendMessage(dbgd_In.handle, WM_KEYDOWN, VK_TAB,Vk_shift);

end;

procedure TGE4101S0.combx_InDeptClick(Sender: TObject);
begin
    stx_InDeptNm.Caption := GetDeptNm(ed_Dept.Text);
end;

procedure TGE4101S0.dbgd_InEditButtonClick(Sender: TObject);
begin
    with CDSet_ConSendNo do
    begin
        Edit;
        if FieldByName('SelectCd').AsString = '' then
        begin
            if FieldByName('NON_IN_QTY').AsFloat > 0 then
                FieldByName('SelectCd').AsString := 'Y'
            else
            begin
                MessageDlg('미입고량이 ' + '''' + '0' + '''' + ' 이므로 선택할 수 없습니다.!!', mtWarning, [mbOK], 0);
                FieldByName('QTY').AsFloat := 0;
            end;
        end
        else
            FieldByName('SelectCd').AsString := '';
        Post;
    end;
end;

procedure TGE4101S0.FormShow(Sender: TObject);
begin
   // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
    ed_Dept.Text := GetDept(s_UserId);
    Combx_ConSendDept.Text := ed_Dept.Text;
    cbUsedDept_IN.Visible := (Combx_ConSendDept.Text = gsPHM); //2004-08-18
    ed_Seq.SetFocus;
    ed_Yr.Text := Copy(DateToStr(dtp_Dte.Date), 1, 4);
    ed_InYr.Text := Copy(DateToStr(dtp_Dte.Date), 1, 4);
end;

procedure TGE4101S0.ed_SeqKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = Vk_Return then
        Bbt_ConSendSearchClick(Bbt_ConSendSearch);

end;

procedure TGE4101S0.ed_InSeqKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = Vk_Return then
        bbt_InSearchClick(bbt_InSearch);

end;

procedure TGE4101S0.dtp_DteEnter(Sender: TObject);
begin
   //  입고번호를 생성할때는 날짜입력가능, but 조회시(=DateChangeTag = 1)에는 날짜수정불가능.
  //2005-02-17    dtp_Dte.Enabled := not(DateChangeTag = 1);

end;

procedure TGE4101S0.FormKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = VK_RETURN then
    begin
        if ActiveControl is TDBGrid then
            exit;
        SelectNext(ActiveControl as TWinControl, True, True);
    end;
end;

procedure TGE4101S0.copymenuClick(Sender: TObject);
begin
    CopyRecord(CDSet_ConSendNo);
end;

procedure TGE4101S0.PastemenuClick(Sender: TObject);
begin
    PasteRecord(CDSet_ConSendNo);
end;

procedure TGE4101S0.ed_YrChange(Sender: TObject);
begin
   //  ed_InYr.Text := ed_Yr.Text;
end;

procedure TGE4101S0.DBNavigator1BeforeAction(Sender: TObject;
    Button: TNavigateBtn);
begin
    if Button = nbDelete then
    begin
        if CDSet_ConSendNo.RecordCount = 1 then
        begin
            Bbt_DeleteClick(Sender);
            Abort;
        end;
    end;

end;

procedure TGE4101S0.bbt_ClearClick(Sender: TObject);
begin
    ed_InSeq.Text := '';
    ed_Seq.SelectAll;
    ed_Seq.SetFocus;
end;

procedure TGE4101S0.ed_DeptExit(Sender: TObject);
begin
    stx_InDeptNm.Caption := GetDeptNm(ed_Dept.Text);
    cbUsedDept_IN.Visible := (Combx_ConSendDept.Text = gsPHM); //2004-08-18

   //2005-01-03 납품지시 등록일경우 Default 납품지시부서는 입고부서와 동일하게
    if ConSendFlag = 0 then //납품지시등록일경우
    begin
        Combx_ConSendDept.Text := ed_Dept.Text; // 납품지시부서와 입고부서는 동일함
    end;
end;

procedure TGE4101S0.ed_DeptKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = Vk_Return then
        stx_InDeptNm.Caption := GetDeptNm(ed_Dept.Text);
end;

procedure TGE4101S0.CDSet_ConSendNoAfterDelete(DataSet: TDataSet);
begin
   //2004-07-08   bbt_InSearchClick(BitBtn2);
    StringGridInit;
end;

procedure TGE4101S0.CDSet_ConSendNoAfterEdit(DataSet: TDataSet);
begin
    with CDSet_ConSendNo do
    begin
        if (FieldByName('StateFlag').AsString <> 'I') then
            FieldByName('StateFlag').AsString := 'E';
    end;
end;

procedure TGE4101S0.CDSet_ConSendNoAfterOpen(DataSet: TDataSet);
begin
    if (CDSet_ConSendNo.RecordCount <= 0) then
        exit;

    with CDSet_ConSendNo do
    begin
        stx_Vendor.Caption := FieldByName('B_VENDOR_CD').AsString;
      //x_VendorNm.Caption := FieldByName('LuVendorNm').AsString;
        stx_VendorNm.Caption := FieldByName('B_VENDOR_NM').AsString;
        stx_InDeptNm.Caption := FieldByName('LuInDeptNm').AsString;

        if (SearchTag = 1) and (Trim(FieldByName('B_PUTIN_DTE').AsString) <> '') then // 처음에 date 를 가져올때...
            dtp_Dte.Date := StrToDate(FieldByName('B_PUTIN_DTE').AsString);
        sOldDte := DateToStr(dtp_Dte.Date); // 요구날짜의 변경유무를 확인하기위해 먼저 변수에 넣어둠.
    end;
end;

procedure TGE4101S0.CDSet_ConSendNoAfterPost(DataSet: TDataSet);
begin
   // 계납지시번호조회시 이미 입고완료된 품목은 입고번호생성시 제외시키는 루틴...
{  if SearchTag = 0 then
     dbgd_In.Columns[0].ReadOnly := (dbgd_In.DataSource.DataSet.FieldByName('A_PUTIN_END_YN').AsString = 'Y');
}
   // 합계금액 및 물품건수를 보여주는 루틴...
    if not (CDSet_ConSendNo.Active) then
        exit;

   //CDSet_2nd.Data := CDSet_ConSendNo.Data ;
    CDSet_2nd.Clone(CDSet_ConSendNo);
    case SearchTag of
        0:
            begin // 계납지시번호 조회 클릭시.
                stx_MtrCnt.Caption := IntToStr(GetCount); // 선택 y인 것의 갯수
                stx_SumMony.Caption := format('%m', [SelectedSum(CDSet_2nd, 'SelectCd', 'Y', 'Sum_mony')]);
            // 선택칼럼이 'Y'인 것들의 합계금액.. dbt1.pas...
            end;
        1:
            begin // 입고번호 조회 클릭시
                stx_MtrCnt.Caption := IntToStr(CDSet_ConSendNo.RecordCount);
                stx_SumMony.Caption := format('%m', [GetTotal]); // 합계금액
            end;
    end;

end;

procedure TGE4101S0.CDSet_ConSendNoBeforeCancel(DataSet: TDataSet);
begin
    if DataSet.State = dsInsert then
        dec(iRecCount);
end;

procedure TGE4101S0.CDSet_ConSendNoBeforeDelete(DataSet: TDataSet);
var
    rv: longint;
begin
    if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(Date)), dtp_Dte.Date) then
        abort; // 마감일 채크

    if CDSet_ConSendNo.FieldByName('StateFlag').AsString = 'I' then
        Exit; //행추가한것은 그냥 디비삭제 없이 그리드만 Delete하면 된다. 2004-07-08

   (*2004-07-02 삭제전 EZ전송체크 후에 해야함*)
    if ed_Trans_Result.Caption = '전송' then
    begin
        MessageDlg('기전송된 자료가 있습니다. 전송취소를 먼저 해주시기 바랍니다. !!', mtError, [mbOK], 0);
        exit;
    end;

    if MessageDlg('물품코드 ' + '''' + dbgd_In.Fields[2].Text + '''' + ' 의 입고를 취소하시겠습니까?', mtWarning,
        [mbYES, mbNO], 0) = mrYes then
    begin
      // singleline Delete 임을 나타내는 flag(-'Y')표시
        if ReadyToGo('Y') then
            Exit;
        rv := ge1_t_02_025(ROW_CNT, CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ,
            PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
            CONT_POINT_QTY, QTY, QTY_MINUS, PRC, PUTIN_MONY, PUTIN_MONY_MINUS, MAKER_CD,
            StateFlag, FXASSET_MGTNO, ACCT_CD, PUTIN_END_YN, SEND_DEPT_CD,
            VENDOR_CD, SUB_DOC_NO, PUTIN_DTE, TOT_MONY, MTR_CNT, PUTIN_CLS_CD, ID,
            USER_DATE, SEND_END_CD, LST_PUTIN_DTE, YR_MON, DELAY_DAYS, PLACE,
            BUD_DTE, BUY_REQ_NO, CONV_QTY, (cbUsedDept_IN.Checked));

        if rv <= 0 then
        begin
            MessageDlg('삭제가 되지 않았습니다.', mtWarning, [mbOK], 0);
            Abort;
        end
        else
        begin
            MessageDlg('성공적으로 삭제되었습니다.', mtInformation, [mbOK], 0);
         //        bbt_InSearchClick(Sender);
        end;
    end
    else
        Abort;

end;

procedure TGE4101S0.Bbt_TransmitClick(Sender: TObject);
var
    llRc: Integer;
    lsStep, kind: string;
    OraQuery1: TOraQuery;
    ADOQuery9: TADOQuery;
begin
   //전송CHECK
    getEzSend;
    if ed_Trans_Result.Caption = '전송' then
    begin
        MessageDlg('기전송된 자료가 있습니다. 전송취소를 먼저 해주시기 바랍니다. !!', mtError, [mbOK], 0);
        exit;
    end;

    OraQuery1 := TOraQuery.Create(Application);
    ADOQuery9 := TADOQuery.Create(Application);
    try
        try
            OraQuery1.Connection := DM0.OraSession1;
            OraQuery1.Session.AutoCommit := False;

            ADOQuery9.Connection := DM0.ADOConnection1;
            llRc := begin_work(ADOQuery9);

            if MessageDlg('자료를 전송하시겠습니까? ', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
                Exit;
         //EZ전송
            ShowWait(10);
            Application.ProcessMessages;

         (*입고내역 EZ중간서버 MIS_INVOICE테이블에 반영-ge1_ez_module.pas  (신규등록)  *)
            llRc := sendMIS_INVOICE('I', stx_PutinCls.Caption, ed_Dept.Text, ed_InYr.Text, ed_InSeq.Text);
            if llRc < 1 then
            begin
                llRc := rollback_work(ADOQuery9);
                llRc := ora_rollback_work(OraQuery1);
                HideWait;
                Exit;
            end;
            HideWait;
        except
            on E: Exception do
            begin
                llRc := rollback_work(ADOQuery9);
                llRc := ora_rollback_work(OraQuery1);
                if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
                Showmessage(lsStep + E.Message);
                HideWait;
                Exit;
            end;
        end;
        llRc := commit_work(ADOQuery9);
        llRc := ora_commit_work(OraQuery1);

        getEzSend; (*EZ전송여부 체크*)
    finally
        OraQuery1.Close;
        ADOQuery9.Close;
        OraQuery1.Free;
        ADOQuery9.Free;
    end;
end;

procedure TGE4101S0.Bbt_CancleClick(Sender: TObject);
var
    llRc: Integer;
    lsStep, kind: string;
    OraQuery1: TOraQuery;
    ADOQuery9: TADOQuery;
begin
   //전송CHECK
    getEzSend;
    if ed_Trans_Result.Caption <> '전송' then
    begin
        MessageDlg('기전송된 자료가 없습니다. 전송을 먼저 해주시기 바랍니다. !!', mtError, [mbOK], 0);
        exit;
    end;

    OraQuery1 := TOraQuery.Create(Application);
    ADOQuery9 := TADOQuery.Create(Application);
    try
        try
            OraQuery1.Connection := DM0.OraSession1;
            OraQuery1.Session.AutoCommit := False;

            ADOQuery9.Connection := DM0.ADOConnection1;
            llRc := begin_work(ADOQuery9);

            if MessageDlg('자료를 전송취소하시겠습니까? ', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
                Exit;
         //EZ전송
            ShowWait(10);
            Application.ProcessMessages;

         (*입고내역 EZ중간서버 MIS_INVOICE테이블에 반영-ge1_ez_module.pas  (신규등록)  *)
            llRc := sendMIS_INVOICE('D', stx_PutinCls.Caption, ed_Dept.Text, ed_InYr.Text, ed_InSeq.Text);
            if llRc < 1 then
            begin
                llRc := rollback_work(ADOQuery9);
                llRc := ora_rollback_work(OraQuery1);
                HideWait;
                Exit;
            end;
            HideWait;
        except
            on E: Exception do
            begin
                llRc := rollback_work(ADOQuery9);
                llRc := ora_rollback_work(OraQuery1);
                if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
                Showmessage(lsStep + E.Message);
                HideWait;
                Exit;
            end;
        end;
        llRc := commit_work(ADOQuery9);
        llRc := ora_commit_work(OraQuery1);

        getEzSend; (*EZ전송여부 체크*)
    finally
        OraQuery1.Close;
        ADOQuery9.Close;
        OraQuery1.Free;
        ADOQuery9.Free;
    end;
end;

procedure TGE4101S0.CDSet_ConSendNoBeforePost(DataSet: TDataSet);
begin
    with DataSet do
    begin
        if not (State in [dsInsert, dsEdit]) then
            Edit;
        FieldByName('Sum_mony').AsFloat := FieldByName('QTY').AsFloat * FieldByName('A_PRC').AsFloat;
    end;
end;

end.

