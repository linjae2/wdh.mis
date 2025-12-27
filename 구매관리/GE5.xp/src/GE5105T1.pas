//-------------------------------------------------------------------------------//
//  Form Id     : GE5105S0
//  Description : 월말 재고관리
//  Remark      : 물품코드조회 => 사용부서 재고물품에 등록되어있는 물품만 조회가능
//                                즉, 사용부서가 관리하는 물품만 입력, 조회 가능
//                셋팅:
//                  - 사용량 := 현재고량-실재고량 (사용수량= 불출수량)
//                  - 수신부서 = '',
//                  - 관리부서는 물품에 따라 정해지기때문에 물품코드정보에서 물품으로 단지 참조할 뿐이다.
//                     따라서, 사용부서불출공통/명세 테이블에 셋팅하는 것이 아님.
//                  - 실재고량을 자산관리부 불출물품명세테이블의 청구수량에 셋팅
//                  - 불출구분코드= '4'; // 사용부서 월말 재고관리
//  Table       : 전표 번호,
//                사용부서  불출 공통/명세,
//                사용부서 재고물품,
//                사용부서 일통계(32일자 UPDATE),
//                CDSet_adj의 C_UNT는 물품코드정보의 단위, E_UNT는 사용부서 재고물품의 단위
//
//--------------------------------------------------------------------------------//
unit GE5105T1;

interface

uses
    Windows,
    Messages,
    SysUtils,
    Classes,
    Graphics,
    Controls,
    Forms,
    Db,
    StdCtrls,
    DBCtrls,
    Grids,
    DBGrids,
    ComCtrls,
    Buttons,
    ExtCtrls,
    ADODB,
    variants,
    Dialogs;

type
    TGE5105S1 = class(TForm)
        Panel1: TPanel;
        btnClose: TBitBtn;
        btnSave: TBitBtn;
        btnDelete: TBitBtn;
        btn8204: TBitBtn;
        btn4408: TBitBtn;
        DS_Adj: TDataSource;
        Panel2: TPanel;
        DBNavigator1: TDBNavigator;
        Panel4: TPanel;
        dbgd_Adj: TDBGrid;
        CDSet_MtrQry: TADOQuery;
        CDSet_Cloned: TADOQuery;
        CDSet_Adj: TADOQuery;
        Memo1: TMemo;
        DataSource1: TDataSource;
        CDSet_GEUSDOCT_NO: TADOQuery;
        Panel3: TPanel;
        DS_GEUSDOCT_NO: TDataSource;
        DBGrid1: TDBGrid;
        CDSet_GEUSDOCT_NOTOUT_CLS: TStringField;
        CDSet_GEUSDOCT_NODEPT_CD: TStringField;
        CDSet_GEUSDOCT_NOYR: TStringField;
        CDSet_GEUSDOCT_NOSEQ: TIntegerField;
        CDSet_GEUSDOCT_NOMTR_CNT: TIntegerField;
        Panel5: TPanel;
        Label7: TLabel;
        Label11: TLabel;
        Label23: TLabel;
        Label20: TLabel;
        stxTout_Cls: TStaticText;
        ed_Seq: TEdit;
        edtDept: TEdit;
        stxYear: TStaticText;
        Label2: TLabel;
        edtUse: TEdit;
        stxDept: TStaticText;
        Label8: TLabel;
        dtp_Dte: TDateTimePicker;
        Label3: TLabel;
        cboAcct: TComboBox;
        spdMtr: TSpeedButton;
        Label1: TLabel;
        edtFrom: TEdit;
        spdGo: TSpeedButton;
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure btnCloseClick(Sender: TObject);
        procedure btn8204Click(Sender: TObject);
        procedure FormCreate(Sender: TObject);
        procedure dbgd_AdjColExit(Sender: TObject);
        procedure btnSaveClick(Sender: TObject);
        procedure btn4408Click(Sender: TObject);
        procedure DBNavigator1BeforeAction(Sender: TObject;
            Button: TNavigateBtn);
        procedure CDSet_AdjBeforeClose(DataSet: TDataSet);
        procedure dbgd_AdjKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure CDSet_AdjBeforePost(DataSet: TDataSet);
        procedure DS_AdjDataChange(Sender: TObject; Field: TField);
        procedure FormKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure edtUseExit(Sender: TObject);
        procedure dbgd_AdjEnter(Sender: TObject);
        procedure FormActivate(Sender: TObject);
        procedure spdMtrClick(Sender: TObject);
        procedure CDSet_AdjAfterDelete(DataSet: TDataSet);
        procedure dtp_DteChange(Sender: TObject);
        procedure CDSet_AdjNewRecord(DataSet: TDataSet);
        procedure FormShow(Sender: TObject);
        procedure CDSet_AdjAfterEdit(DataSet: TDataSet);
        procedure CDSet_GEUSDOCT_NOAfterScroll(DataSet: TDataSet);
        procedure CDSet_GEUSDOCT_NOAfterClose(DataSet: TDataSet);
        procedure spdGoClick(Sender: TObject);
        procedure edtUseKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
    private
      { Private declarations }
        iRecCount: Integer;
        pMsgTitle: PChar;
        procedure getMtrQry(aMTR_CD, aMTR_SUBCD: string);
        procedure selGEUSDODT(TOUT_CLS, DEPT_CD, YR, SEQ: string);
        procedure CheckData;
        function selGEUSDOCT_NO(TOUT_DTE: string; SEQ: string = ''): string;
    public
      { Public declarations }
    end;

var
    GE5105S1: TGE5105S1;

implementation

uses GE8204T0,
    GeFunc,
    DBT0,
    DBT3,
    GEWait,
    GegValue,
    ge2_t_03_c,
    GE4408T0,
    DBT1;

{$R *.DFM}

(*-----------------------------------------------
함수명 : selGEUSDOCT_NO
개요   : 조정일자에 등록된 실재고 등록 불출번호를 조회한다.
-----------------------------------------------*)

