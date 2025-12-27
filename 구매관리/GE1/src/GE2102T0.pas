//--------------------------------------------------------------------------------//
//  Form Id     : GE2102S0
//  Description : 구매요구 단가계약 구매요구관리(요구)
//  Remark      : 물품코드조회=> 정규: 단가계약여부 = 'Y',(filter) 원내제제구분= 'N'
//                               추가: 단가계약여부 = 'N',(filter) 원내제제구분= 'N'
//
//                셋팅 => 정규 : 정규구분= '1'(정규), 구매요구구분 = '2'(단가계약)으로 셋팅.
//                        추가 : 정규구분= '2'(추가), 구매요구구분 = '2'(단가계약)으로 셋팅.
//                새로운 SEQ 생성은 '추가'를 선택한 후 추가버튼을 눌러야 가능.(정규에선 안됨)
//  DATE        :
//  AUTHOR      :
//--------------------------------------------------------------------------------//
unit GE2102T0;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
    Buttons, Mask, Spin, DBSumLst, Variants, Qrctrls, QuickRpt,
    ADODB, math, MemDS, DBAccess, AdvObj, BaseGrid, AdvGrid, AdvCGrid;

type
    TGE2102S0 = class(TForm)
        Panel7: TPanel;
        Panel1: TPanel;
        BitBtn1: TBitBtn;
        Bbt_Save: TBitBtn;
        Bbt_Delete: TBitBtn;
        Label17: TLabel;
        Label18: TLabel;
        Label19: TLabel;
        Label20: TLabel;
        bbt_MtrSearch: TBitBtn;
        Panel2: TPanel;
        Label1: TLabel;
        Label6: TLabel;
        dtp_Dte: TDateTimePicker;
        stx_SumMony: TStaticText;
        stx_MtrCnt: TStaticText;
        Bbt_Search: TBitBtn;
        Label7: TLabel;
        Label5: TLabel;
        DBNavigator1: TDBNavigator;
        ed_BuyRsn: TEdit;
        dbgd_ConAsk: TDBGrid;
        DS_PrcCtAdd: TDataSource;
        DBSumList_Mony: TDBSumList;
        bbt_Insert: TBitBtn;
        stx_AcptNo: TStaticText;
        Label10: TLabel;
        Label13: TLabel;
        Combx_MgtDept: TComboBox;
        stx_MgtDeptNm: TStaticText;
        Panel3: TPanel;
        Panel4: TPanel;
        Label11: TLabel;
        Label14: TLabel;
        rg1: TRadioButton;
        rg2: TRadioButton;
        Panel5: TPanel;
        Label2: TLabel;
        Label3: TLabel;
        Label4: TLabel;
        StaticText1: TStaticText;
        ed_Yr: TEdit;
        ed_Seq: TEdit;
        ed_Dept: TEdit;
        Label9: TLabel;
        BB_Print: TBitBtn;
        bbt_Preview: TBitBtn;
        Label12: TLabel;
        dblcombx_hospi: TDBLookupComboBox;
        Label22: TLabel;
        Combobox1: TComboBox;
        Combx_MgtDeptnm: TComboBox;
        rg_PrintOrder: TRadioGroup;
        CDSet_PrcCtAdd: TADOQuery;
        CDSet_Cloned: TADOQuery;
        CDSet_PrcCtAddA_ASSET_CLS: TStringField;
        CDSet_PrcCtAddA_MTR_CD: TStringField;
        CDSet_PrcCtAddA_MTR_SUBCD: TStringField;
        CDSet_PrcCtAddA_LINE_NO: TIntegerField;
        CDSet_PrcCtAddA_DEPT_CD: TStringField;
        CDSet_PrcCtAddA_REQ_DTE: TStringField;
        CDSet_PrcCtAddA_REQ_QTY: TBCDField;
        CDSet_PrcCtAddA_MAYB_PRC: TBCDField;
        CDSet_PrcCtAddA_MONY: TBCDField;
        CDSet_PrcCtAddCONV_QTY: TBCDField;
        CDSet_PrcCtAddB_DTE: TStringField;
        CDSet_PrcCtAddB_REG_CD: TStringField;
        CDSet_PrcCtAddB_BUY_REQ_RSN: TStringField;
        CDSet_PrcCtAddB_ACPTNO: TStringField;
        CDSet_PrcCtAddB_MTR_CNT: TIntegerField;
        CDSet_PrcCtAddC_MTR_NM_KOR: TStringField;
        CDSet_PrcCtAddC_MGT_DEPT: TStringField;
        CDSet_PrcCtAddC_SZ: TStringField;
        CDSet_PrcCtAddC_INS_CLS: TStringField;
        CDSet_PrcCtAddC_ACCT_CD: TStringField;
        CDSet_PrcCtAddC_UNT: TStringField;
        CDSet_PrcCtAddCASE_UNT: TStringField;
        CDSet_PrcCtAddStateFlag: TStringField;
        CDSet_PrcCtAddCURR_STCK_QTY: TBCDField;
        CDSet_PrcCtAddMGT_CLS: TStringField;
        CDSet_PrcCtAddC_HOSPI: TStringField;
        CDSet_PrcCtAddC_BUD_SEQNO: TIntegerField;
        CDSet_NewQry: TADOQuery;
        Bbt_Transmit: TBitBtn;
        Label8: TLabel;
        ed_Trans_Result: TEdit;
        Label15: TLabel;
        ed_Cancel_Result: TEdit;
        Bbt_Cancel_Reason: TBitBtn;
        bbt_EZ_Print: TBitBtn;
        Label16: TLabel;
        stx_BudAgreNo: TStaticText;
        CDSet_PrcCtAddB_BUD_AGRE_NO: TStringField;
        Label21: TLabel;
        cboAcct: TComboBox;
        BitBtn2: TBitBtn;
        ADOQuery1: TADOQuery;
        Splitter1: TSplitter;
        Memo1: TMemo;
        Bbt_Excel: TBitBtn;
        SaveDialog1: TSaveDialog;
        ListBox1: TListBox;
    BitBtn3: TBitBtn;
    StringGrid1: TAdvColumnGrid;
    OpenDialog1: TOpenDialog;
    BitBtn4: TBitBtn;

        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure BitBtn1Click(Sender: TObject);
        procedure bbt_MtrSearchClick(Sender: TObject);
        procedure Bbt_SearchClick(Sender: TObject);
        procedure CDSet_PrcCtAddAfterOpen(DataSet: TDataSet);
        procedure DBSumList_MonySumListChanged(Sender: TObject);
        procedure CDSet_PrcCtAddBeforeDelete(DataSet: TDataSet);
        procedure bbt_InsertClick(Sender: TObject);
        procedure Bbt_DeleteClick(Sender: TObject);
        procedure dtp_DteChange(Sender: TObject);

        procedure ed_BuyRsnExit(Sender: TObject);
        procedure ed_BuyRsnKeyPress(Sender: TObject; var Key: Char);
        procedure ed_SeqKeyPress(Sender: TObject; var Key: Char);
        procedure Bbt_SaveClick(Sender: TObject);
        procedure FormCreate(Sender: TObject);
        procedure CDSet_PrcCtAddBeforeInsert(DataSet: TDataSet);
        procedure dbgd_ConAskColExit(Sender: TObject);
        procedure Combx_MgtDeptChange(Sender: TObject);
        procedure dbgd_ConAskKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure FormActivate(Sender: TObject);
        procedure CDSet_PrcCtAddNewRecord(DataSet: TDataSet);
        procedure DBNavigator1BeforeAction(Sender: TObject;
            Button: TNavigateBtn);
        procedure CDSet_PrcCtAddBeforeCancel(DataSet: TDataSet);
        procedure FormShow(Sender: TObject);
        procedure ed_DeptChange(Sender: TObject);
        procedure Combx_MgtDeptClick(Sender: TObject);
        procedure Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure rg1Click(Sender: TObject);
        procedure rg2Click(Sender: TObject);
        procedure dbgd_ConAskTitleClick(Column: TColumn);
        procedure BB_PrintClick(Sender: TObject);
        procedure Combx_MgtDeptnmClick(Sender: TObject);
        procedure CDSet_PrcCtAddAfterDelete(DataSet: TDataSet);
        procedure CDSet_PrcCtAddAfterEdit(DataSet: TDataSet);
        procedure Bbt_TransmitClick(Sender: TObject);
        procedure Bbt_Cancel_ReasonClick(Sender: TObject);
        procedure Send_Check;
        procedure bbt_EZ_PrintClick(Sender: TObject);
        procedure CDSet_PrcCtAddAfterClose(DataSet: TDataSet);
        procedure ed_DeptExit(Sender: TObject);
        procedure BitBtn2Click(Sender: TObject);
        procedure CDSet_PrcCtAddBeforePost(DataSet: TDataSet);
        procedure FormDestroy(Sender: TObject);
        procedure Bbt_ExcelClick(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    private
        procedure SetMakers;
        function SelectBud_sqlno(): string;
        procedure ClearStringGride;

      { Private declarations }
    public
        sBuyReqRsn, sReqDept, sAssetCls, sSubCd, sAskDate, sNewDte, sOldDte: string;
      // insert시 생기는 공백을 채우기위한 변수선언
        iRecCount: Integer; // line_no 증가 위한 변수
        dBUY_CLS, dDEPT_CD, dYR, dSEQ, dLINE_NO, dBUD_DTE, dStateFlag, dBUY_REQ_NO, dMONY: string;
      // delete 함수를 위한 변수
        REQ_DTE: Variant; // 신청날짜를 담기위한 변수
        kind: string; //전송 체크를 위한 변수
        ACPTNO, ACPT_DTE: string; //전송시 접수번호 및 접수(전송) 날짜 변수
        hCallForm: THandle;
      { Public declarations }
    end;

var
    GE2102S0: TGE2102S0;

implementation

uses GE8204T0, GE2401B0, DBT1, ge1_t_01_c, GeFunc,
    DBT3, GEWait, GEgValue, DBT0, GE2402B1, ge1_ez_module, //GE8201T0,
    GE2108T0, Progress;

{$R *.DFM}

procedure TGE2102S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    Action := caFree;

end;

procedure TGE2102S0.BitBtn1Click(Sender: TObject);
begin
    close;
end;

procedure TGE2102S0.bbt_MtrSearchClick(Sender: TObject);
begin
    GE8204S0 := ShowClientWindow(TGE8204S0, GE8204S0);
    GE8204S0.Temp_Dept_CD := Combx_MgtDept.Text;
    GE8204S0.hCallForm := Self.Handle;
    GE8204S0.cboDeptNM.Text := Combx_MgtDept.Text;
    GE8204S0.FormCreate(Sender);

   {  2004-09-16 물품코드조회 화면 변경...
      if (GE8201S0 = nil) then Application.CreateForm(TGE8201S0, GE8201S0)
                          else BringWindowToTop(GE8201S0.Handle);
      GE8201S0.hCallForm := Self.Handle;

      }

end;

procedure TGE2102S0.Bbt_SearchClick(Sender: TObject);
begin

    stx_SumMony.Caption := '0';
    if (ed_Dept.Text = '') then
    begin
        MessageDlg('구매요구부서를 입력하십시요.!!', mtWarning, [mbOK], 0);
        exit;
    end;

    if TBitBtn(Sender).Name = 'Bbt_Search' then
    begin
        ShowWait(1);
        Application.ProcessMessages;
    end;

    with CDSet_PrcCtAdd do
    begin
        Close;
        SQL.Clear;
        SQL.Text := ' SELECT   A.ASSET_CLS                A_ASSET_CLS     '
            + '        , A.MTR_CD                   A_MTR_CD        '
            + '        , A.MTR_SUBCD                A_MTR_SUBCD     '
            + '        , A.LINE_NO                  A_LINE_NO       '
            + '        , A.DEPT_CD                  A_DEPT_CD       '
            + '        , A.REQ_DTE                  A_REQ_DTE       '
            + '        , isnull(A.AUTH_QTY,0)       A_REQ_QTY       '
            + '        , isnull(A.MAYB_PRC, 0)      A_MAYB_PRC      '
            + '        , isnull(A.MONY, 0)          A_MONY          '
            + '        , isnull(A.CONV_QTY, 1)      CONV_QTY        '
            + '        , C.DTE                      B_DTE           '
            + '        , C.REG_CD                   B_REG_CD        '
            + '        , C.BUY_REQ_RSN              B_BUY_REQ_RSN   '
            + '        , C.ACPTNO                   B_ACPTNO        '
            + '        , C.BUD_AGRE_NO              B_BUD_AGRE_NO   '
            + '        , C.MTR_CNT                  B_MTR_CNT       '
            + '        , D.MTR_NM_KOR               C_MTR_NM_KOR    '
            + '        , D.MGT_DEPT                 C_MGT_DEPT      '
            + '        , D.SZ                       C_SZ            '
            + '        , D.INS_CLS                  C_INS_CLS       '
            + '        , D.ACCT_CD                  C_ACCT_CD       '
            + '        , D.UNT                      C_UNT           '
            + '        , A.CASE_UNT                 CASE_UNT        '
            + '        , convert(varchar,'''')      StateFlag       '
            + '        , isnull(A.CURR_STCK_QTY, 0) CURR_STCK_QTY   '
            + '        , A.MGT_CLS                  MGT_CLS         '
            + '        , C.HOSPI                    C_HOSPI         '
            + '        , C.BUD_SEQNO                C_BUD_SEQNO     '
            + ' FROM    GEBRDEST A                                  '
            + '        ,GEBRCMST C                                  '
            + '        ,GEMTCDIT D                                  '
            + ' WHERE   A.BUY_CLS      =  C.BUY_CLS                 '
            + ' AND     A.DEPT_CD      =  C.DEPT_CD                 '
            + ' AND     A.YR           =  C.YR                      '
            + ' AND     A.SEQ          =  C.SEQ                     '
            + ' AND     C.BUY_REQ_CLS  =  ''2''                     '
            + ' AND     A.ASSET_CLS    =  D.ASSET_CLS               '
            + ' AND     A.MTR_CD       =  D.MTR_CD                  '
            + ' AND     A.MTR_SUBCD    =  D.MTR_SUBCD               '
            + ' AND     D.BUY_REQ_YN   =  ''Y''                     '
            + ' AND     A.BUY_CLS      =  ''K''                     '
            + ' AND     A.DEPT_CD      =  :I_DEPT_CD                '
            + ' AND     A.YR           =  :I_YR                     '
            + ' AND     A.SEQ          =  :I_SEQ                    '
            + ' ORDER BY A_LINE_NO                                  ';

        Parameters.ParamByName('I_DEPT_CD').value := ed_Dept.Text;
        Parameters.ParamByName('I_YR').value := ed_Yr.Text;
        Parameters.ParamByName('I_SEQ').value := StrToIntDef(ed_Seq.Text, 0);

      //if memo1.Visible then
      //   memo1.Lines.Add(sql.Text);

        Open;
        if TBitBtn(Sender).Name = 'Bbt_Search' then
            HideWait;
        iRecCount := 0;

        if (RecordCount < 1) and (TBitBtn(Sender).Name = 'Bbt_Search') then
        begin
            MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);

         //EZ 전송 Default
            ed_Trans_Result.text := '';
            ed_Cancel_Result.text := '';
            Bbt_Cancel_Reason.Visible := False;
            bbt_Save.Enabled := False;
            if StrToIntDef(ed_Seq.Text, 0) = 0 then
                bbt_Save.Enabled := True; //2005-01-25

            exit;
        end;

        ed_BuyRsn.Text := FieldbyName('B_BUY_REQ_RSN').AsString;

        if FieldByName('C_HOSPI').AsString > '' then
            dblcombx_hospi.KeyValue := FieldByName('C_HOSPI').AsString;

      // 저장시 당해년도 := 1, 전년도이월 := 2 로 되어 있으며
      // ItemIndex는 당해년도 := 0, 전년도이월 := 1  이므로 -1 을 한다
        Combobox1.ItemIndex := FieldByName('C_BUD_SEQNO').AsInteger - 1;
        Combx_MgtDept.ItemIndex := -1;
        Combx_MgtDeptnm.ItemIndex := -1;
      // default로 line_no 순으로 display..

        if RecordCount > 0 then
        begin
         // insert할때 line_no 증가위해 체크하기위한 것.
            Last;
            iRecCount := FieldByName('A_LINE_NO').Value;
        end;
    end;
   //EZ전송 여부 Chdck
    Send_Check;
    CDSet_PrcCtAdd.First;
end;

procedure TGE2102S0.CDSet_PrcCtAddAfterOpen(DataSet: TDataSet);
begin
    try
        rg1.OnClick := nil;
        rg2.OnClick := nil;
        with CDSet_PrcCtAdd do
        begin
            if RecordCount <= 0 then
                exit;

         // 처음에 date 를 가져올때...
            if FieldByName('B_DTE').AsString <> '' then
                dtp_Dte.Date := StrToDate(FieldByName('B_DTE').AsString);
        end;

        stx_AcptNo.Caption := CDSet_PrcCtAdd.FieldByName('B_ACPTNO').AsString;
        stx_BudAgreNo.Caption := CDSet_PrcCtAdd.FieldByName('B_BUD_AGRE_NO').AsString;
        if CDSet_PrcCtAdd.FieldByName('B_REG_CD').AsString = '1' then
            rg1.Checked := True;
        if CDSet_PrcCtAdd.FieldByName('B_REG_CD').AsString = '2' then
            rg2.Checked := True;
    finally
        rg1.OnClick := rg1Click;
        rg2.OnClick := rg1Click;
    end;
end;

procedure TGE2102S0.DBSumList_MonySumListChanged(Sender: TObject);
begin
    if not (CDSet_PrcCtAdd.Active) then
        exit;

   // 합계금액
    stx_SumMony.Caption := Format('%m', [DBSumList_Mony.SumCollection.items[0].SumValue]);
    stx_MtrCnt.Caption := IntToStr(CDSet_PrcCtAdd.RecordCount);
end;

procedure TGE2102S0.CDSet_PrcCtAddBeforeDelete(DataSet: TDataSet);
var
    DTE: string;
    rv: longint;
begin
    if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(dtp_Dte.Date)), dtp_Dte.Date) then
        Abort; // 마감일 채크

    if (Trim(stx_AcptNo.Caption) <> '') and (ed_Cancel_Result.text <> 'Y') then
    begin
        MessageDlg('구매과에 이미 접수된 구매요구번호입니다.!!' + #13 + #13 + '삭제가 불가능합니다.', mtError, [mbOK],
            0);
        Abort;
    end;

    if CDSet_PrcCtAdd.FieldByName('StateFlag').AsString = 'I' then
        Exit; //행추가한것은 그냥 디비삭제 없이 그리드만 Delete하면 된다. 2004-07-08

   //전송여부에 따른 삭제 제한
    if ed_Trans_Result.text = '전송' then
    begin
        if ed_Cancel_Result.text = 'N' then
        begin
            MessageDlg('이미 전송된 구매요구자료입니다.  ' + #13 + #13 +
                '삭제는 불가능합니다.!!', mtWarning, [mbOK], 0);
            Abort;
        end
        else if ed_Cancel_Result.text = 'Y' then
        begin
            MessageDlg('이미 전송되어 반려된 구매요구자료로 삭제는 불가능합니다. ' + #13 + #13 +
                '새로 입력하여 전송하여 주시기 바랍니다. .!!', mtWarning, [mbOK], 0);
            Abort;
        end;
    end;

    if MessageDlg('물품코드 ' + '''' + dbgd_ConAsk.Fields[0].Text + ''''
        + ' 의 구매요구를 취소하시겠습니까?'
        , mtWarning, [mbYES, mbNO], 0) = mrYes then
    begin
        with CDSet_PrcCtAdd do
        begin
            dBUY_CLS := 'K';
            dDEPT_CD := FieldByName('A_DEPT_CD').AsString;
            dYR := ed_Yr.Text;
            dSEQ := ed_Seq.Text;
            dLINE_NO := FieldByName('A_LINE_NO').AsString;
            dBUD_DTE := DateToStr2(dtp_Dte.Date); // 예산추가지출 테이블 삭제 위한 변수 정의
            dStateFlag := 'D';
            dBUY_REQ_NO := dBUY_CLS + dDEPT_CD + dYR + dSEQ; // 예산추산지출
            dMONY := FieldByName('A_MONY').AsString;
        end;

        rv := ge1_t_01_002(dBUY_CLS
            , dDEPT_CD
            , dYR
            , dSEQ
            , dLINE_NO
            , dBUD_DTE
            , dBUY_REQ_NO
            , dMONY
            );

        if rv <= 0 then
        begin
            MessageDlg('삭제중 에러가 발생했습니다.!!', mtError, [mbOK], 0);
            Abort;
        end
        else
        begin
            MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
        end;
    end
    else
        Abort;
end;

procedure TGE2102S0.bbt_InsertClick(Sender: TObject);
begin
    ed_Seq.Text := '';
    ed_BuyRsn.Text := '';
    Bbt_SearchClick(Sender);

    CDSet_PrcCtAdd.Insert;
    Combx_MgtDeptnm.ItemIndex := -1;

   //전송 초기화
    ed_Trans_Result.text := '';
    ed_Cancel_Result.text := '';
    Bbt_Cancel_Reason.Visible := False;
end;

procedure TGE2102S0.Bbt_DeleteClick(Sender: TObject);
var
    ROW_CNT, BUY_CLS, DEPT_CD, YR, SEQ, BUD_DTE, BUY_REQ_NO: string;
    LINE_NO: Variant;
    rv, i: integer;
begin
    if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(dtp_Dte.Date)), dtp_Dte.Date) then
        exit; // 마감일 채크

    if (Trim(stx_AcptNo.Caption) <> '') and (ed_Cancel_Result.text <> 'Y') then
    begin
        MessageDlg('구매과에 이미 접수된 구매요구번호입니다.!!'
            + #13 + #13 + '삭제가 불가능합니다.', mtError, [mbOK], 0);
        Exit;
    end;

    if (Trim(ed_Seq.Text) = '') or (ed_Dept.Text = '') then
    begin
        MessageDlg('삭제할 구매요구번호를 입력하십시요.!!', mtWarning, [mbOK], 0);
        exit;
    end;

    if ed_Trans_Result.text = '전송' then
    begin
        MessageDlg('이미 전송된 구매요구자료입니다.  ' + #13 + #13 +
            '삭제는 불가능합니다.!!', mtWarning, [mbOK], 0);
        Abort;
    end;

    with CDSet_PrcCtAdd do
    begin
        if RecordCount = 0 then
            exit;
        First;
        BUY_CLS := 'K';
        DEPT_CD := ed_Dept.Text;
        YR := ed_Yr.Text;
        SEQ := ed_Seq.Text;
        BUD_DTE := DateToStr2(dtp_Dte.Date);
        BUY_REQ_NO := BUY_CLS + DEPT_CD + YR + SEQ;
    end;

   //삭제여부를 재확인한다.
    if MessageDlg('구매요구번호를 정말로 삭제하시겠습니까?'
        , mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
        rv := ge1_t_01_004(BUY_CLS
            , DEPT_CD
            , YR
            , SEQ
            , BUD_DTE
            , BUY_REQ_NO
            );

        if rv <= 0 then
        begin
            MessageDlg('삭제중 에러가 발생했습니다.!!', mtError, [mbOK], 0);
            Abort;
        end
        else
        begin
            MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
            Bbt_SearchClick(Sender);
            ed_Seq.Text := '';
            ed_BuyRsn.Text := '';
        end;
    end;
end;

procedure TGE2102S0.dtp_DteChange(Sender: TObject);
var
    TempMark: TBookMark;
begin
   // 요청날짜가 변경되면 모든레코드에 적용하는 루틴.
//     sNewDte := DateToStr(dtp_Dte.Date);
//     if sOldDte <> sNewDte then           // sOldDte := 처음 조회해서 가져온 날짜
//     begin
    with CDSet_PrcCtAdd do
    begin
        if not (Active) then
            exit;

      //         TempMark := GetBookmark;
        First;
      //         DisableControls;
        while not EOF do
        begin
            Edit;
            if FieldByName('StateFlag').AsString <> 'I' then // 삽입되는 레코드는 삽입상태로 유지..
                FieldByName('StateFlag').AsString := 'E';

            REQ_DTE := sNewDte;
            Post;
            Next;
        end;
      //         EnableControls;
      //         GotoBookmark(TempMark);
      //         FreeBookmark(TempMark);
    end;
   //     end;
    dbgd_ConAsk.SelectedIndex := 0;
end;

procedure TGE2102S0.ed_BuyRsnExit(Sender: TObject);
var
    TempMark: TBookMark;
begin
    with CDSet_PrcCtAdd do
    begin
        if not (Active) then
            exit;

        TempMark := GetBookmark;
        First;
        DisableControls;
        while not EOF do
        begin
            Edit;
            FieldByName('B_BUY_REQ_RSN').Value := ed_BuyRsn.Text;
            Next;
        end;
        EnableControls;
        GotoBookmark(TempMark);
        FreeBookmark(TempMark);
    end;
end;

procedure TGE2102S0.ed_BuyRsnKeyPress(Sender: TObject; var Key: Char);
begin
    if key = #13 then
        ed_BuyRsnExit(Sender);
end;

procedure TGE2102S0.ed_SeqKeyPress(Sender: TObject; var Key: Char);
begin
    if key = #13 then
        Bbt_SearchClick(Bbt_Search);
end;

function TGE2102S0.SelectBud_sqlno(): string;
begin
    Result := '';
    if Combobox1.ItemIndex = 0 then
        Result := '1' // 당해연도
    else
        Result := '1'; // 전년도이월
   // Result := '2';  // 전년도이월
end;

procedure TGE2102S0.Bbt_SaveClick(Sender: TObject);
var
    ROW_CNT, BUY_CLS  , DEPT_CD  , YR       , SEQ      , MTR_CNT , DTE       , TOT_MONY, BUY_REQ_RSN, REG_CD, BUY_REQ_CLS,
    ID     , USER_DATE, I_SLP_CLS, I_DEPT_CD, I_YR     , COST_UNT, BUD_SEQ_NO, BUD_DTE , REGDTE     ,
    FIS_YR , FIS_MONTH, AGRE_STEP, HOSPI    , BUD_SEQNO: string;
    LINE_NO, ASSET_CLS, MTR_CD   , MTR_SUBCD, CURR_STCK_QTY, REQ_QTY, MAYB_PRC, MONY, StateFlag, ACCT_CD,
    MGT_CLS, CASE_UNT , CONV_QTY: Variant;
    rv, i, cnt: integer;
    EZ_SEND: string;
begin
    try
        if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(dtp_Dte.Date)), dtp_Dte.Date) then
            exit; // 마감일 채크

        if (Trim(stx_AcptNo.Caption) <> '') and (ed_Cancel_Result.text <> 'Y') then
        begin
            MessageDlg('구매과에 이미 접수된 구매요구번호입니다.!!' + #13 + #13 + '수정이 불가능합니다.', mtError, [mbOK],
                0);
            Exit;
        end;

        if (Combx_MgtDept.Text = '') or (ed_Dept.Text = '') then
        begin
            MessageDlg('부서코드를 입력하세요.!!', mtWarning, [mbOK], 0);
            exit;
        end;

        dbgd_ConAskColExit(Sender);

        with CDSet_PrcCtAdd do
        begin
            First;
            if RecordCount < 1 then
            begin
                MessageDlg('구매요구할 물품을 입력하십시요.!!', mtWarning, [mbOK], 0);
                exit;
            end;
            CDSet_PrcCtAdd.DisableControls;
            BUY_CLS         := 'K';
            DEPT_CD         := ed_Dept.Text;
            YR              := ed_Yr.Text;
            I_SLP_CLS       := 'K';
            I_DEPT_CD       := ed_Dept.Text;
            I_YR            := ed_Yr.Text;
            SEQ             := ed_Seq.Text;
            HOSPI           := VarToStr(dblcombx_hospi.KeyValue);
           //BUD_SEQNO      := Combobox1.Items.Strings[Combobox1.ItemIndex];
            BUD_SEQNO       := SelectBud_sqlno();

            LINE_NO         := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            ASSET_CLS       := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            MTR_CD          := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            MTR_SUBCD       := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            CURR_STCK_QTY   := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            REQ_QTY         := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            MAYB_PRC        := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            MONY            := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            StateFlag       := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            ACCT_CD         := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            MGT_CLS         := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            CASE_UNT        := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            CONV_QTY        := VarArrayCreate([0, RecordCount - 1], VarOleStr);

            //ROW_CNT       := IntToStr(RecordCount) ;
            DTE             := DateToStr(dtp_Dte.Date);
            TOT_MONY        := CurrToStr(DBSumList_Mony.SumCollection.items[0].SumValue);
            REQ_DTE         := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            MTR_CNT         := IntToStr(RecordCount);
            BUY_REQ_RSN     := ed_BuyRsn.Text;

            if rg1.Checked then
                REG_CD      := '1' // '정규구분-정규'
            else
                REG_CD      := '2'; // '정규구분-추가'
            BUY_REQ_CLS     := '2'; // '구매요구구분-단가 계약2004-07-24 '
            ID              := s_UserId;
            USER_DATE       := DateToStr(Date);

            // 예산추산지출 Table Insert 변수
            BUD_DTE         := copy(DTE, 1, 4) + copy(DTE, 6, 2) + copy(DTE, 9, 2); // 1999-12-31(string)을 19991231로 바꿈.
            REGDTE          := copy(USER_DATE, 1, 4) + copy(USER_DATE, 6, 2) + copy(USER_DATE, 9, 2);
            // 1999-12-31(string)을 19991231로 바꿈.
            FIS_YR          := Copy(USER_DATE, 1, 4);
            COST_UNT        := ed_Dept.Text;
            FIS_MONTH       := Copy(USER_DATE, 6, 2);
            AGRE_STEP       := '6';
            BUD_SEQ_NO      := '0'; //  예산항목번호- 재고자산인 경우 default로 셋팅

            cnt := 0;
            i   := 0;
            First;
            while not Eof do
            begin
                if FieldByName('A_REQ_QTY').AsFloat <> 0 then
                begin
                    LINE_NO[i]       := FieldByName('A_LINE_NO').AsString;

                   //자산구분을 가지고 간다....20050615
                   //ASSET_CLS[i]     := '1';
                    ASSET_CLS[i]     := FieldByName('A_ASSET_CLS').AsString;

                    MTR_CD[i]        := FieldByName('A_MTR_CD').AsString;
                    MTR_SUBCD[i]     := FieldByName('A_MTR_SUBCD').AsString;
                    CURR_STCK_QTY[i] := FieldByName('CURR_STCK_QTY').AsString;
                    REQ_QTY[i]       := FieldByName('A_REQ_QTY').AsString;
                    REQ_DTE[i]       := DTE;
                    MAYB_PRC[i]      := FieldByName('A_MAYB_PRC').AsString;
                   //MONY[i]          := FieldByName('A_MONY').AsString;
                    MONY[i]          := FloatToStr(FieldByName('A_REQ_QTY').AsFloat * FieldByName('A_MAYB_PRC').AsFloat);
                    StateFlag[i]     := FieldByName('StateFlag').AsString;
                    ACCT_CD[i]       := FieldByName('C_ACCT_CD').AsString;
                    MGT_CLS[i]       := FieldByName('MGT_CLS').AsString;
                    CASE_UNT[i]      := FieldByName('CASE_UNT').AsString;
                    CONV_QTY[i]      := FieldByName('CONV_QTY').AsString;
                    cnt := cnt + 1;
                    INC(i);
                end;
                Next;
            end;
            ROW_CNT := IntToStr(cnt);
        end; // with cdset end...

      // 기존 SEQ 수정, 삭제, 업데이트...
        if ed_Seq.Text <> '' then
        begin
            if (ed_Trans_Result.text = '전송') and (ed_Cancel_Result.text = 'Y') then
            begin
            //기존 SEQ 수정, 삭제, 업데이트가 되었어도 반려된 자료이므로 새로  SEQ받아서 저장한다.
                MessageDlg('이미 전송되어 반려된 자료이므로 새로운 번호로 저장됩니다.!! ' + #13 + #13
                    + '저장후에 전송을 다시 해주시기 바랍니다. ', mtInformation, [mbOK], 0);
                ShowWait(1);
                Application.ProcessMessages;

                rv := ge1_t_01_003(ROW_CNT
                                   , BUY_CLS
                                   , DEPT_CD
                                   , YR
                                   , LINE_NO
                                   , ASSET_CLS
                                   , MTR_CD
                                   , MTR_SUBCD
                                   , REQ_DTE
                                   , CURR_STCK_QTY
                                   , REQ_QTY
                                   , MAYB_PRC
                                   , MONY
                                   , DTE
                                   , TOT_MONY
                                   , MTR_CNT
                                   , BUY_REQ_RSN
                                   , REG_CD
                                   , BUY_REQ_CLS
                                   , ID
                                   , USER_DATE
                                   , StateFlag
                                   , I_SLP_CLS
                                   , I_DEPT_CD
                                   , I_YR
                                   , FIS_YR
                                   , ACCT_CD
                                   , MGT_CLS
                                   , CASE_UNT
                                   , CONV_QTY
                                   , FIS_MONTH
                                   , AGRE_STEP
                                   , COST_UNT
                                   , BUD_SEQ_NO
                                   , BUD_DTE
                                   , REGDTE
                                   , HOSPI
                                   , BUD_SEQNO
                                    );
                if rv <= 0 then
                begin
                    HideWait;
                    MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK], 0);
                end
                else
                begin
                    HideWait;
                    MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
                    ed_Seq.Text := inttostr(rv); // 새로운 Seq 부여
                    Bbt_SearchClick(Sender);
                end;
            end
            else //반려가 아닌경우 수정, 업데이트
            begin
                ShowWait(1);
                Application.ProcessMessages;
                if ed_Trans_Result.text = '전송' then
                    EZ_SEND := 'Y'
                else
                    EZ_SEND := 'N';
                rv := ge1_t_01_001(ROW_CNT
                                   , BUY_CLS
                                   , DEPT_CD
                                   , YR
                                   , SEQ
                                   , LINE_NO
                                   , ASSET_CLS
                                   , MTR_CD
                                   , MTR_SUBCD
                                   , REQ_DTE
                                   , CURR_STCK_QTY
                                   , REQ_QTY
                                   , MAYB_PRC
                                   , MONY
                                   , DTE
                                   , TOT_MONY
                                   , MTR_CNT
                                   , BUY_REQ_RSN
                                   , REG_CD
                                   , BUY_REQ_CLS
                                   , ID
                                   , USER_DATE
                                   , StateFlag
                                   , FIS_YR
                                   , ACCT_CD
                                   , MGT_CLS
                                   , CASE_UNT
                                   , CONV_QTY
                                   , FIS_MONTH
                                   , AGRE_STEP
                                   , COST_UNT
                                   , BUD_SEQ_NO
                                   , BUD_DTE
                                   , REGDTE
                                   , HOSPI
                                   , BUD_SEQNO
                                   , ACPTNO
                                   , ACPT_DTE
                                   , EZ_SEND);
                if rv <= 0 then
                begin
                    HideWait;
                    MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK], 0);
                end
                else
                begin
                    HideWait;
                    MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
                    Bbt_SearchClick(Sender);
                end;
            end;
        end
         //----------------- 새로생성되는 SEQ....  추가 ******
        else
        begin

            ShowWait(1);
            Application.ProcessMessages;
            rv := ge1_t_01_003(ROW_CNT
                              , BUY_CLS
                              , DEPT_CD
                              , YR
                              , LINE_NO
                              , ASSET_CLS
                              , MTR_CD
                              , MTR_SUBCD
                              , REQ_DTE
                              , CURR_STCK_QTY
                              , REQ_QTY
                              , MAYB_PRC
                              , MONY
                              , DTE
                              , TOT_MONY
                              , MTR_CNT
                              , BUY_REQ_RSN
                              , REG_CD
                              , BUY_REQ_CLS
                              , ID
                              , USER_DATE
                              , StateFlag
                              , I_SLP_CLS
                              , I_DEPT_CD
                              , I_YR
                              , FIS_YR
                              , ACCT_CD
                              , MGT_CLS
                              , CASE_UNT
                              , CONV_QTY
                              , FIS_MONTH
                              , AGRE_STEP
                              , COST_UNT
                              , BUD_SEQ_NO
                              , BUD_DTE
                              , REGDTE
                              , HOSPI
                              , BUD_SEQNO
                              );

            if rv <= 0 then
            begin
                HideWait;
                MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK], 0);
            end
            else
            begin
                HideWait;
                MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
                ed_Seq.Text := inttostr(rv); // 새로운 Seq 부여
                Bbt_SearchClick(Sender);
            end;
        end;
    finally
        CDSet_PrcCtAdd.EnableControls;
    end;
end;

procedure TGE2102S0.FormCreate(Sender: TObject);
begin
    dtp_Dte.Date := Date;
    CDSet_PrcCtAdd.Open;
    CDSet_PrcCtAdd.Insert;

    Bbt_Cancel_Reason.Visible := False;

   // 관리부서 코드  from  관리부서별 계정과목
  //with DM1.CDSet_OnlyMgtDept do begin   2002.02.29
    with DM1.CDSet_OnlyMgtDept do
    begin
        if not (Active) then
            Open;
        First;

        while not EOF do
        begin
            Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
            combx_MgtDeptnm.Items.Add(FieldbyName('DEPT_NM').AsString); // 관리부서코드
            Next;
        end;
    end;
end;

procedure TGE2102S0.CDSet_PrcCtAddBeforeInsert(DataSet: TDataSet);
begin
    with CDSet_PrcCtAdd do
    begin
        if RecordCount <= 0 then // null 이 들어가는 것 방지
            ed_Seq.Text := '';

        if ed_Seq.Text <> '' then
        begin
         //전송된 상태 check
            if ed_Trans_Result.text = '전송' then
            begin
                if ed_Cancel_Result.text = 'N' then
                begin
                    MessageDlg('이미 전송된 구매요구자료입니다.  ' + #13 + #13 +
                        '입력은 불가능합니다.!!', mtWarning, [mbOK], 0);
                    Abort;
                end;
            end;

         // 정규 ***** Query 후 line 추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 1
            First;
            sBuyReqRsn := FieldByName('B_BUY_REQ_RSN').AsString;
            sReqDept := FieldByName('A_DEPT_CD').Value;
            sAssetCls := '1';
            sAskDate := FieldByName('B_DTE').Value;
        end
         // 추가 ***** Query 하지 않고 막바로 추가 버튼 클릭하여 SEQ 생성할때... 루틴 1'
        else
        begin
            First;
            sBuyReqRsn := ed_BuyRsn.Text;
            sReqDept := Combx_MgtDept.Text;
            sAssetCls := '1'; // 재고자산
            sAskDate := DateToStr(dtp_Dte.Date);
        end;
    end;
    sOldDte := DateToStr(dtp_Dte.Date); // 요구날짜의 변경유무를 확인하기위해 먼저 변수에 넣어둠.
    SendMessage(dbgd_ConAsk.Handle, WM_KEYDOWN, VK_HOME, 1);

end;

procedure TGE2102S0.dbgd_ConAskColExit(Sender: TObject);
var
    sAssetCls, sMtrCd, A_ASSET_CLS, A_MTR_CD, A_MTR_SUBCD: string;
begin
   //if rg1.Checked then  Exit; //정규시는 체크하지 않음.

   // tab을 누르면 물품코드로 조회 및 금액계산하는 루틴...
    if CDSet_PrcCtAdd.State = dsBrowse then
    begin
        if dbgd_ConAsk.SelectedIndex = 10 then
        begin
            if not (CDSet_PrcCtAdd.EOF) then
            begin
                SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_HOME, 1);
            end
            else
                Abort;
        end;
        exit;
    end;

    case dbgd_ConAsk.SelectedIndex of
        0..1: // 입력한 자료의 Duplication을 방지/감지하는 Routine ....
            if (Trim(dbgd_ConAsk.Fields[0].text) = '') then
            begin
                MessageDlg('물품코드를 입력하십시요.!!', mtWarning, [mbOK], 0);
                CDSet_PrcCtAdd.Cancel;
                exit;
            end
            else
            begin
                sAssetCls := '1';
                sMtrCd := dbgd_ConAsk.Fields[0].text; //CDSet_PrcCtAdd.FieldByName('A_MTR_CD').Asstring ;
                if dbgd_ConAsk.Fields[1].text = '' then
                    sSubCd := '01'
                else
                    sSubCd := dbgd_ConAsk.Fields[1].text;
                CDSet_PrcCtAdd.Edit;
                dbgd_ConAsk.Fields[1].text := sSubCd;

                CDSet_Cloned.Clone(CDSet_PrcCtAdd);

                if CDSet_Cloned.Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD', VarArrayOf(['1', sMtrCd, sSubCd]), []) then
                begin
                    MessageDlg('물품코드가 이미 존재합니다.!!', mtWarning, [mbOK], 0);
                    CDSet_PrcCtAdd.Edit;
                    CDSet_PrcCtAdd.Cancel;
                    SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_HOME, 1);
                    exit;
                end;

            //물품정보 조회
                getMTR_INFO(CDSet_NewQry, sAssetCls, sMtrCd, sSubCd, Combx_MgtDept.Text, FormatDateTime('YYYY-MM-DD',
                    dtp_Dte.Date));
                CDSet_NewQry.Filtered := False;

            {               if rg1.Checked then
                             CDSet_NewQry.Filter := 'PRC_CONT_YN = ''Y''' // 정규 **단가계약여부가 Y인 것
                           else
                             CDSet_NewQry.Filter := 'PRC_CONT_YN = ''N'''; // 추가 **단가계약여부가 N인 것
            }
                CDSet_NewQry.Filtered := True;
                if CDSet_NewQry.RecordCount < 1 then
                begin
                    MessageDlg('물품코드가 존재하지 않습니다. 물품코드를 확인후 입력하세요.!!', mtWarning, [mbOK], 0);
                    CDSet_PrcCtAdd.Cancel; // record를 삭제
                    SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_HOME, 1);
                    exit;
                end;

                CDSet_PrcCtAdd.Edit;
                with dbgd_ConAsk.Columns do
                begin
                    Items[2].Field.Value := CDSet_NewQry.FieldByName('MTR_NM_KOR').value;
                    Items[3].Field.Value := CDSet_NewQry.FieldByName('SZ').value;
                    Items[4].Field.Value := CDSet_NewQry.FieldByName('UNT').value;
                    Items[5].Field.Value := CDSet_NewQry.FieldByName('CASE_UNT').value;
                    Items[6].Field.Value := CDSet_NewQry.FieldByName('B_M_STCK_QTY').value;
                    Items[8].Field.Value := CDSet_NewQry.FieldByName('LST_PRC').value; // 최근단가
                    Items[11].Field.Value := CDSet_NewQry.FieldByName('ACCT_CD').value; // 계정과목
                    Items[12].Field.Value := CDSet_NewQry.FieldByName('CONV_QTY').value; // 환산수량

                    if rg1.Checked then //정규선택시
                    begin
                        if CDSet_NewQry.FieldByName('MON_AVR_USE').AsFloat = 0 then
                            Items[7].Field.Value := 1
                        else
                            Items[7].Field.Value := CDSet_NewQry.FieldByName('MON_AVR_USE').AsFloat * 12; //요구수량
                        Items[9].Field.Value := round(Items[7].Field.Value * CDSet_NewQry.FieldByName('LST_PRC').value);
                  // 최근단가

                    end;

                end;
            end;

        7: // 요구수량 * 추정단가 = 금액
            if ((dbgd_ConAsk.Fields[7].text <> '') and (dbgd_ConAsk.Fields[7].AsFloat > 0)) then
            begin
                dbgd_ConAsk.Columns.Items[9].Field.Value := dbgd_ConAsk.Fields[7].Value
                    * dbgd_ConAsk.Fields[8].Value;
                CDSet_PrcCtAdd.Post;
                SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_TAB, 1);
            end
            else
            begin
                MessageDlg('''' + '0' + '''' + ' 이 아닌 요구수량을 입력하십시요.!!', mtWarning, [mbOK], 0);
                SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_Left, 1);
                PostMessage(dbgd_ConAsk.Handle, WM_KeyDown, Vk_Right, 0);
            end;
        8: // 요구수량 * 추정단가 = 금액
            if (dbgd_ConAsk.Fields[8].text <> '') and (dbgd_ConAsk.Fields[8].AsFloat > 0) then
            begin
                dbgd_ConAsk.Columns.Items[9].Field.Value := dbgd_ConAsk.Fields[7].AsFloat
                    * dbgd_ConAsk.Fields[8].AsFloat;

                CDSet_PrcCtAdd.Post;

                SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_TAB, 1);

            // 줄 바꿈
