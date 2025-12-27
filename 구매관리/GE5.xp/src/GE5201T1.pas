{==============================================================================
   화일이름 : GE5201T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈, 김홍찬
   화일설명 : 구매/재고  사용부서   사용량 관리
   수정이력 : 수정일자 :
              수 정 자 : 강윤덕
              수정내역 :
 ==============================================================================}
unit GE5201T1;

interface

uses
    Windows,
    Messages,
    SysUtils,
    Classes,
    Graphics,
    Controls,
    Forms,
    StdCtrls,
    Buttons,
    ExtCtrls,
    ComCtrls,
    Grids,
    DBGrids,
    DBCtrls,
    Numedit,
    Db,
    Dialogs,
    variants,
    ADODB;

type
    TGE5201S1 = class(TForm)
        Panel7: TPanel;
        Label1: TLabel;
        Panel1: TPanel;
        btnClose: TBitBtn;
        btnSave: TBitBtn;
        btnDelete: TBitBtn;
        btn8204: TBitBtn;
        stxCnt: TStaticText;
        btn4415: TBitBtn;
        edtMtrCd: TEdit;
        Label6: TLabel;
        bbtSearch: TBitBtn;
        dblupItem: TDBLookupComboBox;
        Label5: TLabel;
        dblupOut: TDBLookupComboBox;
        DBNavigator1: TDBNavigator;
        spdLocate: TSpeedButton;
        DS_NoQry: TDataSource;
        lstQty: TListBox;
        spdInsert: TSpeedButton;
        spdEdit: TSpeedButton;
        Label7: TLabel;
        edtUser: TEdit;
        stxDept: TStaticText;
        Label10: TLabel;
        Label30: TLabel;
        cboAcct: TComboBox;
        stxAcct: TStaticText;
        Memo1: TMemo;
        Label4: TLabel;
        dbgrdData: TDBGrid;
        Label8: TLabel;
        dtpDate: TDateTimePicker;
        Panel2: TPanel;
        stxType: TStaticText;
        edtDept: TEdit;
        stxYear: TStaticText;
        edtSeq: TEdit;
        DBLookupComboBox1: TDBLookupComboBox;
        ed_dept: TEdit;
        BtnNew: TBitBtn;
        CDSet_NoQry: TADOQuery;
        CDTmp: TADOQuery;
        CDSet3: TADOQuery;
        CDSet_NoQryA_LINE_NO: TIntegerField;
        CDSet_NoQryA_ASSET_CLS: TStringField;
        CDSet_NoQryA_MTR_CD: TStringField;
        CDSet_NoQryA_MTR_SUBCD: TStringField;
        CDSet_NoQryA_QTY: TFloatField;
        CDSet_NoQryB_MTR_NM_KOR: TStringField;
        CDSet_NoQryB_SZ: TStringField;
        CDSet_NoQryB_UNT: TStringField;
        CDSet_NoQryB_MGT_DEPT: TStringField;
        CDSet_NoQryB_DRUG_CLS: TStringField;
        CDSet_NoQryB_ACCT_CD: TStringField;
        CDSet_NoQryB_MTR_FRCT_CLS: TStringField;
        CDSet_NoQryF_B_M_STCK_QTY: TFloatField;
        CDSet_NoQryC_B_M_STCK_QTY: TFloatField;
        CDSet_NoQryD_TOUT_DTE: TStringField;
        CDSet_NoQryD_TOUT_CLS_CD: TStringField;
        CDSet_NoQryStateFlg: TStringField;
        CDSet_NoQryD_SEQ: TStringField;
        CDSet_CHK: TADOQuery;
        CDSet_MtrQry: TADOQuery;
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure btnCloseClick(Sender: TObject);
        procedure btn4415Click(Sender: TObject);
        procedure FormCreate(Sender: TObject);
        procedure FormActivate(Sender: TObject);
        procedure bbtSearchClick(Sender: TObject);
        procedure edtMtrCdChange(Sender: TObject);
        procedure spdLocateClick(Sender: TObject);
        procedure dbgrdDataColExit(Sender: TObject);
        procedure CDSet_NoQry_backupAfterOpen(DataSet: TDataSet);
        procedure CDSet_NoQry_backupBeforeClose(DataSet: TDataSet);
        procedure btnSaveClick(Sender: TObject);
        procedure btn8204Click(Sender: TObject);
        procedure DS_NoQryStateChange(Sender: TObject);
        procedure spdEditClick(Sender: TObject);
        procedure spdInsertClick(Sender: TObject);
        procedure DBNavigator1BeforeAction(Sender: TObject;
            Button: TNavigateBtn);
        procedure CDSet_NoQry_backupAfterPost(DataSet: TDataSet);
        procedure dtpDateChange(Sender: TObject);
        procedure edtSeqExit(Sender: TObject);
        procedure dblupItemClick(Sender: TObject);
        procedure DS_NoQryDataChange(Sender: TObject; Field: TField);
        procedure FormKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure CDSet_NoQry_backupBeforePost(DataSet: TDataSet);
        procedure dbgrdDataKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure edtUserExit(Sender: TObject);
        procedure dbgrdDataEnter(Sender: TObject);
        procedure CDSet_NoQry_backupAfterDelete(DataSet: TDataSet);
        procedure CDSet_NoQry_backupBeforeCancel(DataSet: TDataSet);
      //   procedure edtDeptChange(Sender: TObject);
        procedure cboAcctChange(Sender: TObject);

      //procedure combx_MtrFrctClsChange(Sender: TObject);
        procedure edtSeqKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure edtUserChange(Sender: TObject);
        procedure DBLookupComboBox1Click(Sender: TObject);
        procedure ed_deptKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure BtnNewClick(Sender: TObject);
        procedure ed_deptExit(Sender: TObject);
    private
      { Private declarations }
        nLineNo: Integer;
        pMsgTitle: PChar;
        nNewFlag: Integer;
        function ItemDupCheck(DataSet: TADOQuery): Boolean;
    public
      { Public declarations }
    end;

var
    GE5201S1: TGE5201S1;

implementation

uses
   //  DBT1, DBT3, GE4415T0, GE8204T0, ge2_t_03_c, GeFunc, DBT0, GE5201T0, GEWait;
    DBT1,
    DBT3,
    GE4415T0,
    GE8204T0,
    ge2_t_03_c,
    GeFunc,
    DBT0,
    GEWait;

{$R *.DFM}

procedure TGE5201S1.FormCreate(Sender: TObject);
begin
   //Panel2.Visible := false;
    Memo1.Lines.Clear;

    nNewFlag := 0;
    dtpDate.Date := Date;
    stxYear.Caption := FormatDateTime('YYYY', Date);
    edtSeq.Text := '0';
    edtUser.Text := s_DeptCD;
    edtDept.Text := edtUser.Text;
    stxDept.Caption := s_DeptNM;
   // kds dtpDate.MinDate := EndDay(edtUser.Text, FormatDateTime('YYYY-MM-DD', Date)); //날짜 체크 2003.01.02 kds

    pMsgTitle := StrAlloc(256);
    StrPCopy(pMsgTitle, '통계약품 사용량 등록');

    with DM3, CDTact2 do
    begin
        Open;
         {while not(EOF) do begin
            cboDept.Items.Add(FieldByName('A_MGT_DEPT_CD').AsString);
            Next;
         end; }
         //Close;
    end;
end;