function TGE5105S1.selGEUSDOCT_NO(TOUT_DTE: string; SEQ: string = ''): string;
begin
    with CDSet_GEUSDOCT_NO do
    begin
        try
            Result := '';

            Close;
            DisableControls;
            SQL.Clear;
            SQL.Text := ' select    B.TOUT_CLS                      TOUT_CLS  '#13#10
                + '         , B.DEPT_CD                       DEPT_CD   '#13#10
                + '         , B.YR                            YR        '#13#10
                + '         , B.SEQ                           SEQ       '#13#10
                + '         , B.MTR_CNT                       MTR_CNT   '#13#10
                + '    from   GEUSDOCT B                                '#13#10
                + '   where   B.DEPT_CD     = ''' + edtUse.Text + '''   '#13#10
                + '     and   B.TOUT_CLS in (''D'')                     '#13#10
                + '     and   B.TOUT_DTE    = ''' + TOUT_DTE + '''   '#13#10
                + '     and   BACK_YN       = ''D''                     '#13#10
                + '     order by B.TOUT_CLS, B.SEQ                      ';

            Memo1.Text := SQL.Text;
{$IFDEF DEBUG}
            Memo1.Visible := True;
{$ENDIF}
            Open;
            if RecordCount > 0 then
                Result := IntToStr(FieldByName('SEQ').AsInteger);
            if StrToIntDef(SEQ, 0) > 0 then
            begin
                while not EOF do
                begin
                    if FieldByName('SEQ').AsInteger = StrToIntDef(SEQ, 0) then
                        break;
                    Next;
                end;
            end;

        finally
            EnableControls;
        end;
    end;
end;

procedure TGE5105S1.CheckData;
begin

   //   spdMtr.Enabled    := False;
    btn8204.Enabled := False;
    btnDelete.Enabled := False;
    btnSave.Enabled := False;

    with CDSet_ADj do
    begin
        if not Active then
            Exit;
        if State in [dsInsert, dsEdit] then
            Post;
        CDset_Cloned.Clone(CDSet_ADJ);
        with CDSet_Cloned do
        begin
            Clone(CDSet_Adj);
            Filtered := False;
            Filter := '';
            Filtered := True;
            Filtered := False;
            Filter := 'StateFlag <> ''''';
            Filtered := True;

            if RecordCount > 0 then
            begin
                if MessageDlg(FieldByName('A_TOUT_DTE').AsString +
                    '의 변경중인 실재고 등록내역을  저장하시겠습니까?'
                    + #13#10 + #13#10 +
                    '[ 저장하지 않을경우 변경정보는 취소됩니다. ]',
                    mtConfirmation, [mbYes, mbNo], 0) = mrYes then
                begin
                    dtp_dte.Date := StrToDate(FieldByName('A_TOUT_DTE').AsString);
                    btnSaveClick(CDSet_ADj);
                end;
            end;
        end;
    end;
end;