//           SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_DOWN,1);
//           SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_HOME,1);
            end
            else
            begin
                MessageDlg('''' + '0' + '''' + ' 이 아닌 추정단가를 입력하세요.!!', mtWarning, [mbOK], 0);
                SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_Right, 1);
                PostMessage(dbgd_ConAsk.Handle, WM_KeyDown, Vk_Left, 0);
            end;
    end; // case ends....
end;

procedure TGE2102S0.Combx_MgtDeptChange(Sender: TObject);
begin
    stx_MgtDeptNm.Caption := GetDeptNm(Combx_MgtDept.Text);
   //  ed_Dept.Text := Combx_MgtDept.Text ; // 관리부서가 바뀔때 구매번호에 display
end;

procedure TGE2102S0.dbgd_ConAskKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if key = VK_ESCAPE then
        CDSet_PrcCtAdd.Cancel;
    if key = VK_RETURN then
        SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGE2102S0.FormActivate(Sender: TObject);
var
    i, nPos: Integer;
    sSubCD, sAsset, sCD: string;
begin
   //2004-09-16 기존 GE8201S0  -> GE8204S0로 물품조회 화면 수정
    if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then
        Exit;

    for i := 0 to (GE8204S0.slMarkItem.Count - 1) do
    begin // 담아온 내용을 수행
        sSubCD := GE8204S0.slMarkItem.Strings[i]; // 자산구분을 가져온다.
        nPos := Pos(':', sSubCD);
        sAsset := Copy(sSubCD, 1, (nPos - 1));
        Delete(sSubCD, 1, nPos);

        nPos := Pos(':', sSubCD); // 물품코드 7자리
        sCD := Copy(sSubCD, 1, (nPos - 1));
        Delete(sSubcd, 1, nPos);
      // 0:0:0 이므로 나머지는 자동으로 부코드로 들어간다.
        if not (CDSet_PrcCtAdd.Active) then
            Bbt_SearchClick(Sender);
        with CDSet_PrcCtAdd do
        begin
            Insert;
            FieldByName('A_ASSET_CLS').AsString := sAsset;
            FieldByName('A_MTR_CD').AsString := sCD;
            FieldByName('A_MTR_SUBCD').AsString := sSubCD;
            dbgd_ConAskColExit(dbgd_ConAsk);
            if (State = dsInsert) then
                Post;
        end;
    end;