procedure TGE5201S1.FormActivate(Sender: TObject);
var
    i, nPos: Integer;
    sSubCD, sAsset, sCD: string;
begin
    with DM0 do
    begin
        if not (CDS176.Active) then
        begin
            CDS176.Parameters.ParamByName('I_CODEGUBN').Value := '176';
            CDS176.Open;
        end;
        if not (CDS165.Active) then
        begin
            CDS165.Parameters.ParamByName('I_CODEGUBN').Value := '165';
            CDS165.Open;
            CDS165.InsertRecord(['', '전체']);
        end;
    end;

    if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then
        Exit;

    GE8204S0.hCallForm := 0;
    ShowWait(8);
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

        with CDSet_NoQry do
        begin
            Insert;
            FieldByName('A_ASSET_CLS').AsString := sAsset;
            FieldByName('A_MTR_CD').AsString := sCD;
            FieldByName('A_MTR_SUBCD').AsString := sSubCD;
            dbgrdData.SelectedIndex := 1;
            dbgrdDataColExit(dbgrdData);
               //         Post;
        end;
    end;

    HideWait;
end;

procedure TGE5201S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    with DM3 do
    begin
        CDTact.Close;
    end;

    with DM0 do
    begin
        CDS176.Close;
        CDS165.Close;
        CDS182.Close;
    end;

    StrDispose(pMsgTitle);
    Action := caFree;
    GE5201S1 := nil;
end;

procedure TGE5201S1.btnCloseClick(Sender: TObject);
begin
    Close;
end;

procedure TGE5201S1.btn4415Click(Sender: TObject);
begin
    if (GE4415S0 = nil) then
        Application.CreateForm(TGE4415S0, GE4415S0)
    else
        BringWindowToTop(GE4415S0.Handle);
end;

procedure TGE5201S1.spdEditClick(Sender: TObject);
var
    bEnabled: Boolean;