procedure TGE5105S1.selGEUSDODT(TOUT_CLS, DEPT_CD, YR, SEQ: string);
begin
    with CDSet_Adj do
    begin
        try

            if StrToIntDef(SEQ, 0) = 0 then
                SEQ := '0';
            dtp_Dte.OnChange := nil;
            disableControls;
            Close;
            SQL.Clear;
            SQL.Text := ' Select A.TOUT_DTE  A_TOUT_DTE,           ' +
                '        A.SEQ       A_SEQ,                ' + //2005-01-11
                '        Convert(Int,A.MTR_CNT) A_MTR_CNT, ' +
                '        Convert(Int,B.LINE_NO) B_LINE_NO, ' +
                '        B.ASSET_CLS B_ASSET_CLS,          ' +
                '        B.MTR_CD  B_MTR_CD,               ' +
                '        B.MTR_SUBCD B_MTR_SUBCD,          ' +
                '        Isnull(Convert(numeric(12,2),B.QTY), 0) QTY, ' +
                '        Isnull(Convert(numeric(12,2),B.REAL_STCK),0) REAL_STCK, ' +
                '        Isnull(Convert(numeric(12,2),B.REAL_STCK),0) OLD_REAL_STCK, ' + //2005-01-13
                '        C.MTR_NM_KOR C_MTR_NM_KOR,        ' +
                '        C.FRM_CLS    C_FRM_CLS,           ' +
                '        C.MGT_DEPT   C_MGT_DEPT,          ' +
                '        C.SZ         C_SZ,                ' +
                '      	 C.UNT        C_UNT,               ' +
                '        E.UNT        E_UNT,               ' +
                '        Isnull(Convert(numeric(12,2),isnull(B.QTY, 0) + isnull(B.REAL_STCK, 0)),0)  CURR_STCK_QTY, ' +
                '        Isnull(Convert(numeric(12,2),B.QTY), 0) OLD_QTY, ' +
                '	       convert(varchar, '''')			 StateFlag   ' +
                ' From GEUSDOCT A, GEUSDODT B, GEMTCDIT C, GEUSDLDT D, GEUSDSTT E  ' +
                ' Where A.TOUT_CLS     = B.TOUT_CLS  ' +
                '   And A.DEPT_CD      = B.DEPT_CD   ' +
                '   And A.YR           = B.YR        ' +
                '   And A.SEQ          = B.SEQ       ' +
                '   And B.ASSET_CLS    = C.ASSET_CLS ' +
                '   And B.MTR_CD       = C.MTR_CD    ' +
                '   And B.MTR_SUBCD    = C.MTR_SUBCD ' +
                '   And C.BUY_REQ_YN   = ''Y''       ' +
                '   And D.ASSET_CLS    = B.ASSET_CLS ' +
                '   And D.MTR_CD       = B.MTR_CD    ' +
                '   And D.MTR_SUBCD    = B.MTR_SUBCD ' +
                '   And D.USE_DEPT_CD  = A.DEPT_CD   ' +
               //2005-01-15                  '   And D.MANA_DEPT_CD = C.MGT_DEPT  '+
            '   And D.ASSET_CLS    = E.ASSET_CLS ' +
                '   And D.MTR_CD       = E.MTR_CD    ' +
                '   And D.MTR_SUBCD    = E.MTR_SUBCD ' +
                '   And D.USE_DEPT_CD  = E.USE_DEPT_CD' +
               //2005-01-15                  '   And D.MANA_DEPT_CD = E.MANA_DEPT_CD '+
            '   And D.DTE          = ( Select	max(E.DTE) from	GEUSDLDT E ' +
                '                      		 where E.USE_DEPT_CD  = A.DEPT_CD  ' +
               //2005-01-15                  '		                         And E.MANA_DEPT_CD = C.MGT_DEPT '+
            '               		         And E.ASSET_CLS    = B.ASSET_CLS' +
                '		                         And E.MTR_CD       = B.MTR_CD   ' +
                '		                         And E.MTR_SUBCD    = B.MTR_SUBCD' +
                '		                         And E.DTE         <= A.TOUT_DTE )' +
                '   And A.BACK_YN      = ''D''        ' +
                '   And A.TOUT_CLS     = ''' + TOUT_CLS + '''' + #13#10 +
                '   And A.DEPT_CD      = ''' + DEPT_CD + '''' + #13#10 +
                '   And A.YR           = ''' + YR + '''' + #13#10 +
                '   And A.SEQ          = ' + SEQ +
                ' Order by B.MTR_CD                   ';

            Open;

            if (RecordCount = 0) then
            begin
                ed_seq.Text := '0';
                Append;
                Exit;
            end;

            try
                iRecCount := CDSet_Adj.RecordCount;
                ed_seq.Text := IntToStr(FieldByName('A_SEQ').AsInteger); //2005-01-11
                if FieldByName('A_TOUT_DTE').AsString <> FormatDateTime('YYYY-MM-DD', dtp_Dte.Date) then
                    dtp_Dte.Date := StrToDate(FieldByName('A_TOUT_DTE').AsString);
                btnDelete.Enabled := True;

            except
                iRecCount := 0;
                ed_Seq.Text := '0';
                btnDelete.Enabled := False;
            end;
            First;
        finally
            EnableControls;
            dtp_Dte.OnChange := dtp_DteChange;
        end;

    end;
    spdMtr.Enabled := True;
    btn8204.Enabled := True;

    dbgd_Adj.SetFocus;
end;

(*-----------------------------------------------
함수명 : getMtrQry
개요   : 재고조정 대상 물품정보를 읽어온다.
특기사항: - 현재일에 이미 실재고등록된 물품은 제외한다.
          - GE2에서 호출한 경우는 약제과 관리계정은 제외한다.
-----------------------------------------------*)

procedure TGE5105S1.getMtrQry(aMTR_CD, aMTR_SUBCD: string);
begin
    with CDSet_MtrQry do
    begin
        Close;
        SQL.Clear;
        SQL.Text := ' select    A.ASSET_CLS                     A_ASSET_CLS                        '#13#10
            + '         , A.MTR_CD                        A_MTR_CD                           '#13#10
            + '         , A.MTR_SUBCD                     A_MTR_SUBCD                        '#13#10
            + '         , isnull(B.MTR_NM_KOR,B.MTR_NM_ENG2)    A_MTR_NM_KOR                 '#13#10
            + '         , B.SZ                            B_SZ                               '#13#10
            + '         , A.UNT                           A_UNT                              '#13#10
            + '         , isnull(C.B_M_STCK_QTY, 0)       STCKQTY                            '#13#10
            + '         , B.FRM_CLS                       B_FRM_CLS                          '#13#10
            + '         , B.MGT_DEPT                      A_MGT_DEPT                         '#13#10
            + '    from   GEUSDSTT A, GEMTCDIT B, GEUSDLDT C                                 '#13#10
            + '   where   B.ASSET_CLS    = A.ASSET_CLS                                       '#13#10
            + '     and   B.MTR_CD       = A.MTR_CD                                          '#13#10
            + '     and   B.MTR_SUBCD    = A.MTR_SUBCD                                       '#13#10
            + '     and   C.USE_DEPT_CD  = A.USE_DEPT_CD                                     '#13#10
            //2005-01-15                + '     and   C.MANA_DEPT_CD = A.MANA_DEPT_CD                                    '#13#10
        + '     and   C.ASSET_CLS    = A.ASSET_CLS                                       '#13#10
            + '     and   C.MTR_CD       = A.MTR_CD                                          '#13#10
            + '     and   C.MTR_SUBCD    = A.MTR_SUBCD                                       '#13#10
            + '     and   C.DTE          =                                                   '#13#10
            + '            (select max(CC.DTE)                                               '#13#10
            + '               from GEUSDLDT CC                                               '#13#10
            + '              where CC.USE_DEPT_CD  = A.USE_DEPT_CD                           '#13#10
            //2005-01-15                + '                and CC.MANA_DEPT_CD = A.MANA_DEPT_CD                          '#13#10
        + '                and CC.ASSET_CLS    = A.ASSET_CLS                             '#13#10
            + '                and CC.MTR_CD       = A.MTR_CD                                '#13#10
            + '                and CC.MTR_SUBCD    = A.MTR_SUBCD                             '#13#10
            + '                and CC.DTE          <= :DTE                                   '#13#10
            + '            )                                                                 '#13#10
            + '     and   A.USE_DEPT_CD  = :I_USE_DEPT_CD                                    '#13#10
            + '     and   A.ASSET_CLS   = ''1''                                              '#13#10
            + '     and   A.MTR_CD      = isnull(rtrim(''' + aMTR_CD + '''), A.MTR_CD)     '#13#10
            + '     and   A.MTR_SUBCD   = isnull(rtrim(''' + aMTR_SUBCD + '''), A.MTR_SUBCD)  '#13#10
            + '     and   B.ACCT_CD     = isnull(rtrim( :I_ACCT_CD ), B.ACCT_CD)             '#13#10
            + '     and   B.MGT_DEPT = ''' + gsPHM + '''                                    '#13#10
//            + '     and   B.MGT_DEPT <> ''' + gsPHM + '''                                    '#13#10
            (* 계정과목별 조회로 물품일괄등록시 현재일에 실재고등록된 물품은 제외한다. 2005-01-11*)
        + '     and   not exists (select ''Y''                                           '#13#10
            + '                         from GEUSDODT  KK , GEUSDOCT JJ                      '#13#10
            + '                        where JJ.TOUT_CLS  IN (''T'',''D'')                   '#13#10
            + '                          and JJ.TOUT_DTE  = :DTE2                            '#13#10
            + '                          and KK.TOUT_CLS  = JJ.TOUT_CLS                      '#13#10
            + '                          and KK.DEPT_CD   = JJ.DEPT_CD                       '#13#10
            + '                          and KK.YR        = JJ.YR                            '#13#10
            + '                          and KK.SEQ       = JJ.SEQ                           '#13#10
            + '                          and KK.ASSET_CLS = B.ASSET_CLS                      '#13#10
            + '                          and KK.MTR_CD    = B.MTR_CD                         '#13#10
            + '                          and KK.MTR_SUBCD = B.MTR_SUBCD                      '#13#10
            + '                          and KK.DEPT_CD   = A.USE_DEPT_CD)                   '#13#10
            // 물품의 코드 정보 정렬을 물품코드, 물품부 코드로 정리한다.
        + '     order by B.MTR_CD, B.MTR_SUBCD                                           ';

        parameters.ParamByName('DTE').Value := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
        parameters.ParamByName('DTE2').Value := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
        parameters.ParamByName('I_USE_DEPT_CD').Value := edtUse.Text;
        parameters.ParamByName('I_ACCT_CD').Value := '';
        if cboAcct.Items.IndexOf(cboAcct.Text) > -1 then //2005-01-11 계정선택시만 하도록
            parameters.ParamByName('I_ACCT_CD').Value := TLabel(cboACCT.Items.Objects[cboAcct.Items.IndexOf(cboAcct.Text)]).Caption;
        Memo1.Text := SQL.Text;
{$IFDEF DEBUG}
        Memo1.Visible := True;
{$ENDIF}
        Open;

    end;
end;

procedure TGE5105S1.FormCreate(Sender: TObject);
begin

    edtUse.Text := s_DeptCd;
    edtUseExit(Sender);
    edtDept.Text := edtUse.Text;
    dtp_dte.MinDate := EndDay(edtDept.Text, FormatDateTime('YYYY-MM-DD', Date));
    dtp_Dte.Date := Date;
    stxYear.Caption := FormatDateTime('YYYY', Date);

    pMsgTitle := StrAlloc(256);
    StrPCopy(pMsgTitle, '사용부서 실재고 등록');
end;

procedure TGE5105S1.FormActivate(Sender: TObject);
var
    i, nPos: Integer;
    sSubCD, sAsset, sCD: string;
begin
    if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then
        Exit;

    GE8204S0.hCallForm := 0;
    ShowWait(5, Self);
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

        with CDSet_Adj do
        begin
            Insert;
            FieldByName('ASSET_CLS').AsString := sAsset;
            FieldByName('MTR_CD').AsString := sCD;
            FieldByName('MTR_SUBCD').AsString := sSubCD;
            dbgd_AdjColExit(dbgd_Adj);
            Post;
        end;
    end;

    HideWait(Self);
end;

procedure TGE5105S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    StrDispose(pMsgTitle);
    Action := caFree;
    GE5105S1 := nil;
end;

procedure TGE5105S1.btnCloseClick(Sender: TObject);
begin
    Close;
end;

procedure TGE5105S1.btn8204Click(Sender: TObject);
begin
    GE8204S0 := ShowClientWindow(TGE8204S0, GE8204S0);
    GE8204S0.hCallForm := Self.Handle;
end;

procedure TGE5105S1.dbgd_AdjColExit(Sender: TObject);
var
    sAssetCls, sMtrCd, sSubCd: string;
    lsPRE_GEUSDOCT_NO: string;
begin
    lsPRE_GEUSDOCT_NO := '';
    if not (CDSet_Adj.State in [dsEdit, dsInsert]) then
        Exit;

    case dbgd_Adj.SelectedIndex of
        0..1:
            begin
                if dbgd_Adj.Fields[0].Text = '' then
                begin
                    MessageDlg('물품코드를 입력하세요!', mtWarning, [mbOK], 0);
                    CDSet_Adj.Cancel;
                    Exit;
                end;

                sAssetCls := '1';
                sMtrCd := CDSet_Adj.FieldByName('B_MTR_CD').AsString;
                if (CDSet_Adj.FieldByName('B_MTR_SUBCD').AsString = '') then
                    CDSet_Adj.FieldByName('B_MTR_SUBCD').AsString := '01';
                sSubCd := CDSet_Adj.FieldByName('B_MTR_SUBCD').AsString;

                getMtrQry(sMtrCd, ''); //재고조정 대상 물품정보를 읽어온다.

                if (CDSet_MtrQry.RecordCount <= 0) then
                begin
                    MessageBox(Self.Handle, '해당부서에 재고조정 대상 물품코드가 없습니다.', pMsgTitle, mb_IconInformation);
                    CDSet_Adj.Cancel;
                    Exit;
                end;

                CDSet_Cloned.Clone(CDSet_Adj);
                if CDSet_Cloned.Locate('B_ASSET_CLS;B_MTR_CD;B_MTR_SUBCD',
                    VarArrayOf([sAssetCls, sMtrCd, sSubCd]), []) then
                begin
                    MessageBox(Self.Handle, '중복되는 물품코드가 있습니다.', pMsgTitle,
                        mb_IconWarning);
                    Exit;
                  //            Abort;
                end;

                with CDSet_Adj do
                begin
                    FieldByName('B_ASSET_CLS').AsString := sAssetCls;
                    FieldByName('C_MTR_NM_KOR').AsString := CDSet_MtrQry.FieldByName('A_MTR_NM_KOR').AsString;
                    FieldByName('C_MGT_DEPT').AsString := CDSet_MtrQry.FieldByName('A_MGT_DEPT').AsString;
                    FieldByName('C_SZ').AsString := CDSet_MtrQry.FieldByName('B_SZ').AsString;
                    FieldByName('E_UNT').AsString := CDSet_MtrQry.FieldByName('A_UNT').AsString;
                    FieldByName('C_FRM_CLS').AsString := CDSet_MtrQry.FieldByName('B_FRM_CLS').AsString;
                    FieldByName('CURR_STCK_QTY').AsFloat := CDSet_MtrQry.FieldByName('STCKQTY').AsFloat;
                    FieldByName('REAL_STCK').AsFloat := CDSet_MtrQry.FieldByName('STCKQTY').AsFloat;
                    FieldByName('StateFlag').AsString := '추가'
                end;

                dbgd_Adj.SelectedIndex := 6; // 실재고량
            end;
    end; // case ends....
end;

procedure TGE5105S1.btnSaveClick(Sender: TObject);
var
    rv, i, nTot, k: integer;
    Mst_Save, NextSEQ: string;
    lsTOUT_DTE: string;
    ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO, MGT_DEPT, QTY,
        oldQTY, REAL_QTY, DMD_QTY, STATE_FLG: Variant;
    liMtr_cnt: Integer;

    procedure VariantCreate;
    begin
        nTot := CDSet_Adj.RecordCount - 1;
        ASSET_CLS := VarArrayCreate([0, nTot], VarOleStr);
        MTR_CD := VarArrayCreate([0, nTot], VarOleStr);
        MTR_SUBCD := VarArrayCreate([0, nTot], VarOleStr);
        LINE_NO := VarArrayCreate([0, nTot], VarOleStr);
        MGT_DEPT := VarArrayCreate([0, nTot], VarOleStr);
        QTY := VarArrayCreate([0, nTot], VarOleStr);
        oldQTY := VarArrayCreate([0, nTot], VarOleStr);
        REAL_QTY := VarArrayCreate([0, nTot], VarOleStr);
        DMD_QTY := VarArrayCreate([0, nTot], VarOleStr);
        STATE_FLG := VarArrayCreate([0, nTot], VarOleStr);
    end;

begin
    liMtr_cnt := 0;
    if (CDSet_Adj.State in [dsEdit, dsInsert]) then
    begin
        CDSet_Adj.Post;
    end;
    lsTOUT_DTE := CDSet_Adj.FieldByName('A_TOUT_DTE').AsString;

    if (StrToIntDef(ed_Seq.Text, 0) = 0) then
        Mst_Save := 'I'
    else
        Mst_Save := 'E';

    if (TBitBtn(Sender).Name = 'btnDelete') then
    begin
        if (MessageBox(Self.Handle, '조정번호에 해당하는 모든 자료를 삭제합니다.'#13 +
            '삭제 작업을 계속할까요?', pMsgTitle,
            MB_ICONQUESTION + MB_YESNO) = idNo) then
            Exit;
        Mst_Save := 'D';
    end;

    ShowWait(2, Self);
    Application.ProcessMessages;

    VariantCreate;
    i := 0;
    nTot := 0;
    with CDSet_Adj do
    begin
        DisableControls;
        First;
        while not (EOF) do
        begin
            if (Mst_Save = 'D') then
                break;

            if (Trim(FieldByName('StateFlag').AsString) <> '') then
            begin
                if (FieldByName('QTY').AsFloat = 0) and
                    (FIeldByName('OLD_REAL_STCK').AsFloat = 0) then //2005-01-13
                begin
                    Next;
                    Continue;
                end;

                ASSET_CLS[i] := FieldByName('B_ASSET_CLS').AsString;
                MTR_CD[i] := FieldByName('B_MTR_CD').AsString;
                MTR_SUBCD[i] := FieldByName('B_MTR_SUBCD').AsString;
                LINE_NO[i] := FieldByName('B_LINE_NO').AsString;
                MGT_DEPT[i] := FieldByName('C_MGT_DEPT').AsString;
                QTY[i] := FieldByName('QTY').AsString;
                oldQTY[i] := FieldByName('OLD_QTY').AsString;
                if (oldQTY[i] = '') then
                    oldQTY[i] := '0';
                REAL_QTY[i] := FieldByName('REAL_STCK').AsString;
                DMD_QTY[i] := '0';

                if (Mst_Save = 'D') or (TrimRight(FieldByName('StateFlag').AsString) = '삭제') then
                begin
                    STATE_FLG[i] := 'D';
                    Inc(nTot);
                    Dec(liMtr_cnt);
                end
                else
                    if (TrimRight(FieldByName('StateFlag').AsString) = '추가') then
                        STATE_FLG[i] := 'I'
                    else
                        STATE_FLG[i] := 'E';

                Inc(i);
            end;
            inc(liMtr_cnt);
            Next;
        end; { while end }
        EnableControls;
    end;

    if (nTot > 0) and (CDSet_Adj.RecordCount = 1) then
        Mst_Save := 'D';

    if (i <= 0) and (Mst_Save <> 'D') then
    begin
        HideWait(Self);
        MessageBox(Self.Handle, '재고조정한  자료가 없습니다.', pMsgTitle, MB_ICONINFORMATION);
        Exit;
    end;

    if lsTOUT_DTE = '' then
        lsTOUT_DTE := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);

    NextSEQ := ge2_t_03_019(stxTout_Cls.Caption, edtDept.Text, stxYear.Caption, ed_Seq.Text,
        lsTOUT_DTE,
        'X',
        'D', //2005-01-13 BACK_YN재정의 (N,null-일반불출, Y-반납, A-일반물품조정, B-통계약품조정,D-일반약품조정
        'Y',
        liMtr_cnt, // 명세수량
        i, // 명세 수정 수량
        s_UserId, // '12345', // 수정자
        FormatDateTime('YYYY-MM-DD', Now), // 수정일
        Mst_Save,
        ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO,
        MGT_DEPT, QTY, oldQTY, REAL_QTY, DMD_QTY, STATE_FLG);

    // 재고재계산 로직을 이곳에 붙인다...
    // 2006-07-27
    for k := 0 to liMtr_cnt - 1 do
    begin
        if (Trim(MTR_CD[k]) <> '') and (Trim(STATE_FLG[k]) <> '') then
        begin
            nTot := SetStock_GEUSLTDT(MTR_CD[k], lsTOUT_DTE, edtUse.Text);
            if (nTot <= 0) then
            begin
                ShowMessage('실패');
                Abort;
            end;
        end;
    end;
    HideWait(Self);
    if StrToIntDef(NextSEQ, 0) <= 0 then
        Exit;

    ed_Seq.Text := NextSEQ;
    MessageBox(Self.Handle, '변경사항이 저장되었습니다.', pMsgTitle, mb_IconInformation);
    if (TBitBtn(Sender).Name = 'btnDelete') then
    begin
        ed_Seq.Text := '';
    end;
    CDSet_Adj.BeforeClose := nil; //저장후 재조회일때는 CLose에서 수정여부 체크안하도록
    selGEUSDOCT_NO(lsTOUT_DTE, ed_Seq.Text); //내역재조회
    CDSet_Adj.BeforeClose := CDSet_AdjBeforeClose;
end;

procedure TGE5105S1.btn4408Click(Sender: TObject);
begin
    if (GE4408S0 = nil) then
        Application.CreateForm(TGE4408S0, GE4408S0)
    else
        BringWindowToTop(GE4408S0.Handle);
end;

procedure TGE5105S1.DBNavigator1BeforeAction(Sender: TObject;
    Button: TNavigateBtn);
begin
    with CDSet_Adj do
        case Button of
            nbDelete:
                begin
                    if (Trim(FieldByName('StateFlag').AsString) = '추가') then
                        Exit;

                    Edit;
                    FieldByName('StateFlag').AsString := '삭제';
                    Post;
                    Abort;
                end;
            nbRefresh:
                begin
                    if (Trim(FieldByName('StateFlag').AsString) = '삭제') then
                    begin
                        Edit;
                        FieldByName('StateFlag').AsString := '';
                        Post;
                    end;
                    Abort;
                end;
        end;
end;

procedure TGE5105S1.CDSet_AdjBeforeClose(DataSet: TDataSet);
begin

   //   spdMtr.Enabled    := False;
    btn8204.Enabled := False;
    btnDelete.Enabled := False;
    btnSave.Enabled := False;

    with DataSet do
    begin
        if not Active then
            Exit;
        if State in [dsInsert, dsEdit] then
        begin
            if Trim(FieldByName('B_MTR_CD').AsString) <> '' then
                Post;
        end;
        CDset_Cloned.Clone(CDSet_ADJ);
        with CDSet_Cloned do
        begin
            Clone(CDSet_Adj);
            Filtered := False;
            Filter := '';
            Filtered := True;
            Filtered := False;
            Filter := 'StateFlag <> ''''';
            Filtered := True;

            if RecordCount > 0 then
            begin
                if MessageDlg(FieldByName('A_TOUT_DTE').AsString +
                    '의 ' + FieldByName('A_SEQ').AsString +
                    '번으로 변경중인 실재고 등록내역을  저장하시겠습니까?'
                    + #13#10 + #13#10 +
                    '[ 저장하지 않을경우 변경정보는 취소됩니다. ]',
                    mtConfirmation, [mbYes, mbNo], 0) = mrYes then
                begin
                    dtp_dte.Date := StrToDate(FieldByName('A_TOUT_DTE').AsString);
                    btnSaveClick(DataSet);
                end;
            end;
        end;
    end;

