//--------------------------------------------------------------------------------//
//  Form Id     : GE5205S0
//  Description : 사용부서 기타불출관리
//  Remark      :
//  Table       : 전표 번호,
//                사용부서 불출 공통/명세,
//                사용부서 재고원장,
//                사용부서 일통계,
//  DATE        : 1999, 5, 12
//  AUTHOR      : 강 윤 덕
//  REM         : 19991130 김태훈 수신부서가 같은 경우 불출만을 작업 한다.
//--------------------------------------------------------------------------------//
unit GE5205T0;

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
    Db,
    DBCtrls,
    Grids,
    DBGrids,
    Dialogs,
    ComCtrls,
    Buttons,
    ExtCtrls,
    ADODB,
    Variants;

type
    TGE5205S0 = class(TForm)
        Panel1: TPanel;
        btnClose: TBitBtn;
        bbt_Save: TBitBtn;
        bbt_Delete: TBitBtn;
        btn8204: TBitBtn;
        DS_Out: TDataSource;
        Panel3: TPanel;
        Label1: TLabel;
        Label7: TLabel;
        Label8: TLabel;
        Label5: TLabel;
        Label2: TLabel;
        Panel2: TPanel;
        Label6: TLabel;
        Label10: TLabel;
        Label23: TLabel;
        Label13: TLabel;
        stx_OutCls: TStaticText;
        ed_Seq: TEdit;
        edtDept: TEdit;
        dtp_Dte: TDateTimePicker;
        stx_MtrCnt: TStaticText;
        stx_DeptNm: TStaticText;
        bbt_Search: TBitBtn;
        dbgd_EtcOut: TDBGrid;
        DBNavigator1: TDBNavigator;
        lupOut: TDBLookupComboBox;
        lstQty: TListBox;
        stx_ReceDeptNm: TStaticText;
        edtMgtDept: TEdit;
        edtRece: TEdit;
        btnInsert: TBitBtn;
        btnPreview: TBitBtn;
        edYear: TEdit;
        btnPreview1: TBitBtn;
        combx_ReceDeptnm: TComboBox;
        combx_ReceDept: TComboBox;
        CDSet_Out: TADOQuery;
        CDSet_Qry: TADOQuery;
        CDSet_Cloned: TADOQuery;
        CDSet_OutA_LINE_NO: TIntegerField;
        CDSet_OutA_ASSET_CLS: TStringField;
        CDSet_OutA_MTR_CD: TStringField;
        CDSet_OutA_MTR_SUBCD: TStringField;
        CDSet_OutA_QTY: TBCDField;
        CDSet_OutB_RECE_DEPT_CD: TStringField;
        CDSet_OutB_TOUT_DTE: TStringField;
        CDSet_OutB_MTR_CNT: TIntegerField;
        CDSet_OutB_TOUT_CLS_CD: TStringField;
        CDSet_OutC_B_M_STCK_QTY: TBCDField;
        CDSet_OutD_MTR_NM_KOR: TStringField;
        CDSet_OutD_SZ: TStringField;
        CDSet_OutD_MGT_DEPT: TStringField;
        CDSet_OutF_UNT: TStringField;
        CDSet_OutStateFlg: TStringField;
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure btnCloseClick(Sender: TObject);
        procedure dbgd_EtcOutColExit(Sender: TObject);
        procedure bbt_SearchClick(Sender: TObject);
        procedure FormCreate(Sender: TObject);
        procedure btn8204Click(Sender: TObject);
        procedure bbt_SaveClick(Sender: TObject);
        procedure FormActivate(Sender: TObject);
        procedure ed_SeqExit(Sender: TObject);
        procedure lupOutClick(Sender: TObject);
        procedure edtDeptExit(Sender: TObject);
        procedure dtp_DteChange(Sender: TObject);
        procedure DS_OutStateChange(Sender: TObject);
        procedure DBNavigator1BeforeAction(Sender: TObject;
            Button: TNavigateBtn);
        procedure dbgd_EtcOutKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure CDSet_OutBeforeInsert(DataSet: TDataSet);
        procedure DS_OutDataChange(Sender: TObject; Field: TField);
        procedure CDSet_OutBeforePost(DataSet: TDataSet);
        procedure FormKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure dbgd_EtcOutEnter(Sender: TObject);
        procedure edtReceExit(Sender: TObject);
        procedure btnInsertClick(Sender: TObject);
        procedure btnPreviewClick(Sender: TObject);
        procedure btnPreview1Click(Sender: TObject);
        procedure combx_ReceDeptnmClick(Sender: TObject);
        procedure combx_ReceDeptChange(Sender: TObject);
        procedure combx_ReceDeptClick(Sender: TObject);
        procedure combx_ReceDeptExit(Sender: TObject);
        procedure combx_ReceDeptKeyPress(Sender: TObject; var Key: Char);

        procedure CDSet_OutAfterEdit(DataSet: TDataSet);
        procedure CDSet_OutNewRecord(DataSet: TDataSet);
        procedure CDSet_OutAfterOpen(DataSet: TDataSet);
        procedure CDSet_OutAfterPost(DataSet: TDataSet);
        procedure CDSet_OutBeforeClose(DataSet: TDataSet);
    private
          { Private declarations }
        iRecCount, iTotCnt: Integer;
        pMsgTitle: PChar;
    public
          { Public declarations }
    end;