end;

procedure TGE2102S0.CDSet_PrcCtAddNewRecord(DataSet: TDataSet);
begin
    with CDSet_PrcCtAdd do
    begin
        Edit;

        if ed_Seq.Text <> '' then
        begin
         //추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 2
            FieldByName('B_BUY_REQ_RSN').Value := sBuyReqRsn;
            FieldByName('A_DEPT_CD').Value := sReqDept;
            FieldByName('A_ASSET_CLS').Value := '1'; // sAssetCls ;
            FieldByName('B_DTE').Value := sAskDate;
        end
        else
        begin
            Combx_MgtDept.Text := sReqDept;

            ed_BuyRsn.Text := sBuyReqRsn;
            FieldByName('A_ASSET_CLS').Value := '1'; //sAssetCls ;
            dtp_Dte.Date := StrToDate(sAskDate);
        end;
        FieldByName('StateFlag').Value := 'I'; // insert 될때 Flag 을 삽입...
        inc(iRecCount);
        CDSet_PrcCtAdd.FieldByName('A_LINE_NO').Value := iRecCount;
    end;
end;

procedure TGE2102S0.DBNavigator1BeforeAction(Sender: TObject;
    Button: TNavigateBtn);
begin
    if Button = nbDelete then
    begin
        if CDSet_PrcCtAdd.RecordCount = 1 then
        begin
            Bbt_DeleteClick(Sender);
            Abort;
        end;
    end;