end;

procedure TGE5105S1.dbgd_AdjKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    case Key of
        vk_Return:
            begin
                PostMessage(dbgd_Adj.Handle, wm_KeyDown, vk_Tab, 0);
                Key := 0;
            end;
        vk_Down:
            if (CDSet_Adj.State = dsInsert) then
                Key := 0;
    end;
end;

procedure TGE5105S1.CDSet_AdjBeforePost(DataSet: TDataSet);
begin
    with DataSet do
    begin
        if (FieldByName('C_MTR_NM_KOR').AsString = '') then
        begin
            HideWait(Self);
            MessageBox(Self.Handle, '물품코드를 정확히 입력하세요.', pMsgTitle, mb_IconInformation);
            Abort;
            Exit;
        end;

        if (FieldByName('REAL_STCK').AsFloat > 999999999) then
        begin
            HideWait(Self);
            MessageBox(Self.Handle, '실재고량이 너무 큽니다.', pMsgTitle, mb_IconInformation);
            Abort;
            Exit;
        end;
        FieldByName('QTY').AsFloat := FieldByName('CURR_STCK_QTY').AsFloat -
            FieldByName('REAL_STCK').AsFloat;
         { 2004-08-19 BeforInsert로 이동
     if (State = dsInsert) then begin
        Inc(iRecCount);
        FieldByName('B_LINE_NO').AsInteger := iRecCount;
        stx_MtrCnt.Caption := IntToStr(iRecCount);
     end; }
    end;
