{==============================================================================
   화일이름 : GE5104T0.PAS
   작 성 일 : 1998년 11월 30일
   화일설명 : 구매/재고 등록관리 사용부서 잉여반납이나 반납 불출관리
              잉여약이나 반납 약품을 관리부서나 사용부서로 약품을 반납하는 화면이다.
             *. 잉여의 경우 해당 부서에서 등록하면 입고가 c로 잡히고 불출이 다시 c로
                된 후 자산관리부서에서 불출에 대한 입고 가 됨.
                사용부서 반납입고(잉여입고), 반납불출(사용-> 분임), 입고(분임-> 사용)
                분임 자산은 입고, 불출이 됨.
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE5104T0;

interface

uses
    Windows,
    Messages,
    SysUtils,
    Classes,
    Graphics,
    Controls,
    Forms,
    dialogs,
    StdCtrls,
    Buttons,
    Spin,
    ComCtrls,
    Grids,
    DBGrids,
    ExtCtrls,
    Db,
    DBCtrls,
    ADODB,
    Variants;

type
    TGE5104S0 = class(TForm)
        Panel7: TPanel;
        Label1: TLabel;
        Panel1: TPanel;
        Label7: TLabel;
        Label8: TLabel;
        Label9: TLabel;
        Label2: TLabel;
        Label3: TLabel;
        Label4: TLabel;
        dtpDay: TDateTimePicker;
        stxCnt: TStaticText;
        Label5: TLabel;
        cboBack: TComboBox;
        Label10: TLabel;
        btn8204: TBitBtn;
        edtSeq: TEdit;
        btnClose: TBitBtn;
        btnSave: TBitBtn;
        btnInsert: TBitBtn;
        btnDelete: TBitBtn;
        stxType: TStaticText;
        stxRece: TStaticText;
        stxDept: TStaticText;
        edtDept: TEdit;
        edtRece: TEdit;
        stxYear: TStaticText;
        btnSearch: TBitBtn;
        lstQty: TListBox;
        ds1: TDataSource;
        Label6: TLabel;
        stxMony: TStaticText;
        Splitter1: TSplitter;
        Panel2: TPanel;
        Label11: TLabel;
        Label12: TLabel;
        spdMarge: TSpeedButton;
        dtpFrom: TDateTimePicker;
        dtpTo: TDateTimePicker;
        Panel3: TPanel;
        DBGrid1: TDBGrid;
        Panel4: TPanel;
        DBNavigator1: TDBNavigator;
        grdData: TDBGrid;
        btnEM: TBitBtn;
        ds6: TDataSource;
        edtSub: TEdit;
        lstBack: TListBox;
        btnPreview1: TBitBtn;
        LabMessage: TLabel;
        combx_ReceDept: TComboBox;
        combx_ReceDeptnm: TComboBox;
        CDSet1: TADOQuery;
        CDSet1TOUT_CLS: TStringField;
        CDSet1DEPT_CD: TStringField;
        CDSet1YR: TStringField;
        CDSet1SEQ: TIntegerField;
        CDSet1RECE_DEPT_CD: TStringField;
        CDSet1SUB_DOC_NO: TStringField;
        CDSet1TOUT_DTE: TStringField;
        CDSet1BACK_RSN: TStringField;
        CDSet1BACK_YN: TStringField;
        CDSet1MTR_CNT: TIntegerField;
        CDSet1LINE_NO: TIntegerField;
        CDSet1ASSET_CLS: TStringField;
        CDSet1MTR_CD: TStringField;
        CDSet1MTR_SUBCD: TStringField;
        CDSet1QTY: TBCDField;
        CDSet1MTR_NM_KOR: TStringField;
        CDSet1SZ: TStringField;
        CDSet1MGT_DEPT: TStringField;
        CDSet1UNT: TStringField;
        CDSet1AVE_PRC: TFloatField;
        CDSet1MONY: TFloatField;
        CDSet1StateFlg: TStringField;
        CDSet4: TADOQuery;
        CDSet3: TADOQuery;
        CDSet2: TADOQuery;
        CDSet6: TADOQuery;
        CDCloned: TADOQuery;
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure btn8204Click(Sender: TObject);
        procedure btnCloseClick(Sender: TObject);
        procedure FormCreate(Sender: TObject);
        procedure edtReceExit(Sender: TObject);
        procedure FormKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure btnSearchClick(Sender: TObject);
        procedure grdDataEnter(Sender: TObject);
        procedure grdDataKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure grdDataColExit(Sender: TObject);
        procedure btnInsertClick(Sender: TObject);
        procedure DBNavigator1BeforeAction(Sender: TObject;
            Button: TNavigateBtn);
        procedure ds1StateChange(Sender: TObject);
        procedure btnSaveClick(Sender: TObject);
        procedure dtpDayChange(Sender: TObject);
        procedure edtSeqExit(Sender: TObject);
        procedure ds1DataChange(Sender: TObject; Field: TField);
        procedure spdMargeClick(Sender: TObject);
        procedure ds6DataChange(Sender: TObject; Field: TField);
        procedure btnEMClick(Sender: TObject);
        procedure edtDeptKeyPress(Sender: TObject; var Key: Char);
        procedure edtDeptChange(Sender: TObject);
        procedure edtDeptExit(Sender: TObject);
        procedure FormActivate(Sender: TObject);
        procedure btnPreview1Click(Sender: TObject);
        procedure combx_ReceDeptnmClick(Sender: TObject);
        procedure combx_ReceDeptChange(Sender: TObject);
        procedure combx_ReceDeptClick(Sender: TObject);
        procedure combx_ReceDeptExit(Sender: TObject);
        procedure combx_ReceDeptKeyPress(Sender: TObject; var Key: Char);
        procedure ADOQuery5AfterClose(DataSet: TDataSet);
        procedure ADOQuery5AfterOpen(DataSet: TDataSet);
        procedure CDSet1AfterClose(DataSet: TDataSet);
        procedure CDSet1AfterOpen(DataSet: TDataSet);
        procedure CDSet1AfterPost(DataSet: TDataSet);
        procedure CDSet1BeforeInsert(DataSet: TDataSet);
        procedure CDSet1BeforePost(DataSet: TDataSet);
        procedure CDSet1AfterEdit(DataSet: TDataSet);
        procedure CDSet1NewRecord(DataSet: TDataSet);
    private
          { Private declarations }
        pMsgTitle: PChar;
        iRecNumber, iTotCnt: Integer;
        cTotMony: Currency;
        procedure SetSelectSQL;
        procedure SelectEM(sDept, sSeq: string);
        procedure SumQtyMony(DataSet: TADOQuery);
    public
          { Public declarations }
    end;

var
    GE5104S0: TGE5104S0;

implementation

uses
    GEFunc,
    DBT0,
    GE8204T0,
    ge2_t_11_c,
    DBT1,
    GegValue,
    GE5104B0,
    DBT9,
    GEWait;

const
     //CDSet의 쿼리 종류구분하기 위하여
    EP7 = 7; (*병동불출물품명세 테이블을 조회한다.(병동)*)
    EP1 = 1; (*사용부서불출물품명세 테이블*)
    EP5 = 5; (*사용부서불출물품명세 테이블을 조회한다.(병동)*)
{$R *.DFM}

procedure TGE5104S0.SetSelectSQL;
begin
    with CDSet1 do
    begin
        SQL.Clear;
        case Tag of
            EP1:
                begin
                         (*사용부서불출물품명세 테이블*)
                    SQL.Text := ' SELECT                                              '
                        + '         A.TOUT_CLS                    TOUT_CLS    , '
                        + '         A.DEPT_CD                     DEPT_CD     , '
                        + '         A.YR                          YR          , '
                        + '         A.SEQ                         SEQ         , '
                        + '         A.RECE_DEPT_CD                RECE_DEPT_CD, '
                        + '         substring(A.SUB_DOC_NO,11,5)  SUB_DOC_NO  , '
                        + '         A.TOUT_DTE                    TOUT_DTE    , '
                        + '         A.BACK_RSN                    BACK_RSN    , '
                        + '         A.BACK_YN                     BACK_YN     , '
                        + '         A.MTR_CNT                     MTR_CNT     , '
                        + '         B.LINE_NO                     LINE_NO     , '
                        + '         B.ASSET_CLS                   ASSET_CLS   , '
                        + '         B.MTR_CD                      MTR_CD      , '
                        + '         B.MTR_SUBCD                   MTR_SUBCD   , '
                        + '         B.QTY                         QTY         , '
                        + '         C.MTR_NM_KOR                  MTR_NM_KOR  , '
                        + '         C.SZ                          SZ          , '
                        + '         C.MGT_DEPT                    MGT_DEPT    , '
                        + '         D.UNT                         UNT         , '
                        + '         convert(float,0)              AVE_PRC     , '
                        + '         convert(float,0)              MONY        , '
                        + '         convert(varchar,'''')         StateFlg      '
                        + ' FROM    GEUSDSTT D                                  '
                        + '        ,GEMTCDIT C                                  '
                        + '        ,GEUSDODT B                                  '
                        + '        ,GEUSDOCT A                                  '
                        + ' WHERE   A.TOUT_CLS       = :I_TOUT_CLS              '
                        + ' AND     A.DEPT_CD        = :I_DEPT_CD               '
                        + ' AND     A.YR             = :I_YR                    '
                        + ' AND     A.SEQ            = convert(int,:I_SEQ )     '
                        + ' AND     B.TOUT_CLS       = A.TOUT_CLS               '
                        + ' AND     B.DEPT_CD        = A.DEPT_CD                '
                        + ' AND     B.YR             = A.YR                     '
                        + ' AND     B.SEQ            = A.SEQ                    '
                        + ' AND     C.ASSET_CLS      = B.ASSET_CLS              '
                        + ' AND     C.MTR_CD         = B.MTR_CD                 '
                        + ' AND     C.MTR_SUBCD      = B.MTR_SUBCD              '
                        + ' AND     D.USE_DEPT_CD    = A.DEPT_CD                '
                              //2005-01-15                        + ' AND     D.MANA_DEPT_CD   = C.MGT_DEPT               '
                    + ' AND     D.ASSET_CLS      = B.ASSET_CLS              '
                        + ' AND     D.MTR_CD         = B.MTR_CD                 '
                        + ' AND     D.MTR_SUBCD      = B.MTR_SUBCD              ';
                    Exit;
                end;
            EP5:
                begin
                         (*사용부서불출물품명세 테이블을 조회한다.(병동)*)
                    SQL.Text := ' SELECT  A.TOUT_CLS          TOUT_CLS     , '
                        + '         A.DEPT_CD           DEPT_CD      , '
                        + '         A.YR                YR           , '
                        + '         A.SEQ               SEQ          , '
                        + '         A.RECE_DEPT_CD      RECE_DEPT_CD , '
                        + '         A.SUB_DOC_NO        SUB_DOC_NO   , '
                        + '         A.TOUT_DTE          TOUT_DTE     , '
                        + '         A.BACK_RSN          BACK_RSN     , '
                        + '         A.BACK_YN           BACK_YN      , '
                        + '         A.MTR_CNT           MTR_CNT      , '
                        + '         B.LINE_NO           LINE_NO      , '
                        + '         B.ASSET_CLS         ASSET_CLS    , '
                        + '         B.MTR_CD            MTR_CD       , '
                        + '         B.MTR_SUBCD         MTR_SUBCD    , '
                        + '         B.QTY               QTY          , '
                        + '         C.MTR_NM_KOR        MTR_NM_KOR   , '
                        + '         C.SZ                SZ           , '
                        + '         C.MGT_DEPT          MGT_DEPT     , '
                        + '         D.UNT               UNT          , '
                        + '         convert(float, 0)   AVE_PRC      , '
                        + '         convert(float, 0)   MONY         , '
                        + '         convert(varchar,'''') StateFlg     '
                        + ' FROM    GEUSDSTT D                         '
                        + '        ,GEMTCDIT C                         '
                        + '        ,GEUSDODT B                         '
                        + '        ,GEUSDOCT A                         '
                        + ' WHERE   A.TOUT_CLS      = :I_TOUT_CLS      '
                        + ' AND     A.DEPT_CD    LIKE :I_DEPT_CD       '
                        + ' AND     A.YR            = :I_YR            '
                        + ' AND     A.SEQ           = convert(int,:I_SEQ ) '
                        + ' AND     B.TOUT_CLS      = A.TOUT_CLS       '
                        + ' AND     B.DEPT_CD       = A.DEPT_CD        '
                        + ' AND     B.YR            = A.YR             '
                        + ' AND     B.SEQ           = A.SEQ            '
                        + ' AND     C.ASSET_CLS     = B.ASSET_CLS      '
                        + ' AND     C.MTR_CD        = B.MTR_CD         '
                        + ' AND     C.MTR_SUBCD     = B.MTR_SUBCD      '
                        + ' AND     D.USE_DEPT_CD   = A.RECE_DEPT_CD   '
                              //2005-01-15                        + ' AND     D.MANA_DEPT_CD  = C.MGT_DEPT       '
                    + ' AND     D.ASSET_CLS     = B.ASSET_CLS      '
                        + ' AND     D.MTR_CD        = B.MTR_CD         '
                        + ' AND     D.MTR_SUBCD     = B.MTR_SUBCD      ';
                    Exit;
                end;
            EP7:
                begin
                         (*병동불출물품명세 테이블을 조회한다.(병동)*)
                    SQL.Text := ' select                                                   '
                        + '       convert(varchar,'''')   TOUT_CLS,                  '
                        + '       convert(varchar,'''')   DEPT_CD,                   '
                        + '       convert(varchar,'''')   YR,                        '
                        + '       convert(int,0)          SEQ,                       '
                        + '       convert(varchar,'''')   RECE_DEPT_CD,              '
                        + '       convert(varchar,'''')   SUB_DOC_NO,                '
                        + '       convert(varchar,'''')   TOUT_DTE,                  '
                        + '       convert(varchar,'''')   BACK_RSN,                  '
                        + '       convert(varchar,'''')   BACK_YN,                   '
                        + '       convert(int  , 0)       MTR_CNT,                   '
                        + '       convert(int,0)          LINE_NO,                   ' //2004-07-26 convert(float,0) -> convert(int,0)
                        + '       AA.ASSET_CLS            ASSET_CLS,                 '
                        + '       AA.MTR_CD               MTR_CD,                    '
                        + '       AA.MTR_SUBCD            MTR_SUBCD,                 '
                        + '       AA.sumQTY               QTY,                       '
                        + '       AA.MTR_NM_KOR           MTR_NM_KOR,                '
                        + '       AA.SZ                   SZ,                        '
                        + '       AA.MGT_DEPT             MGT_DEPT,                  '
                        + '       AA.UNT                  UNT,                       '
                        + '       AA.AVE_PRC              AVE_PRC,                   '
                        + '       AA.mulMONY              MONY,                      '
                        + '       ''추가''                StateFlg                   '
                        + '  from                                                    '
                        + '   (select B.ASSET_CLS             ASSET_CLS,             '
                        + '           B.MTR_CD                MTR_CD,                '
                        + '           B.MTR_SUBCD             MTR_SUBCD,             '
                        + '           sum(B.QTY)              sumQTY,                '
                        + '           C.MTR_NM_KOR            MTR_NM_KOR,            '
                        + '           C.SZ                    SZ,                    '
                        + '           C.MGT_DEPT              MGT_DEPT,              '
                        + '           D.UNT                   UNT,                   '
                        + '           E.AVE_PRC               AVE_PRC,               '
                        + '           sum(isnull((B.QTY * E.AVE_PRC), 0)) mulMONY    '
                        + '     from  GEMAVPRT E, GEUSDSTT D, GEMTCDIT C,            '
                        + '           GEUSDODT B, GEUSDOCT A                         '
                        + '     where                                                '
                        + '            A.TOUT_CLS     = :I_TOUT_CLS                  '
                        + '       and  A.DEPT_CD      like :I_DEPT_CD                '
                        + '       and  A.YR           = :I_YR                        '
                        + '       and  A.SEQ          =                              '
                        + '           (case :I_SEQ when ''%'' then A.SEQ             '
                        + '                        else convert(int, :I_SEQ2)        '
                        + '             end)                                         '
                        + '       and  A.BACK_YN      = ''N''                        '
                        + '       and  A.RECE_DEPT_CD =:I_RECE_DEPT_CD               '
                        + '       and  A.TOUT_DTE between :I_DTE_F and :I_DTE_T      '
                        + '       and  B.TOUT_CLS     = A.TOUT_CLS                   '
                        + '       and  B.DEPT_CD      = A.DEPT_CD                    '
                        + '       and  B.YR           = A.YR                         '
                        + '       and  B.SEQ          = A.SEQ                        '
                        + '       and  C.ASSET_CLS    = B.ASSET_CLS                  '
                        + '       and  C.MTR_CD       = B.MTR_CD                     '
                        + '       and  C.MTR_SUBCD    = B.MTR_SUBCD                  '
                        + '       and  D.USE_DEPT_CD  = A.RECE_DEPT_CD               '
                              //2005-01-15                         + '       and  D.MANA_DEPT_CD = C.MGT_DEPT                   '
                    + '       and  D.ASSET_CLS    = B.ASSET_CLS                  '
                        + '       and  D.MTR_CD       = B.MTR_CD                     '
                        + '       and  D.MTR_SUBCD    = B.MTR_SUBCD                  '
                        + '       and  E.ASSET_CLS    = B.ASSET_CLS                  '
                        + '       and  E.MTR_CD       = B.MTR_CD                     '
                        + '       and  E.MTR_SUBCD    = B.MTR_SUBCD                  '
                        + '       and  E.OCC_DTE      =                              '
                        + '                 (select max(EE.OCC_DTE)                  '
                        + '                  from GEMAVPRT EE                        '
                        + '                  where  EE.ASSET_CLS    = B.ASSET_CLS    '
                        + '                    and  EE.MTR_CD       = B.MTR_CD       '
                        + '                    and  EE.MTR_SUBCD    = B.MTR_SUBCD    '
                        + '                    and  EE.OCC_DTE      <= A.TOUT_DTE    '
                        + '                 )                                        '
                        + '     group by                                             '
                        + '        B.ASSET_CLS, B.MTR_CD, B.MTR_SUBCD, C.MTR_NM_KOR, '
                        + '        C.SZ, C.MGT_DEPT, D.UNT, E.AVE_PRC                '
                        + '    ) AA                                                  ';
                    Exit;
                end;
        else
            Exit;
        end;
    end;

end;

procedure TGE5104S0.FormCreate(Sender: TObject);
var
    bEM: Boolean;
begin
    ShowWait(1);
    Application.ProcessMessages;

    edtDept.Text := s_DeptCD;
    stxDept.Caption := s_DeptNM;
    bEM := CheckEM(edtDept.Text); // 0:병동
    edtDept.Tag := Ord(bEM);
    Panel2.Visible := bEM;

    stxYear.Caption := FormatDateTime('YYYY', Date);

    dtpDay.Date := Date;
    dtpFrom.Date := Date;
    dtpTo.Date := Date;

     {  dtpDay.MinDate  := EndDay(edtDept.Text, FormatDateTime('YYYY-MM-DD', Date));
       dtpFrom.MinDate := dtpDay.MinDate;
                     dtpTo.MinDate   := dtpDay.MinDate;}//2003.09.26 kds

    with DM0.CDS164 do
    begin
        Parameters.ParamByName('I_CODEGUBN').Value := '164';
        Open;
        while not (EOF) do
        begin
            cboBack.Items.Add(FieldByName('CODNAME').AsString);
            lstBack.Items.Add(FieldByName('CCD').AsString);
            Next;
        end;
        Close;
    end;
    cboBack.ItemIndex := 0;

    pMsgTitle := StrAlloc(256);
    StrPCopy(pMsgTitle, '반납불출관리');

    with DM1.CDSet_Dept do
    begin
        Open;
        First;
        while not EOF do
        begin
            combx_ReceDept.Items.Add(FieldbyName('DEPT_CD').AsString); // 청구부서
            combx_ReceDeptnm.Items.Add(FieldbyName('DEPT_NM').AsString); // 관리부서코드
            Next;
        end;
    end;

     {
     with DM9.CDSet_OnlyMgtDept do
     begin
       if not(Active) then Open;
       First;
       while not EOF do
       begin
         combx_ReceDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
         combx_ReceDeptnm.Items.Add(FieldbyName('DEPT_NM').AsString);     // 관리부서코드
         Next;
       end;
     end;
      }
    CDSet1.Tag := EP5; (*사용부서불출물품명세 테이블을 조회한다.(병동)*)
    SetSelectSQL; //SQL설정
    HideWait;
end;

procedure TGE5104S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    StrDispose(pMsgTitle);
    CDSet1.Close;
    CDSet6.Close;
    Action := caFree;
    GE5104S0 := nil;
end;

procedure TGE5104S0.btnCloseClick(Sender: TObject);
begin
    Close;
end;

procedure TGE5104S0.btn8204Click(Sender: TObject);
begin
    GE8204S0 := ShowClientWindow(TGE8204S0, GE8204S0);
    GE8204S0.hCallForm := Self.Handle;
end;

procedure TGE5104S0.edtReceExit(Sender: TObject);
var
    bEM: Boolean;
begin
    stxRece.Caption := GetDeptNM(edtRece.Text);
    edtRece.Tag := Ord(CheckMgtDept(edtRece.Text)); // 1:관리부서

    bEM := (edtRece.Text = gsPHM); //CheckEM(edtDept.Text); // False : 병동
    if bEM then
        spdMarge.Down := False;
    edtDept.Tag := Ord(bEM); // 0:병동
    Panel2.Visible := bEM;
    Panel3.Visible := bEM;
    stxDept.Caption := GetDeptNM(edtDept.Text);

     //  CDSet1.Close;  kds 2003.09.26

    if Panel2.Visible then
        CDSet1.Tag := EP1 (*사용부서불출물품명세 테이블*)
    else
        CDSet1.Tag := EP5; (*사용부서불출물품명세 테이블을 조회한다.(병동)*)
    SetSelectSQL; //SQL설정
end;

procedure TGE5104S0.FormKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if (ActiveControl is TDBGrid) then
        Exit;
    if (Key = vk_Return) then
        SelectNext(ActiveControl, True, True);
end;

procedure TGE5104S0.btnSearchClick(Sender: TObject);
begin
    try

        CDSet1.Tag := EP1; //(*사용부서불출물품명세 테이블*)
        SetSelectSQL; //SQL설정
        CDSet1.Close;
        with CDSet1 do
        begin
            ShowWait(1);
            Application.ProcessMessages;
            Close;
            Parameters.ParamByName('I_TOUT_CLS').Value := stxType.Caption;
            Parameters.ParamByName('I_DEPT_CD').Value := edtDept.Text;
            Parameters.ParamByName('I_YR').Value := stxYear.Caption;
            Parameters.ParamByName('I_SEQ').Value := edtSeq.Text;
            Open;
            HideWait;
        end;
        btn8204.Enabled := True;
          //  cTotMony        := 0; kds  2003.09.26
        grdData.SetFocus;

        with CDSet1 do
        begin
            DisableControls;
            if (RecordCount > 0) then
            begin
                edtRece.Text := FieldByName('RECE_DEPT_CD').AsString;
                stxRece.Caption := GetDeptNM(edtRece.Text);
                edtSub.Text := CDSet1.FieldByName('SUB_DOC_NO').AsString;
                if FieldByName('BACK_YN').AsString = 'N' then
                begin
                    dtpDay.Enabled := True;
                    cboBack.Enabled := True;
                    LabMessage.Visible := False;
                    LabMessage.Caption := '';
                    edtRece.Enabled := True;
                    btnDelete.Enabled := True;
                    btnSave.Enabled := True;

                    dtpDay.Enabled := False;
                    cboBack.Enabled := False;
                end
                else
                begin
                    dtpDay.Enabled := False;
                    cboBack.Enabled := False;
                    LabMessage.Visible := True;
                    LabMessage.Caption := '이미 불출처리 되었습니다, 수정 불가!!';
                    edtRece.Enabled := False;
                    btnDelete.Enabled := False;
                    btnSave.Enabled := False;
                end;

                btnPreview1.Enabled := True;
            end
            else
                btnPreview1.Enabled := False;

            stxCnt.Caption := FieldByName('MTR_CNT').AsString;

            try

                lstBack.ItemIndex := lstBack.Items.IndexOf(FieldByName('BACK_RSN').AsString);
                cboBack.ItemIndex := lstBack.ItemIndex; //2001-09-06여기까지LCN
                dtpDay.Date := StrToDate(FieldByName('TOUT_DTE').AsString);
                edtSeq.Text := FieldByName('SEQ').AsString;
            except
                cboBack.ItemIndex := 0;
                edtSeq.Text := '0';
            end;

            while not (EOF) do
            begin
                lstQty.Items.Add(FieldByName('MTR_CD').AsString +
                    FieldByName('MTR_SUBCD').AsString + '=' +
                    FieldByName('QTY').AsString);
                cTotMony := cTotMony + FieldByName('MONY').AsCurrency;
                Next;
            end;

            try
                iRecNumber := FieldByName('LINE_NO').AsInteger;
            except
                iRecNumber := 0;
            end;
            First;
            EnableControls;
        end;

        stxMony.Caption := Format('%m', [cTotMony]);

        if (stxCnt.Caption = '') and (sender = btnSearch) then
            MessageBox(Self.Handle, '해당 자료가 없습니다.', pMsgTitle,
                mb_IconInformation);
    finally

    end;
end;

procedure TGE5104S0.grdDataEnter(Sender: TObject);
begin
    btn8204.Enabled := True;

    if CDSet1.Active then
        Exit;

    if (stxRece.Caption = '') then
    begin
        MessageBox(Self.Handle, '수신부서를 입력하세요', pMsgTitle, mb_IconInformation);
        edtRece.SetFocus;
        Exit;
    end;

    with CDSet1.Parameters do
    begin
        ParamByName('I_TOUT_CLS').Value := stxType.Caption;
        ParamByName('I_DEPT_CD').Value := edtDept.Text;
        ParamByName('I_YR').Value := stxYear.Caption;
        ParamByName('I_SEQ').Value := edtSeq.Text;
    end;
    btnSearchClick(Sender);

end;

procedure TGE5104S0.grdDataKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    case Key of
        vk_Return:
            begin
                PostMessage(grdData.Handle, wm_KeyDown, vk_Tab, 0);
                Key := 0;
            end;
        vk_Down:
            if (CDSet1.State = dsInsert) then
                Key := 0;
    end;
end;

procedure TGE5104S0.grdDataColExit(Sender: TObject);
var
    sAsset, sCd, sSub: string;
    IsData: Boolean;
    CONV_QTY: Double; //2004.01.26 kds

    function CheckDSTT(sDept: string): Boolean;
    begin
          (*사용부서 재고가 있는지 조회*)
        with CDSet2 do
        begin
            Close;
            SQL.Clear;
            SQL.Text := ' select  A.UNT           UNT,          '
                + '         B.MTR_NM_KOR    MTR_NM_KOR,   '
                + '         B.SZ            SZ,           '
                + '         B.MGT_DEPT      MGT_DEPT,     '
                + '         A.CONV_QTY      CONV_QTY      '
                + '  from   GEMTCDIT B, GEUSDSTT A        '
                + ' where   A.USE_DEPT_CD  = :USE_DEPT_CD '
                + '   and   A.ASSET_CLS    = :ASSET_CLS   '
                + '   and   A.MTR_CD       = :MTR_CD      '
                + '   and   A.MTR_SUBCD    = :MTR_SUBCD   '
                + '   and   B.ASSET_CLS    = A.ASSET_CLS  '
                + '   and   B.MTR_CD       = A.MTR_CD     '
                + '   and   B.MTR_SUBCD    = A.MTR_SUBCD  ';
            Parameters.ParamByName('USE_DEPT_CD').Value := sDept;
            Parameters.ParamByName('ASSET_CLS').Value := sAsset;
            Parameters.ParamByName('MTR_CD').Value := sCd;
            Parameters.ParamByName('MTR_SUBCD').Value := sSub;

            Open;
            Result := (RecordCount <= 0);
        end;
    end;

    function CheckPSRT(sDept: string): Boolean;
    begin
        with CDSet3 do
        begin
            Close;
            SQL.Clear;
               (*자산관리부서 재고가 있는지 조회*)
            SQL.Text := ' select B.MTR_NM_KOR      MTR_NM_KOR, '
                + '        B.SZ              SZ,         '
                + '        A.USE_UNT         UNT,        '
                + '        B.MGT_DEPT        MGT_DEPT,   '
                + '        A.USE_CONV_QTY    CONV_QTY    '
                + '  from GEMTCDIT B, GEMDPSRT A         '
                + ' where A.ASSET_CLS = :ASSET_CLS       '
                + '   and A.MTR_CD    = :MTR_CD          '
                + '   and A.MTR_SUBCD = :MTR_SUBCD       '
                + '   and B.ASSET_CLS = A.ASSET_CLS      '
                + '   and B.MTR_CD    = A.MTR_CD         '
                + '   and B.MTR_SUBCD = A.MTR_SUBCD      ';
            Parameters.ParamByName('ASSET_CLS').Value := sAsset;
            Parameters.ParamByName('MTR_CD').Value := sCd;
            Parameters.ParamByName('MTR_SUBCD').Value := sSub;

            Open;
            Result := (RecordCount <= 0);
        end;
    end;

begin
    if (CDSet1.State = dsBrowse) then
        Exit;

    case grdData.SelectedIndex of
        0..1:
            begin
                sAsset := '1';
                if (CDSet1.FieldByName('MTR_SUBCD').AsString = '') then
                    CDSet1.FieldByName('MTR_SUBCD').AsString := '01';
                sCd := CDSet1.FieldByName('MTR_CD').AsString;
                sSub := CDSet1.FieldByName('MTR_SUBCD').AsString;

                CDCloned.Clone(CDSet1);
                if CDCloned.Locate('ASSET_CLS;MTR_CD;MTR_SUBCD',
                    VarArrayOf([sAsset, sCd, sSub]), []) then
                begin
                    MessageBox(Self.Handle, '물품코드가 이미 존재합니다.', pMsgTitle,
                        mb_IconWarning);
                    Abort;
                    Exit;
                end;

                if (edtRece.Text = gsPHM) or (edtRece.Text = 'CRC32') {and Boolean(edtDept.Tag)} then // 반품부서의 재고원장확인, //  임상종료 반납
                    if CheckDSTT(edtDept.Text) then
                    begin
                        CDSet2.Close;
                        MessageBox(Self.Handle, '반출부서에 없는 물품입니다.', pMsgTitle, mb_IconInformation);
                        Abort;
                        Exit;
                    end;

                if Boolean(edtRece.Tag) then
                    IsData := CheckPSRT(edtRece.Text) // 관리부서재고
                else
                    isData := CheckDSTT(edtRece.Text); // 사용부서재고

                if Boolean(edtRece.Tag) then
                begin
                    CDSet1.FieldByName('MTR_NM_KOR').AsString
                        := CDSet3.FieldByName('MTR_NM_KOR').AsString;
                    CDSet1.FieldByName('SZ').AsString := CDSet3.FieldByName('SZ').AsString;
                    CDSet1.FieldByName('UNT').AsString
                        := CDSet3.FieldByName('UNT').AsString;
                    CDSet1.FieldByName('MGT_DEPT').AsString
                        := CDSet3.FieldByName('MGT_DEPT').AsString;
                    CDSet3.Close;
                end
                else
                begin
                    CDSet1.FieldByName('MTR_NM_KOR').AsString
                        := CDSet2.FieldByName('MTR_NM_KOR').AsString;
                    CDSet1.FieldByName('SZ').AsString := CDSet2.FieldByName('SZ').AsString;
                    CDSet1.FieldByName('UNT').AsString
                        := CDSet2.FieldByName('UNT').AsString;
                    CDSet1.FieldByName('MGT_DEPT').AsString
                        := CDSet2.FieldByName('MGT_DEPT').AsString;
                    CDSet2.Close;
                end;

                if IsData then
                begin
                    MessageBox(Self.Handle, '수신부서에 없는 물품입니다.', pMsgTitle,
                        mb_IconInformation);
                    Abort;
                    Exit;
                end;

                with CDSet4 do
                begin
                    Parameters.ParamByName('I_ASSET_CLS').Value := sAsset;
                    Parameters.ParamByName('I_MTR_CD').Value := sCd;
                    Parameters.ParamByName('I_MTR_SUBCD').Value := sSub;
                    Parameters.ParamByName('I_DTE').Value := FormatDateTime('yyyy-mm-dd', dtpDay.Date);

                    Open;
                    CDSet1.FieldByName('AVE_PRC').AsFloat := FieldByName('AVE_PRC').AsFloat;
                    Close;
                end;
                Inc(iRecNumber);
                CDSet1.FieldByName('LINE_NO').AsInteger := iRecNumber;
                CDSet1.FieldByName('ASSET_CLS').AsString := sAsset;
                CDSet1.FieldByName('QTY').AsInteger := 0;

                grdData.SelectedIndex := 5;
            end;
    end; { case end }
end;

procedure TGE5104S0.btnInsertClick(Sender: TObject);
begin
    edtSeq.Text := '0';

    if Panel2.Visible then
        CDSet1.Tag := EP1 (*사용부서불출물품명세 테이블*)
    else
        CDSet1.Tag := EP5; (*사용부서불출물품명세 테이블을 조회한다.(병동)*)

    SetSelectSQL; //SQL설정
    CDSet1.Close;

    with CDSet1.Parameters do
    begin
        ParamByName('I_TOUT_CLS').Value := stxType.Caption;
        ParamByName('I_DEPT_CD').Value := edtDept.Text;
        ParamByName('I_YR').Value := stxYear.Caption;
        ParamByName('I_SEQ').Value := edtSeq.Text;
    end;
    CDSet1.Open;
    edtRece.SetFocus;
end;

procedure TGE5104S0.DBNavigator1BeforeAction(Sender: TObject;
    Button: TNavigateBtn);
begin
    with CDSet1 do
    begin
        if (State in [dsEdit, dsInsert]) then
            Exit;

        case Button of
            nbDelete:
                begin
                    Dec(iTotCnt);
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
                        Inc(iTotCnt);
                        Edit;
                        FieldByName('StateFlg').AsString := '';
                        Post;
                    end;
                    Abort;
                end;
        end; { case end }
    end;
    SumQtyMony(CDSet1);
end;

procedure TGE5104S0.SumQtyMony(DataSet: TADOQuery);
begin
    cTotMony := 0;
    iTotCnt := 0;
    CDCloned.Clone(DataSet);
    with CDCloned do
    begin
        First;
        while not (EOF) do
        begin
            if (FieldByName('StateFlg').AsString <> '삭제') then
            begin
                cTotMony := cTotMony + FieldByName('MONY').AsCurrency;
                Inc(iTotCnt);
            end;
            Next;
        end;
    end;
    stxCnt.Caption := IntToStr(iTotCnt);
    stxMony.Caption := Format('%m', [cTotMony]);
end;

procedure TGE5104S0.SelectEM(sDept, sSeq: string);
begin
    CDSet1.Tag := EP7; (*병동불출물품명세 테이블을 조회한다.(병동)*)
    SetSelectSQL; //CDSet의 SQL문 설정
    CDSet1.Close;

    with CDSet1.Parameters do
    begin
        ParamByName('I_TOUT_CLS').Value := stxType.Caption;
        ParamByName('I_DEPT_CD').Value := sDept; //
        ParamByName('I_YR').Value := stxYear.Caption;
        ParamByName('I_SEQ').Value := sSeq; //
        ParamByName('I_SEQ2').Value := sSeq; //2004-07-26
        ParamByName('I_RECE_DEPT_CD').Value := edtDept.Text;
        ParamByName('I_DTE_F').Value := FormatDateTime('yyyy-mm-dd', dtpFrom.Date);
        ParamByName('I_DTE_T').Value := FormatDateTime('yyyy-mm-dd', dtpTo.Date);
    end;
    CDSet1.Open;

    SumQtyMony(CDSet1);
end;

procedure TGE5104S0.ds1StateChange(Sender: TObject);
begin
     {
        with CDSet1 do
           case State of
              dsEdit :
                 if (FieldByName('StateFlg').AsString = '') then
                    FieldByName('StateFlg').AsString := '수정';
              dsInsert :
                 FieldByName('StateFlg').AsString := '추가';
           end;
          }
end;

procedure TGE5104S0.btnSaveClick(Sender: TObject);
var
    LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, MGT_DEPT, QTY, oldQTY,StateFlg: Variant;
    rv, i, nDel, nTot,k: LongInt;
    MstSave: string;

    procedure VariantCreate;
    begin
        nTot := CDSet1.RecordCount - 1;
        LINE_NO := VarArrayCreate([0, nTot], VarOleStr);
        ASSET_CLS := VarArrayCreate([0, nTot], VarOleStr);
        MTR_CD := VarArrayCreate([0, nTot], VarOleStr);
        MTR_SUBCD := VarArrayCreate([0, nTot], VarOleStr);
        MGT_DEPT := VarArrayCreate([0, nTot], VarOleStr);
        QTY := VarArrayCreate([0, nTot], VarOleStr);
        oldQTY := VarArrayCreate([0, nTot], VarOleStr);
        StateFlg := VarArrayCreate([0, nTot], VarOleStr);
    end;

begin
    if (CDSet1.State in [dsEdit, dsInsert]) then
        CDSet1.Cancel;

    if (edtRece.Text = '') then
    begin
        MessageBox(Self.Handle, '수신부서를 입력하세요.', pMsgTitle,
            mb_IconInformation);
        edtRece.SetFocus;
        Exit;
    end;

    if (edtSeq.Text = '0') then
        MstSave := 'I'
    else
        MstSave := 'E';

    if (TBitBtn(Sender).Name = 'btnDelete') then
    begin
        if MessageBox(Self.Handle, '불출번호에 해당하는 모든 자료를 삭제합니다.' +
            #13 + '삭제 작업을 계속할까요?', pMsgTitle,
            MB_ICONQUESTION + MB_YESNO) = idNo then
            Exit;
        MstSave := 'D';
    end;

    ShowWait(2);
    Application.ProcessMessages;

    VariantCreate;
    i := 0;
    nDel := 0;
    with CDSet1 do
    begin
        DisableControls;

        First;
        while not (EOF) do
        begin
            if (MstSave <> 'E') or (FieldByName('StateFlg').AsString <> '') then
            begin
                LINE_NO[i] := FieldByName('LINE_NO').AsString;
                ASSET_CLS[i] := FieldByName('ASSET_CLS').AsString;
                MTR_CD[i] := FieldByName('MTR_CD').AsString;
                MTR_SUBCD[i] := FieldByName('MTR_SUBCD').AsString;
                MGT_DEPT[i] := FieldByName('MGT_DEPT').AsString;
                QTY[i] := FieldByName('QTY').AsString;
                oldQTY[i] := lstQty.Items.Values[FieldByName('MTR_CD').AsString +
                    FieldByName('MTR_SUBCD').AsString];

                if (MstSave = 'D') or (FieldByName('StateFlg').AsString = '삭제') then
                begin
                    StateFlg[i] := 'D';
                    Inc(nDel);
                end
                else if (FieldByName('StateFlg').AsString = '추가') then
                    StateFlg[i] := 'I'
                else
                    StateFlg[i] := 'E';

                if (MstSave = 'I') then
                    StateFlg[i] := 'I';
                Inc(i);
            end; { if end }
            Next;
        end;
        EnableControls;

    end; { with end }

    if (nDel = (nTot + 1)) then
        MstSave := 'D';

    if (i <= 0) then
    begin
        HideWait;

        MessageBox(Self.Handle, '변경사항이 없습니다.', pMsgTitle,
            MB_ICONINFORMATION);
        Exit;
    end;

    rv := ge2_t_11_001(stxType.Caption
        , edtDept.Text
        , stxYear.Caption
        , edtSeq.Text
        , edtRece.Text
        , edtSub.Text
        , FormatDateTime('yyyy-mm-dd', dtpDay.Date)
        , lstBack.Items.Strings[cboBack.ItemIndex]
        , 'Y' //2005-01-13 BACK_YN재정의 (N,null-일반불출, Y-반납, A-일반약품조정, B-통계약품조정,D-일반물품조정
        , StrToInt(stxCnt.Caption)
        , MstSave
        , s_UserId
        , FormatDateTime('yyyy-mm-dd', Date)
        , FormatDateTime('yyyy-mm-dd', dtpFrom.Date)
        , FormatDateTime('yyyy-mm-dd', dtpTo.Date)
        , edtDept.Tag
        , i
        , LINE_NO
        , ASSET_CLS
        , MTR_CD
        , MTR_SUBCD
        , MGT_DEPT
        , QTY
        , oldQTY
        , StateFlg
        );

    // 재고재계산 로직을 이곳에 붙인다...
    // 2006-09-14
    for k := 0 to StrToInt(stxCnt.Caption) - 1 do
    begin
        if (Trim(MTR_CD[k]) <> '') and (Trim(StateFlg[k]) <> '') then
        begin
            rv := SetStock_GEUSLTDT(MTR_CD[k], FormatDateTime('YYYY-MM-DD', dtpDay.Date), edtDept.Text);
        end;
    end;


    HideWait;
    if (rv <= 0) then
    begin
        Exit;
    end;

    if (MstSave = 'D') then
        edtSeq.Text := '0'
    else
        edtSeq.Text := IntToStr(rv);

    MessageBox(Self.Handle, '변경사항이 저장되었습니다.', pMsgTitle,
        mb_IconInformation);

    btnSearchClick(btnSearch);
end;

procedure TGE5104S0.dtpDayChange(Sender: TObject);
begin
    stxYear.Caption := FormatDateTime('yyyy', dtpDay.Date);
end;

procedure TGE5104S0.edtSeqExit(Sender: TObject);
begin
    if IsDigit(edtSeq.Text) then
        Exit;
    edtSeq.Text := '0';
end;

procedure TGE5104S0.ds1DataChange(Sender: TObject; Field: TField);
var
    bTF: Boolean;
begin
    bTF := not ((CDSet1.FieldByName('MTR_CD').AsString = '') or
        (CDSet1.FieldByName('StateFlg').AsString = '추가'));
    grdData.Columns[0].ReadOnly := bTF;
    grdData.Columns[1].ReadOnly := bTF;
end;

procedure TGE5104S0.spdMargeClick(Sender: TObject);
begin
    Panel3.Visible := spdMarge.Down;
    if not (spdMarge.Down) then
    begin
        CDSet1.Close;
        Exit;
    end;

    with CDSet6 do
    begin
        Close;
        SQL.Clear;
          (*반납불출공통 테이블을 조회*)
        SQL.Text := ' select A.TOUT_CLS   A_TOUT_CLS ,            '
            + '        A.DEPT_CD    A_DEPT_CD  ,            '
            + '        A.YR         A_YR       ,            '
            + '        A.SEQ        A_SEQ      ,            '
            + '        A.MTR_CNT    A_MTR_CNT  ,            '
            + '        B.DEPT_NM    B_DEPT_NM               '
            + '  from  GEUSDOCT A, CCDEPART B               '
            + ' where  A.RECE_DEPT_CD = :RECE_DEPT_CD       '
            + '   and  A.TOUT_CLS     = ''C''               '
            + '   and  A.BACK_YN      = :BACK_YN            '
            + '   and  A.TOUT_DTE between :DTE_F and :DTE_T '
            + '   and  B.DEPT_CD      =* A.DEPT_CD          ';

        Parameters.ParamByName('RECE_DEPT_CD').Value := edtDept.Text;
        Parameters.ParamByName('BACK_YN').Value := 'N';
        Parameters.ParamByName('DTE_F').Value := FormatDateTime('yyyy-mm-dd', dtpFrom.Date);
        Parameters.ParamByName('DTE_T').Value := FormatDateTime('yyyy-mm-dd', dtpTo.Date);
        Open;
    end;
end;

procedure TGE5104S0.ds6DataChange(Sender: TObject; Field: TField);
begin
    if CDSet6.RecordCount < 1 then
        Exit;
    SelectEM(CDSet6.FieldByName('A_DEPT_CD').AsString,
        CDSet6.FieldByName('A_SEQ').AsString);
end;

procedure TGE5104S0.btnEMClick(Sender: TObject);
begin
    SelectEM('%', '%');
    btnSave.Enabled := (CDSet1.RecordCount > 0);
end;

procedure TGE5104S0.edtDeptKeyPress(Sender: TObject; var Key: Char);
begin
    CDSet1.Close;
end;

procedure TGE5104S0.edtDeptChange(Sender: TObject);
begin
    edtSeq.Text := '0';
    spdMarge.Down := False;
    CDSet6.Close;
    CDSet1.Tag := EP1; (*사용부서불출물품명세 테이블*)
    SetSelectSQL; //SQL설정
    CDSet1.Close;

end;

procedure TGE5104S0.edtDeptExit(Sender: TObject);
begin
    stxDept.Caption := GetDeptNM(edtDept.Text);
end;

procedure TGE5104S0.FormActivate(Sender: TObject);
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

        with CDSet1 do
        begin
            Insert;
            FieldByName('ASSET_CLS').AsString := sAsset;
            FieldByName('MTR_CD').AsString := sCD;
            FieldByName('MTR_SUBCD').AsString := sSubCD;
            grdDataColExit(grdData);
            Post;
        end;
    end;

    HideWait;
end;

procedure TGE5104S0.btnPreview1Click(Sender: TObject);
begin
    GE5104R0 := TGE5104R0.Create(Application);
    GE5104R0.CDSet1.clone(CDSet1); //2004-08-24
    GE5104R0.qrlblTitle.Caption := cboBack.Text + ' 청구증';
    GE5104R0.QRLabel2.Caption := '반납 번호 : '
        + stxType.Caption + '-'
        + edtDept.Text + '-'
        + stxYear.Caption + '-'
        + edtSeq.Text;
    GE5104R0.QRLabel3.Caption := '수신 부서  : '
        + stxRece.Caption;
    GE5104R0.QRLabel4.Caption := '불출 부서  : '
        + stxDept.Caption;
     //   GE5104R0.QuickRep1.Print;
    GE5104R0.QuickRep1.PreviewModal;
    GE5104R0.Close;
end;

procedure TGE5104S0.combx_ReceDeptnmClick(Sender: TObject);
begin
    combx_ReceDept.itemindex := combx_ReceDeptnm.itemindex;
    stxRece.caption := combx_ReceDeptnm.Text;

    edtRece.Text := combx_ReceDept.Text

end;

procedure TGE5104S0.combx_ReceDeptChange(Sender: TObject);
begin
    combx_ReceDeptClick(Sender);
end;

procedure TGE5104S0.combx_ReceDeptClick(Sender: TObject);
begin
    stxRece.Caption := '';
    if Trim(combx_ReceDept.Text) = '' then
        Exit;
    with DM1 do
    begin
        CDSet_Eqal.Active := False;
        CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Trim(combx_ReceDept.Text);
        CDSet_Eqal.Active := True;
        stxRece.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
    end;
end;

procedure TGE5104S0.combx_ReceDeptExit(Sender: TObject);
begin
    combx_ReceDept.Text := UpperCase(combx_ReceDept.Text);

    if (combx_ReceDept.Text = 'EAFA') or (combx_ReceDept.Text = 'EAFE') or
        (combx_ReceDept.Text = 'EAFM') or (combx_ReceDept.Text = 'EAFF') or
        (combx_ReceDept.Text = 'EAFT') or (combx_ReceDept.Text = 'EAFV') or
        (combx_ReceDept.Text = 'EAFZ') or (combx_ReceDept.Text = 'EAFS') then
        Close;
end;

procedure TGE5104S0.combx_ReceDeptKeyPress(Sender: TObject; var Key: Char);
begin
    if key = #13 then
        Combx_ReceDeptClick(Sender);
end;

procedure TGE5104S0.ADOQuery5AfterClose(DataSet: TDataSet);
begin
    CDSet1.Close;
end;

procedure TGE5104S0.ADOQuery5AfterOpen(DataSet: TDataSet);
begin
    edtSeq.Text := '0';
end;

procedure TGE5104S0.CDSet1AfterClose(DataSet: TDataSet);
begin
    btn8204.Enabled := False;
    btnDelete.Enabled := False;
    btnSave.Enabled := False;
    edtRece.Enabled := True;
    dtpDay.Enabled := True;
    cboBack.Enabled := True;
    stxCnt.Caption := '';
    stxMony.Caption := '';
    edtSub.Text := '';
    iRecNumber := 0;
    iTotCnt := 0;
    cTotMony := 0;
    SetSelectSQL; //CDSet1의 SQL문 설정
    lstQty.Clear;
end;

procedure TGE5104S0.CDSet1AfterOpen(DataSet: TDataSet);
begin

    if CDSet1.RecordCOunt < 1 then
        Exit;
     { EP7은 각 병동별 물품들을 집계하는 루틴이다. 병동에서 관리하는 물품들은 모두 단가테이블에 존재하기때문에
       바로 Query문에서 이동단가테이블과 조인해서 가져온다.
       하지만 EP1, EP5같은 경우에는 단가테이블에 없는 물품이 존재하는 경우가 있다. -> 임상실험 종료 반납인 경우 }
    if CDSet1.Tag = EP7 then
    begin //sybase는 rownum을 가져올수 없으므로 클라이언트에서 line_no를 설정해줌..LCN
        CDSet1.DisableControls;
        CDSet1.First;
        while not (CDSet1.Eof) do
        begin
            CDSet1.Edit;
            CDSet1.FieldByName('A_LINE_NO').AsInteger := CDSet1.RecNo;
            CDSet1.Next;
        end;
        CDSet1.First;
        CDSet1.EnableControls;
    end
    else if CDSet1.Tag <> EP7 then
    begin
        CDSet1.DisableControls;
        CDSet1.First;
        while not (CDSet1.EOF) do
        begin
            CDSet4.Close; //2001-09-06LCN추가
            CDSet4.SQL.clear;
            CDSet4.SQL.Text := ' select  round(A.AVE_PRC / isnull(B.USE_CONV_QTY,1),0)  AVE_PRC  '
                + '  from   GEMDPSRT B, GEMAVPRT A                                  '
                + ' where   A.ASSET_CLS  = :I_ASSET_CLS                             '
                + '   and   A.MTR_CD     = :I_MTR_CD                                '
                + '   and   A.MTR_SUBCD  = :I_MTR_SUBCD                             '
                + '   and   A.ASSET_CLS *= B.ASSET_CLS                              '
                + '   and   A.MTR_CD    *= B.MTR_CD                                 '
                + '   and   A.MTR_SUBCD *= B.MTR_SUBCD                              '
                + '   and   A.OCC_DTE   =  (select max(EE.OCC_DTE)                  '
                + '                           from GEMAVPRT EE                      '
                + '                          where EE.ASSET_CLS    = A.ASSET_CLS    '
                + '                            and EE.MTR_CD       = A.MTR_CD       '
                + '                            and EE.MTR_SUBCD    = A.MTR_SUBCD    '
                + '                            and EE.OCC_DTE      <= :I_DTE      ) ';

            CDSet4.Parameters.ParamByName('I_ASSET_CLS').Value := CDSet1.FieldByName('ASSET_CLS').AsString;
            CDSet4.Parameters.ParamByName('I_MTR_CD').Value := CDSet1.FieldByName('MTR_CD').AsString;
            CDSet4.Parameters.ParamByName('I_MTR_SUBCD').Value := CDSet1.FieldByName('MTR_SUBCD').AsString;
            CDSet4.Parameters.ParamByName('I_DTE').Value := FormatDateTime('yyyy-mm-dd', dtpDay.Date);
            CDSet4.Open;
            CDSet1.Edit;
            CDSet1.FieldByName('AVE_PRC').AsFloat := CDSet4.FieldByName('AVE_PRC').AsFloat;
            CDSet1.FieldByName('MONY').AsFloat := Round(CDSet1.FieldByName('QTY').AsFloat *
                CDSet1.FieldByName('AVE_PRC').AsFloat);
            CDSet1.Next;
        end;
        CDSet1.EnableControls;
    end;
end;

procedure TGE5104S0.CDSet1AfterPost(DataSet: TDataSet);
begin
    SumQtyMony(CDSet1);
    btnSave.Enabled := True;
end;

procedure TGE5104S0.CDSet1BeforeInsert(DataSet: TDataSet);
begin
    if (CDSet1.Tag = EP7) then
        Abort; //(*병동불출물품명세 테이블을 조회한다.(병동)*)
    grdData.SelectedIndex := 0;
end;

procedure TGE5104S0.CDSet1BeforePost(DataSet: TDataSet);
begin
    with DataSet do
    begin
        if (FieldByName('MTR_NM_KOR').AsString = '') then
        begin
            MessageBox(Self.Handle, '물품코드를 정확히 입력하세요.', pMsgTitle, mb_IconWarning);
            Abort;
        end;
        if (FieldByName('QTY').AsFloat > 99999999) then
        begin
            MessageBox(Self.Handle, '반출수량이 너무 많습니다.', pMsgTitle, mb_IconInformation);
            Abort;
        end;
        FieldByName('MONY').AsFloat := FieldByName('QTY').AsFloat *
            FieldByName('AVE_PRC').AsFloat;
    end;
end;

procedure TGE5104S0.CDSet1AfterEdit(DataSet: TDataSet);
begin
    with DataSet do
    begin
        if (FieldByName('StateFlg').AsString = '') then
            FieldByName('StateFlg').AsString := '수정';
    end;
end;

procedure TGE5104S0.CDSet1NewRecord(DataSet: TDataSet);
begin
    DataSet.FieldByName('StateFlg').AsString := '추가';
end;

end.