var
    GE5205S0: TGE5205S0;

implementation

uses
    DBT3,
    GE8204T0,
    GEFunc,
    DBT0,
    ge2_t_04_c,
    GE1107T0,
    DBT1,
    GE5205B0,
    GEWait;

{$R *.DFM}

procedure TGE5205S0.FormCreate(Sender: TObject);
begin
    dtp_Dte.Date := Date;
    dtp_Dte.MaxDate := Date;
    edtDept.Text := s_DeptCD; //gsPHMAM;
    dtp_Dte.MinDate := EndDay(edtDept.Text, FormatDateTime('YYYY-MM-DD', Date));

    stx_DeptNm.Caption := GetDeptNm(edtDept.Text);

    edYear.Text := FormatDateTime('YYYY', Date);

    pMsgTitle := StrAlloc(256);
    StrPCopy(pMsgTitle, '사용부서 기타  불출관리');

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

end;

procedure TGE5205S0.FormActivate(Sender: TObject);
var
    i, nPos: Integer;
    sSubCD, sAsset, sCD: string;
begin
    with DM0, CDS176 do
    begin
        if not (Active) then
        begin
            parameters.ParamByName('I_CODEGUBN').Value := '176'; // 불출구분
            Open;
        end;
    end;

    lupOut.KeyValue := '8'; // 기타불출
    lupOutClick(lupOut);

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

        with CDSet_Out do
        begin
            Insert;
            FieldByName('A_ASSET_CLS').AsString := sAsset;
            FieldByName('A_MTR_CD').AsString := sCD;
            FieldByName('A_MTR_SUBCD').AsString := sSubCD;
            dbgd_EtcOutColExit(dbgd_EtcOut);
            Post;
        end;
    end;

    HideWait;
end;

procedure TGE5205S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    DM0.CDS176.Close;
    DM3.CDSet_Eqal.Close;
    DM3.CDCCDept.Close;

    StrDispose(pMsgTitle);
    Action := caFree;
    GE5205S0 := nil;
end;

procedure TGE5205S0.btnCloseClick(Sender: TObject);
begin
    Close;
end;

procedure TGE5205S0.dbgd_EtcOutColExit(Sender: TObject);
var
    sAssetCls, sMtrCd, sSubCd: string;