end;

procedure TGE5105S1.DS_AdjDataChange(Sender: TObject; Field: TField);
var
    bTF: Boolean;
begin
    bTF := not ((CDSet_Adj.FieldByName('B_MTR_CD').AsString = '') or
        (Trim(CDSet_Adj.FieldByName('StateFlag').AsString) = '추가'));
    dbgd_Adj.Columns[0].ReadOnly := bTF;
    dbgd_Adj.Columns[1].ReadOnly := bTF;
    btnSave.Enabled := True; //2005-01-13
   //   dbgd_Adj.Columns[6].ReadOnly := bTF;
end;

procedure TGE5105S1.FormKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if (Key = vk_Return) then
    begin
        if (ActiveControl is TDBGrid) then
            Exit;
        SelectNext(ActiveControl, True, True);
    end
    else
        if (Key = vk_F12) then
        begin
            if Memo1.Visible then
                Memo1.Visible := False
            else
                Memo1.Visible := True;
        end;
end;

procedure TGE5105S1.edtUseExit(Sender: TObject);
var
    liInx: Integer;
begin
    liInx := 0;
    Memo1.Lines.Clear;
    cboAcct.Items.Clear;
    if Trim(edtUse.Text) = '' then
        Exit;
    stxDept.Caption := GetDeptNm(edtUse.Text);
    if (stxDept.Caption = '') then
    begin
        MessageBox(Self.Handle, '틀린 부서코드입니다.', pMsgTitle, mb_IconInformation);
        edtUse.SetFocus;
    end;
    edtDept.Text := edtUse.Text;

    with DM3.CDUse_Acct do
    begin
        parameters.ParamByName('I_MGT_DEPT_CD').Value := '';
        parameters.ParamByName('I_USE_DEPT_CD').Value := edtUse.Text; //2005-01-15
        parameters.ParamByName('I_ASSET_CLS').Value := '1';
        Open;

        while not (EOF) do
        begin
            liInx := cboAcct.Items.AddObject(FieldByName('ACCT_NM').AsString, TLabel.Create(cboAcct));
            TLabel(cboAcct.Items.Objects[liInx]).Caption := FieldByName('ACCT_CD').AsString;
            Memo1.Lines.Add(TLabel(cboACCT.Items.Objects[liInx]).Caption);

            Next;
        end;
        Close;
    end;
