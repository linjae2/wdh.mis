{==============================================================================
   화일이름 : GE5102T0.PAS
   화일설명 : 구매/재고 등록관리 사용부서 반납 승인 관리
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
   비고 : 청구공통 --- 청구명세 --- 물품기본정보
                    -- 공통부서
          청구명세 --- 물품기본정보
                    -- 사용부서일통계
          반납 승인 시 : 사용부서반납 승인 공통 --- 사용부서반납 승인 명세 --- 물품기본정보
                                     |                    -- 사용부서일통계
                                     -- 청구공통(비품여부)
          공통 완료구분 : Y : 모든 명세내용이 반납 승인
                          N : 명세의 일부만 반납 승인
                          Nil : 반납 승인 작업을 하지 않았다. ==> 작업가능
          명세 완료구분 : Y : 모든 수량이 반납 승인
                          Nil : 일부 또는 반납 승인 하지 않음.
 ==============================================================================}
unit GE5102T1;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
    StdCtrls, ComCtrls, Grids, DBGrids, Buttons, ExtCtrls, DBCtrls, Numedit,
    Db, Spin, Dialogs, ADODB,
    Variants;

type
    TGE5102S1 = class(TForm)
        pgeCtrl: TPageControl;
        tabDmd: TTabSheet;
        tabOut: TTabSheet;
        Panel5: TPanel;
        btnClose: TBitBtn;
        btnSave: TBitBtn;
        btnDelete: TBitBtn;
        Panel6: TPanel;
        Label22: TLabel;
        Label27: TLabel;
        Label30: TLabel;
        Label47: TLabel;
        Label3: TLabel;
        Label10: TLabel;
        Label11: TLabel;
        Label15: TLabel;
        Label16: TLabel;
        Label21: TLabel;
        stxType: TStaticText;
        stxSeq: TStaticText;
        stxYear: TStaticText;
        stxDept: TStaticText;
        dtpDateOut: TDateTimePicker;
        stxCnt: TStaticText;
        stxTypeOut: TStaticText;
        stxYearOut: TStaticText;
        chkAll: TCheckBox;
        Panel4: TPanel;
        Label5: TLabel;
        dtpDmdF: TDateTimePicker;
        dbgrdData: TDBGrid;
        dtpDmdT: TDateTimePicker;
        Label6: TLabel;
        stxDeptOut: TStaticText;
        edtSeqOut: TNumEdit;
        dbnavBtn: TDBNavigator;
        dsrDmd: TDataSource;
        dsrMtr: TDataSource;
        btnSearch: TBitBtn;
        dbgrdMtr: TDBGrid;
        lstQty: TListBox;
        Label1: TLabel;
        Bevel1: TBevel;
        rdoType: TRadioGroup;
        btnPreview: TBitBtn;
        stxOName: TStaticText;
        edtOutDept: TEdit;
        Panel8: TPanel;
        Label12: TLabel;
        Label13: TLabel;
        Label14: TLabel;
        Label28: TLabel;
        rbt_ReqNo: TRadioButton;
        rbt_ReqDept: TRadioButton;
        stxTypeDmd: TStaticText;
        ed_ReqYr: TEdit;
        combx_MgtDept: TComboBox;
        stx_ReceDeptNm: TStaticText;
        combx_ReceDept: TComboBox;
        ned_ReqSeq: TNumEdit;
        bbt_ReqSelect: TBitBtn;
        pn_DmdDte: TPanel;
        edDmdDte: TEdit;
        Label2: TLabel;
        combx_ReceDeptnm: TComboBox;
        CDSetDmd: TADOQuery;
        CDSetMtr: TADOQuery;
        CDTmp: TADOQuery;
        Memo1: TMemo;
        cbEM_CLS_CD: TComboBox;
        Label4: TLabel;
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure btnOutDisClick(Sender: TObject);
        procedure FormCreate(Sender: TObject);
        procedure FormActivate(Sender: TObject);
        procedure dblupDeptDmdClick(Sender: TObject);
        procedure btnSearchClick(Sender: TObject);
        procedure chkAllClick(Sender: TObject);
        procedure dsrMtrStateChange(Sender: TObject);
        procedure dbnavBtnBeforeAction(Sender: TObject; Button: TNavigateBtn);
        procedure dbgrdMtrEditButtonClick(Sender: TObject);
        procedure btnDeleteClick(Sender: TObject);
        procedure edtSeqOutChange(Sender: TObject);
        procedure dtpDmdFChange(Sender: TObject);
        procedure dtpDateOutChange(Sender: TObject);
        procedure dsrDmdDataChange(Sender: TObject; Field: TField);
        procedure rdoTypeClick(Sender: TObject);
        procedure btnPreviewClick(Sender: TObject);
        procedure edtOutDeptExit(Sender: TObject);
        procedure FormKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure edtOutDeptChange(Sender: TObject);
        procedure dbgrdDataDrawColumnCell(Sender: TObject; const Rect: TRect;
            DataCol: Integer; Column: TColumn; State: TGridDrawState);
        procedure edtSeqOutKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure dbgrdMtrKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure combx_ReceDeptClick(Sender: TObject);
        procedure combx_ReceDeptKeyPress(Sender: TObject; var Key: Char);
        procedure combx_ReceDeptChange(Sender: TObject);
        procedure bbt_ReqSelectClick(Sender: TObject);
        procedure pgeCtrlChange(Sender: TObject);
        procedure combx_ReceDeptExit(Sender: TObject);
        procedure btnCloseClick(Sender: TObject);
        procedure combx_ReceDeptnmClick(Sender: TObject);
        procedure CDSetMtrAfterEdit(DataSet: TDataSet);
        procedure CDSetMtrAfterOpen(DataSet: TDataSet);
        procedure CDSetMtrAfterPost(DataSet: TDataSet);
        procedure CDSetMtrBeforeClose(DataSet: TDataSet);
        procedure CDSetMtrBeforePost(DataSet: TDataSet);
        procedure CDSetDmdBeforeInsert(DataSet: TDataSet);
        procedure FormShow(Sender: TObject);
    private
    { Private declarations }
        pMsgTitle: PChar;
        procedure SetListQty; { 수량 변경을 체크하기 위해 처음 조회해온 수량을 담아 둔다. }
        procedure DmdSearch; //청구번호 조회
        procedure ControlInit(bTF: Boolean);
    public
    { Public declarations }
    end;

