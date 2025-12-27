unit GE5203T0;

interface

uses
    Windows,
    Messages,
    SysUtils,
    Classes,
    Graphics,
    Controls,
    Forms,
    DBCtrls,
    Grids,
    DBGrids,
    StdCtrls,
    Buttons,
    ComCtrls,
    ExtCtrls,
    Db,
    Numedit,
    Mask,
    Variants,
    ADODB,
    Dialogs;

type
    TGE5203S0 = class(TForm)
        Panel7: TPanel;
        Label1: TLabel;
        Panel1: TPanel;
        Label8: TLabel;
        Label9: TLabel;
        Label2: TLabel;
        Label3: TLabel;
        Label4: TLabel;
        stxType: TStaticText;
        dtpDate: TDateTimePicker;
        stxCnt: TStaticText;
        edtSubject: TEdit;
        Label6: TLabel;
        btnClose: TBitBtn;
        btnSave: TBitBtn;
        btnDelete: TBitBtn;
        btn8204: TBitBtn;
        dbgrdData: TDBGrid;
        dsr1: TDataSource;
        bbtSearch: TBitBtn;
        lstQty: TListBox;
        Label5: TLabel;
        edtDept: TEdit;
        stxName: TStaticText;
        edtSeq: TEdit;
        BitBtn1: TBitBtn;
        edYear: TEdit;
        DBNavigator1: TDBNavigator;
        CDSet1: TADOQuery;
        CDClone: TADOQuery;
        CDSetTmp: TADOQuery;
        CDSet2: TADOQuery;
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure btnCloseClick(Sender: TObject);
        procedure FormCreate(Sender: TObject);
        procedure dbgrdDataColExit(Sender: TObject);
        procedure bbtSearchClick(Sender: TObject);
        procedure dsr1StateChange(Sender: TObject);
        procedure DBNavigator1BeforeAction(Sender: TObject;
            Button: TNavigateBtn);
        procedure btnDeleteClick(Sender: TObject);
        procedure btn8204Click(Sender: TObject);
        procedure edtSeqChange(Sender: TObject);
        procedure dtpDateChange(Sender: TObject);
        procedure edtDeptExit(Sender: TObject);
        procedure edtSeqExit(Sender: TObject);
        procedure FormActivate(Sender: TObject);
        procedure dbgrdDataKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure FormKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure dbgrdDataEnter(Sender: TObject);
        procedure BitBtn1Click(Sender: TObject);
        procedure FormShow(Sender: TObject);
        procedure ADOQuery1AfterOpen(DataSet: TDataSet);
        procedure ADOQuery1AfterPost(DataSet: TDataSet);
        procedure ADOQuery1BeforeClose(DataSet: TDataSet);
        procedure ADOQuery1BeforeInsert(DataSet: TDataSet);
        procedure ADOQuery1BeforePost(DataSet: TDataSet);
        procedure CDSet1AfterEdit(DataSet: TDataSet);
        procedure CDSet1NewRecord(DataSet: TDataSet);
        procedure dtpDateEnter(Sender: TObject);
    private
          { Private declarations }
        nTotCnt, nLineNo: Integer;
        pMsgTitle: PChar;
    public
          { Public declarations }
    end;

const
    cAcct: array[0..3] of string = ('1315', '1317', '1316', '');

function Show5203(nType: Integer; AOwner: TForm): Boolean;

var
    GE5203S0: TGE5203S0;

implementation

uses
    DBT0,
    DBT1,
    ge2_t_08_c,
    GE8204T0,
    GEFunc,
    GEWait;

{$R *.DFM}

function Show5203(nType: Integer; AOwner: TForm): Boolean;
var
    pMsg: PChar;
    sTitle: string;
begin
    Result := False;
    if (nType = 0) then
        sTitle := '기타 입고관리'
    else
        sTitle := '임상시험 입고관리';
    if (GE5203S0 = nil) then
    begin
        try
            GE5203S0 := TGE5203S0.Create(Application);
            GE5203S0.FormStyle := fsMDIChild;
            GE5203S0.ParentWindow := AOwner.Handle;
        except
            Result := True;
            pMsg := StrAlloc(256);
            StrPCopy(pMsg, sTitle);
            StrCat(pMsg, PChar('를 실행할 수 없습니다.'));
            MessageBox(Application.Handle, pMsg, '오류', mb_IconError);
            StrDispose(pMsg);

            if (GE5203S0.Handle > 0) then
                GE5203S0.Free;
            Exit;
        end;
    end;

    with GE5203S0 do
    begin

        Caption := 'GE5203S0  ' + sTitle;
        Label6.Tag := nType;
        Label6.Visible := Boolean(nType);
        edtSubject.Visible := Label6.Visible;
        StrPCopy(pMsgTitle, sTitle);
    end;
    BringWindowToTop(GE5203S0.Handle);