end;

procedure TGE5105S1.dbgd_AdjEnter(Sender: TObject);
begin
    if CDSet_Adj.Active then
        Exit;

    if (edtDept.Text = '') then
    begin
        MessageBox(Self.Handle, '부서를 입력하세요.', pMsgTitle, mb_IconInformation);
        edtUse.SetFocus;
        Exit;
    end;
   // bbt_AdjSearchClick(bbt_AdjSearch);
end;

procedure TGE5105S1.spdMtrClick(Sender: TObject);
begin
    if cboAcct.Text = '' then
        if (MessageBox(Self.Handle, '모든 계정과목 물품들을 조회하십니까?',
            pMsgTitle, mb_IconQuestion + mb_YesNo) = idNo) then
            Exit;

    try

        ShowWait(10, Self);
        Application.ProcessMessages;

        getMtrQry('', ''); //재고조정 대상 물품정보를 읽어온다.
        if CDSet_MtrQry.RecordCount = 0 then
            Exit;

        if (CDSet_Adj.Active) then
        begin
            if (CDSet_Adj.State in [dsEdit, dsInsert]) then
                CDSet_Adj.Post;

            if (StrToIntDef(ed_Seq.Text, 0) > 0) and (CDSet_Adj.RecordCount > 0) then
            begin
                if MessageDlg(' 조회한 물품에 대해 새로운 등록번호를 생성하시겠습니까?' + #13#10 + #13#10 +
                    ' [YES-신규등록번호]   [NO-현재번호] ', mtConfirmation, [mbYes] + [mbNo], 0) = mrYes then
                begin
                    iRecCount := 0;
                    ed_Seq.Text := '0';
                    selGEUSDODT(stxTout_Cls.Caption, edtDept.Text, stxYear.Caption, ed_Seq.Text); //내역재조회
                end;
            end
            else
            begin
                iRecCount := 0;
                ed_Seq.Text := '0';
                  //selGEUSDODT(stxTout_Cls.Caption, edtDept.Text, stxYear.Caption , ed_Seq.Text);    //내역재조회
            end;
        end
        else
        begin
            iRecCount := 0;
            ed_Seq.Text := '0';
            selGEUSDODT(stxTout_Cls.Caption, edtDept.Text, stxYear.Caption, ed_Seq.Text); //내역재조회;
        end;

        with CDSet_MtrQry do
        begin
            CDSet_Adj.DisableControls;
            CDSet_Adj.BeforePost := nil; //2004-08-19 CDSet_AdjBeforePost
            while not (EOF) do
            begin

                CDSet_Cloned.Clone(CDSet_Adj);
                if CDSet_Cloned.Locate('B_ASSET_CLS;B_MTR_CD;B_MTR_SUBCD',
                    VarArrayOf([FieldByName('A_ASSET_CLS').AsString,
                    FieldByName('A_MTR_CD').AsString,
                        FieldByName('A_MTR_SUBCD').AsString]), []) then
                begin
                    Next;
                    Continue;
                end;

                CDSet_Adj.Append;
                CDSet_Adj.FieldByName('B_ASSET_CLS').AsString := FieldByName('A_ASSET_CLS').AsString;
                CDSet_Adj.FieldByName('B_MTR_CD').AsString := FieldByName('A_MTR_CD').AsString;
                CDSet_Adj.FieldByName('B_MTR_SUBCD').AsString := FieldByName('A_MTR_SUBCD').AsString;
                CDSet_Adj.FieldByName('C_MTR_NM_KOR').AsString := FieldByName('A_MTR_NM_KOR').AsString;
                CDSet_Adj.FieldByName('C_MGT_DEPT').AsString := FieldByName('A_MGT_DEPT').AsString;
                CDSet_Adj.FieldByName('C_SZ').AsString := FieldByName('B_SZ').AsString;
                CDSet_Adj.FieldByName('E_UNT').AsString := FieldByName('A_UNT').AsString;
                CDSet_Adj.FieldByName('C_FRM_CLS').AsString := FieldByName('B_FRM_CLS').AsString;
                CDSet_Adj.FieldByName('CURR_STCK_QTY').AsFloat := FieldByName('STCKQTY').AsFloat;
                CDSet_Adj.FieldByName('REAL_STCK').AsFloat := FieldByName('STCKQTY').AsFloat;
                CDSet_Adj.FieldByName('StateFlag').AsString := '추가';
                  //         dbgd_AdjColExit(dbgd_Adj);            2004-08-19 물품에 대한 정보를 이미 조회했는데...colexit에서 다시 조회해서 시간이 오래걸림.
                CDSet_Adj.Post;
                if (CDSet_Adj.State = dsInsert) then
                    Break;
                Next;
            end;
            CDSet_Adj.First;
            dbgd_Adj.SelectedIndex := 6; // 실재고량
            CDSet_Adj.BeforePost := CDSet_AdjBeforePost; //2004-08-19
            CDSet_Adj.EnableControls;
            Close;
        end;
    finally
        HideWait(Self);
    end;