begin
    if (CDSet_Out.State = dsBrowse) then
        Exit;

    case dbgd_EtcOut.SelectedIndex of
        0..1:
            begin
                sAssetCls := '1';
                sMtrCd := CDSet_Out.FieldByName('A_MTR_CD').AsString;

                if CDSet_Out.FieldByName('A_MTR_SUBCD').AsString = '' then
                    sSubCd := '01'
                else
                    sSubCd := CDSet_Out.FieldByName('A_MTR_SUBCD').AsString;

                CDSet_Cloned.Clone(CDSet_Out);

                if CDSet_Cloned.Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD',
                    VarArrayOf([sAssetCls, sMtrCd, sSubCd]), []) then
                begin

                    if Length(Trim(CDSet_Out.FieldByName('A_MTR_SUBCD').AsString)) > 0 then
                    begin
                        MessageDlg('물품코드가 이미 존재합니다.!!', mtWarning, [mbOK], 0);
                        CDSet_Out.Cancel;
                        dbgd_EtcOut.SelectedField := CDSet_Out.FieldByName('A_MTR_CD'); // 커서의 위치를 맨앞으로 이동
                        dbgd_EtcOut.Setfocus;
                    end;
                    Exit;
                end;

                with CDSet_Qry do
                begin
                    Close;
                    SQL.Clear;
                    SQL.Text := ' select  A.MANA_DEPT_CD    A_MANA_DEPT_CD ,                      '
                        + '         A.UNT             A_UNT          ,                      '
                        + '         B.MTR_NM_KOR      B_MTR_NM_KOR   ,                      '
                        + '         B.SZ              B_SZ           ,                      '
                        + '         C.B_M_STCK_QTY    C_B_M_STCK_QTY                        '
                        + ' from    GEUSDSTT A, GEMTCDIT B, GEUSDLDT C                      '
                        + ' Where   A.ASSET_CLS    = B.ASSET_CLS                            '
                        + ' and     A.MTR_CD       = B.MTR_CD                               '
                        + ' and     A.MTR_SUBCD    = B.MTR_SUBCD                            '
                        + ' and     B.BUY_REQ_YN   = ''Y''                                  '
                        + ' and     C.USE_DEPT_CD  = A.USE_DEPT_CD                          '
                              //2005-01-15                      + ' and     C.MANA_DEPT_CD = B.MGT_DEPT                             '
                    + ' and     C.ASSET_CLS    = A.ASSET_CLS                            '
                        + ' and     C.MTR_CD       = A.MTR_CD                               '
                        + ' and     C.MTR_SUBCD    = A.MTR_SUBCD                            '
                        + ' and     C.DTE          =(select max(E.DTE)                      '
                        + '                            from GEUSDLDT E                      '
                        + '                           where E.USE_DEPT_CD   = A.USE_DEPT_CD '
                              //2005-01-15                      + '                             and E.MANA_DEPT_CD  = B.MGT_DEPT    '
                    + '                             and E.ASSET_CLS     = A.ASSET_CLS   '
                        + '                             and E.MTR_CD        = A.MTR_CD      '
                        + '                             and E.MTR_SUBCD     = A.MTR_SUBCD   '
                        + '                             and E.DTE          <= :DTE )        '
                              //2005-01-15                      + ' and     A.MANA_DEPT_CD = B.MGT_DEPT                             '
                    + ' and     A.USE_DEPT_CD  = :I_USE_DEPT_CD                         '
                        + ' and     A.ASSET_CLS    = :I_ASSET_CLS                           '
                        + ' and     A.MTR_CD       = :I_MTR_CD                              '
                        + ' and     A.MTR_SUBCD    = :I_MTR_SUBCD                           ';
                    parameters.ParamByName('I_USE_DEPT_CD').Value := edtDept.Text; //combx_ReceDept.Text;
                    parameters.ParamByName('I_ASSET_CLS').Value := sAssetCls;
                    parameters.ParamByName('I_MTR_CD').Value := sMtrCd;
                    parameters.ParamByName('I_MTR_SUBCD').Value := sSubCd;
                    parameters.ParamByName('DTE').Value := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
                    Open;

                    if (edtMgtDept.Text = '') then
                        edtMgtDept.Text := FieldByName('A_MANA_DEPT_CD').AsString;

                    if (RecordCount <= 0) then
                    begin
                              //               MessageBox(Self.Handle, PChar(stx_DeptNm.Caption + '물품코드가 존재하지 않습니다.'), pMsgTitle, mb_IconWarning);
                        MessageBox(Self.Handle, PChar(stx_DeptNm.Caption + '에서 관리하지 않는 물품입니다. ' + #13#10 + #13#10 +
                            stx_DeptNm.Caption + '에서 [사용부서물품등록]후 사용하십시오.'), pMsgTitle, mb_IconWarning);
                        CDSet_Out.Cancel;
                        HideWait();
                        Abort;
                        Exit;
                    end;
                         {2005-01-15
                                     if (FieldByName('A_MANA_DEPT_CD').AsString <> edtMgtDept.Text) then begin
                                        MessageBox(Self.Handle, '관리부서가 다릅니다.', pMsgTitle, mb_IconWarning);
                                        CDSet_Out.Cancel;
                                        Abort;
                                        Exit;
                                     end;
                         }
                end;
                with CDSet_Out do
                begin
                    FieldByName('A_MTR_SUBCD').AsString := sSubCd;
                    FieldByName('A_ASSET_CLS').AsString := sAssetCls;
                    FieldByName('A_LINE_NO').AsInteger := iRecCount;
                    FieldByName('D_MTR_NM_KOR').AsString := CDSet_Qry.FieldByName('B_MTR_NM_KOR').AsString;
                    FieldByName('D_SZ').AsString := CDSet_Qry.FieldByName('B_SZ').AsString;
                    FieldByName('F_UNT').AsString := CDSet_Qry.FieldByName('A_UNT').AsString;
                    FieldByName('C_B_M_STCK_QTY').AsFloat := CDSet_Qry.FieldByName('C_B_M_STCK_QTY').AsFloat;
                    FieldByName('A_QTY').AsFloat := 0;
                end;
            end;

    end; // case ends....