var
    GE5102S1: TGE5102S1;

implementation

uses
    DBT3, ge2_t_04_c, GeFunc, DBT0, DBT1, GE1107T0, GEWait; //,

const
    OUT_TYPE = 1; //반납 승인 등록(2)에서 반납 승인 조회를 선택했을 경우
    DMD_TYPE = 2; //반납 승인 등록(2)에서 청구조회를 선택했을 경우
{$R *.DFM}

procedure TGE5102S1.FormCreate(Sender: TObject);
begin
    dtpDateOut.Date := Date;

    dtpDmdF.Date := Date;
    dtpDmdT.Date := Date;
    ed_ReqYr.Text := FormatDateTime('YYYY', Date);
    stxYearOut.Caption := ed_ReqYr.Text;

    edtOutDept.Text := s_DeptCD;
    stxDeptOut.Caption := edtOutDept.Text;
    stxOName.Caption := GetDeptNm(s_DeptCD);

    pMsgTitle := StrAlloc(256);
    StrPCopy(pMsgTitle, '반납 승인 관리');
    pgeCtrl.ActivePage := tabDmd;
    with DM1.CDSet_Dept do
    begin
        Open;
        First;
        while not EOF do
        begin
            combx_ReceDept.Items.Add(FieldbyName('DEPT_CD').AsString); // 청구부서
            combx_MgtDept.Items.Add(FieldbyName('DEPT_CD').AsString); // 청구번호의 부서코드
            combx_ReceDeptnm.Items.Add(FieldbyName('DEPT_NM').AsString); // 관리부서코드
            Next;
        end;
    end;

end;

procedure TGE5102S1.FormActivate(Sender: TObject);
begin
    with DM0 do begin
        if not (CDS182.Active) then begin
            CDS182.Parameters.ParamByName('I_CODEGUBN').Value := '182';
            CDS182.Open;
        end;
    end;
end;

procedure TGE5102S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    DM0.CDS182.Close;

    StrDispose(pMsgTitle);
    Action := caFree;
    GE5102S1 := nil;
end;

procedure TGE5102S1.btnOutDisClick(Sender: TObject);
begin // 반납 승인 번호 조회


end;

procedure TGE5102S1.dblupDeptDmdClick(Sender: TObject);
begin
    with TDBLookupComboBox(Sender) do
        Hint := ListSource.DataSet.FieldByName(KeyField).AsString;
end;