end;

procedure TGE5105S1.CDSet_AdjAfterDelete(DataSet: TDataSet);
begin
    Dec(iRecCount);
end;

procedure TGE5105S1.dtp_DteChange(Sender: TObject);
var
    lsSEQ: string;
begin
    try
        CDSet_GEUSDOCT_NO.AfterScroll := CDSet_GEUSDOCT_NOAfterScroll;
        CDSet_GEUSDOCT_NO.DisableControls;
      //일자에 재고조정내역이 있는지 체크
        lsSEQ := selGEUSDOCT_NO(FormatDateTime('YYYY-MM-DD', dtp_Dte.Date));
        with CDSet_ADJ do
        begin
            //데이터 셋이 닫혀있을경우 open조회
            if not Active then
            begin
                selGEUSDODT(stxTout_Cls.Caption, edtDept.Text, FormatDateTime('YYYY', dtp_Dte.Date), lsSEQ); //내역조회
                Exit;
            end;
            //일자와 기조회된 작업일자가 같을경우 exit
            if FormatDateTime('YYYY-MM-DD', dtp_Dte.Date) = FieldByName('A_TOUT_DTE').AsString then
                Exit;

            stxYear.Caption := Copy(DateToStr(dtp_Dte.Date), 1, 4);

            //일자에 재고조정내역이 없고 기존에 실재고 신규등록작업을 하고 있었을경우
            if (lsSEQ = '') and (StrToIntDef(ed_Seq.Text, 0) = 0) then
            begin
                stxYear.Caption := Copy(DateToStr(dtp_Dte.Date), 1, 4);
                if State in [dsInsert, dsEdit] then
                begin
                    if Trim(FieldByName('B_MTR_CD').AsString) <> '' then
                        Post;
                end;

                if (RecordCount > 0) then
                begin
                        //해당일자의 현재고로 기존에 실재고 등록한 물품의 현재고량을 수정한다.
                    BeforePost := nil;
                    disableControls;
                    First;
                    while not (EOF) do
                    begin
                              //재고수량 재 설정
                        getMtrQry(FieldByName('B_MTR_CD').AsString, FieldByName('B_MTR_SUBCD').AsString);
                        if State in [dsEdit, dsInsert] then
                            Post;
                        Edit;
                        FieldByName('CURR_STCK_QTY').AsFloat := CDSet_MtrQry.FieldByName('STCKQTY').AsFloat;
                        if FieldByName('QTY').AsFloat = 0 then
                        begin
                            FieldByName('REAL_STCK').AsFloat := CDSet_MtrQry.FieldByName('STCKQTY').AsFloat;
                        end
                        else
                        begin
                            FieldByName('QTY').AsFloat := FieldByName('CURR_STCK_QTY').AsFloat
                                - FieldByName('REAL_STCK').AsFloat;
                        end;
                        Next;
                    end;
                    BeforePost := CDSet_AdjBeforePost;
                    enableControls;
                    Exit;
                end;
            end;
            selGEUSDODT(stxTout_Cls.Caption, edtDept.Text, FormatDateTime('YYYY', dtp_Dte.Date), lsSEQ); //내역조회
        end;

    finally
        CDSet_GEUSDOCT_NO.AfterScroll := CDSet_GEUSDOCT_NOAfterScroll;
        CDSet_GEUSDOCT_NO.EnableControls;
        stxYear.Caption := FormatDateTime('YYYY', dtp_Dte.Date);
    end;