end;

procedure TGE5205S0.bbt_SearchClick(Sender: TObject);
begin
    if (ed_Seq.Text = '0') and (edtRece.Text = '') then
    begin
        MessageBox(Self.Handle, '수신부서를 입력하세요.', pMsgTitle, mb_IconInformation);
        edtRece.SetFocus;
        Exit;
    end;

    ShowWait(1);
    Application.ProcessMessages;

    with CDSet_Out do
    begin
        Close;
        SQL.Clear;
        SQL.Text := ' select                                                 '
            + '         A.LINE_NO          A_LINE_NO      ,            '
            + '         A.ASSET_CLS        A_ASSET_CLS    ,            '
            + '         A.MTR_CD           A_MTR_CD       ,            '
            + '         A.MTR_SUBCD        A_MTR_SUBCD    ,            '
            + '         A.QTY              A_QTY          ,            '
            + '         B.RECE_DEPT_CD     B_RECE_DEPT_CD ,            '
            + '         B.TOUT_DTE         B_TOUT_DTE     ,            '
            + '         B.MTR_CNT          B_MTR_CNT      ,            '
            + '         B.TOUT_CLS_CD      B_TOUT_CLS_CD  ,            '
            + '         C.B_M_STCK_QTY     C_B_M_STCK_QTY ,            '
            + '         D.MTR_NM_KOR       D_MTR_NM_KOR   ,            '
            + '         D.SZ               D_SZ           ,            '
            + '         D.MGT_DEPT         D_MGT_DEPT     ,            '
            + '         F.UNT              F_UNT          ,            '
            + '         convert(varchar,'''')  StateFlg                '
            + '  from  GEUSDODT A,  GEUSDOCT B, GEUSDLDT C,            '
            + '        GEMTCDIT D, GEUSDSTT F                          '
            + ' where  B.TOUT_CLS      = A.TOUT_CLS                    '
            + '   and   B.DEPT_CD      = A.DEPT_CD                     '
            + '   and   B.YR           = A.YR                          '
            + '   and   B.SEQ          = A.SEQ                         '
            + '   and   F.USE_DEPT_CD  = A.DEPT_CD                     '
               //2005-01-15                + '   and   F.MANA_DEPT_CD = D.MGT_DEPT                    '
        + '   and   F.ASSET_CLS    = A.ASSET_CLS                   '
            + '   and   F.MTR_CD       = A.MTR_CD                      '
            + '   and   F.MTR_SUBCD    = A.MTR_SUBCD                   '
            + '   and   C.ASSET_CLS    = A.ASSET_CLS                   '
            + '   and   C.MTR_CD       = A.MTR_CD                      '
            + '   and   C.MTR_SUBCD    = A.MTR_SUBCD                   '
            + '   and   C.USE_DEPT_CD  = A.DEPT_CD                     '
               //2005-01-15                + '   and   C.MANA_DEPT_CD = D.MGT_DEPT                    '
        + '   and   C.DTE          =                               '
            + '                  (select  max(E.DTE)                   '
            + '                     from  GEUSDLDT E                   '
            + '                    where  E.USE_DEPT_CD  = A.DEPT_CD   '
               //2005-01-15                + '                      and  E.MANA_DEPT_CD = D.MGT_DEPT  '
        + '                      and  E.ASSET_CLS    = A.ASSET_CLS '
            + '                      and  E.MTR_CD       = A.MTR_CD    '
            + '                      and  E.MTR_SUBCD    = A.MTR_SUBCD '
            + '                      and  E.DTE          <= B.TOUT_DTE '
            + '                  )                                     '
            + '   and   D.ASSET_CLS    = A.ASSET_CLS                   '
            + '   and   D.MTR_CD       = A.MTR_CD                      '
            + '   and   D.MTR_SUBCD    = A.MTR_SUBCD                   '
            + '   and   A.TOUT_CLS     = :TOUT_CLS                     '
            + '   and   A.DEPT_CD      = :DEPT_CD                      '
            + '   and   A.YR           = :YR                           '
            + '   and   A.SEQ          = :SEQ                          ';
        parameters.ParamByName('TOUT_CLS').Value := stx_OutCls.Caption;
        parameters.ParamByName('DEPT_CD').Value := edtDept.Text;
        parameters.ParamByName('YR').Value := edYear.Text;
        parameters.ParamByName('SEQ').Value := StrToIntDef(ed_Seq.Text, 0);
        Open;
    end;

    HideWait;
    if (CDSet_Out.Fields[0].AsString = '') then
    begin
        btnPreview.Enabled := False;
        btnPreview1.Enabled := False;
        if Sender = bbt_Search then
            MessageBox(Self.Handle, '해당 자료가 없습니다.', pMsgTitle, mb_IconInformation);
    end
    else
    begin
        btnPreview.Enabled := True;
        btnPreview1.Enabled := True;
          //       edtRece.Text        := edtDept.Text;
    end;
end;

procedure TGE5205S0.btn8204Click(Sender: TObject);
begin
    GE8204S0 := ShowClientWindow(TGE8204S0, GE8204S0);
    GE8204S0.hCallForm := Self.Handle;
end;

procedure TGE5205S0.bbt_SaveClick(Sender: TObject);
var
    rv, nTot, i, nDel, k: LongInt;
    ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO, QTY, oldQTY, MGT_DEPT,
        REAL_QTY, DMD_QTY, STATE_FLG: Variant;
    Mst_Save: string;

    procedure VariantCreate;
    begin
        nTot := CDSet_Out.RecordCount - 1;
        ASSET_CLS := VarArrayCreate([0, nTot], VarOleStr);
        MTR_CD := VarArrayCreate([0, nTot], VarOleStr);
        MTR_SUBCD := VarArrayCreate([0, nTot], VarOleStr);
        LINE_NO := VarArrayCreate([0, nTot], VarOleStr);
        QTY := VarArrayCreate([0, nTot], VarOleStr);
        oldQTY := VarArrayCreate([0, nTot], VarOleStr);
        MGT_DEPT := VarArrayCreate([0, nTot], VarOleStr);
        REAL_QTY := VarArrayCreate([0, nTot], VarOleStr);
        DMD_QTY := VarArrayCreate([0, nTot], VarOleStr);
        STATE_FLG := VarArrayCreate([0, nTot], VarOleStr);
    end;

begin
    if (CDSet_Out.State in [dsEdit, dsInsert]) then
        CDSet_Out.Cancel;

    if (edtRece.Text = '') then
    begin
        MessageBox(Self.Handle, '수신부서를 입력하세요.', pMsgTitle, mb_IconInformation);
        Exit;
    end;
    if (ed_Seq.Text = '0') then
        Mst_Save := 'I'
    else
        Mst_Save := 'E';
    if (TBitBtn(Sender).Name = 'bbt_Delete') then
    begin
        if (MessageBox(Self.Handle, '불출번호에 해당하는 모든 자료를 삭제합니다.'#13 +
            '삭제 작업을 계속할까요?', pMsgTitle,
            MB_ICONQUESTION + MB_YESNO) = idNo) then
            Exit;
        Mst_Save := 'D';
    end;

    ShowWait(2);
    Application.ProcessMessages;

    VariantCreate;
    i := 0;
    nDel := 0;
    with CDSet_Out do
    begin
        DisableControls;
        First;

        while not (EOF) do
        begin
            if (Mst_Save <> 'E') or (FieldByName('StateFlg').AsString <> '') then
            begin
                ASSET_CLS[i] := FieldByName('A_ASSET_CLS').AsString;
                MTR_CD[i] := FieldByName('A_MTR_CD').AsString;
                MTR_SUBCD[i] := FieldByName('A_MTR_SUBCD').AsString;
                LINE_NO[i] := FieldByName('A_LINE_NO').AsString;
                QTY[i] := FieldByName('A_QTY').AsString;
                MGT_DEPT[i] := edtMgtDept.Text;
                oldQTY[i] := lstQty.Items.Values[FieldByName('A_MTR_CD').AsString +
                    FieldByName('A_MTR_SUBCD').AsString];
                REAL_QTY[i] := '0';
                DMD_QTY[i] := '0';

                if (Mst_Save = 'D') or (FieldByName('StateFlg').AsString = '삭제') then
                begin
                    STATE_FLG[i] := 'D';
                    Inc(nDel);
                end
                else if (FieldByName('StateFlg').AsString = '추가') then
                    STATE_FLG[i] := 'I'
                else
                    STATE_FLG[i] := 'E';

                if (Mst_Save = 'I') then
                    STATE_FLG[nTot] := 'I';
                Inc(i);
            end;
            Next;
        end; { while end }
        EnableControls;
    end;
    if (nDel = (nTot + 1)) then
        Mst_Save := 'D';

    if (i <= 0) then
    begin
        HideWait;
        MessageBox(Self.Handle, '변경사항이 없습니다.', pMsgTitle, MB_ICONINFORMATION);
        Exit;
    end;

    rv := ge2_t_04_019('',
        edtRece.Text,
        '',
        '',
        stx_OutCls.Caption,
        edtDept.Text,
        edYear.Text,
        ed_Seq.Text,
        '',
        FormatDateTime('YYYY-MM-DD', dtp_Dte.Date),
        lupOut.Hint,
        '', // 참조장표번호
        'N', //2005-01-13 BACK_YN재정의 (N,null-일반불출, Y-반납, A-일반약품조정, B-통계약품조정,D-일반물품조정
        stx_MtrCnt.Caption,
        IntToStr(i),
        s_UserId, // 수정자
        FormatDateTime('YYYY-MM-DD', Date), // 수정일
        Mst_Save,
        ASSET_CLS,
        MTR_CD,
        MTR_SUBCD,
        LINE_NO,
        MGT_DEPT,
        QTY,
        oldQTY,
        REAL_QTY,
        DMD_QTY,
        STATE_FLG
        );


    if (rv <= 0) then
    begin
        Exit;
    end;

    // 재고재계산 로직을 이곳에 붙인다...
    // 2006-07-27
    for k := 0 to StrToIntDef(stx_MtrCnt.Caption, 1) - 1 do
    begin
        if (Trim(MTR_CD[k]) <> '') and (Trim(STATE_FLG[k]) <> '') then
        begin
            nDel := SetStock_GEUSLTDT(MTR_CD[k], FormatDateTime('YYYY-MM-DD', dtp_Dte.Date), edtDept.Text);
            if (nDel <= 0) then
            begin
                ShowMessage('실패');
                Abort;
            end;
        end;
    end;
    HideWait;

    if (Mst_Save = 'D') then
        ed_Seq.Text := '0'
    else
        ed_Seq.Text := IntToStr(rv);
    MessageBox(Self.Handle, '변경사항이 저장되었습니다.', pMsgTitle, mb_IconInformation);
    bbt_SearchClick(bbt_Search);
end;

procedure TGE5205S0.ed_SeqExit(Sender: TObject);
begin
    if IsDigit(ed_Seq.Text) then
        Exit;
    ed_Seq.Text := '0';
end;

procedure TGE5205S0.lupOutClick(Sender: TObject);
begin
    with TDBLookupComboBox(Sender) do
        Hint := ListSource.DataSet.FieldByName(KeyField).AsString;
end;

procedure TGE5205S0.edtDeptExit(Sender: TObject);
begin
    if (edtDept.Text = 'EAFA') or (edtDept.Text = 'EAFE') or
        (edtDept.Text = 'EAFM') or (edtDept.Text = 'EAFF') or
        (edtDept.Text = 'EAFT') or (edtDept.Text = 'EAFV') or
        (edtDept.Text = 'EAFZ') or (edtDept.Text = 'EAFS') then
        Close;

    stx_DeptNm.Caption := GetDeptNm(edtDept.Text);

    if ed_Seq.Text = '0' then
    begin
        edtRece.Text := edtDept.Text;
        edtReceExit(Sender);
    end;
end;

procedure TGE5205S0.dtp_DteChange(Sender: TObject);
begin
    edYear.Text := FormatDateTime('YYYY', dtp_Dte.Date);
end;

procedure TGE5205S0.DS_OutStateChange(Sender: TObject);
begin
     {
        with CDSet_Out do
           case State of
              dsEdit :
                 if (FieldByName('StateFlg').AsString = '') then
                    FieldByName('StateFlg').AsString := '수정';
              dsInsert :
                 FieldByName('StateFlg').AsString := '추가';
           end;
          }
end;

procedure TGE5205S0.DBNavigator1BeforeAction(Sender: TObject;
    Button: TNavigateBtn);
begin
    with CDSet_Out do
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
    stx_MtrCnt.Caption := IntToStr(iTotCnt);
end;

procedure TGE5205S0.dbgd_EtcOutKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    case Key of
        vk_Return:
            begin
                PostMessage(dbgd_EtcOut.Handle, wm_KeyDown, vk_Tab, 0);
                Key := 0;
            end;
        vk_Down:
            if (CDSet_Out.State = dsInsert) then
                Key := 0;
    end;
end;

procedure TGE5205S0.CDSet_OutBeforeInsert(DataSet: TDataSet);
begin
    dbgd_EtcOut.SelectedIndex := 0;
end;

procedure TGE5205S0.DS_OutDataChange(Sender: TObject; Field: TField);
var
    bTF: Boolean;
begin
    bTF := not ((CDSet_Out.FieldByName('A_MTR_CD').AsString = '') or
        (CDSet_Out.FieldByName('StateFlg').AsString = '추가'));
    dbgd_EtcOut.Columns[0].ReadOnly := bTF;
    dbgd_EtcOut.Columns[1].ReadOnly := bTF;
end;

procedure TGE5205S0.CDSet_OutBeforePost(DataSet: TDataSet);
begin
    with CDSet_Out do
    begin
        if FieldByName('StateFlg').AsString = '추가' then
        begin
            if (FieldByName('A_QTY').AsFloat > FieldByName('C_B_M_STCK_QTY').AsFloat) then
            begin
                FieldByName('A_QTY').AsFloat := FieldByName('C_B_M_STCK_QTY').AsFloat;
                MessageBox(Self.Handle, '불출수량을 확인하세요.', pMsgTitle, mb_IconInformation);
                Abort;
                Exit;
            end;
        end;
        if (FieldByName('D_MTR_NM_KOR').AsString = '') then
        begin
            MessageBox(Self.Handle, '물품코드를 정확히 입력하세요.', pMsgTitle, mb_IconInformation);
            Abort;
            Exit;
        end;
        if (CDSet_Out.State = dsInsert) then
            Inc(iTotCnt);
    end;
end;

procedure TGE5205S0.FormKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if (ActiveControl is TDBGrid) then
        Exit;
    if (Key = vk_Return) then
        SelectNext(ActiveControl, True, True);
end;

procedure TGE5205S0.dbgd_EtcOutEnter(Sender: TObject);
begin

    if (CDSet_Out.Active) then
        Exit;

    if (edtRece.Text = '') then
    begin
        MessageBox(Self.Handle, '수신부서를 입력하세요.', pMsgTitle, mb_IconInformation);
        edtRece.SetFocus;
        Exit;
    end;

    ed_Seq.Text := '0';
    bbt_SearchClick(Sender);

end;

procedure TGE5205S0.edtReceExit(Sender: TObject);
begin
    stx_ReceDeptNM.Caption := GetDeptNm(edtRece.Text);
end;

procedure TGE5205S0.btnInsertClick(Sender: TObject);
begin
    ed_Seq.Text := '0';
    dtp_Dte.Enabled := True;
    edtRece.Enabled := True;
    combx_ReceDeptnm.Enabled := True; //2005-01-12
    lupOut.Enabled := True;
    bbt_SearchClick(Sender);

    edtRece.SetFocus;
end;

procedure TGE5205S0.btnPreviewClick(Sender: TObject);
begin
    if (GE1107S0 = nil) then
        Application.CreateForm(TGE1107S0, GE1107S0)
    else
        BringWindowToTop(GE1107S0.Handle);

    GE1107S0.edtDept.Text := edtDept.Text;
    GE1107S0.stxDept.Caption := edtDept.Text;
    GE1107S0.stxName.Caption := GetDeptNm(edtDept.Text);

    GE1107S0.edtRDept.Text := edtRece.Text;
    GE1107S0.stxRName.Caption := GetDeptNm(edtRece.Text);

    GE1107S0.spnYear.Value := StrToInt(edYear.Text);
    GE1107S0.edtSeqF.Text := ed_Seq.Text;
    GE1107S0.edtSeqT.Text := ed_seq.Text;

    GE1107S0.edtOut.Text := stx_OutCls.Caption + '-' +
        edtDept.Text + '-' +
        edYear.Text + '-' +
        ed_Seq.Text;

    GE1107S0.rdoOut.Checked := True;
    GE1107S0.edtOutDte.Text := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
    GE1107S0.bbt_PreviewClick(GE1107S0.bbt_Preview);
    GE1107S0.Close;
end;

procedure TGE5205S0.btnPreview1Click(Sender: TObject);
begin
    GE5205R0 := TGE5205R0.Create(Application);

    GE5205R0.QRLabel2.Caption := '불출 번호 : '
        + stx_OutCls.Caption + '-'
        + edtDept.Text + '-'
        + edYear.Text + '-'
        + ed_Seq.Text;
    GE5205R0.QRLabel3.Caption := '수신 부서  : '
        + stx_ReceDeptNm.Caption;
    GE5205R0.QRLabel4.Caption := '불출 부서  : '
        + stx_DeptNm.Caption;
    GE5205R0.QuickRep1.Print;
     //   GE5205R0.QuickRep1.PreviewModal;
    GE5205R0.Close;
end;

procedure TGE5205S0.combx_ReceDeptnmClick(Sender: TObject);
begin
    combx_ReceDept.itemindex := combx_ReceDeptnm.itemindex;
    stx_ReceDeptNm.caption := combx_ReceDeptnm.Text;

    edtRece.Text := combx_ReceDept.Text
end;

procedure TGE5205S0.combx_ReceDeptChange(Sender: TObject);
begin
    combx_ReceDeptClick(Sender);
end;

procedure TGE5205S0.combx_ReceDeptClick(Sender: TObject);
begin
    stx_ReceDeptNm.Caption := '';
    if Trim(combx_ReceDept.Text) = '' then
        Exit;
    with DM1 do
    begin
        CDSet_Eqal.Active := False;
        CDSet_Eqal.parameters.ParamByName('DEPTCD').value := Trim(combx_ReceDept.Text);
        CDSet_Eqal.Active := True;
        stx_ReceDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
    end;
end;

procedure TGE5205S0.combx_ReceDeptExit(Sender: TObject);
begin
    combx_ReceDept.Text := UpperCase(combx_ReceDept.Text);

    if (combx_ReceDept.Text = 'EAFA') or (combx_ReceDept.Text = 'EAFE') or
        (combx_ReceDept.Text = 'EAFM') or (combx_ReceDept.Text = 'EAFF') or
        (combx_ReceDept.Text = 'EAFT') or (combx_ReceDept.Text = 'EAFV') or
        (combx_ReceDept.Text = 'EAFZ') or (combx_ReceDept.Text = 'EAFS') then
        Close;
end;

procedure TGE5205S0.combx_ReceDeptKeyPress(Sender: TObject; var Key: Char);
begin
    if key = #13 then
        Combx_ReceDeptClick(Sender);
end;

procedure TGE5205S0.CDSet_OutAfterEdit(DataSet: TDataSet);
begin
    with CDSet_Out do
    begin
        if (FieldByName('StateFlg').AsString = '') then
            FieldByName('StateFlg').AsString := '수정';
    end;
end;

procedure TGE5205S0.CDSet_OutNewRecord(DataSet: TDataSet);
begin
    with DataSet do
    begin
        Inc(iRecCount);
        FieldByName('A_ASSET_CLS').AsString := '1';
        FieldByName('A_LINE_NO').AsInteger := iRecCount;
        FieldByName('StateFlg').AsString := '추가';
    end;
end;

procedure TGE5205S0.CDSet_OutAfterOpen(DataSet: TDataSet);
begin
    btn8204.Enabled := True;

    with CDSet_Out do
    begin
        if RecordCount < 1 then
            Exit;
        iTotCnt := RecordCount;
        if (iTotCnt > 0) then
        begin
            if FieldByName('B_RECE_DEPT_CD').AsString = '' then
            begin
                edtRece.Text := edtDept.Text;
            end
            else
            begin
                edtRece.Text := FieldByName('B_RECE_DEPT_CD').AsString;
            end;

            stx_ReceDeptNm.Caption := GetDeptNm(edtRece.Text);
            edtMgtDept.Text := FieldByName('D_MGT_DEPT').AsString;
            dtp_Dte.Enabled := False;
            edtRece.Enabled := False;
            combx_ReceDeptnm.Enabled := False; //2005-01-12
            lupOut.Enabled := False;
            stx_MtrCnt.Caption := IntToStr(iTotCnt);
        end;

        try
            dtp_Dte.Date := StrToDate(FieldByName('B_TOUT_DTE').AsString);
            lupOut.KeyValue := FieldByName('B_TOUT_CLS_CD').AsString;
        except
               //       dtp_Dte.Date     := Date;
            lupOut.KeyValue := '8'; // 기타불출
        end;

        DisableControls;
        while not (EOF) do
        begin
            lstQty.Items.Add(FieldByName('A_MTR_CD').AsString +
                FieldByName('A_MTR_SUBCD').AsString + '=' +
                FieldByName('A_QTY').AsString);
            Next;
        end;
        try
            iRecCount := FieldByName('A_LINE_NO').AsInteger;
        except
            iRecCount := 0;
        end;
        First;
        EnableControls;

        btn8204.Enabled := True;
        bbt_Delete.Enabled := (iRecCount > 0);
    end;
end;

procedure TGE5205S0.CDSet_OutAfterPost(DataSet: TDataSet);
begin
    bbt_Save.Enabled := True;
    stx_MtrCnt.Caption := IntToStr(iTotCnt);
end;

procedure TGE5205S0.CDSet_OutBeforeClose(DataSet: TDataSet);
begin
    lstQty.Items.Clear;
    bbt_Delete.Enabled := False;
    bbt_Save.Enabled := False;
    btn8204.Enabled := False;
    stx_MtrCnt.Caption := '0';
    iTotCnt := 0;
end;

end.