end;

procedure TGE2102S0.CDSet_PrcCtAddBeforeCancel(DataSet: TDataSet);
begin
    if DataSet.State = dsInsert then
        dec(iRecCount);
end;

procedure TGE2102S0.FormShow(Sender: TObject);
begin
   // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
    ed_Dept.Text := GetDept(s_UserId);
    ed_Yr.Text   := Copy(DateToStr(dtp_Dte.Date), 1, 4);

   //2002.06.13
    Combobox1.ItemIndex     := 0;
    dblcombx_hospi.KeyValue := 1;
    Combx_MgtDeptClick(Combx_MgtDept);
    if Trim(ed_Dept.Text) <> '' then
        ed_DeptExit(Sender);

    if s_UserId ='2005027' then
      BitBtn3.Visible := true
    else
      BitBtn3.Visible := false ;

end;

procedure TGE2102S0.ed_DeptChange(Sender: TObject);
begin
    Combx_MgtDept.Text := ed_Dept.Text;
end;

procedure TGE2102S0.Combx_MgtDeptClick(Sender: TObject);
begin
    if Combx_MgtDept.Text = '' then
        exit;

    with DM1 do
    begin
        CDSet_Eqal.Active := False;
        CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
        CDSet_Eqal.Active := True;

        stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
        Combx_MgtDeptnm.text := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
    end;