end;

procedure TGE5105S1.CDSet_AdjNewRecord(DataSet: TDataSet);
begin
    dbgd_Adj.SelectedIndex := 0;
    with DataSet do
    begin
        Inc(iRecCount);
        FieldByName('A_TOUT_DTE').AsString := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
        FieldByName('B_LINE_NO').AsInteger := iRecCount;
        FieldByName('StateFlag').AsString := '추가'; //2005-01-04
    end;
end;

procedure TGE5105S1.FormShow(Sender: TObject);
begin
    edtUseExit(nil); //2005-01-11
    dtp_DteChange(nil);
end;

procedure TGE5105S1.CDSet_AdjAfterEdit(DataSet: TDataSet);
begin
   //2005-01-04
    if DataSet.FieldByName('StateFlag').AsString <> '추가' then
        DataSet.FieldByName('StateFlag').AsString := '수정';
end;

procedure TGE5105S1.CDSet_GEUSDOCT_NOAfterScroll(DataSet: TDataSet);
begin
    with DataSet do
    begin

        stxTout_Cls.Caption := FieldByName('TOUT_CLS').AsString;
        edtDept.Text := FieldByName('DEPT_CD').AsString;
        stxYear.Caption := FieldByName('YR').AsString;
        ed_Seq.Text := IntToStr(FieldByName('SEQ').AsInteger);

         //해당 조정번호의 내역 조회2005-01-12
        selGEUSDODT(FieldByName('TOUT_CLS').AsString,
            FieldByName('DEPT_CD').AsString,
            FieldByName('YR').AsString,
            FieldByName('SEQ').AsString);
    end;
end;

procedure TGE5105S1.CDSet_GEUSDOCT_NOAfterClose(DataSet: TDataSet);
begin
   ///   CDSet_Adj.Close;
end;

procedure TGE5105S1.spdGoClick(Sender: TObject);
begin
    try
        if not CDSet_ADJ.Active then
            Exit;
        if CDSet_ADJ.Locate('B_MTR_CD', edtFrom.Text, []) then
            dbgd_Adj.SetFocus;
    except
    end;
end;

procedure TGE5105S1.edtUseKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if KEY = VK_RETURN then
        edtUseExit(Sender);
end;

end.