begin
    if spdEdit.Down then
    begin
        bEnabled := False;
        CDSet_NoQry.Filter := 'B_DRUG_CLS = ''' + dblupItem.Hint + '''';
        CDSet_NoQry.Filtered := True;
    end
    else
    begin
        CDSet_NoQry.Filter := '';
        CDSet_NoQry.Filtered := False;
        bEnabled := True;
    end;

    dblupItem.Enabled := bEnabled;
    spdInsert.Enabled := bEnabled;
end;

procedure TGE5201S1.bbtSearchClick(Sender: TObject);
var
    i: integer;
begin
    if Trim(edtUser.Text) = '' then
    begin
        ShowMessage('사용부서를 입력하세요');
        edtUser.SetFocus;
        Exit;
    end;

    if Trim(ed_dept.Text) = '' then
    begin
        ShowMessage('관리부서를 입력하세요');
        ed_dept.SetFocus;
        Exit;
    end;

    nNewFlag := 0;
    ShowWait(1);
    Application.ProcessMessages;

   // 사용량 등록은 해당 부서에서 하루에 한 번 작업하므로 아래처럼 작업 함.
    with CDSet_NoQry do
    begin
        Close;
         //      ProviderName := 'EP_NoQry';
        with SQL do
        begin
            Clear;
            ADD('select	                                                       ');
            ADD('	   A.LINE_NO      A_LINE_NO,                                 ');
            ADD('	   A.ASSET_CLS    A_ASSET_CLS,                               ');
            ADD('	   A.MTR_CD       A_MTR_CD,                                  ');
            ADD('	   A.MTR_SUBCD    A_MTR_SUBCD,                               ');
            ADD('	   A.QTY          A_QTY,                                     ');
            ADD('	   B.MTR_NM_KOR   B_MTR_NM_KOR,                              ');
            ADD('	   B.SZ           B_SZ,                                      ');
            ADD('	   B.UNT          B_UNT,                                     ');
            ADD('	   B.MGT_DEPT     B_MGT_DEPT,                                ');
            ADD('	   B.DRUG_CLS     B_DRUG_CLS,                                ');
            ADD('	   B.ACCT_CD      B_ACCT_CD,                                 ');
            ADD('	   B.MTR_FRCT_CLS B_MTR_FRCT_CLS,                            ');
            ADD('	   F.B_M_STCK_QTY F_B_M_STCK_QTY,                            ');
            ADD('	   C.B_M_STCK_QTY C_B_M_STCK_QTY,                            ');
            ADD('	   D.TOUT_DTE     D_TOUT_DTE,                                ');
            ADD('	   D.TOUT_CLS_CD  D_TOUT_CLS_CD,                             ');
            ADD('	   ''    ''			StateFlg,                                    ');
            ADD('	   convert(char, D.SEQ)  D_SEQ                               ');
            ADD(' from                                                          ');
            ADD('	GEUSDODT A, GEMTCDIT B, GEUSDOCT D, GEUSDLDT C, GEUSDLDT F   ');
            ADD(' where                                                         ');
            ADD('	B.ASSET_CLS    = A.ASSET_CLS                                 ');
            ADD('    and	B.MTR_CD       = A.MTR_CD                              ');
            ADD('    and	B.MTR_SUBCD    = A.MTR_SUBCD                           ');
            ADD('    and B.BUY_REQ_YN = ''Y''                                   ');
            if trim(cboAcct.Text) <> '' then
                ADD('    and B.ACCT_CD = ''' + cboAcct.Text + '''		                 ');
            ADD('    and B.ACCT_CD in (select ACCT_CD                           ');
            ADD('	  	 	 from GEMGTACT                                         ');
            ADD('	  	 where MGT_DEPT_CD = ''' + DBLookupComboBox1.KeyValue + ''') ');
            ADD('    and	D.TOUT_CLS     = A.TOUT_CLS                            ');
            ADD('    and	D.DEPT_CD      = A.DEPT_CD                             ');
            ADD('    and	D.YR           = A.YR                                  ');
            ADD('    and	D.SEQ          = A.SEQ                                 ');
               //2005-01-15         ADD('    and	C.MANA_DEPT_CD = B.MGT_DEPT                ');
            ADD('    and	C.USE_DEPT_CD  = A.DEPT_CD                             ');
            ADD('    and	C.ASSET_CLS    = A.ASSET_CLS                           ');
            ADD('    and	C.MTR_CD       = A.MTR_CD                              ');
            ADD('    and	C.MTR_SUBCD    = A.MTR_SUBCD                           ');
            ADD('    and	C.DTE          =                                       ');
            ADD('		(select	max(E.DTE)                                         ');
            ADD('		 from	GEUSDLDT E                                           ');
            ADD('		 where                                                     ');
            ADD('		 	E.USE_DEPT_CD  = A.DEPT_CD                               ');
               //2005-01-15         ADD('		    and E.MANA_DEPT_CD = B.MGT_DEPT            ');
            ADD('		    and E.ASSET_CLS    = A.ASSET_CLS                       ');
            ADD('		    and E.MTR_CD       = A.MTR_CD                          ');
            ADD('		    and E.MTR_SUBCD    = A.MTR_SUBCD                       ');
            ADD('		    and E.DTE          <= D.TOUT_DTE                       ');
            ADD('		)                                                          ');
               //2005-01-15         ADD('    and	F.MANA_DEPT_CD = B.MGT_DEPT                ');
            ADD('    and	F.USE_DEPT_CD  = A.DEPT_CD                             ');
            ADD('    and	F.ASSET_CLS    = A.ASSET_CLS                           ');
            ADD('    and	F.MTR_CD       = A.MTR_CD                              ');
            ADD('    and	F.MTR_SUBCD    = A.MTR_SUBCD                           ');
            ADD('    and	F.DTE          =                                       ');
            ADD('		(select	max(EE.DTE)                                        ');
            ADD('		 from	GEUSDLDT EE                                          ');
            ADD('		 where                                                     ');
            ADD('		 	EE.USE_DEPT_CD  = A.DEPT_CD                              ');
               //2005-01-15         ADD('		    and EE.MANA_DEPT_CD = B.MGT_DEPT           ');
            ADD('		    and EE.ASSET_CLS    = A.ASSET_CLS                      ');
            ADD('		    and EE.MTR_CD       = A.MTR_CD                         ');
            ADD('		    and EE.MTR_SUBCD    = A.MTR_SUBCD                      ');
            ADD('		    and EE.DTE          < D.TOUT_DTE                       ');
            ADD('		)                                                          ');
               //         ADD('#    and D.BACK_YN      like $BACK_YN                        ');
            ADD('    and	A.TOUT_CLS     = ''B''                                 ');
            ADD('    and A.DEPT_CD      = ''' + edtUser.Text + '''                  ');
            ADD('    and D.TOUT_DTE     = ''' + FormatDateTime('yyyy-mm-dd', dtpDate.Date) + ''' ');

        end;
        Open;

        if RecordCount < 1 then
        begin
            Close;
            with SQL do
            begin // with EP_All.SelectRPC.Params do begin
                Clear;
                ADD('SELECT                                                               ');
                ADD('       convert(integer, ''0'')    A_LINE_NO                         ');
                ADD('       ,   A.ASSET_CLS       A_ASSET_CLS                                          ');
                ADD('       ,   A.MTR_CD          A_MTR_CD                                             ');
                ADD('       ,   A.MTR_SUBCD       A_MTR_SUBCD                                          ');
                ADD('       ,convert(float,  ''0'')      A_QTY                               ');
                ADD('       ,   B.MTR_NM_KOR      B_MTR_NM_KOR                                           ');
                ADD('       ,   B.SZ              B_SZ                                                   ');
                ADD('       ,   B.UNT             B_UNT                                                  ');
                ADD('       ,   B.MGT_DEPT        B_MGT_DEPT                                             ');
                ADD('       ,   B.DRUG_CLS        B_DRUG_CLS                                             ');
                ADD('       ,   B.ACCT_CD         B_ACCT_CD                                              ');
                ADD('       ,   B.MTR_FRCT_CLS    B_MTR_FRCT_CLS                                         ');
                ADD('       ,   C.B_M_STCK_QTY  F_B_M_STCK_QTY                      ');
                ADD('       ,   C.B_M_STCK_QTY  C_B_M_STCK_QTY                      ');
                ADD('       ,   convert(char, '''')              D_TOUT_DTE                                ');
                ADD('       ,   convert(char, '''')              D_TOUT_CLS_CD                             ');
                ADD('       ,   ''추가''          StateFlg                                  ');
                ADD('       ,   convert(char, ''0'')       D_SEQ                                     ');
                ADD('FROM    GEUSDSTT A                                                   ');
                ADD('       ,GEUSDLDT C                                                   ');
                ADD('       ,GEMTCDIT B                                                   ');
                ADD('WHERE   A.USE_DEPT_CD   = C.USE_DEPT_CD                              ');
                     //2005-01-15            ADD('AND     A.MANA_DEPT_CD  = C.MANA_DEPT_CD                             ');
                ADD('AND     A.ASSET_CLS     = C.ASSET_CLS                                ');
                ADD('AND     A.MTR_CD        = C.MTR_CD                                   ');
                ADD('AND     A.MTR_SUBCD     = C.MTR_SUBCD                                ');
                ADD('AND     B.ASSET_CLS     = A.ASSET_CLS                                ');
                ADD('AND     B.MTR_CD        = A.MTR_CD                                   ');
                ADD('AND     B.MTR_SUBCD     = A.MTR_SUBCD                                ');
                ADD('AND     B.BUY_REQ_YN    = ''Y''                                        ');
                ADD('AND     C.B_M_STCK_QTY  > 0                                          ');
                if Trim(cboAcct.Text) <> '' then
                    ADD('AND     B.ACCT_CD       = ''' + Trim(cboAcct.Text) + '''	              ');
                ADD('AND     B.ACCT_CD      IN (SELECT  ACCT_CD                           ');
                ADD('                           FROM    GEMGTACT                          ');
                ADD('                           WHERE   MGT_DEPT_CD = ''' + DBLookupComboBox1.KeyValue + '''      ');
                ADD('                          )                                          ');
                ADD('AND     A.USE_DEPT_CD   = ''' + edtUser.Text + '''                             ');
                     //2005-01-15            ADD('AND     A.MANA_DEPT_CD  = '''+DBLookupComboBox1.KeyValue+'''                             ');
                ADD('AND     C.DTE           = (SELECT  Max(EE.DTE)                       ');
                ADD('                           FROM    GEUSDLDT EE                       ');
                ADD('                           WHERE   EE.USE_DEPT_CD   = A.USE_DEPT_CD  ');
                     //2005-01-15            ADD('                           AND     EE.MANA_DEPT_CD  = A.MANA_DEPT_CD ');
                ADD('                           AND     EE.ASSET_CLS     = A.ASSET_CLS    ');
                ADD('                           AND     EE.MTR_CD        = A.MTR_CD       ');
                ADD('                           AND     EE.MTR_SUBCD     = A.MTR_SUBCD    ');
                ADD('                           AND     EE.DTE          <= ''' + FormatDateTime('yyyy-mm-dd', dtpDate.Date) + '''         ');
                ADD('                          )                                          ');
                ADD('Order by B.MGT_DEPT,B.ACCT_CD,A.MTR_CD                               ');
                     {          ParamByName('I_ACCT_CD').Value      := cboAcct.Text;
                               ParamByName('I_MGT_DEPT_CD').Value  := DBLookupComboBox1.KeyValue;
                               ParamByName('I_USE_DEPT_CD').Value  := edtUser.Text;
                               ParamByName('I_DTE').Value          := DateToStr(dtpDate.Date);}
            end;
            Open;

               //        IndexFieldNames := 'B_ACCT_CD;A_MTR_CD';
            if RecordCount > 0 then
            begin
                First;
                i := 0;
                for i := 0 to RecordCount - 1 do
                begin
                    Edit;
                    FieldByName('A_LINE_NO').AsInteger := i + 1;
                    Next;
                end;
            end;
        end;

        edtSeq.Text := FieldByName('D_SEQ').AsString;

        if RecordCount = 0 then
            edtSeq.Text := '0';

        if Trim(FieldByName('D_TOUT_DTE').AsString) <> '' then
            dtpDate.Date := StrToDate(FieldByName('D_TOUT_DTE').AsString);

        HideWait;
        dbgrdData.SetFocus;
        if (CDSet_NoQry.Fields[0].AsString = '') then
        begin
            MessageBox(Self.Handle, '해당 자료가 없습니다.', pMsgTitle, mb_IconInformation);
               //edtSeq.SelectAll;   2002.06.04 사용하지 않는 컬럼인데 그쪽으로
               //edtSeq.SetFocus;    Focus를 보내므로 error 발생하여 막음
            nNewFlag := 1; // 새로운 번호를 생성한다는 의미
        end;
    end;
end;

procedure TGE5201S1.edtMtrCdChange(Sender: TObject);
begin
    spdLocate.Enabled := (edtMtrCd.Text <> '');
end;

procedure TGE5201S1.spdLocateClick(Sender: TObject);
begin
    with CDSet_NoQry do
        if Active then
            if Locate('A_MTR_CD', edtMtrCd.Text, []) then
                Exit;

    MessageBox(Self.Handle, '해당 물품이 없습니다.', pMsgTitle, MB_ICONINFORMATION);
end;

function TGE5201S1.ItemDupCheck(DataSet: TADOQuery): Boolean;
begin
    CDTmp.Clone(CDSet_NoQry);

    with DataSet do
    begin
        Result := CDTmp.Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD',
            VarArrayOf([FieldByName('A_ASSET_CLS').AsString,
            FieldByName('A_MTR_CD').AsString,
                FieldByName('A_MTR_SUBCD').AsString]),
                []);

        if not (Result) and (TADOQuery(DataSet).Name = 'CDSet3') then
            Result := not (FieldByName('A_DRUG_MGT_CLS').AsInteger in [1, 3, 6]);
    end;
end;

procedure TGE5201S1.dbgrdDataColExit(Sender: TObject);

    function GetItemData: Boolean;
    var
        Input: string;
    begin
        Result := True;
        with CDSet_MtrQry do
        begin
            Close;
            with SQL do
            begin
                Clear;
                ADD('select                                                                            ');
                ADD('     A.MTR_NM_KOR          A_MTR_NM_KOR,                                                        ');
                ADD('     A.SZ                  A_SZ,                                                                ');
                ADD('     A.UNT                 A_UNT,                                                               ');
                ADD('     A.MGT_DEPT            A_MGT_DEPT,                                                          ');
                ADD('     A.DRUG_CLS            A_DRUG_CLS,                                                          ');
                ADD('     C.B_M_STCK_QTY        C_B_M_STCK_QTY,                                                ');
                ADD('     B.B_M_STCK_QTY        B_B_M_STCK_QTY                                                 ');
                ADD('from GEMTCDIT A, GEUSDLDT B, GEUSDLDT C                                           ');
                ADD('where B.ASSET_CLS    = A.ASSET_CLS                                                ');
                ADD('  and B.MTR_CD       = A.MTR_CD                                                   ');
                ADD('  and B.MTR_SUBCD    = A.MTR_SUBCD                                                ');
                  //2005-01-15            ADD('  and B.MANA_DEPT_CD = A.MGT_DEPT                                                 ');
                ADD('  and B.USE_DEPT_CD  = ''' + edtUser.Text + '''                                             ');
                ADD('  and B.DTE          = (select max(E.DTE)                                         ');
                ADD('		        from GEUSDLDT E                                           ');
                ADD('		        where E.USE_DEPT_CD  =  ''' + edtUser.Text + '''                      ');
                  //2005-01-15            ADD('		          and E.MANA_DEPT_CD =  A.MGT_DEPT                        ');
                ADD('		          and E.ASSET_CLS    =  A.ASSET_CLS                       ');
                ADD('		          and E.MTR_CD       =  A.MTR_CD                          ');
                ADD('		          and E.MTR_SUBCD    =  A.MTR_SUBCD                       ');
                ADD('		          and E.DTE          <= ''' + FormatDateTime('YYYY-MM-DD', dtpDate.Date) + ''')                             ');
                ADD('  and C.ASSET_CLS    = A.ASSET_CLS                                                ');
                ADD('  and C.MTR_CD       = A.MTR_CD                                                   ');
                ADD('  and C.MTR_SUBCD    = A.MTR_SUBCD                                                ');
                  //2005-01-15            ADD('  and C.MANA_DEPT_CD = A.MGT_DEPT                                                 ');
                ADD('  and C.USE_DEPT_CD  = B.USE_DEPT_CD                                              ');
                ADD('  and C.DTE          = (select max(EE.DTE)                                        ');
                ADD('		        from GEUSDLDT EE                                          ');
                ADD('		        where EE.USE_DEPT_CD  = ''' + edtUser.Text + '''                      ');
                  //2005-01-15            ADD('		          and EE.MANA_DEPT_CD = A.MGT_DEPT                        ');
                ADD('		          and EE.ASSET_CLS    = A.ASSET_CLS                       ');
                ADD('		          and EE.MTR_CD       = A.MTR_CD                          ');
                ADD('		          and EE.MTR_SUBCD    = A.MTR_SUBCD                       ');
                ADD('		          and EE.DTE          < ''' + FormatDateTime('YYYY-MM-DD', dtpDate.Date) + ''')          ');
                ADD('  and A.BUY_REQ_YN = ''Y''                                                          ');
                ADD('  and A.ASSET_CLS    = ''1''                                               ');
                  //            ADD('  and A.MTR_CD       = '''+dbgrdData.Fields[0].Text+'''                                                  ');
                ADD('  and A.MTR_CD       = ''' + CDSet_NoQry.FieldByName('A_MTR_CD').AsString +
                    '''                                                  ');
                ADD('  and A.MTR_SUBCD    = ''' + dbgrdData.Fields[1].Text + '''                                               ');
                if trim(cboAcct.Text) <> '' then
                    ADD('  and A.ACCT_CD      = ''' + cboAcct.Text + '''                              ');
                ADD('  and A.ACCT_CD      in (select ACCT_CD                                           ');
                ADD('	  	         from GEMGTACT                                            ');
                ADD('	  	         where MGT_DEPT_CD = isnull(''' + DBLookupComboBox1.KeyValue + ''', MGT_DEPT_CD)) ');
            end;

        end; // CDSetMtrQry end;

        with CDSet_MtrQry do
        begin
            Open;
            //         if ((dblupItem.Text = '') or (dblupItem.Hint = FieldByName('A_DRUG_CLS').AsString))
            if (RecordCount > 0) then
            begin
                Result := False;
                CDSet_NoQry.FieldByName('B_MTR_NM_KOR').AsString := FieldByName('A_MTR_NM_KOR').AsString;
                CDSet_NoQry.FieldByName('B_SZ').AsString := FieldByName('A_SZ').AsString;
                CDSet_NoQry.FieldByName('B_UNT').AsString := FieldByName('A_UNT').AsString;
                CDSet_NoQry.FieldByName('B_MGT_DEPT').AsString := FieldByName('A_MGT_DEPT').AsString;
                CDSet_NoQry.FieldByName('B_DRUG_CLS').AsString := FieldByName('A_DRUG_CLS').AsString;
                CDSet_NoQry.FieldByName('C_B_M_STCK_QTY').AsFloat := FieldByName('B_B_M_STCK_QTY').AsFloat;
                CDSet_NoQry.FieldByName('F_B_M_STCK_QTY').AsFloat := FieldByName('C_B_M_STCK_QTY').AsFloat;
                CDSet_NoQry.FieldByName('A_QTY').AsFloat := 0;
                CDSet_NoQry.FieldByName('StateFlg').Value := '추가';
            end;
            Close;
        end;
    end;

var
    sSub: string;
begin
    if (CDSet_NoQry.State = dsBrowse) then
        Exit;

    case dbgrdData.SelectedIndex of
      //0..1: begin  2002.06.20 subcd 사용하므로 0은 제외
        0..1:
            begin
                if CDSet_NoQry.FieldByName('A_MTR_SUBCD').IsNull then
                    CDSet_NoQry.FieldByName('A_MTR_SUBCD').AsString := '01';
                sSub := CDSet_NoQry.FieldByName('A_MTR_SUBCD').AsString;

                if ItemDupCheck(CDSet_NoQry) then
                begin
                    HideWait;
                    MessageBox(Self.Handle, '중복된 자료입니다.', pMsgTitle, MB_ICONWARNING);
                    Abort;
                    Exit;
                end;
                if ed_dept.Text = '' then
                begin
                    MessageBox(Self.Handle, '관리부서를 입력하십시요.',
                        pMsgTitle, MB_ICONWARNING);
                    Abort;
                    Exit;
                end;

            {if cboAcct.Text = '' then begin
               MessageBox(Self.Handle, '계정과목을 입력하십시요.', pMsgTitle,
                          MB_ICONWARNING);
               Abort;
               Exit;
             end;
            }

                if GetItemData then
                begin
                    HideWait;
                    MessageBox(Self.Handle, '약품에 해당하는 물품정보가 없습니다.',
                        pMsgTitle, MB_ICONWARNING);
                  // Abort;
                    CDSet_NoQry.Cancel;
                    Exit;
                end;
            end; { 0..1 end }
        7:
            begin
                if (CDSet_NoQry.FieldByName('StateFlg').AsString <> '추가') and
                    (CDSet_NoQry.FieldByName('StateFlg').AsString <> '삭제') then
                    CDSet_NoQry.FieldByName('StateFlg').Value := '수정';
            end; // 7 end;
    end; { case end }
end;

procedure TGE5201S1.CDSet_NoQry_backupAfterOpen(DataSet: TDataSet);
begin
    with DataSet do
    begin
        DisableControls;
        while not (EOF) do
        begin
            lstQty.Items.Add(FieldByName('A_MTR_CD').AsString +
                FieldByName('A_MTR_SUBCD').AsString + '=' +
                FieldByName('A_QTY').AsString);
            Next;
        end;

        try
            dblupOut.KeyValue := FieldByName('D_TOUT_CLS_CD').AsString;
            dblupOut.Hint := FieldByName('D_TOUT_CLS_CD').AsString;
            dblupItemClick(dblupItem);
            nLineNo := FieldByName('A_LINE_NO').AsInteger;
        except
            nLineNo := 0;
            dtpDate.Date := Date;
        end;
        First;

        btnDelete.Enabled := (RecordCount > 0);
        EnableControls;
    end;

    spdInsert.Enabled := True;
    spdEdit.Enabled := True;
    btn8204.Enabled := True;
    stxCnt.Caption := IntToStr(DataSet.RecordCount);
end;

procedure TGE5201S1.CDSet_NoQry_backupBeforeClose(DataSet: TDataSet);
begin
    btn8204.Enabled := False;
    btnDelete.Enabled := False;
    btnSave.Enabled := False;
    lstQty.Clear;
end;

procedure TGE5201S1.btnSaveClick(Sender: TObject);
var
    rv, nTot, i, k: LongInt;
    NextSEQ: string;
    sMstSave: string;
    ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO, MGT_DEPT, QTY, oldQTY, STATE_FLG,
        REAL_QTY, DMD_QTY: Variant;

    procedure CreateVariant;
    begin
        nTot := (CDSet_NoQry.RecordCount - 1);
        if nTot = -1 then
            nTot := 0;

        ASSET_CLS := VarArrayCreate([0, nTot], varOleStr);
        MTR_CD := VarArrayCreate([0, nTot], varOleStr);
        MTR_SUBCD := VarArrayCreate([0, nTot], varOleStr);
        LINE_NO := VarArrayCreate([0, nTot], varOleStr);
        MGT_DEPT := VarArrayCreate([0, nTot], varOleStr);
        QTY := VarArrayCreate([0, nTot], varOleStr);
        oldQTY := VarArrayCreate([0, nTot], varOleStr);
        STATE_FLG := VarArrayCreate([0, nTot], varOleStr);
        DMD_QTY := VarArrayCreate([0, nTot], varOleStr);
        REAL_QTY := VarArrayCreate([0, nTot], varOleStr);
    end;

begin
    spdEdit.Down := False;
   //2005-01-12
    if (CDSet_NoQry.State in [dsEdit, dsInsert]) then
        CDSet_NoQry.Post;

    if (Trim(edtSeq.Text) = '0') then
        sMstSave := 'I'
    else
        sMstSave := 'E';
    if (TBitBtn(Sender).Name = 'btnDelete') then
    begin
        Beep;
        if (MessageBox(Self.Handle,
            '등록일자에 해당하는 모든 사용량 자료를 삭제합니다.' + #13 +
            #13 + '삭제 작업을 계속할까요?',
            pMsgTitle, MB_ICONQUESTION + MB_YESNO) = idNo) then
            Exit;
        Beep;
        if (MessageBox(Self.Handle,
            '다시 한번 생각하세요!' + #13 + #13 +
            '해당일자의 사용량 자료를 모두 삭제하시겠습니까?',
            pMsgTitle, MB_ICONQUESTION + MB_YESNO) = idNo) then
            Exit;
        sMstSave := 'D';
    end;
   {
     if (dblupOut.Hint = '') then begin
         MessageBox(Self.Handle, '불출구분을 선택하세요.', pMsgTitle, mb_IconInformation);
         Exit;
     end;
   }

    ShowWait(2);
    Application.ProcessMessages;

    spdEditClick(spdEdit);

   //  CDSet_NoQry.Filtered := False;
   //  CDSet_NoQry.Filter := 'A_QTY <> 0';
   //  CDSet_NoQry.Filtered := True;
   //  CDSet_NoQry.IndexFieldNames := 'B_ACCT_CD;A_MTR_CD';

    with CDSet_NoQry do
    begin
        DisableControls;
        First;

        CreateVariant;
        i := 0;
        nTot := 0;

        while not (EOF) do
        begin
            if (sMstSave <> 'E') or (CDSet_NoQry.FieldByName('StateFlg').AsString <> '') then
            begin
                ASSET_CLS[i] := '1'; //FieldByName('A_ASSET_CLS').AsString;
                MTR_CD[i] := Trim(FieldByName('A_MTR_CD').AsString);
                MTR_SUBCD[i] := Trim(FieldByName('A_MTR_SUBCD').AsString);
                LINE_NO[i] := Trim(FieldByName('A_LINE_NO').AsString);
                MGT_DEPT[i] := Trim(FieldByName('B_MGT_DEPT').AsString);
                QTY[i] := Trim(FieldByName('A_QTY').AsString);
                DMD_QTY[i] := '0';
                REAL_QTY[i] := FloatToStr(FieldByName('C_B_M_STCK_QTY').AsFloat - FieldByName('A_QTY').AsFloat);
                oldQTY[i] := lstQty.Items.Values[FieldByName('A_MTR_CD').AsString +
                    FieldByName('A_MTR_SUBCD').AsString];

                     //        oldQTY[i] := '0';
                if (sMstSave = 'D') or (FieldByName('StateFlg').AsString = '삭제') then
                begin
                    STATE_FLG[i] := 'D';
                    Inc(nTot);
                end
                else
                    if (FieldByName('StateFlg').AsString = '추가') then
                        STATE_FLG[i] := 'I'
                    else
                        STATE_FLG[i] := 'E';

                Inc(i);
            end;
            Next;
        end;
        EnableControls;
    end;
   //  if (StrToInt(trim(stxCnt.Caption)) = nTot) then sMstSave := 'D';

    if (i <= 0) then
    begin
        HideWait;
        MessageBox(Self.Handle, '선택된 자료가 없습니다.', pMsgTitle, MB_ICONINFORMATION);
        Exit;
    end;

    NextSEQ := ge2_t_03_019(stxType.Caption, edtDept.Text, stxYear.Caption,
        Trim(edtSeq.Text), FormatDateTime('YYYY-MM-DD', dtpDate.Date),
        dblupOut.Hint, // 불출구분
        'B', // 통계
        'N',
        StrToInt(stxCnt.Caption), // 물품총갯수
        i, // 수정된 물품갯수
        s_UserId, // 수정자
        FormatDateTime('YYYY-MM-DD', Date), // 수정일
        sMstSave, ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO, MGT_DEPT,
        QTY, oldQTY, REAL_QTY, DMD_QTY, STATE_FLG);

    CDSet_NoQry.Filter := '';
    CDSet_NoQry.Filtered := False;
   {  if (strtoint(NextSeq) <= 0) then begin
      MessageBox(Self.Handle, '변경사항을 저장하지 못했습니다.', pMsgTitle, MB_ICONINFORMATION);
   //    CheckServer(Self.Handle, 'ge2_t_03', rv, pMsgTitle);
       Exit;
     end;
    }
    edtSeq.Text := NextSeq;

    // 재고재계산 로직을 이곳에 붙인다...
    // 2006-07-27
    for k := 0 to StrToInt(stxCnt.Caption) - 1 do
    begin
        if (Trim(MTR_CD[k]) <> '') and (Trim(STATE_FLG[k]) <> '') then
        begin
            nTot := SetStock_GEUSLTDT(MTR_CD[k], FormatDateTime('YYYY-MM-DD', dtpDate.Date), edtDept.Text);
            if (nTot <= 0) then
            begin
                ShowMessage('실패');
                Abort;
            end;
        end;
    end;
    HideWait;


    if (TBitBtn(Sender).Name = 'btnDelete') then
    begin
        edtSeq.Clear;
        btnDelete.Enabled := False;
        with CDSet_NoQry do
        begin
            DisableControls;
            First;
            while not (EOF) do
                Delete;
            EnableControls;
        end;
        lstQty.Clear;
    end
    else
        btnDelete.Enabled := True;

   (*
      edtSeq.Enabled  := True;
      btnSave.Enabled := False;
      with CDSet_NoQry do begin
         DisableControls;
         FlagClear(CDSet_NoQry, 'StateFlg');
         EnableControls;
      end;
   *)

    MessageBox(Self.Handle, '변경사항을 저장 완료했습니다.', pMsgTitle, MB_ICONINFORMATION);
    bbtSearchClick(bbtSearch);
end;

procedure TGE5201S1.btn8204Click(Sender: TObject);
begin
    GE8204S0 := ShowClientWindow(TGE8204S0, GE8204S0);
    GE8204S0.hCallForm := Self.Handle;
end;

procedure TGE5201S1.DS_NoQryStateChange(Sender: TObject);
begin
    with CDSet_NoQry do
        case CDSet_NoQry.State of
            dsEdit:
                if (Trim(FieldByName('StateFlg').AsString) = '') then
                    FieldByName('StateFlg').AsString := '수정';
            dsInsert:
                begin
                    Inc(nLineNo);
                    FieldByName('A_ASSET_CLS').AsString := '1';
                    FieldByName('A_LINE_NO').AsInteger := nLineNo;
                    FieldByName('StateFlg').AsString := '추가';
                end;
        else
            Exit;
        end;

   //   edtSeq.Enabled  := False;
    btnSave.Enabled := True;
end;

procedure TGE5201S1.spdInsertClick(Sender: TObject);
begin
    if (MessageBox(Self.Handle, '물품을 조회하는데 시간이 걸릴수도 있습니다.'#13 +
        '작업을 계속할까요?.', pMsgTitle, mb_IconQuestion + mb_YesNo) = idNo) then
        Exit;

    if (CDSet_NoQry.State in [dsEdit, dsInsert]) then
        CDSet_NoQry.Cancel;

    ShowWait(10);
    Application.ProcessMessages;
   {
      with EP3.SelectRPC.Params do begin
         ParamByName('DTE').Value         := FormatDateTime('YYYY-MM-DD', dtpDate.Date);
         ParamByName('DRUG_CLS').Value    := dblupItem.Hint;
         ParamByName('USE_DEPT_CD').Value := edtDept.Text;
      end;
    }
    with CDSet3 do
    begin
        Open;
        while not (EOF) do
        begin
            if ItemDupCheck(CDSet3) then
            begin
                Next;
                Continue;
            end;

            CDSet_NoQry.Insert;
            CDSet_NoQry.FieldByName('A_ASSET_CLS').AsString := FieldByName('A_ASSET_CLS').AsString;
            CDSet_NoQry.FieldByName('A_MTR_CD').AsString := FieldByName('A_MTR_CD').AsString;
            CDSet_NoQry.FieldByName('A_MTR_SUBCD').AsString := FieldByName('A_MTR_SUBCD').AsString;
            CDSet_NoQry.FieldByName('A_QTY').AsFloat := 0;
            CDSet_NoQry.FieldByName('B_MTR_NM_KOR').AsString := FieldByName('A_MTR_NM_KOR').AsString;
            CDSet_NoQry.FieldByName('B_SZ').AsString := FieldByName('A_SZ').AsString;
            CDSet_NoQry.FieldByName('B_UNT').AsString := FieldByName('A_UNT').AsString;
            CDSet_NoQry.FieldByName('B_MGT_DEPT').AsString := FieldByName('A_MGT_DEPT').AsString;
            CDSet_NoQry.FieldByName('B_DRUG_CLS').AsString := dblupItem.Hint;
            CDSet_NoQry.FieldByName('C_B_M_STCK_QTY').AsFloat := FieldByName('C_B_M_STCK_QTY').AsFloat;
            CDSet_NoQry.FieldByName('F_B_M_STCK_QTY').AsFloat := FieldByName('D_B_M_STCK_QTY').AsFloat;
            CDSet_NoQry.Post;
            if (CDSet_NoQry.State = dsInsert) then
            begin
                HideWait;
                Close;
                MessageBox(Self.Handle, '틀린 물품코드가 있습니다.', pMsgTitle, mb_IconInformation);
                Exit;
            end;
            Next;
        end;
        Close;
    end;

    HideWait;
    MessageBox(Self.Handle, '모든 자료를 찾았습니다.', pMsgTitle, mb_IconInformation);
end;

procedure TGE5201S1.DBNavigator1BeforeAction(Sender: TObject;
    Button: TNavigateBtn);
begin
    with CDSet_NoQry do
        case Button of
            nbDelete:
                if (FieldByName('StateFlg').AsString <> '추가') then
                begin
                    Edit;
                    FieldByName('StateFlg').AsString := '삭제';
                    Post;
                    Abort;
                end;
            nbRefresh:
                begin
                    if (FieldByName('StateFlg').AsString = '삭제') then
                    begin
                        Edit;
                        FieldByName('StateFlg').AsString := '';
                        Post;
                    end;
                    Abort;
                end;
        end;
end;

procedure TGE5201S1.CDSet_NoQry_backupAfterPost(DataSet: TDataSet);
begin
    stxCnt.Caption := IntToStr(DataSet.RecordCount);
end;

procedure TGE5201S1.dtpDateChange(Sender: TObject);
begin
    stxYear.Caption := FormatDateTime('YYYY', dtpDate.Date);
end;

procedure TGE5201S1.edtSeqExit(Sender: TObject);
begin
   {   if IsDigit(edtSeq.Text) then begin
         edtSeq.Text := '0';
         Exit;
       end;
   }
end;

procedure TGE5201S1.dblupItemClick(Sender: TObject);
begin
    with TDBLookupComboBox(Sender) do
        Hint := ListSource.DataSet.FieldByName(KeyField).AsString;
end;

procedure TGE5201S1.DS_NoQryDataChange(Sender: TObject; Field: TField);
var
    bTF: Boolean;
begin
    bTF := not ((CDSet_NoQry.FieldByName('A_MTR_CD').AsString = '') or
        (CDSet_NoQry.FieldByName('StateFlg').AsString = '추가'));
    dbgrdData.Columns[0].ReadOnly := bTF;
    dbgrdData.Columns[1].ReadOnly := bTF;
end;

procedure TGE5201S1.FormKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if (ActiveControl is TDBGrid) then
        Exit;
    if (Key = vk_Return) then
        SelectNext(ActiveControl, True, True);
end;

procedure TGE5201S1.CDSet_NoQry_backupBeforePost(DataSet: TDataSet);
begin
    with DataSet do
    begin
        if (FieldByName('B_MTR_NM_KOR').AsString = '') then
        begin
            MessageBox(Self.Handle, '물품코드를 정확히 입력하세요.', pMsgTitle, mb_IconInformation);
            Abort;
            Exit;
        end;
        if (FieldByName('A_QTY').AsFloat > 9999999999) then
        begin
            MessageBox(Self.Handle, '사용량이 너무 큽니다.', pMsgTitle, mb_IconInformation);
            Abort;
        end;
    end;
end;

procedure TGE5201S1.dbgrdDataKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    case Key of
        vk_Return:
            begin
                PostMessage(dbgrdData.Handle, wm_KeyDown, vk_Tab, 0);
                Key := 0;
            end;
        vk_Down:
            if (CDSet_NoQry.State = dsInsert) then
                Key := 0;
    end;
end;

procedure TGE5201S1.edtUserExit(Sender: TObject);
begin
    if (edtDept.Text = 'EAFA') or (edtDept.Text = 'EAFE') or
        (edtDept.Text = 'EAFM') or (edtDept.Text = 'EAFF') or
        (edtDept.Text = 'EAFT') or (edtDept.Text = 'EAFV') or
        (edtDept.Text = 'EAFZ') or (edtDept.Text = 'EAFS') then
        Close;

    stxDept.Caption := GetDeptNm(edtUser.Text);
    if (stxDept.Caption = '') then
    begin
        MessageBox(Self.Handle, '틀린 부서코드입니다.', pMsgTitle, mb_IconInformation);
        edtUser.SetFocus;
    end;
end;

procedure TGE5201S1.dbgrdDataEnter(Sender: TObject);
begin
    if nNewFlag = 1 then
    begin // 새로운 등록번호 생성시
        edtSeq.Enabled := True;
        edtSeq.Text := '0';
    end;
    if CDSet_NoQry.Active then
        Exit;
    bbtSearchClick(bbtSearch);
end;

procedure TGE5201S1.CDSet_NoQry_backupAfterDelete(DataSet: TDataSet);
var
    nTot: Integer;
begin
    nTot := StrToInt(stxCnt.Caption);
    Dec(nTot);
    stxCnt.Caption := IntToStr(nTot);
end;

procedure TGE5201S1.CDSet_NoQry_backupBeforeCancel(DataSet: TDataSet);
begin
    if (DataSet.State = dsInsert) then
        Dec(nLineNo);
end;

procedure TGE5201S1.cboAcctChange(Sender: TObject);
begin
    if (cboAcct.Text <> '') then
        stxAcct.Caption := Memo1.Lines.Strings[cboAcct.Items.IndexOf(cboAcct.Text)];
end;

{procedure TGE5201S1.cboDeptChange(Sender: TObject);
begin
   Memo1.Lines.Clear;
   stxTact.Caption := GetDeptNm(cboDept.Text);
   with DM3, EPAcctNM.SelectRPC.Params, CDAcctNM do begin
      ParamByName('I_MGT_DEPT_CD').Value := cboDept.Text; // 관리부서
      ParamByName('I_ASSET_CLS').Value := '1'; // 자산구분
      Open;
      cboAcct.Clear;
      stxAcct.Caption := '';
      while not(EOF) do begin
         cboAcct.Items.Add(FieldByName('A_ACCT_CD').AsString);
         Memo1.Lines.Add(FieldByName('B_ACCT_NM').AsString);
         Next;
      end;
      Close;
   end;

    // 관리부서에 따른 물품분류을 조회한다.
    with DM3, CDSet_FrctCls do
    begin
      combx_MtrFrctCls.Items.Clear;
      Active := False;
      EP_FrctCls.SelectRPC.Params.ParamByName('I_MGT_DEPT').value := cboDept.Text;
      Active := True;
      if RecordCount <= 0 then exit;
      First;
      while not EOF do
      begin
        combx_MtrFrctCls.Items.Add(FieldByName('MTR_FRCT_CLS').AsString);
        Next;
      end;
    end;

end;}

{procedure TGE5201S1.combx_MtrFrctClsChange(Sender: TObject);
begin
  if combx_MtrFrctCls.Text = '' then exit;
  with DM3 do
  begin
    CDSet_FrcClsNm.Active := False;
    EP_FrcClsNm.SelectRPC.Params.ParamByName('I_MTR_FRCT_CLS').Value := combx_MtrFrctCls.Text;
    CDSet_FrcClsNm.Active := True;
    stx_MtrFrcCls.Caption := CDSet_FrcClsNm.FieldByName('MTR_FRCT_NM').AsString;
  end;

end;}

procedure TGE5201S1.edtSeqKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = Vk_Return then
        bbtSearchClick(Sender);
end;

procedure TGE5201S1.edtUserChange(Sender: TObject);
begin
    edtDept.Text := edtUser.Text;
end;

procedure TGE5201S1.DBLookupComboBox1Click(Sender: TObject);
begin
    ed_dept.Text := DBLookupComboBox1.KeyValue;
end;

procedure TGE5201S1.ed_deptKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key <> Vk_Return then
        Exit;

    ed_deptExit(Sender);

end;

procedure TGE5201S1.BtnNewClick(Sender: TObject);
begin
    if Trim(edtUser.Text) = '' then
    begin
        ShowMessage('사용부서를 입력하세요');
        edtUser.SetFocus;
        Exit;
    end;

    if Trim(ed_dept.Text) = '' then
    begin
        ShowMessage('관리부서를 입력하세요');
        ed_dept.SetFocus;
        Exit;
    end;

    nNewFlag := 0;
    with CDSet_CHK do
    begin
        Close;
        with SQL do
        begin
            Clear;
            ADD('select	                                     ');
            ADD('	   A.LINE_NO      A_LINE_NO,                       ');
            ADD('	   A.ASSET_CLS    A_ASSET_CLS,                      ');
            ADD('	   A.MTR_CD       A_MTR_CD,                         ');
            ADD('	   A.MTR_SUBCD    A_MTR_SUBCD,                      ');
            ADD('	   A.QTY          A_QTY,                      ');
            ADD('	   B.MTR_NM_KOR   B_MTR_NM_KOR,                     ');
            ADD('	   B.SZ           B_SZ,                             ');
            ADD('	   B.UNT          B_UNT,                            ');
            ADD('	   B.MGT_DEPT     B_MGT_DEPT,                       ');
            ADD('	   B.DRUG_CLS     B_DRUG_CLS,                       ');
            ADD('	   B.ACCT_CD      B_ACCT_CD,                        ');
            ADD('	   B.MTR_FRCT_CLS B_MTR_FRCT_CLS,                   ');
            ADD('	   F.B_M_STCK_QTY F_B_M_STCK_QTY,             ');
            ADD('	   C.B_M_STCK_QTY C_B_M_STCK_QTY,             ');
            ADD('	   D.TOUT_DTE     D_TOUT_DTE,                       ');
            ADD('	   D.TOUT_CLS_CD  D_TOUT_CLS_CD,                    ');
            ADD('	   ''    ''			StateFlg,                      ');
            ADD('	   convert(char, D.SEQ)  D_SEQ                             ');
            ADD(' from                                                                 ');
            ADD('	GEUSDODT A, GEMTCDIT B, GEUSDOCT D, GEUSDLDT C, GEUSDLDT F   ');
            ADD(' where                                                                ');
            ADD('	B.ASSET_CLS    = A.ASSET_CLS                                 ');
            ADD('    and	B.MTR_CD       = A.MTR_CD                                    ');
            ADD('    and	B.MTR_SUBCD    = A.MTR_SUBCD                                 ');
            ADD('    and B.BUY_REQ_YN = ''Y''                                           ');
            if trim(cboAcct.Text) <> '' then
                ADD('    and B.ACCT_CD = ''' + cboAcct.Text + '''		                    ');
            ADD('    and B.ACCT_CD in (select ACCT_CD                                 ');
            ADD('	  	 	 from GEMGTACT                               ');
            ADD('	  	 where MGT_DEPT_CD = ''' + DBLookupComboBox1.KeyValue + ''')                 ');
            ADD('    and	D.TOUT_CLS     = A.TOUT_CLS                                  ');
            ADD('    and	D.DEPT_CD      = A.DEPT_CD                                   ');
            ADD('    and	D.YR           = A.YR                                        ');
            ADD('    and	D.SEQ          = A.SEQ                                       ');
               //2005-01-15         ADD('    and	C.MANA_DEPT_CD = B.MGT_DEPT                                  ');
            ADD('    and	C.USE_DEPT_CD  = A.DEPT_CD                                   ');
            ADD('    and	C.ASSET_CLS    = A.ASSET_CLS                                 ');
            ADD('    and	C.MTR_CD       = A.MTR_CD                                    ');
            ADD('    and	C.MTR_SUBCD    = A.MTR_SUBCD                                 ');
            ADD('    and	C.DTE          =                                             ');
            ADD('		(select	max(E.DTE)                                   ');
            ADD('		 from	GEUSDLDT E                                   ');
            ADD('		 where                                               ');
            ADD('		 	E.USE_DEPT_CD  = A.DEPT_CD                   ');
               //2005-01-15         ADD('		    and E.MANA_DEPT_CD = B.MGT_DEPT                  ');
            ADD('		    and E.ASSET_CLS    = A.ASSET_CLS                 ');
            ADD('		    and E.MTR_CD       = A.MTR_CD                    ');
            ADD('		    and E.MTR_SUBCD    = A.MTR_SUBCD                 ');
            ADD('		    and E.DTE          <= D.TOUT_DTE                 ');
            ADD('		)                                                    ');
               //2005-01-15         ADD('    and	F.MANA_DEPT_CD = B.MGT_DEPT                                  ');
            ADD('    and	F.USE_DEPT_CD  = A.DEPT_CD                                   ');
            ADD('    and	F.ASSET_CLS    = A.ASSET_CLS                                 ');
            ADD('    and	F.MTR_CD       = A.MTR_CD                                    ');
            ADD('    and	F.MTR_SUBCD    = A.MTR_SUBCD                                 ');
            ADD('    and	F.DTE          =                                             ');
            ADD('		(select	max(EE.DTE)                                  ');
            ADD('		 from	GEUSDLDT EE                                  ');
            ADD('		 where                                               ');
            ADD('		 	EE.USE_DEPT_CD  = A.DEPT_CD                  ');
               //2005-01-15         ADD('		    and EE.MANA_DEPT_CD = B.MGT_DEPT                 ');
            ADD('		    and EE.ASSET_CLS    = A.ASSET_CLS                ');
            ADD('		    and EE.MTR_CD       = A.MTR_CD                   ');
            ADD('		    and EE.MTR_SUBCD    = A.MTR_SUBCD                ');
            ADD('		    and EE.DTE          < D.TOUT_DTE                 ');
            ADD('		)                                                    ');
               //         ADD('#    and D.BACK_YN      like $BACK_YN                                ');
            ADD('    and	A.TOUT_CLS     = ''B''                                   ');
            ADD('    and A.DEPT_CD      = ''' + edtUser.Text + '''                                    ');
            ADD('    and D.TOUT_DTE     = ''' + FormatDateTime('yyyy-mm-dd', dtpDate.Date) + '''                                   ');
               //ParamByName('BACK_YN').Value      := 'B'; {B : 통계}
      {         ParamByName('I_ACCT_CD').Value      := cboAcct.Text;
               ParamByName('I_MGT_DEPT_CD').Value  := DBLookupComboBox1.KeyValue;
               ParamByName('TOUT_CLS').Value       := 'B'; //'D'
               ParamByName('DEPT_CD').Value        := edtUser.Text;
               ParamByName('TOUT_DTE').Value       := DateToStr(dtpDate.Date);}
        end;
        Open;
        if RecordCount < 1 then
        begin
               //        CDSet_NoQry.Active := False;
               //        CDSet_NoQry.Active := True;
               //        CDSet_NoQry.Edit;
               //        CDSet_NoQry.ClearFields;
            edtSeq.Text := '0';
            CDSet_NoQry.edit;
            CDSet_NoQry.Insert;
            dbgrdData.EditorMode := True;
            dbgrdData.SelectedIndex := 0;
            dbgrdData.SetFocus;
            nNewFlag := 1; //새로운 번호를 생성한다는 의미
        end
        else
        begin
            MessageBox(Self.Handle, '해당 등록일자에 자료가 있습니다. ' + #13 + '조회버튼을 누르세요', pMsgTitle, mb_IconInformation);
        end;
    end;

end;

procedure TGE5201S1.ed_deptExit(Sender: TObject);
begin
    if DBLookupComboBox1.KeyValue = ed_dept.Text then
        Exit;

    DBLookupComboBox1.KeyValue := ed_dept.Text;
    Memo1.Lines.Clear;
    with DM3, CDAcctNM do
    begin
        CDAcctNM.Parameters.ParamByName('I_MGT_DEPT_CD').Value := ed_dept.Text; // 관리부서
        CDAcctNM.Parameters.ParamByName('I_ASSET_CLS').Value := '1'; // 자산구분
        Open;
        cboAcct.Clear;
        stxAcct.Caption := '';
        while not (EOF) do
        begin
            cboAcct.Items.Add(FieldByName('ACCT_CD').AsString);
            Memo1.Lines.Add(FieldByName('ACCT_NM').AsString);
            Next;
        end;
        Close;
    end;
end;

end.