end;

procedure TGE2102S0.Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = Vk_Return then
        Combx_MgtDeptClick(Combx_MgtDept);
end;

procedure TGE2102S0.rg1Click(Sender: TObject);
begin {정규}

    ed_Seq.Text := '';
    bbt_InsertClick(Sender);
end;

procedure TGE2102S0.rg2Click(Sender: TObject);
begin {수시}

    ed_Seq.Text := '';
    bbt_InsertClick(Sender);
end;

procedure TGE2102S0.dbgd_ConAskTitleClick(Column: TColumn);
begin
   {
      if DS_PrcCtAdd.DataSet = CDSet_PrcCtAdd then
         if CDSet_PrcCtAdd.Active then CDSet_PrcCtAdd.IndexFieldNames := Column.FieldName;
   }
end;

procedure TGE2102S0.BB_PrintClick(Sender: TObject);
var
    i: Integer;
begin

    ShowWait(1);
    Application.ProcessMessages;

    GE2402R1 := TGE2402R1.Create(Application);
    GE2402R1.QuickRep1.PreviewInitialState := wsMaximized;

    with GE2402R1 do
    begin
        CDSet_2402.Active := False;
        with CDSet_2402 do
        begin
            SQL.Clear;
{ // 2006-12-22 약국계장(안성숙) 요청 단가계약 시 선정회사 보여지지 않게 해달라......임시로 주석처리(단가계약 이후 다시 풀어놓을것!!)
            SQL.Text := ' select                                                  '
                + '         A.BUY_CLS              A_BUY_CLS                      '
                + '       , A.DEPT_CD              A_DEPT_CD                      '
                + '       , A.YR                   A_YR                           '
                + '       , A.SEQ                  A_SEQ                          '
                + '       , A.DTE                  A_DTE                          '
                + '       , A.TOT_MONY             A_TOT_MONY                     '
                + '       , A.MTR_CNT              A_MTR_CNT                      '
                + '       , A.BUY_REQ_RSN          A_BUY_REQ_RSN                  '
                + '       , C.DEPT_NM              C_DEPT_NM                      '
                + '       , B.LINE_NO              B_LINE_NO                      '
                + '       , B.ASSET_CLS            B_ASSET_CLS                    '
                + '       , B.MTR_CD               B_MTR_CD                       '
                + '       , B.MTR_SUBCD            B_MTR_SUBCD                    '
                + '       , B.REQ_DTE              B_REQ_DTE                      '
                + '       , B.AUTH_QTY             B_REQ_QTY                      '
                + '       , B.MAYB_PRC             B_MAYB_PRC                     '
                + '       , B.MONY                 B_MONY                         '
                + '       , B.MGT_CLS              MGT_CLS                        '
                + '       , D.MTR_NM_KOR           D_MTR_NM_KOR                   '
                + '       , D.MTR_NM_ENG2          D_MTR_NM_ENG2                  '
                + '       , D.SZ                   D_SZ                           '
                + '       , D.UNT                  D_UNT                          '
                + '       , D.ACCT_CD              D_ACCT_CD                      '
                + '       , D.INS_CLS              D_INS_CLS                      '
                + '       , D.INP_LIST_CD          D_INP_LIST_CD                  '
                + '       , E.MAKER_NM             E_MAKER_NM                     '
                + '       , F.FF_MAKER_NM          FFF_MAKER_NM                   '
                + '       , convert(varchar,'''')    Maker1                       '
                + '       , convert(varchar,'''')    Maker2                       '
                + '       , convert(varchar,'''')    Maker3                       '
                + '       , convert(varchar,'''')    Maker4                       '
                + '       , convert(varchar,'''')    Maker5                       '
                + '   from                                                        '
                + '        GEBRCMST A, GEBRDEST B, CCDEPART C, GEMTCDIT D, GEMANCOT E, '
                + '        (SELECT A.ASSET_CLS   FF_ASSET_CLS, A.MTR_CD   FF_MTR_CD,   '
                + '            A.MTR_SUBCD  FF_MTR_SUBCD, B.MAKER_NM  FF_MAKER_NM    '
                + '       FROM GEDRGCPT A, GEMANCOT B                                '
                + '      WHERE A.MAKER_CD = B.MAKER_CD                               '
                + '      AND A.CHO_YN = ''Y'') F                                     '
//                + '        left outer join GEMANCOT E on D.MAKER_CD  = E.MAKER_CD '
                + '  where                                                        '
                + '        A.DEPT_CD   = C.DEPT_CD                                '
                + '    and D.MAKER_CD *= E.MAKER_CD                               '
                + '    and A.BUY_CLS   = B.BUY_CLS                                '
                + '    and A.DEPT_CD   = B.DEPT_CD                                '
                + '    and A.YR        = B.YR                                     '
                + '    and A.SEQ       = B.SEQ                                    '
                + '    and B.ASSET_CLS = D.ASSET_CLS                              '
                + '    and B.MTR_CD    = D.MTR_CD                                 '
                + '    and B.MTR_SUBCD = D.MTR_SUBCD                              '
                + '    and D.ASSET_CLS = F.FF_ASSET_CLS                           '
                + '    and D.MTR_CD    = F.FF_MTR_CD                              '
                + '    and D.MTR_SUBCD = F.FF_MTR_SUBCD                           '
                + '    and D.BUY_REQ_YN = ''Y''                                   '
                + '    and A.BUY_CLS   = :I_BUY_CLS                               '
                + '    and A.DEPT_CD   = :I_DEPT_CD                               '
                + '    and A.YR        = :I_YR                                    '
                + '    and A.SEQ       = :I_SEQ                                   ';

            Parameters.ParamByName('I_BUY_CLS').Value := 'K';
            Parameters.ParamByName('I_DEPT_CD').Value := ed_Dept.Text;
            Parameters.ParamByName('I_YR').Value := ed_Yr.Text;
            Parameters.ParamByName('I_SEQ').Value := StrToIntDef(ed_Seq.Text, 0);
}
//// 2006-12-22 약국계장(안성숙) 요청 단가계약 시 선정회사 보여지지 않게 해달라......임시로 허용(단가계약 이후 다시 막아놓을것!!)
            SQL.Text := ' select                                                        '
                + '         A.BUY_CLS              A_BUY_CLS                      '
                + '       , A.DEPT_CD              A_DEPT_CD                      '
                + '       , A.YR                   A_YR                           '
                + '       , A.SEQ                  A_SEQ                          '
                + '       , A.DTE                  A_DTE                          '
                + '       , A.TOT_MONY             A_TOT_MONY                     '
                + '       , A.MTR_CNT              A_MTR_CNT                      '
                + '       , A.BUY_REQ_RSN          A_BUY_REQ_RSN                  '
                + '       , C.DEPT_NM              C_DEPT_NM                      '
                + '       , B.LINE_NO              B_LINE_NO                      '
                + '       , B.ASSET_CLS            B_ASSET_CLS                    '
                + '       , B.MTR_CD               B_MTR_CD                       '
                + '       , B.MTR_SUBCD            B_MTR_SUBCD                    '
                + '       , B.REQ_DTE              B_REQ_DTE                      '
                + '       , B.AUTH_QTY             B_REQ_QTY                      '
                + '       , B.MAYB_PRC             B_MAYB_PRC                     '
                + '       , B.MONY                 B_MONY                         '
                + '       , B.MGT_CLS              MGT_CLS                        '
                + '       , D.MTR_NM_KOR           D_MTR_NM_KOR                   '
                + '       , D.MTR_NM_ENG2          D_MTR_NM_ENG2                  '
                + '       , D.SZ                   D_SZ                           '
                + '       , D.UNT                  D_UNT                          '
                + '       , D.ACCT_CD              D_ACCT_CD                      '
                + '       , D.INS_CLS              D_INS_CLS                      '
                + '       , D.INP_LIST_CD          D_INP_LIST_CD                  '
                + '       , E.MAKER_NM             E_MAKER_NM                     '
                + '       , convert(varchar,'''')    Maker1                       '
                + '       , convert(varchar,'''')    Maker2                       '
                + '       , convert(varchar,'''')    Maker3                       '
                + '       , convert(varchar,'''')    Maker4                       '
                + '       , convert(varchar,'''')    Maker5                       '
                + '   from                                                        '
                + '        GEBRCMST A, GEBRDEST B, CCDEPART C, GEMTCDIT D         '
                + '        left outer join GEMANCOT E on D.MAKER_CD  = E.MAKER_CD '
                + '  where                                                        '
                + '        A.DEPT_CD   = C.DEPT_CD                                '
                + '    and A.BUY_CLS   = B.BUY_CLS                                '
                + '    and A.DEPT_CD   = B.DEPT_CD                                '
                + '    and A.YR        = B.YR                                     '
                + '    and A.SEQ       = B.SEQ                                    '
                + '    and B.ASSET_CLS = D.ASSET_CLS                              '
                + '    and B.MTR_CD    = D.MTR_CD                                 '
                + '    and B.MTR_SUBCD = D.MTR_SUBCD                              '
                + '    and D.BUY_REQ_YN = ''Y''                                   '
                + '    and A.BUY_CLS   = :I_BUY_CLS                               '
                + '    and A.DEPT_CD   = :I_DEPT_CD                               '
                + '    and A.YR        = :I_YR                                    '
                + '    and A.SEQ       = :I_SEQ                                   ';

            Parameters.ParamByName('I_BUY_CLS').Value := 'K';
            Parameters.ParamByName('I_DEPT_CD').Value := ed_Dept.Text;
            Parameters.ParamByName('I_YR').Value := ed_Yr.Text;
            Parameters.ParamByName('I_SEQ').Value := StrToIntDef(ed_Seq.Text, 0);

            case rg_PrintOrder.ItemIndex of
                0:
                    begin //물품코드
                  //if (ed_Dept.Text = gsPHM) then
                  //   SQL.Add(' Order By D_ACCT_CD,B_MTR_CD,D_MTR_NM_ENG2,D_INS_CLS')
                  //else
                        SQL.Add(' Order By D_ACCT_CD,B_MTR_CD,D_MTR_NM_KOR,D_INS_CLS');
                        Memo1.Text := Sql.Text;
                        GE2402R1.QRGroup2.Expression := 'CDSet_2402.B_MTR_CD';
                        GE2402R1.QRBand2.Height := 1;
                    end;
                1:
                    begin //물품명
                  //if (ed_Dept.Text = gsPHM) then
                  //   SQL.Add(' Order By D_ACCT_CD,D_MTR_NM_ENG2,D_INS_CLS,B_MTR_CD')
                  //else
                        SQL.Add(' Order By D_ACCT_CD,D_MTR_NM_KOR,D_INS_CLS,B_MTR_CD');

                        Memo1.Text := Sql.Text;
                        GE2402R1.QRGroup2.Expression := 'CDSet_2402.D_MTR_NM_KOR';
                        GE2402R1.QRBand2.Height := 1;
                    end;
                2:
                    begin
                        SQL.Add(' Order By D_ACCT_CD,D_INS_CLS, B_LINE_NO');
                        GE2402R1.QRGroup2.Expression := 'CDSet_2402.D_INS_CLS';
                        GE2402R1.QRBand2.Height := 1;
                    end;
                3:
                    begin
                        SQL.Add(' Order By D_ACCT_CD,D_INS_CLS,MGT_CLS,D_MTR_NM_ENG2');
                        GE2402R1.QRGroup2.Expression := 'CDSet_2402.MGT_CLS';
                        GE2402R1.QRBand2.Height := 23;
                    end;
            end;
        end;
        CDSet_2402.Active := True;
        SetMakers; // 선정회사 셋팅하는 루틴
        HideWait;
        GE2402R1.QuickRep1.Prepare;

        if (TBitBtn(Sender).Name = 'bbt_Preview') then
            GE2402R1.QuickRep1.PreviewModal
        else
            GE2402R1.QuickRep1.Print;
        GE2402R1.Close;
    end;

end;

procedure TGE2102S0.SetMakers;
var
    i: integer;
    FieldName: string;
begin
    with GE2402R1 do
    begin
        CDSet_2402.DisableControls;
        CDSet_2402.First;
        while not (CDSet_2402.EOF) do
        begin
            DM1.CDSet_2402_1.Active := False;

            DM1.CDSet_2402_1.Parameters.ParamByName('I_ASSET_CLS').Value :=
                CDSet_2402.FieldByName('B_ASSET_CLS').AsString;
            DM1.CDSet_2402_1.Parameters.ParamByName('I_MTR_CD').Value := CDSet_2402.FieldByName('B_MTR_CD').AsString;
            DM1.CDSet_2402_1.Parameters.ParamByName('I_MTR_SUBCD').Value :=
                CDSet_2402.FieldByName('B_MTR_SUBCD').AsString;

            DM1.CDSet_2402_1.Active := True;
            DM1.CDSet_2402_1.First;

            i := 1;
            while (not DM1.CDSet_2402_1.EOF) and (i <= 5) do
            begin
                FieldName := 'Maker' + IntToStr(i);
                CDSet_2402.Edit;
                CDSet_2402.FieldByName(FieldName).Value := DM1.CDSet_2402_1.FieldByName('MAKER_NM').AsString;
                DM1.CDSet_2402_1.Next;
                inc(i);
            end;

            CDSet_2402.Next;
        end;
        CDSet_2402.EnableControls;
    end;
end;

procedure TGE2102S0.Combx_MgtDeptnmClick(Sender: TObject);
begin
    Combx_MgtDept.itemindex := Combx_MgtDeptnm.itemindex;
    stx_MgtDeptNm.caption := Combx_MgtDeptnm.Text;
end;

procedure TGE2102S0.CDSet_PrcCtAddAfterDelete(DataSet: TDataSet);
begin
   //2004-07-08   Bbt_SearchClick(bbt_MtrSearch);
    DBSumList_MonySumListChanged(nil);
end;

procedure TGE2102S0.CDSet_PrcCtAddAfterEdit(DataSet: TDataSet);
begin
    with CDSet_PrcCtAdd do
    begin
        if FieldByName('StateFlag').Value <> 'I' then
            FieldByName('StateFlag').Value := 'E';
    end;
end;

procedure TGE2102S0.Bbt_TransmitClick(Sender: TObject);
var
    BUY_CLS, DEPT_CD, YR, SEQ, DTE, BUY_REQ_CLS, REG_CD: string;
    rv: Integer;
begin
    BUY_CLS := 'K';
    DEPT_CD := ed_Dept.Text;
    YR := ed_Yr.Text;
    SEQ := ed_Seq.Text;
    DTE := FormatDateTime('YYYYMMDD', dtp_Dte.Date);
    BUY_REQ_CLS := '2'; //단가계약
    if rg2.Checked then
        REG_CD := '2' //수시
    else
        REG_CD := '1'; //정규

   //전송여부 체크
    if ed_Trans_Result.text = '전송' then
    begin
        MessageDlg('이미 전송된 구매요구자료입니다. ' + #13 + #13
            + '재전송은 불가능합니다.!!', mtWarning, [mbOK], 0);
        Exit;
    end;

    if MessageDlg('전송후에는 수정, 삭제가 불가능합니다.' + #13 + #13
        + '자료를 전송하시겠습니까? ', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      //EZ전송
        ShowWait(10);
        Application.ProcessMessages;

      //접수번호, 전송(접수) 날짜 초기화설정
        ACPTNO := '';
        ACPT_DTE := '';
      //접수번호
        ACPTNO := 'LEZ---' + FormatDateTime('YYYY', DATE) +
            get_nextSEQ('L', 'EZ', FormatDateTime('YYYY', DATE));
      //접수날짜 (전송날짜)
        ACPT_DTE := FormatDateTime('YYYY-MM-DD', DATE);

        rv := ge1_ez_module_Gebrcmst(BUY_CLS, DEPT_CD, YR, SEQ, DTE, BUY_REQ_CLS, REG_CD, ACPTNO, ACPT_DTE);

        HideWait;

        if rv <= 0 then
            MessageDlg('전송중 에러가 발생했습니다.!!', mtError, [mbOK], 0)
        else
        begin
            MessageDlg('전송이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
            Bbt_SearchClick(Sender);
            Bbt_SaveClick(Sender);
        end;

    end;
end;

procedure TGE2102S0.Send_Check;
begin
    kind := ge1_ez_module_Gebr_Check('K', ed_Dept.Text, ed_Yr.Text, ed_Seq.text, FormatDateTime('YYYYMMDD',
        dtp_Dte.Date));
    if kind = '0' then
    begin
        ed_Trans_Result.text := '미전송';
        ed_Cancel_Result.text := '';
        Bbt_Cancel_Reason.Visible := False;

      //미전송된 상태이므로 수정, 삭제, 전송이 가능
        Bbt_Transmit.Enabled := True;
        Bbt_Delete.Enabled := True;
        bbt_Save.Enabled := True;
    end
    else if (kind <> '0') and (length(kind) = 1) then
    begin
        ed_Trans_Result.text := '전송';
        ed_Cancel_Result.text := 'N';
        Bbt_Cancel_Reason.Visible := False;

      //이미전송된 상태이고, 반려가 없으므로 수정, 삭제, 전송이 불가능
        Bbt_Transmit.Enabled := False;
        Bbt_Delete.Enabled := False;
        bbt_Save.Enabled := False;
    end
    else
    begin
        ed_Trans_Result.text := '전송';
        ed_Cancel_Result.text := 'Y';
        Bbt_Cancel_Reason.Visible := True;

      //이미전송된 상태이고, 반려가 있으므로, 수정, 저장, 전송이 가능, 삭제는 불가능
        Bbt_Transmit.Enabled := False;
        Bbt_Delete.Enabled := False;
        bbt_Save.Enabled := True;
    end;
end;

procedure TGE2102S0.Bbt_Cancel_ReasonClick(Sender: TObject);
begin
    MessageDlg(copy(kind, 9, 200) + #13 + #13
        + '반려일자 : ' + copy(kind, 1, 4) + '년 ' + copy(kind, 5, 2) + '월 '
        + copy(kind, 7, 2) + '일', mtInformation, [mbOK], 0);
end;

procedure TGE2102S0.bbt_EZ_PrintClick(Sender: TObject);
begin
    if (GE2108S0 = nil) then
        Application.CreateForm(TGE2108S0, GE2108S0)
    else
        BringWindowToTop(GE2108S0.Handle);
    GE2108S0.hCallForm := Self.Handle;
end;

procedure TGE2102S0.CDSet_PrcCtAddAfterClose(DataSet: TDataSet);
begin
   //2004-07-07
    stx_AcptNo.Caption := '';
    stx_BudAgreNo.Caption := '';
end;

procedure TGE2102S0.ed_DeptExit(Sender: TObject);
begin
    cboAcct.Items.Clear;
    with DM1.CDSet_ACCT_CD do
    begin
        Active := False;
        Parameters.ParamByName('I_MGT_DEPT_CD').value := ed_Dept.Text;
        Parameters.ParamByName('I_ASSET_CLS').value := '1'; //2005-02-14
        Active := True;
        if RecordCount <= 0 then
            exit;
        First;

        while not EOF do
        begin
            cboAcct.Items.Add(FieldByName('ACCT_CD').AsString);
            Next;
        end;
    end;
end;

procedure TGE2102S0.BitBtn2Click(Sender: TObject);
var
    sMtrCd, sSubCd, msg: string;
    cnt, aa, i, j: Integer;
    cntF: Double;
begin
    try
        if cboAcct.Text = '' then
        begin
            if MessageDlg('전체계정에 대해 등록하시겠습니까?'
                , mtConfirmation, [mbYes, mbNo], 0) = mrNo then
            begin
                exit;
            end;
        end;

        with ADOQuery1 do
        begin
            Close;
            SQL.Clear;
            SQL.Text := SQL.Text
                + ' select a.ASSET_CLS, a.MTR_CD, a.MTR_SUBCD                       '
                + '   from GEMTCDIT a                                  '
                //+ '  where ISNULL(RTRIM(a.BUY_REQ_YN),''N'')  = ''Y''                    '
                //+ '    and ISNULL(RTRIM(a.PRC_CONT_YN),''N'') = ''Y''                    '
                //+ '    and a.ASSET_CLS   = ''1''                                         '
                + '  where a.ASSET_CLS   = ''1''                                         '
                + '    AND  ISNULL(RTRIM(a.DEL_YN),''N'') <> ''Y''                       '
                + '    and a.MGT_DEPT    = ''' + Trim(ed_Dept.Text) + '''                ';
            if Trim(cboAcct.Text) <> '' then
            begin
                SQL.Text := SQL.Text
                    + '    and a.ACCT_CD     = isnull(rtrim(''' + cboAcct.Text + '''), a.ACCT_CD)   ';
            end;
         {
                  if rg1.Checked then //정규선택시    3개월내에 계약종료일것들..
                  begin
                     SQL.Text := SQL.Text

                     + '   AND   datediff(day, convert(datetime, ''' + FormatDateTime('YYYY-MM-DD', dtp_Dte.Date) +
                        ''') , convert(datetime, LAST_CONT_EDTE)) <= 93  '
                        + '   AND   datediff(day, convert(datetime, ''' + FormatDateTime('YYYY-MM-DD', dtp_Dte.Date) +
                        ''') , convert(datetime, LAST_CONT_EDTE)) >= 0   ';
                  end;
         }

        end;
      //Memo1.Text := ADOQuery1.SQL.Text;
      //Exit;
        ADOQuery1.Open;
        if ADOQuery1.RecordCount = 0 then
        begin
            exit;
        end;
        cnt := ADOQuery1.RecordCount;

        ShowProgress(cboAcct.Text, IntToStr(cnt));
        Screen.Cursor := crHourGlass;
        Application.ProcessMessages;

        ADOQuery1.First;
        CDSet_PrcCtAdd.DisableControls;

        j := 0;
        frmProgress.ProgressBar1.Max := cnt;
        frmProgress.ProgressBar1.Update;

        ListBox1.Items.Clear;
        while not (ADOQuery1.Eof) do
        begin
            j := j + 1;
            sMtrCd := ADOQuery1.FieldByName('MTR_CD').AsString;
            sSubCd := ADOQuery1.FieldByName('MTR_SUBCD').AsString;

            ListBox1.Items.Add(sMtrCd);

           //물품정보 조회 2005-02-14
            //getMTR_INFO2(CDSet_NewQry, '1', sMtrCd, sSubCd, combx_MgtDept.Text, FormatDateTime('YYYY-MM-DD',
            //    dtp_Dte.Date), '', 'Y', 'Y');
            getMTR_INFO(CDSet_NewQry, '1', sMtrCd, sSubCd, combx_MgtDept.Text, FormatDateTime('YYYY-MM-DD',
                dtp_Dte.Date));//, '', 'Y', 'Y');

            CDSet_NewQry.Filtered := False;
            CDSet_NewQry.Filtered := True;
            if CDSet_NewQry.RecordCount < 1 then
            begin
                MessageDlg('물품코드가 존재하지 않습니다. 물품코드를 확인후 입력하세요.!!', mtWarning, [mbOK], 0);
                CDSet_PrcCtAdd.Cancel; // record를 삭제
                SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_HOME, 1);
                exit;
            end;
            CDSet_PrcCtAdd.Insert;
         //CDSet_PrcCtAdd.Edit;
            with dbgd_ConAsk.Columns do
            begin
                Items[0].Field.Value  := sMtrCd;
                Items[1].Field.Value  := sSubCd;
                Items[2].Field.Value  := CDSet_NewQry.FieldByName('MTR_NM_KOR').value;
                Items[3].Field.Value  := CDSet_NewQry.FieldByName('SZ').value;
                Items[4].Field.Value  := CDSet_NewQry.FieldByName('UNT').value;
                Items[5].Field.Value  := CDSet_NewQry.FieldByName('CASE_UNT').value;
                Items[6].Field.Value  := CDSet_NewQry.FieldByName('B_M_STCK_QTY').value;
                Items[8].Field.Value  := CDSet_NewQry.FieldByName('LST_PRC').value; // 최근단가
                Items[11].Field.Value := CDSet_NewQry.FieldByName('ACCT_CD').value; // 계정과목
                Items[12].Field.Value := CDSet_NewQry.FieldByName('CONV_QTY').value; // 환산수량

            //Items[14].Field.Value := ADOQuery1.FieldByName('ASSET_CLS').value;

                if rg1.Checked then
                begin
                    if CDSet_NewQry.FieldByName('MON_AVR_USE').AsFloat = 0 then
                        Items[7].Field.Value := 1
                    else
                        if Combx_MgtDept.Text = '22BB' then
                        begin
                          Items[7].Field.Value := round(CDSet_NewQry.FieldByName('MON_AVR_USE').AsFloat * 12.0); //요구수량
                          // 원무과는 직전 1년간 소모수량에 1.0배수로 요청 2007-05-16
                        end
                        else
                          Items[7].Field.Value := round(CDSet_NewQry.FieldByName('MON_AVR_USE').AsFloat * 12 * 1.1); //요구수량
                          // 약국은 직전 1년간 소모수량에 1.1배수로 
                        begin
                        end;
               //Items[7].Field.Value := (CDSet_NewQry.FieldByName('MON_AVR_USE').AsFloat * 12) * 1.1; //요구수량
                    Items[9].Field.Value := round(Items[7].Field.Value * CDSet_NewQry.FieldByName('LST_PRC').value);
               // 최근단가
                end
                else
                    Items[7].Field.Value := 1;
            end;
            CDSet_PrcCtAdd.Post;
            frmProgress.Label6.Caption := IntToStr(CDSet_PrcCtAdd.RecordCount);
            frmProgress.ProgressBar1.StepBy(1);
            Application.ProcessMessages;

            ADOQuery1.Next;
        end;

    finally
        frmProgress.Free;
        CDSet_PrcCtAdd.EnableControls;
        Screen.Cursor := crDefault;

    end;

end;

procedure TGE2102S0.CDSet_PrcCtAddBeforePost(DataSet: TDataSet);
begin
    with DataSet do
    begin
      //2005-01-27
        if not (State in [dsInsert, dsEdit]) then
            Edit;
        FieldByName('A_MONY').AsFloat := FieldByName('A_REQ_QTY').AsFloat * FieldByName('A_MAYB_PRC').AsFloat;
    end;
end;

procedure TGE2102S0.FormDestroy(Sender: TObject);
begin
    GE2102S0 := nil;
end;

procedure TGE2102S0.Bbt_ExcelClick(Sender: TObject);
begin
    if CDSet_PrcCtAdd.Active = False then
        Exit;
    DBGridToTxt_XLS(dbgd_ConAsk, 1, '단가계약 구매요구 관리');
end;

procedure TGE2102S0.ClearStringGride;
var
   i, j: Integer;
begin
   for i := 0 to StringGrid1.ColCount - 1 do
   begin
      for j := 0 to StringGrid1.RowCount - 1 do
      begin
         StringGrid1.Cells[i, j] := '';
      end;
   end;
end;

procedure TGE2102S0.BitBtn3Click(Sender: TObject);
begin
   ClearStringGride;
   StringGrid1.ColCount := 8;
   if OpenDialog1.Execute then
   begin
      if Pos('.XLS', UpperCase(OpenDialog1.FileName)) > 0 then
         StringGrid1.LoadFromXLS(OpenDialog1.FileName)
      else if Pos('.CSV', UpperCase(OpenDialog1.FileName)) > 0 then
         StringGrid1.LoadFromCSV(OpenDialog1.FileName);
   end;
  if OpenDialog1.FileName ='' then exit;
  BitBtn4Click(Sender);
end ;


procedure TGE2102S0.BitBtn4Click(Sender: TObject);
var
    sMtrCd, sSubCd, msg: string;
    cnt, aa, i, j: Integer;
    cntF: Double;
begin
    try
        if (StringGrid1.RowCount =1) or (StringGrid1.Cells[ 0, 1 ] ='') then
        begin
            exit;
        end;
        cnt := StringGrid1.RowCount;

        ShowProgress('', IntToStr(cnt));
        Screen.Cursor := crHourGlass;
        Application.ProcessMessages;

        CDSet_PrcCtAdd.DisableControls;

        j := 0;
        frmProgress.ProgressBar1.Max := cnt;
        frmProgress.ProgressBar1.Update;

        ListBox1.Items.Clear;
        FOR i := 1 to StringGrid1.RowCount-1 DO
        begin
            j := j + 1;
            sMtrCd := trim(StringGrid1.Cells[ 0, i]);
            sSubCd := '01';//trim(StringGrid1.Cells[ 1, i]);

            ListBox1.Items.Add(sMtrCd);

            getMTR_INFO(CDSet_NewQry, '1', sMtrCd, sSubCd, combx_MgtDept.Text, FormatDateTime('YYYY-MM-DD',
                        dtp_Dte.Date));

            CDSet_NewQry.Filtered := False;
            CDSet_NewQry.Filtered := True;

            if CDSet_NewQry.RecordCount < 1 then
            begin
                MessageDlg('물품코드가 존재하지 않습니다. 물품코드를 확인후 입력하세요.!!', mtWarning, [mbOK], 0);
                CDSet_PrcCtAdd.Cancel; // record를 삭제
                SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_HOME, 1);
                exit;
            end;
            CDSet_PrcCtAdd.Insert;
            with dbgd_ConAsk.Columns do
            begin
                Items[0].Field.Value  := sMtrCd;
                Items[1].Field.Value  := sSubCd;
                Items[2].Field.Value  := CDSet_NewQry.FieldByName('MTR_NM_KOR').value;
                Items[3].Field.Value  := CDSet_NewQry.FieldByName('SZ').value;
                Items[4].Field.Value  := CDSet_NewQry.FieldByName('UNT').value;
                Items[5].Field.Value  := CDSet_NewQry.FieldByName('CASE_UNT').value;
                Items[6].Field.Value  := CDSet_NewQry.FieldByName('B_M_STCK_QTY').value;
                Items[7].Field.Value  := StrToFloat(StringReplace(StringGrid1.Cells[5,i], ',', '', [rfReplaceAll ])); //요구수량
                Items[8].Field.Value  := StrToFloat(StringReplace(StringGrid1.Cells[6,i], ',', '', [rfReplaceAll ]));//CDSet_NewQry.FieldByName('LST_PRC').value; // 최근단가
                Items[9].Field.Value  := round( StrToFloat(StringReplace(StringGrid1.Cells[5,i], ',', '', [rfReplaceAll ])) *
                                                StrToFloat(StringReplace(StringGrid1.Cells[6,i], ',', '', [rfReplaceAll ]))
                                              );
                Items[11].Field.Value := CDSet_NewQry.FieldByName('ACCT_CD').value; // 계정과목
                Items[12].Field.Value := CDSet_NewQry.FieldByName('CONV_QTY').value; // 환산수량


            end;
            CDSet_PrcCtAdd.Post;
            frmProgress.Label6.Caption := IntToStr(CDSet_PrcCtAdd.RecordCount);
            frmProgress.ProgressBar1.StepBy(1);
            Application.ProcessMessages;

        end;

    finally
        frmProgress.Free;
        CDSet_PrcCtAdd.EnableControls;
        Screen.Cursor := crDefault;

    end;
end;
end.