end;

procedure TGE5203S0.FormCreate(Sender: TObject);
begin
    dtpDate.Date := Date;
    edYear.Text := FormatDateTime('YYYY', Date);
    edtDept.Text := s_DeptCD;
    stxName.Caption := GetDeptNm(edtDept.Text);
    pMsgTitle := StrAlloc(256);
    StrPCopy(pMsgTitle, '기타 입고관리');
end;

procedure TGE5203S0.FormActivate(Sender: TObject);
var
    i, nPos: Integer;
    sSubCD, sAsset, sCD: string;
begin
    if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then
        Exit;

    GE8204S0.hCallForm := 0;
    ShowWait(5);
    Application.ProcessMessages;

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

        with CDSet1 do
        begin
            Insert;
            FieldByName('A_ASSET_CLS').AsString := sAsset;
            FieldByName('A_MTR_CD').AsString := sCD;
            FieldByName('A_MTR_SUBCD').AsString := sSubCD;
            dbgrdDataColExit(dbgrdData);
               //         Post;
        end;
    end;

    HideWait;
end;

procedure TGE5203S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    StrDispose(pMsgTitle);
    Action := caFree;
    GE5203S0 := nil;
end;

procedure TGE5203S0.btnCloseClick(Sender: TObject);
begin
    Close;
end;

procedure TGE5203S0.dbgrdDataColExit(Sender: TObject);
var
    sAsset, sCd, sSub: string;

    function CheckStck: Boolean;
    begin
        Result := False;

        with CDSet2 do
        begin
            Close;
            SQL.Clear;
            SQL.Text := ' select isnull(CURR_STCK_QTY, 0) CURR_STCK_QTY, '
                + '        isnull(SOME_STCK, 0)      SOME_STCK,    '
                + '        UNT                       UNT,          '
                + '        CONV_UNT              CONVUNT           '
                + '  from  GEUSDSTT                                '
                + ' where  USE_DEPT_CD = :USE_DEPT_CD              '
                + '   and  ASSET_CLS   = :ASSET_CLS                '
                + '   and  MTR_CD      = :MTR_CD                   '
                + '   and  MTR_SUBCD   = :MTR_SUBCD                ';

            Parameters.ParamByName('USE_DEPT_CD').Value := edtDept.Text;
            Parameters.ParamByName('ASSET_CLS').Value := sAsset;
            Parameters.ParamByName('MTR_CD').Value := sCd;
            Parameters.ParamByName('MTR_SUBCD').Value := sSub;
            Open;
            Result := (RecordCount <= 0);
            Close;
        end;
    end;

    function GetItemData: Boolean;
    var
        sAcctCd, sMsg: string;
        pMsg: PChar;
    begin
        Result := True;

        with CDSetTmp do
        begin
            Close;
            SQL.Clear;
            SQL.Text := ' SELECT A.UNT           UNT        ,     '
                + '        B.MTR_NM_KOR    MTR_NM_KOR ,     '
                + '        B.SZ            SZ         ,     '
                + '        B.ACCT_CD       ACCT_CD    ,     '
                + '        B.MGT_DEPT      MGT_DEPT         '
                + ' FROM    GEUSDSTT A                      '
                + '        ,GEMTCDIT B                      '
                + ' WHERE   A.USE_DEPT_CD  = :I_USE_DEPT_CD '
                    //2005-01-15   + '   AND   A.MANA_DEPT_CD = B.MGT_DEPT     '
            + '   AND   A.ASSET_CLS    = B.ASSET_CLS    '
                + '   AND   A.MTR_CD       = B.MTR_CD       '
                + '   AND   A.MTR_SUBCD    = B.MTR_SUBCD    '
                + '   AND   B.BUY_REQ_YN   = ''Y''          '
                + '   AND   isnull(B.MGT_CLS,''N'') = ''N'' '
                + '   AND   B.ASSET_CLS    = :I_ASSET_CLS   '
                + '   AND   B.MTR_CD       = :I_MTR_CD      '
                + '   AND   B.MTR_SUBCD    = :I_MTR_SUBCD   ';
            Parameters.ParamByName('I_USE_DEPT_CD').Value := edtDept.Text;
            Parameters.ParamByName('I_ASSET_CLS').Value := sAsset;
            Parameters.ParamByName('I_MTR_CD').Value := sCd;
            Parameters.ParamByName('I_MTR_SUBCD').Value := sSub;

            Open;
            if (RecordCount <= 0) then
                Exit;

            Result := False;
            CDSet1.FieldByName('B_MTR_NM_KOR').AsString := FieldByName('MTR_NM_KOR').AsString;
            CDSet1.FieldByName('B_SZ').AsString := FieldByName('SZ').AsString;
            CDSet1.FieldByName('B_UNT').AsString := FieldByName('UNT').AsString;
            CDSet1.FieldByName('B_MGT_DEPT').AsString := FieldByName('MGT_DEPT').AsString;
            CDSet1.FieldByName('A_QTY').AsFloat := 0;
            Close;
        end; { with end }
    end;