procedure TGE5102S1.DmdSearch; //청구번호 조회
begin
 //2001-02-07LCN 삭제  if (stxSeq.Caption = '') or (CDSetDmd.FieldByName('A_TOUT_END_CD').AsString = 'Y') then Exit;

    with CDSetMtr do
    begin
        Close;
        Tag := DMD_TYPE; //청구조회로 설정
        SQL.Clear;
        SQL.Text := ' select convert(varchar,'''')      SelectFlg,                   '
            + '        A.LINE_NO                 Line_No,                      '
            + '        A.ASSET_CLS               AssetCls,                    '
            + '        A.MTR_CD                  MtrCd,                       '
            + '        A.MTR_SUBCD               MtrSubcd,                    '
            + '        isnull(A.DMD_QTY, 0)      DmdQty,                      '
            + '        convert(float,0)          OutQty,                      '
            + '        isnull(A.TOUT_ACCU_QTY, 0) ToutAccuQty,                '
            + '        A.TOUT_END_CD             ToutEndCd,                   '
            + '        B.MTR_NM_KOR              MtrNMKor,                    '
            + '        B.SZ                      Sz,                          '
            + '        B.UNT                     Unt,                         '
            + '        B.MGT_DEPT                MgtDept,                     '
            + '        convert(varchar,'''')     SubDocNo,                    '
            + '        convert(varchar,'''')     ToutDte,                     '
            + '        convert(int,0)            MtrCnt,                      '
            + '        isnull(C.B_M_STCK_QTY, 0) CurrStckQty                  '
            + '  from  GEREQDET A, GEMTCDIT B, GEUSDLDT C, GEREQCMT D         '
            + ' where  B.ASSET_CLS    = A.ASSET_CLS                           '
            + '   and  B.MTR_CD       = A.MTR_CD                              '
            + '   and  B.MTR_SUBCD    = A.MTR_SUBCD                           '
            + '   and  B.BUY_REQ_YN   = ''Y''                                 '
            + '   and  C.USE_DEPT_CD  = D.RECE_DEPT_CD                        '
//2005-01-15                + '   and  C.MANA_DEPT_CD = B.MGT_DEPT                            '
        + '   and  C.ASSET_CLS    = A.ASSET_CLS                           '
            + '   and  C.MTR_CD       = A.MTR_CD                              '
            + '   and  C.MTR_SUBCD    = A.MTR_SUBCD                           '
            + '   and  C.DTE          = (select max(E.DTE)                    '
            + '                          from   GEUSDLDT E                    '
            + '                          where                                '
            + '                             E.USE_DEPT_CD  = D.RECE_DEPT_CD   '
//2005-01-15                + '                             and E.MANA_DEPT_CD = B.MGT_DEPT   '
        + '                             and E.ASSET_CLS    = A.ASSET_CLS  '
            + '                             and E.MTR_CD       = A.MTR_CD     '
            + '                             and E.MTR_SUBCD    = A.MTR_SUBCD  '
            + '                             and E.DTE          <= D.DMD_DTE   '
            + '                         )                                     '
            + '   and  D.DMD_CLS      = A.DMD_CLS                             '
            + '   and  D.DEPT_CD      = A.DEPT_CD                             '
            + '   and  D.YR           = A.YR                                  '
            + '   and  D.SEQ          = A.SEQ                                 '
            + '   and  A.DMD_CLS      = :I_DMD_CLS                            '
            + '   and  A.DEPT_CD      = :I_DEPT_CD                            '
            + '   and  A.YR           = :I_YR                                 '
            + '   and  A.SEQ          = :I_SEQ                                ';


        Parameters.ParamByName('I_DMD_CLS').Value := stxType.Caption;
        Parameters.ParamByName('I_DEPT_CD').Value := stxDept.Caption;
        Parameters.ParamByName('I_YR').Value := stxYear.Caption;
        Parameters.ParamByName('I_SEQ').Value := StrToIntDef(stxSeq.Caption, 0);

        Open;
        HideWait;
        if (RecordCount <= 0) then begin
            HideWait;
            MessageBox(Self.Handle, '청구 자료가 없습니다.', pMsgTitle, mb_IconInformation);
        end;
    end;

    dbgrdMtr.Columns.Items[0].ButtonStyle := cbsEllipsis;
    dbnavBtn.VisibleButtons := dbnavBtn.VisibleButtons - [nbDelete, nbRefresh];
    ChkAll.Enabled := True;
end;

procedure TGE5102S1.btnSearchClick(Sender: TObject);
begin
    ShowWait(1);
    Application.ProcessMessages;

    if (pgeCtrl.ActivePage.TabIndex = 0) then
        with CDSetDmd do
        begin
            Close;
            pn_DmdDte.Visible := True;
      (*청구공통 테이블을 조회*)
            SQL.Clear;
            SQL.Text := ' SELECT  A.DMD_CLS                                        A_DMD_CLS     ,               '
                + #13#10 + '          A.DEPT_CD                                        A_DEPT_CD     ,               '
                + #13#10 + '          A.YR                                             A_YR          ,               '
                + #13#10 + '          A.SEQ                                            A_SEQ         ,               '
                + #13#10 + '          A.DMD_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) DmdNo, '
                + #13#10 + '          A.RECE_DEPT_CD                                   A_RECE_DEPT_CD,               '
                + #13#10 + '          A.EM_CLS_CD                                      A_EM_CLS_CD   ,               '
                + #13#10 + '          D.CODNAME                                        A_EM_CLS_NM   ,               '
                + #13#10 + '          A.MTR_CNT                                        A_MTR_CNT     ,               '
                + #13#10 + '          A.TOUT_END_CD                                    A_TOUT_END_CD ,               '
                + #13#10 + '          A.DMD_DTE                                        A_DMD_DTE     ,               '
                + #13#10 + '          A.EMR_CLS                                        A_EMR_CLS     ,               '
                + #13#10 + '          B.ASSET_CLS                                      B_ASSET_CLS   ,               '
                + #13#10 + '          B.MTR_CD                                         B_MTR_CD      ,               '
                + #13#10 + '          B.MTR_SUBCD                                      B_MTR_SUBCD   ,               '
                + #13#10 + '          C.MTR_NM_KOR                                     C_MTR_NM_KOR  ,               '
                + #13#10 + '          E.DEPT_NM                                        E_DEPT_NM                     '
                + #13#10 + '  FROM    GEREQCMT A                                                                     '
                + #13#10 + '         ,GEREQDET B                                                                     '
                + #13#10 + '         ,GEMTCDIT C                                                                     '
                + #13#10 + '         ,CCDEPART E                                                                     '
                + #13#10 + '         ,CCCODEST D                                                                     '
                + #13#10 + '  WHERE   B.DMD_CLS               =  A.DMD_CLS                                           '
                + #13#10 + '    AND   B.DEPT_CD               =  A.DEPT_CD                                           '
                + #13#10 + '    AND   B.YR                    =  A.YR                                                '
                + #13#10 + '    AND   B.SEQ                   =  A.SEQ                                               '
                + #13#10 + '    AND   B.LINE_NO               = (SELECT  Min(D.LINE_NO)                              '
                + #13#10 + '                                       FROM  GEREQDET D                                  '
                + #13#10 + '                                      WHERE  D.DMD_CLS = A.DMD_CLS                       '
                + #13#10 + '                                        AND  D.DEPT_CD = A.DEPT_CD                       '
                + #13#10 + '                                        AND  D.YR      = A.YR                            '
                + #13#10 + '                                        AND  D.SEQ     = A.SEQ                           '
                + #13#10 + '                                        AND  Exists (SELECT ''Y''                        '
                + #13#10 + '                                                       FROM GEUSDSTT  AA                                 '
                + #13#10 + '                                                      WHERE AA.USE_DEPT_CD = A.RECE_DEPT_CD              '
                + #13#10 + '                                                        AND AA.ASSET_CLS   = D.ASSET_CLS                 '
                + #13#10 + '                                                        AND AA.MTR_CD      = D.MTR_CD                    '
                + #13#10 + '                                                        AND AA.MTR_SUBCD   = D.MTR_SUBCD   )             '
                + #13#10 + '                                    )                                                    '
                + #13#10 + '    AND   C.ASSET_CLS             = B.ASSET_CLS                                          '
                + #13#10 + '    AND   C.MTR_CD                = B.MTR_CD                                             '
                + #13#10 + '    AND   C.MTR_SUBCD             = B.MTR_SUBCD                                          '
                + #13#10 + '    AND   C.BUY_REQ_YN            = ''Y''                                                '
                + #13#10 + '    AND   D.CODEGUBN              = ''172''                                              '
                + #13#10 + '    AND   D.CCD                   = A.EM_CLS_CD                                          '
                + #13#10 + '    AND   E.DEPT_CD               = A.DEPT_CD                                            '
                + #13#10 + '    AND   A.DMD_CLS               = :I_DMD_CLS                                           '
                + #13#10 + '    AND   A.DMD_DTE         Between :DTE_F and :DTE_T                                    '
                + #13#10 + '    AND   A.RECE_DEPT_CD       Like :RECE_DEPT_CD                                        '
                + #13#10 + '    AND   A.DEPT_CD            Like :I_DEPT_CD                                           '
                + #13#10 + '    AND   A.YR                 Like :I_YR                                                '
                + #13#10 + '    AND   A.SEQ                  >= :I_SEQ                                               '
                + #13#10 + '    AND   A.TOUT_END_CD          is null                                                 ';
            memo1.lines.text := SQL.Text;
            if Trim(edtOutDept.Text) = '' then
                Parameters.ParamByName('RECE_DEPT_CD').Value := '%'
            else
                Parameters.ParamByName('RECE_DEPT_CD').Value := edtOutDept.Text;
            Parameters.ParamByName('DTE_F').Value := FormatDateTime('YYYY-MM-DD', dtpDmdF.Date);
            Parameters.ParamByName('DTE_T').Value := FormatDateTime('YYYY-MM-DD', dtpDmdT.Date);
            Parameters.ParamByName('I_DMD_CLS').Value := stxTypeDmd.Caption;
            Parameters.ParamByName('I_DEPT_CD').Value := '%';
            Parameters.ParamByName('I_YR').Value := '%';
            Parameters.ParamByName('I_SEQ').Value := 0;

            if (rbt_ReqDept.Checked) then //청구부서조회 시
            begin
                if Trim(combx_ReceDept.Text) = '' then
                    Parameters.ParamByName('I_DEPT_CD').Value := '%'
                else
                    Parameters.ParamByName('I_DEPT_CD').Value := combx_ReceDept.Text;
            end;


            if rbt_ReqNo.Checked then
            begin // 청구번호 조회 클릭
                Parameters.ParamByName('I_DEPT_CD').Value := combx_MgtDept.Text; //edtReq.Text;
                Parameters.ParamByName('I_YR').Value := ed_ReqYr.Text;
                Parameters.ParamByName('I_SEQ').Value := StrToIntDef(Trim(ned_ReqSeq.Text), 0);
            end;

            Open;
            HideWait;
            if (RecordCount <= 0) then begin

                MessageBox(Self.Handle, '자료가 없습니다.', pMsgTitle, mb_IconInformation);
        // 수신부서에 자료가 등록 안되어 있을수 있음.(사용부서 재고원장)
            end;
            setCombo_CODE(cbEM_CLS_CD, FieldByName('A_EM_CLS_CD').AsString);
            dbgrdData.SetFocus;
        end { with end }
    else
    begin
        if Boolean(rdoType.ItemIndex) then
        begin
            DmdSearch; // 청구 명세조회
            edtSeqOut.Text := '0';
      // 2002-02-23 KTH
      //dtpDateOut.Date := Date;  // 반납 승인 일자로 변경
        end
        else
        begin // 반납 승인  조회
            pn_DmdDte.Visible := False;
            ChkAll.Enabled := False;
            dbgrdMtr.Columns.Items[0].ButtonStyle := cbsNone;
            dbnavBtn.VisibleButtons := dbnavBtn.VisibleButtons + [nbDelete, nbRefresh];

            with CDSetMtr do
            begin
                Close;
        (*사용부서반납 승인 공통 테이블*)
                Tag := OUT_TYPE; //반납 승인 조회 선택
                SQL.Clear;
                SQL.Text := ' select convert(varchar,'''')              SelectFlg,              '
                    + #13#10 + '         convert(varchar,'''')              ToutEndCd,              '
                    + #13#10 + '         A.TOUT_DTE                         ToutDte,                '
                    + #13#10 + '         A.MTR_CNT                          MtrCnt,                 '
                    + #13#10 + '         A.SUB_DOC_NO                       SubDocNo,               '
                    + #13#10 + '         B.LINE_NO                          Line_No,                 '
                    + #13#10 + '         B.ASSET_CLS                        AssetCls,               '
                    + #13#10 + '         B.MTR_CD                           MtrCd,                  '
                    + #13#10 + '         B.MTR_SUBCD                        MtrSubcd,               '
                    + #13#10 + '         isnull(B.QTY, 0)                   OutQty,                 '
                    + #13#10 + '         isnull(B.DMD_QTY, 0)               DmdQty,                 '
                    + #13#10 + '         convert(numeric(12,2),0.0)         ToutAccuQty,            '
                    + #13#10 + '         C.MTR_NM_KOR                       MtrNMKor,               '
                    + #13#10 + '         C.SZ                               Sz,                     '
                    + #13#10 + '         E.UNT                              Unt,                    '
                    + #13#10 + '         C.MGT_DEPT                         MgtDept,                '
                    + #13#10 + '         F.EM_CLS_CD                        A_EM_CLS_CD,            '
                    + #13#10 + '         isnull(D.B_M_STCK_QTY, 0)          CurrStckQty             '
                    + #13#10 + '   from  GEUSDOCT A, GEUSDODT B, GEMTCDIT C, GEUSDLDT D, GEUSDSTT E '
                    + #13#10 + '         ,GEREQCMT  F                                               '
                    + #13#10 + '  where  B.TOUT_CLS     = A.TOUT_CLS                                '
                    + #13#10 + '    and  B.DEPT_CD      = A.DEPT_CD                                 '
                    + #13#10 + '    and  B.YR           = A.YR                                      '
                    + #13#10 + '    and  B.SEQ          = A.SEQ                                     '
                    + #13#10 + '    and  C.ASSET_CLS    = B.ASSET_CLS                               '
                    + #13#10 + '    and  C.MTR_CD       = B.MTR_CD                                  '
                    + #13#10 + '    and  C.MTR_SUBCD    = B.MTR_SUBCD                               '
                    + #13#10 + '    and  C.BUY_REQ_YN   = ''Y''                                     '
                    + #13#10 + '    and  D.USE_DEPT_CD  = A.DEPT_CD                                 '
//2005-01-15                  +#13#10 + '    and  D.MANA_DEPT_CD = C.MGT_DEPT                                '
                + #13#10 + '    and  E.ASSET_CLS    = B.ASSET_CLS                               '
                    + #13#10 + '    and  E.MTR_CD       = B.MTR_CD                                  '
                    + #13#10 + '    and  E.MTR_SUBCD    = B.MTR_SUBCD                               '
                    + #13#10 + '    and  E.USE_DEPT_CD  = A.DEPT_CD                                 '
//2005-01-15                  +#13#10 + '    and  E.MANA_DEPT_CD = C.MGT_DEPT                                '
                + #13#10 + '    and  D.ASSET_CLS    = B.ASSET_CLS                               '
                    + #13#10 + '    and  D.MTR_CD       = B.MTR_CD                                  '
                    + #13#10 + '    and  D.MTR_SUBCD    = B.MTR_SUBCD                               '
                    + #13#10 + '    and  D.DTE          = (select max(E.DTE)                        '
                    + #13#10 + '                             from GEUSDLDT E                        '
                    + #13#10 + '                            where E.USE_DEPT_CD  =  A.DEPT_CD       '
//2005-01-15                  +#13#10 + '                              and E.MANA_DEPT_CD =  C.MGT_DEPT      '
                + #13#10 + '                              and E.ASSET_CLS    =  B.ASSET_CLS     '
                    + #13#10 + '                              and E.MTR_CD       =  B.MTR_CD        '
                    + #13#10 + '                              and E.MTR_SUBCD    =  B.MTR_SUBCD     '
                    + #13#10 + '                              and E.DTE          <= A.TOUT_DTE)     '
                    + #13#10 + '    and  A.TOUT_CLS     = :TOUT_CLS                                 '
                    + #13#10 + '    and  A.DEPT_CD      = :DEPT_CD                                  '
                    + #13#10 + '    and  A.YR           = :YR                                       '
                    + #13#10 + '    and  A.SEQ          = :SEQ                                      '
                    + #13#10 + '    and  A.BACK_YN      = ''Y''                                     ' //반납승인정보만
                    + #13#10 + '    and  A.SUB_DOC_NO is not null                                    '
                    + #13#10 + '    and  F.DMD_CLS      = substring(A.SUB_DOC_NO,1,1)               '
                    + #13#10 + '    and  F.DEPT_CD      = Str_replace(substring(A.SUB_DOC_NO,2,5),''-'',null) '
                    + #13#10 + '    and  F.YR           = substring(A.SUB_DOC_NO,7,4)               '
                    + #13#10 + '    and  F.SEQ          = convert(int,substring(A.SUB_DOC_NO,11,5))   ';

                memo1.lines.text := SQL.Text;
                Parameters.ParamByName('TOUT_CLS').Value := stxTypeOut.Caption;
                Parameters.ParamByName('DEPT_CD').Value := stxDeptOut.Caption;
                Parameters.ParamByName('YR').Value := stxYearOut.Caption;
                Parameters.ParamByName('SEQ').Value := StrToIntDef(edtSeqOut.Text, 0);

                Open;
                HideWait;
                if (RecordCount <= 0) then begin
                    MessageBox(Self.Handle, '반납 승인  자료가 없습니다.', pMsgTitle, mb_IconInformation);
                end;
                setCombo_CODE(cbEM_CLS_CD, FieldByName('A_EM_CLS_CD').AsString);
            end;
        end; { if boolean end }
        dtpDateOut.Enabled := (CDSetMtr.Tag = DMD_TYPE); //청구조회일경우만 반납 승인 일자 수정가능하도록
    end;