begin
    if not (CDSet1.State in [dsEdit, dsInsert]) then
        Exit;

    case dbgrdData.SelectedIndex of
        0..1:
            begin
                if CDSet1.FieldByName('A_ASSET_CLS').IsNull then
                    CDSet1.FieldByName('A_ASSET_CLS').AsString := '1';
                    {         if CDSet1.FieldByName('A_MTR_SUBCD').IsNull then
                                CDSet1.FieldByName('A_MTR_SUBCD').AsString := '01';   }

                sAsset := CDSet1.FieldByName('A_ASSET_CLS').AsString;
                sCd := CDSet1.FieldByName('A_MTR_CD').AsString;
                if CDSet1.FieldByName('A_MTR_SUBCD').AsString = '' then
                    sSub := '01'
                else
                    sSub := CDSet1.FieldByName('A_MTR_SUBCD').AsString;

                CDClone.Clone(CDSet1);
                if CDClone.Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD', VarArrayOf([sAsset, sCD, sSub]), []) then
                begin
                    if CDSet1.FieldByName('A_MTR_SUBCD').AsString <> '' then
                    begin
                        MessageBox(Self.Handle, '중복된 자료입니다.', pMsgTitle, MB_ICONWARNING);
                        CDSet1.Delete;
                        HideWait();
                        Exit;
                    end;
                end;

                if CheckStck then
                begin
                    if CDSet1.FieldByName('A_MTR_SUBCD').AsString <> '' then
                        MessageBox(Self.Handle, '사용부서 물품등록을 먼저 하시고 사용하세요.', pMsgTitle,
                            mb_IconInformation);
                    CDSet1.Delete;
                    HideWait();
                    Exit;
                end;

                CDSet1.FieldByName('A_MTR_SUBCD').AsString := sSub;
                if GetItemData then
                begin
                    CDSet1.FieldByName('A_MTR_CD').AsString := '';
                    HideWait();
                    Exit;
                end;

                    //  dbgrdData.SelectedIndex := 5; // 입고수량으로
            end; { 0..1 end }
    end; { case end }
end;

procedure TGE5203S0.bbtSearchClick(Sender: TObject);
const
    cMgt: array[0..1] of string = ('PHMAN', 'CRC32');