end;

procedure TGE5102S1.chkAllClick(Sender: TObject);
var
    sCheck: string;
begin
    if chkAll.Checked then sCheck := 'Y'
    else sCheck := '';

    with CDSetMtr do begin
        DisableControls;
        First;
        while not (EOF) do
        begin
            Edit;
            FieldByName('SelectFlg').AsString := sCheck;
            if sCheck = 'Y' then
            begin
                if FieldByName('DmdQty').Value > 0 then
                begin
                    FieldByName('OutQty').Value := FieldByName('DmdQty').Value - FieldByName('ToutAccuQty').Value;
                end;
            end;
            Post;
            Next;
        end;
        EnableControls;
    end;
end;

procedure TGE5102S1.dsrMtrStateChange(Sender: TObject);
begin
    with CDSetMtr do begin
        if (Tag = DMD_TYPE) then Exit;
    end;
end;

procedure TGE5102S1.dbnavBtnBeforeAction(Sender: TObject;
    Button: TNavigateBtn);
begin
    with CDSetMtr do begin
        if (State in [dsEdit, dsInsert]) then Exit;

        case Button of
            nbDelete:
                if (FieldByName('ToutEndCd').AsString <> '추가') then begin
                    Edit;
                    FieldByName('ToutEndCd').AsString := '삭제';
                    Post;
                    Abort;
                end;
            nbRefresh: begin
                    if (FieldByName('ToutEndCd').AsString = '삭제') then begin
                        Edit;
                        FieldByName('ToutEndCd').AsString := '';
                        Post;
                    end;
                    Abort;
                end;
        end; { case end }
    end;
end;

{ 수량 변경을 체크하기 위해 처음 조회해온 수량을 담아 둔다. }

procedure TGE5102S1.SetListQty;
begin
    lstQty.Clear;
    with CDSetMtr do begin
        DisableControls;
        First;
        while not (EOF) do begin
            lstQty.Items.Add(FieldByName('MtrCd').AsString +
                FieldByName('MtrSubcd').AsString + '=' +
                FieldByName('OutQty').AsString);
            Next;
        end;
        First;
        EnableControls;
    end;
end;

procedure TGE5102S1.dbgrdMtrEditButtonClick(Sender: TObject);
begin

    with TDBGrid(Sender).DataSource.DataSet do
    begin
        Edit;

        if (FieldByName('SelectFlg').AsString = 'Y') then
        begin
            FieldByName('SelectFlg').Value := '';
            FieldByName('OutQty').Value := 0;
        end
        else
        begin
            FieldByName('SelectFlg').AsString := 'Y';
            if FieldByName('DmdQty').Value > 0 then
            begin
                FieldByName('OutQty').Value := FieldByName('DmdQty').Value - FieldByName('ToutAccuQty').Value;
            end;
        end;
        Post;
    end;

end;

procedure TGE5102S1.btnDeleteClick(Sender: TObject);
var
    rv, nTot, i, nDel, k: LongInt;
    ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO, MGT_DEPT, QTY, oldQTY, STATE_FLG, REAL_QTY,
        DMD_QTY: Variant;
    sMstSave, sEM: string;
    temp: Integer;

    procedure CreateVariant;
    begin
        nTot := CDSetMtr.RecordCount - 1;

        ASSET_CLS := VarArrayCreate([0, nTot], varOleStr);
        MTR_CD := VarArrayCreate([0, nTot], varOleStr);
        MTR_SUBCD := VarArrayCreate([0, nTot], varOleStr);
        LINE_NO := VarArrayCreate([0, nTot], varOleStr);
        MGT_DEPT := VarArrayCreate([0, nTot], varOleStr);
        QTY := VarArrayCreate([0, nTot], varOleStr);
        oldQTY := VarArrayCreate([0, nTot], varOleStr);
        REAL_QTY := VarArrayCreate([0, nTot], varOleStr);
        DMD_QTY := VarArrayCreate([0, nTot], varOleStr);
        STATE_FLG := VarArrayCreate([0, nTot], varOleStr);
    end;

    procedure GetItem;
    begin
        with CDSetMtr do begin
            ASSET_CLS[i] := '1'; //FieldByName('AssetCls').AsString;
            MTR_CD[i] := FieldByName('MtrCd').AsString;
            MTR_SUBCD[i] := FieldByName('MtrSubcd').AsString;
            LINE_NO[i] := FieldByName('Line_No').AsString;
            MGT_DEPT[i] := FieldByName('MgtDept').AsString;
            QTY[i] := FieldByName('OutQty').AsString;
            DMD_QTY[i] := FieldByName('DmdQty').AsString;

            if (sMstSave = 'D') or //2001-02-7LCN 추가
                (FieldByName('ToutEndCd').AsString = '삭제') then begin
                STATE_FLG[i] := 'D';
                Inc(nDel);
            end
            else if (Trim(FieldByName('SelectFlg').AsString) <> '') then
                STATE_FLG[i] := 'I'
            else STATE_FLG[i] := 'E';

            oldQTY[i] := lstQty.Items.Values[FieldByName('MtrCd').AsString +
                FieldByName('MtrSubcd').AsString];

            REAL_QTY[i] := '0';
            if (sMstSave = 'D') then STATE_FLG[i] := 'D';

            Inc(i);
        end;
    end;

begin
    if (CDSetMtr.State in [dsEdit, dsInsert]) then CDSetMtr.Post;
(*
      MessageBox(Self.Handle, '추가/수정을 완료하십시오.', pMsgTitle, mb_IconInformation);
      dbgrdMtr.SetFocus;
      Exit;
   end;
*)
    if (TBitBtn(Sender).Name = 'btnDelete') then
        if (MessageBox(Self.Handle,
            '반납 승인 번호에 해당하는 모든 자료를 삭제합니다.' + #13 +
            '삭제 작업을 계속할까요?',
            pMsgTitle, MB_ICONQUESTION + MB_YESNO) = idNo)
            then Exit;
    CDSetMtr.First;
    temp := 0;
    if not (TBitBtn(Sender).Name = 'btnDelete') then
    begin
 {
    while not(CDSetMtr.Eof) do
    begin
      if CDSetMtr.FieldByName('SelectFlg').AsString = 'Y' then
        inc(temp);
       CDSetMtr.Next;
    end;
    if temp = 0 then begin
      Showmessage('선택된 물품이 없습니다.');
       exit;
    end;

    }
    end;

    ShowWait(2);
    Application.ProcessMessages;

    CreateVariant;
    i := 0;
    nDel := 0;
    sEM := getCOmbo_CODE(cbEM_CLS_CD);

    with CDSetMtr do begin
        DisableControls;
        First;

    //청구조회일경우
        if (Tag = DMD_TYPE) then sMstSave := 'I'
        else if (TBitBtn(Sender).Name = 'btnDelete') then sMstSave := 'D'
        else sMstSave := 'E';

        while not (EOF) do
        begin
            if (Tag = DMD_TYPE) then
            begin //청구조회일경우
                if (FieldByName('SelectFlg').AsString <> '') then GetItem;
            end
            else
            begin
                if (sMstSave = 'D') or (FieldByName('ToutEndCd').AsString <> '')
                    then GetItem;
            end;

            Next;
        end;

        EnableControls;
    end;

    if {(rdoType.ItemIndex = 1) and }(i <= 0) then begin
        HideWait;
        MessageBox(Self.Handle, '저장할 자료가 없습니다.',
            pMsgTitle, MB_ICONINFORMATION);
        Exit;
    end;

    if (nDel = StrToIntDef(stxCnt.Caption, -1)) then sMstSave := 'D';

    rv := ge2_t_04_019(stxType.Caption
        , stxDept.Caption
        , stxYear.Caption
        , stxSeq.Caption
        , stxTypeOut.Caption
        , stxDeptOut.Caption
        , stxYearOut.Caption
        , trim(edtSeqOut.Text)
        , sEM
        , FormatDateTime('YYYY-MM-DD', dtpDateOut.Date)
        , ''
        , stxType.Caption + ConCatDept(stxDept.Caption) + stxYear.Caption + stxSeq.Caption
        , 'Y' //2005-01-13 BACK_YN재정의 (N,null-일반불출, Y-반납, A-일반약품조정, B-통계약품조정,D-일반물품조정
        , IntToStr(CDSetMtr.RecordCount) // 명세 총 수량
        , IntToStr(i) // 명세 수정수량
        , s_UserId
        , FormatDateTime('YYYY-MM-DD', Date) // 수정일
        , sMstSave
        , ASSET_CLS
        , MTR_CD
        , MTR_SUBCD
        , LINE_NO
        , MGT_DEPT
        , QTY
        , oldQTY
        , REAL_QTY
        , DMD_QTY
        , STATE_FLG);

    // 재고재계산 로직을 이곳에 붙인다...
    // 2006-07-27
    for k := 0 to CDSetMtr.RecordCount - 1 do
    begin
        if (Trim(MTR_CD[k]) <> '') and (Trim(STATE_FLG[k]) <> '') then
        begin
            temp := SetStock_GEUSLTDT(MTR_CD[k], FormatDateTime('YYYY-MM-DD', dtpDateOut.Date), stxDeptOut.Caption);
            if (temp <= 0) then
            begin
                ShowMessage('실패');
                Abort;
            end;
        end;
    end;

    HideWait;
    if (temp <= 0) then
    begin
        Exit;
    end;

    MessageBox(Self.Handle, '변경사항을 저장했습니다.',
        pMsgTitle, MB_ICONINFORMATION);

    if (sMstSave <> 'D') then begin
        rdoType.ItemIndex := 0; //반납 승인 조회로 설정 2001-12-29
        edtSeqOut.Text := IntToStr(rv);
        btnSearchClick(btnSearch)
    end
    else begin
        edtSeqOut.Text := '';
        CDSetMtr.Close;
    end;

end;

procedure TGE5102S1.edtSeqOutChange(Sender: TObject);
begin
    if (Length(edtSeqOut.Text) <= 0) then edtSeqOut.Text := '0';
end;