begin
    ShowWait(1);
    Application.ProcessMessages;

    with CDSet1 do
    begin
        Close;
        SQL.Clear;
        SQL.Text := ' select                                      '
            + '        A.LINE_NO             A_LINE_NO    , '
            + '        A.ASSET_CLS           A_ASSET_CLS  , '
            + '        A.MTR_CD              A_MTR_CD     , '
            + '        A.MTR_SUBCD           A_MTR_SUBCD  , '
            + '        A.QTY                 A_QTY        , '
            + '        B.MTR_NM_KOR          B_MTR_NM_KOR , '
            + '        B.SZ                  B_SZ         , '
            + '        B.UNT                 B_UNT        , '
            + '        B.MGT_DEPT            B_MGT_DEPT   , '
            + '        C.PUTIN_DTE           C_PUTIN_DTE  , '
            + '        C.SUBJECT_NO          C_SUBJECT_NO , '
            + '        convert(varchar,'''') StateFlg       '
            + '  from  GEUSDIDT A, GEMTCDIT B, GEUSDICT C   '
            + ' where  B.ASSET_CLS  = A.ASSET_CLS           '
            + '   and  B.MTR_CD     = A.MTR_CD              '
            + '   and  B.MTR_SUBCD  = A.MTR_SUBCD           '
            + '   and  B.BUY_REQ_YN = ''Y''                 '
            + '   and  C.PUTIN_CLS  = A.PUTIN_CLS           '
            + '   and  C.DEPT_CD    = A.DEPT_CD             '
            + '   and  C.YR         = A.YR                  '
            + '   and  C.SEQ        = A.SEQ                 '
            + '   and  A.PUTIN_CLS  = :PUTIN_CLS            '
            + '   and  A.DEPT_CD    = :DEPT_CD              '
            + '   and  A.YR         = :YR                   '
            + '   and  A.SEQ        = :SEQ                  ';
        Parameters.ParamByName('PUTIN_CLS').Value := stxType.Caption;
        Parameters.ParamByName('DEPT_CD').Value := edtDept.Text;
        Parameters.ParamByName('YR').Value := edYear.Text;
        Parameters.ParamByName('SEQ').Value := StrToIntDef(edtSeq.Text, 0);
        Open;
    end;

    nTotCnt := CDSet1.RecordCount;
    stxCnt.Caption := IntToStr(nTotCnt);
    if nTotCnt = 0 then
    begin
        edtSeq.Text := '0';
    end;

    dbgrdData.SetFocus;
    HideWait;
end;

procedure TGE5203S0.dsr1StateChange(Sender: TObject);
begin
     {
        with CDSet1 do
           case CDSet1.State of
              dsEdit   :
                 if (FieldByName('StateFlg').AsString = '') then
                    FieldByName('StateFlg').AsString := '수정';
              dsInsert : begin
                 Inc(nLineNo);
                 FieldByName('A_ASSET_CLS').AsString := '1';
                 FieldByName('A_LINE_NO').AsInteger  := nLineNo;
                 FieldByName('StateFlg').AsString    := '추가';
              end;
              else Exit;
           end;
      }
    btnSave.Enabled := True;
end;

procedure TGE5203S0.DBNavigator1BeforeAction(Sender: TObject;
    Button: TNavigateBtn);
begin
    with CDSet1 do
    begin
        if (State in [dsEdit, dsInsert]) then
            Exit;

        case Button of
            nbDelete:
                begin
                    Dec(nTotCnt);
                    if (FieldByName('StateFlg').AsString <> '추가') then
                    begin

                        Edit;
                        FieldByName('StateFlg').AsString := '삭제';
                        Post;
                        Abort;
                    end;
                end;
            nbRefresh:
                begin
                    if (FieldByName('StateFlg').AsString = '삭제') then
                    begin
                        Inc(nTotCnt);
                        Edit;
                        FieldByName('StateFlg').AsString := '';
                        Post;
                    end;
                    Abort;
                end;
        end; { case end }
    end;
    stxCnt.Caption := IntToStr(nTotCnt);
end;

procedure TGE5203S0.btnDeleteClick(Sender: TObject);
var
    rv, k,nTot, nDel: LongInt;
    sMstSave: string;
    ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO, MGT_DEPT,
        oldQTY, QTY, DMD_QTY, StateFlg: Variant;

    procedure CreateVariant;
    begin
        nTot := CDSet1.RecordCount - 1;

        ASSET_CLS := VarArrayCreate([0, nTot], varOleStr);
        MTR_CD := VarArrayCreate([0, nTot], varOleStr);
        MTR_SUBCD := VarArrayCreate([0, nTot], varOleStr);
        LINE_NO := VarArrayCreate([0, nTot], varOleStr);
        MGT_DEPT := VarArrayCreate([0, nTot], varOleStr);
        oldQTY := VarArrayCreate([0, nTot], varOleStr);
        QTY := VarArrayCreate([0, nTot], varOleStr);
        DMD_QTY := VarArrayCreate([0, nTot], varOleStr);
        StateFlg := VarArrayCreate([0, nTot], varOleStr);
    end;

begin
    if (CDSet1.State in [dsEdit, dsInsert]) then
        CDSet1.Post;

    if (edtSeq.Text = '0') then
        sMstSave := 'I'
    else
        sMstSave := 'E';

    if (TBitBtn(Sender).Name = 'btnDelete') then
    begin
        sMstSave := 'D';
        if (MessageBox(Self.Handle, '입고번호에 해당하는 모든 자료를 삭제합니다.'#13 +
            '삭제 작업을 계속할까요?', pMsgTitle,
            MB_ICONQUESTION + MB_YESNO) = idNo) then
            Exit;
    end;

    ShowWait(2);
    Application.ProcessMessages;

    CreateVariant;
    nTot := 0;
    nDel := 0;
    with CDSet1 do
    begin
        DisableControls;
        First;
        while not (EOF) do
        begin
            if (sMstSave = 'D') or (sMstSave = 'I') or (FieldByName('StateFlg').AsString <> '') then
            begin
                ASSET_CLS[nTot] := FieldByName('A_ASSET_CLS').AsString;
                MTR_CD[nTot] := FieldByName('A_MTR_CD').AsString;
                MTR_SUBCD[nTot] := FieldByName('A_MTR_SUBCD').AsString;
                MGT_DEPT[nTot] := FieldByName('B_MGT_DEPT').AsString;
                QTY[nTot] := FieldByName('A_QTY').AsString;
                LINE_NO[nTot] := FieldByName('A_LINE_NO').AsString;
                DMD_QTY[nTot] := '0';

                oldQTY[nTot] := '0';
                if (sMstSave = 'D') or (FieldByName('StateFlg').AsString = '삭제') then
                begin
                    StateFlg[nTot] := 'D';
                    Inc(nDel);
                end
                else if (FieldByName('StateFlg').AsString = '추가') then
                    StateFlg[nTot] := 'I'
                else
                begin
                    StateFlg[nTot] := 'E';
                    oldQTY[nTot] := lstQty.Items.Values[FieldByName('A_MTR_CD').AsString +
                        FieldByName('A_MTR_SUBCD').AsString];
                end;

                if (sMstSave = 'I') then
                    StateFlg[nTot] := 'I';
                Inc(nTot);
            end;
            Next;
        end;
        EnableControls;
    end;

    if (nTot <= 0) then
    begin
        HideWait;
        MessageBox(Self.Handle, '변경사항이 없습니다.', pMsgTitle, MB_ICONINFORMATION);
        Exit;
    end;

    if (stxCnt.Caption = IntToStr(nDel)) then
        sMstSave := 'D';

    rv := ge2_t_08_018(stxType.Caption,
        edtDept.Text,
        edYear.Text,
        edtSeq.Text,
        FormatDateTime('YYYY-MM-DD', dtpDate.Date),
        edtSubject.Text,
        sMstSave, // 공통 수정여부
        s_UserId, // 수정자
        FormatDateTime('YYYY-MM-DD', Date), // 수정일
        IntToStr(CDSet1.RecordCount),
        IntToStr(nTot), // 명세수정수량
        ASSET_CLS,
        MTR_CD,
        MTR_SUBCD,
        LINE_NO,
        MGT_DEPT,
        oldQTY,
        QTY,
        StateFlg);



    // 재고재계산 로직을 이곳에 붙인다...
    // 2006-09-14
    for k := 0 to nTot - 1 do
    begin
        if (Trim(MTR_CD[k]) <> '') and (Trim(StateFlg[k]) <> '') then
        begin
            rv := SetStock_GEUSLTDT(MTR_CD[k], FormatDateTime('YYYY-MM-DD', dtpDate.Date), edtDept.Text);
        end;
    end;

    HideWait;
    if (rv <= 0) then
    begin

        Exit;
    end;

    edtSeq.Text := IntToStr(rv);
    MessageBox(Self.Handle, '변경사항을 저장 완료했습니다.', pMsgTitle, MB_ICONINFORMATION);
    bbtSearchClick(bbtSearch);
end;

procedure TGE5203S0.btn8204Click(Sender: TObject);
begin
    GE8204S0 := ShowClientWindow(TGE8204S0, GE8204S0);
    GE8204S0.hCallForm := Self.Handle;
end;

procedure TGE5203S0.edtSeqChange(Sender: TObject);
begin
    if IsDigit(edtSeq.Text) then
        Exit;
    edtSeq.Text := '0';
    btn8204.Enabled := (edtSeq.Text = '0');
end;

procedure TGE5203S0.dtpDateChange(Sender: TObject);
begin
    edYear.Text := FormatDateTime('YYYY', dtpDate.Date);
end;

procedure TGE5203S0.edtDeptExit(Sender: TObject);
begin
    if (edtDept.Modified) then
        stxName.Caption := GetDeptNm(edtDept.Text);
end;

procedure TGE5203S0.edtSeqExit(Sender: TObject);
begin
    if IsDigit(edtSeq.Text) then
        Exit;
    edtSeq.Text := '0';
end;

procedure TGE5203S0.dbgrdDataKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    case Key of
        vk_Return:
            begin
                PostMessage(dbgrdData.Handle, wm_KeyDown, vk_Tab, 0);
                Key := 0;
            end;
        vk_Down:
            if (CDSet1.State = dsInsert) then
                Key := 0;
    end;
end;

procedure TGE5203S0.FormKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if (ActiveControl is TDBGrid) then
        Exit;
    if (Key = vk_Return) then
        SelectNext(ActiveControl, True, True);
end;

procedure TGE5203S0.dbgrdDataEnter(Sender: TObject);
begin
    if CDSet1.Active then
        Exit;
    bbtSearchClick(bbtSearch);
end;

procedure TGE5203S0.BitBtn1Click(Sender: TObject);
begin
    edtSeq.Text := '0';
    stxCnt.Caption := '0';
    dtpDate.Date := Date;
    CDSet1.Close;
end;

procedure TGE5203S0.FormShow(Sender: TObject);
begin
    edtSEQ.SetFocus;

end;

procedure TGE5203S0.ADOQuery1AfterOpen(DataSet: TDataSet);
begin
    nLineNo := 0;
    btn8204.Enabled := True;
    if CDSet1.Eof then
        Exit;

    with DataSet do
    begin
        while not (EOF) do
        begin
            lstQty.Items.Add(FieldByName('A_MTR_CD').AsString +
                FieldByName('A_MTR_SUBCD').AsString + '=' +
                FieldByName('A_QTY').AsString);
            Next;
        end;

        try
            edtSubject.Text := FieldByName('C_SUBJECT_NO').AsString;
            nLineNo := FieldByName('A_LINE_NO').AsInteger;
            dtpDate.Date := StrToDate(FieldByName('C_PUTIN_DTE').AsString);
        except
            nLineNo := 0;
               //         dtpDate.Date := Date;
        end;
        First;
    end;

     //   dtpDate.Enabled   := False; 19991206 김태훈
    btnDelete.Enabled := True;
end;

procedure TGE5203S0.ADOQuery1AfterPost(DataSet: TDataSet);
begin
    stxCnt.Caption := IntToStr(nTotCnt);
end;

procedure TGE5203S0.ADOQuery1BeforeClose(DataSet: TDataSet);
begin
    btnSave.Enabled := False;
    btnDelete.Enabled := False;
    btn8204.Enabled := False;
    dtpDate.Enabled := True;
    lstQty.Clear;
    nTotCnt := 0;
end;

procedure TGE5203S0.ADOQuery1BeforeInsert(DataSet: TDataSet);
begin
    dbgrdData.SelectedIndex := 0;
end;

procedure TGE5203S0.ADOQuery1BeforePost(DataSet: TDataSet);
begin
    if (CDSet1.FieldByName('A_QTY').AsFloat > 9999999) then
    begin
        MessageBox(Self.Handle, '입고수량이 너무 큽니다.', pMsgTitle, mb_IconInformation);
        Abort;
        Exit;
    end;
    if (CDSet1.FieldByName('B_MTR_NM_KOR').AsString = '') then
    begin
        MessageBox(Self.Handle, '해당 물품정보가 없습니다.', pMsgTitle, MB_ICONINFORMATION);
        Abort;
        Exit;
    end;
    if (CDSet1.State = dsInsert) then
        Inc(nTotCnt);
end;

procedure TGE5203S0.CDSet1AfterEdit(DataSet: TDataSet);
begin
    if (CDSet1.FieldByName('StateFlg').AsString = '') then
        CDSet1.FieldByName('StateFlg').AsString := '수정';
end;

procedure TGE5203S0.CDSet1NewRecord(DataSet: TDataSet);
begin
    with CDSet1 do
    begin
        Inc(nLineNo);
        FieldByName('A_ASSET_CLS').AsString := '1';
        FieldByName('A_LINE_NO').AsInteger := nLineNo;
        FieldByName('StateFlg').AsString := '추가';
    end;
end;

procedure TGE5203S0.dtpDateEnter(Sender: TObject);
begin
     //2005-01-12
     //입고등록된것은 입고일자 수정불가
    dtpDate.Enabled := True;
    if StrToIntDef(edtSeq.Text, 0) = 0 then
        Exit;
    if (StrToIntDef(edtSeq.Text, 0) > 0) and
        (CDSet1.RecordCount > 0) then
        dtpDate.Enabled := False;

end;

end.