procedure TGE5102S1.dtpDmdFChange(Sender: TObject);
begin
    ed_ReqYr.Text := FormatDateTime('YYYY', dtpDmdF.Date);
end;

procedure TGE5102S1.dtpDateOutChange(Sender: TObject);
begin
    stxYearOut.Caption := FormatDateTime('YYYY', dtpDateOut.Date);
    btnSearchClick(Sender); (*2001-06-28 LCN 추가 (반납 승인 일자수정시 현재고량때문에 재조회*)
end;

procedure TGE5102S1.ControlInit(bTF: Boolean);
begin
    rdoType.Enabled := bTF;
    if bTF then rdoType.ItemIndex := 1
    else rdoType.ItemIndex := 0;
    rdoTypeClick(rdoType);
end;

procedure TGE5102S1.dsrDmdDataChange(Sender: TObject; Field: TField);
begin
    with CDSetDmd do begin
        if RecordCount < 1 then Exit;
     (*2001-02-07LCN수정 ''인게 아니라 'Y'가 아닌걸로  ControlInit(FieldByName('A_TOUT_END_CD').AsString <> 'Y'); *)
        ControlInit(FieldByName('A_TOUT_END_CD').AsString <> 'Y');
    end;

    if CDSetMtr.Active then CDSetMtr.Close;
end;

procedure TGE5102S1.rdoTypeClick(Sender: TObject);
begin
    if Boolean(rdoType.ItemIndex) then begin
        Label30.Font.Color := clRed;
        Label22.Font.Color := clBlack;
        edtSeqOut.Text := '0';
        edtSeqOut.Enabled := False;
        CDSetMtr.Close;
    end else begin
        Label22.Font.Color := clRed;
        Label30.Font.Color := clBlack;
        edtSeqOut.Enabled := True;
    end;
end;

procedure TGE5102S1.btnPreviewClick(Sender: TObject);
begin

    if (GE1107S0 = nil) then Application.CreateForm(TGE1107S0, GE1107S0)
    else BringWindowToTop(GE1107S0.Handle);

    GE1107S0.rdoType.ItemIndex := 0;
    if stxType.Caption = 'C' then GE1107S0.rdoType.ItemIndex := 2;

    GE1107S0.edtDept.Text := stxDept.Caption;
    GE1107S0.stxDept.Caption := stxDept.Caption;
    GE1107S0.stxName.Caption := GetDeptNm(stxDept.Caption);
    GE1107S0.edtRDept.Text := edtOutDept.Text;
    GE1107S0.stxRName.Caption := stxOName.Caption;
    GE1107S0.spnYear.Value := StrToInt(stxYear.Caption);
    GE1107S0.edtSeqF.Text := stxSeq.Caption; // 시작
    GE1107S0.edtSeqT.Text := stxSeq.Caption; // 끝

    GE1107S0.edtOut.Text := stxTypeOut.Caption + '-' +
        stxDeptOut.Caption + '-' +
        stxYearOut.Caption + '-' +
        trim(edtSeqOut.Text);

    GE1107S0.rdoOut.Checked := True;
    GE1107S0.edtOutDte.Text := FormatDateTime('YYYY-MM-DD', dtpDateOut.Date);
    GE1107S0.vtg := 'B';

    GE1107S0.bbt_PreviewClick(GE1107S0.bbt_Preview);

    GE1107S0.Close;

end;

procedure TGE5102S1.edtOutDeptExit(Sender: TObject);
begin
    if edtOutDept.Modified then stxOName.Caption := GetDeptNm(edtOutDept.Text);
end;

procedure TGE5102S1.FormKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if (ActiveControl is TDBGrid) then Exit;
    if (Key = vk_Return) then SelectNext(ActiveControl, True, True);
end;

procedure TGE5102S1.edtOutDeptChange(Sender: TObject);
begin
    stxDeptOut.Caption := edtOutDept.Text;
end;

procedure TGE5102S1.dbgrdDataDrawColumnCell(Sender: TObject;
    const Rect: TRect; DataCol: Integer; Column: TColumn;
    State: TGridDrawState);
begin
    if (CDSetDmd.FieldByName('A_EMR_CLS').AsString <> 'Y') then Exit;

    with dbgrdData.Canvas do begin
        Brush.Color := clRed;
        FillRect(Rect);
        if (Column.Field.DataType = ftInteger) then
            TextOut(Rect.Right - TextWidth(Column.Field.AsString) - 2,
                Rect.Top + 2, Column.Field.AsString)
        else
            TextOut(Rect.Left + 2, Rect.Top + 2, Column.Field.AsString);
    end;
end;

procedure TGE5102S1.edtSeqOutKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if (Key = vk_Return) then btnSearchClick(btnSearch);
end;

procedure TGE5102S1.dbgrdMtrKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if (Key <> vk_Return) then exit;
    SendMessage(dbgrdMtr.handle, WM_KEYDOWN, VK_TAB, 0);

end;

procedure TGE5102S1.combx_ReceDeptClick(Sender: TObject);
begin
    stx_ReceDeptNm.Caption := '';
    if Trim(combx_ReceDept.Text) = '' then Exit;
    with DM1 do
    begin
        CDSet_Eqal.Active := False;
        CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Trim(combx_ReceDept.Text);
        CDSet_Eqal.Active := True;
        stx_ReceDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
    end;

    combx_MgtDept.Text := combx_ReceDept.Text
end;

procedure TGE5102S1.combx_ReceDeptKeyPress(Sender: TObject; var Key: Char);
begin
    if key = #13 then
        Combx_ReceDeptClick(Sender);
end;

procedure TGE5102S1.combx_ReceDeptChange(Sender: TObject);
begin
    combx_ReceDeptClick(Sender);
end;

procedure TGE5102S1.bbt_ReqSelectClick(Sender: TObject);
begin // 등록 전송
(*   2001-05-31LCN     pgeCtrlChange이벤트에서 이동 함 *)
    dtpDateOut.Date := Date; // 반납 승인 일자
    dtpDateOut.Enabled := True;

    edtSeqOut.Text := '0';

    with CDSetDmd do begin
      // 청구 번호 이동
        stxDept.Caption := FieldByName('A_DEPT_CD').AsString;
        stxYear.Caption := FieldByName('A_YR').AsString;
        stxSeq.Caption := FieldByName('A_SEQ').AsString;

        if not (Active) or (RecordCount <= 0) then begin
            Exit;
        end;

        edDmdDte.Text := FieldByName('A_DMD_DTE').AsString;
        try
            dtpDateOut.MinDate := EndDay(FieldByName('A_DEPT_CD').AsString, // 마감일 점검
                FieldByName('A_DMD_DTE').AsString);
            dtpDateOut.Date := StrToDate(FieldByName('A_DMD_DTE').AsString);
        except
            dtpDateOut.MinDate := StrToDate('1800-01-01');
        end;
    end;
(*   2001-05-31LCN     pgeCtrlChange이벤트에서 이동 함 요기까지*)

(* 2001-05-31LCN 추가 *)
    pgeCtrl.ActivePage := tabOut;
    bbt_ReqSelect.Enabled := False;
    rdoType.ItemIndex := 1;
    edtSeqOut.Text := '0';
    btnSearchClick(Sender);

end;

procedure TGE5102S1.pgeCtrlChange(Sender: TObject);
begin
   {2001-11-06LCN 추가 }
    if pgeCtrl.ActivePage = tabDmd then begin
//      btnPreview.Visible := False;
        if CDSetDmd.Active then begin
            btnSearchClick(nil);
        end;
    end;
//   else
//      btnPreview.Visible := True;

    bbt_ReqSelect.Enabled := (pgeCtrl.ActivePage = tabDmd); //2001-05-31LCN 추가
end;

procedure TGE5102S1.combx_ReceDeptExit(Sender: TObject);
begin
    combx_ReceDept.Text := UpperCase(combx_ReceDept.Text);

    if (combx_ReceDept.Text = 'EAFA') or (combx_ReceDept.Text = 'EAFE') or
        (combx_ReceDept.Text = 'EAFM') or (combx_ReceDept.Text = 'EAFF') or
        (combx_ReceDept.Text = 'EAFT') or (combx_ReceDept.Text = 'EAFV') or
        (combx_ReceDept.Text = 'EAFZ') or (combx_ReceDept.Text = 'EAFS') then Close;
end;

procedure TGE5102S1.btnCloseClick(Sender: TObject);
begin
    Close;
end;

procedure TGE5102S1.combx_ReceDeptnmClick(Sender: TObject);
begin
    combx_ReceDept.itemindex := combx_ReceDeptnm.itemindex;
    stx_ReceDeptNm.caption := combx_ReceDeptnm.Text;
    combx_MgtDept.Text := combx_ReceDept.Text
end;

procedure TGE5102S1.CDSetMtrAfterEdit(DataSet: TDataSet);
begin
    if (Trim(DataSet.FieldByName('ToutEndCd').AsString) = '') then
        DataSet.FieldByName('ToutEndCd').AsString := '수정';
end;

procedure TGE5102S1.CDSetMtrAfterOpen(DataSet: TDataSet);
begin

    with CDSetMtr do
    begin
        if RecordCount < 1 then Exit;

        btnSave.Enabled := (CDSetMtr.RecordCount > 0);
        if (Tag = OUT_TYPE) then //반납 승인 조회일경우
        begin
            btnDelete.Enabled := btnSave.Enabled;
            btnPreview.Enabled := True;

            stxDept.Caption := DeleteBar(Copy(FieldByName('SubDocNo').AsString, 2, 5));
            stxYear.Caption := Copy(FieldByName('SubDocNo').AsString, 7, 4);
            stxSeq.Caption := Copy(FieldByName('SubDocNo').AsString, 11, 5);

            try
                dtpDateOut.Date := StrToDate(FieldByName('ToutDte').AsString);
            except
                dtpDateOut.Date := Date;
            end;
            stxCnt.Caption := FieldByName('MtrCnt').AsString;
        end else
            btnDelete.Enabled := False;

        SetListQty;
    end;
end;

procedure TGE5102S1.CDSetMtrAfterPost(DataSet: TDataSet);
var
    nCnt: Integer;
begin
    if (CDSetMtr.Tag = OUT_TYPE) then Exit;

    with CDTmp do begin
        Clone(CDSetMtr);

        nCnt := 0;
        First;
        while not (EOF) do begin
            if (FieldByName('SelectFlg').AsString = 'Y') then Inc(nCnt);
            Next;
        end;
    end;
    stxCnt.Caption := IntToStr(nCnt);
end;

procedure TGE5102S1.CDSetMtrBeforeClose(DataSet: TDataSet);
begin
    if (CDSetMtr.Tag = OUT_TYPE) then Exit;

    with ChkAll do begin
        Enabled := False;
        Checked := False;
    end;
    rdoType.Enabled := True;

    stxCnt.Caption := '';
    btnDelete.Enabled := False;
    btnSave.Enabled := False;
    lstQty.Clear;
end;

procedure TGE5102S1.CDSetMtrBeforePost(DataSet: TDataSet);
begin
    with DataSet do
    begin
        if (Tag = OUT_TYPE) then Exit;

        if (Trim(FieldByName('SelectFlg').AsString) = '') and
            (FieldByName('OutQty').AsFloat = 0) then Exit;

        if (Trim(FieldByName('SelectFlg').AsString) = '') then //불출수량이 존재할경우 선택하지 않아도..선택된것으로 수정  09-30
        begin
            if not (State in [dsInsert, dsEdit]) then Edit;
            FieldByName('SelectFlg').AsString := 'Y';
        end;


        if (FieldByName('DmdQty').AsFloat < FieldByName('OutQty').AsFloat) then
            FieldByName('OutQty').AsFloat := FieldByName('DmdQty').AsFloat;
    end;
end;

procedure TGE5102S1.CDSetDmdBeforeInsert(DataSet: TDataSet);
begin
    Abort;
end;

procedure TGE5102S1.FormShow(Sender: TObject);
begin
    with DM0.CDSCode do begin
        Parameters.ParamByName('I_CODEGUBN').Value := '172';
        Open;
        cbEM_CLS_CD.Items.Clear;
    //청구구분
        while not (EOF) do
        begin
            addComBo_CODE(cbEM_CLS_CD, FieldByName('CODNAME').AsString, FieldByName('CCD').AsString);
            Next;
        end;
        Close;
    end;
end;

end.

