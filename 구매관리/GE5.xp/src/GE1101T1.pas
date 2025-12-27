{==============================================================================
   화일이름 : GE1101T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 청구관리 물품 청구관리
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
   비    고 : (1).입고된 내용이 있을 때는 삭제가 안되게 한다.
                  공통 :불출완료코드, 불출누계수량
                  명세 :불출완료코드, 불출누적수량
              (2).사용부서 재고flag가 A, B인 것은 사용부서 재고물품 유, 무를
                  점검한다.(CDS_Flag)

              1999-11-08 수신부서가 사용부서일 경우 사용부서에 재고원장이 있는지
                         점검하고 하나의 물품청구에 대해서 같은 사용부서 만이
                         나올수 있게 예를 들어 사용부서 물품중 약제부물품을 청구시
                         계속 약제부 물품만 청구 할수 있게 한다.
              2002.06.10  청구 set 을 2번 했을때 카운터에 문제 발생
                          ed_seq <> 0 이 아닐때 의 카운터 로직 수정
 ==============================================================================}
unit GE1101T1;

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
    ComCtrls,
    Spin,
    Buttons,
    ExtCtrls,
    Grids,
    DBGrids,
    Dialogs,
    Menus,
    Math,
    variants,
    ADODB;

type
    TGE1101S1 = class(TForm)
        DS1: TDataSource;
        lstQty: TListBox;
        PopupMenu1: TPopupMenu;
        N1: TMenuItem;
        DS0: TDataSource;
        DS0_1: TDataSource;
        Panel2: TPanel;
        Label2: TLabel;
        Label9: TLabel;
        Label13: TLabel;
        Label3: TLabel;
        Label4: TLabel;
        Label8: TLabel;
        Label11: TLabel;
        stx_MtrCnt: TStaticText;
        curr_dte: TDateTimePicker;
        pl_DataView: TPanel;
        Panel3: TPanel;
        dbgd0: TDBGrid;
        Panel6: TPanel;
        bbtSelect: TBitBtn;
        Panel5: TPanel;
        dbgd1: TDBGrid;
        DBNavigator1: TDBNavigator;
        Panel1: TPanel;
        bbtExit: TBitBtn;
        bbtSave: TBitBtn;
        bbtDelete: TBitBtn;
        bbtMtr_find: TBitBtn;
        bbtPreview1107r0: TBitBtn;
        btnInsert: TBitBtn;
        lbl_Msg: TLabel;
        CDSet1: TADOQuery;
        CDSet0: TADOQuery;
        CDSet0_1: TADOQuery;
        CDSet2: TADOQuery;
        CDSet_Cloned: TADOQuery;
        LB1: TListBox;
        Memo1: TMemo;
        Label10: TLabel;
        spbDept: TSpeedButton;
        cbb_DEPT: TComboBox;
        Label1: TLabel;
        bbtFind: TBitBtn;
        edtOut: TEdit;
        stxOut: TStaticText;
        cbEM_CLS_CD: TComboBox;
        edtRec: TEdit;
        St_Mgt_nm: TStaticText;
        dtpDate: TDateTimePicker;
        cbPREORDER_YN: TCheckBox;
        St_Dept_cd: TStaticText;
        Se_Yr: TSpinEdit;
        ed_seq: TEdit;
        cbDMD_CLS: TComboBox;
        bbtDmd_Find1: TSpeedButton;
        bbtDmd_Find: TSpeedButton;
    DateTimePicker1: TDateTimePicker;
    Label5: TLabel;
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure bbtExitClick(Sender: TObject);
        procedure bbtFindClick(Sender: TObject);
        procedure dbgd1ColExit(Sender: TObject);
        procedure dbgd1KeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure bbtMtr_findClick(Sender: TObject);
        procedure bbtDmd_FindClick(Sender: TObject);
        procedure bbtSaveClick(Sender: TObject);
        procedure DBNavigator1BeforeAction(Sender: TObject;
            Button: TNavigateBtn);
        procedure bbtPreview1107r0Click(Sender: TObject);
        procedure ed_seqExit(Sender: TObject);
        procedure DS1DataChange(Sender: TObject; Field: TField);
        procedure ed_seqChange(Sender: TObject);
        procedure FormKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure edtRecChange(Sender: TObject);
        procedure btnInsertClick(Sender: TObject);
        procedure Check_Bx1Click(Sender: TObject);
        procedure dtpDateExit(Sender: TObject);
        procedure spbDeptClick(Sender: TObject);
        procedure N1Click(Sender: TObject);
        procedure dtpDateChange(Sender: TObject);
        procedure cbb_DEPTClick(Sender: TObject);
        procedure bbtSelectClick(Sender: TObject);
        procedure CDSet0_1_backupAfterOpen(DataSet: TDataSet);
        procedure dbgd0DblClick(Sender: TObject);
        procedure FormShow(Sender: TObject);
        procedure dbgd1TitleClick(Column: TColumn);
        procedure CDSet1NewRecord(DataSet: TDataSet);
        procedure CDSet1AfterEdit(DataSet: TDataSet);
        procedure cbPREORDER_YNClick(Sender: TObject);
        procedure dbgd1Enter(Sender: TObject);
        procedure CDSet1AfterInsert(DataSet: TDataSet);
        procedure CDSet1AfterOpen(DataSet: TDataSet);
        procedure CDSet1AfterPost(DataSet: TDataSet);
        procedure CDSet1BeforePost(DataSet: TDataSet);
        procedure CDSet1AfterClose(DataSet: TDataSet);
        procedure cbEM_CLS_CDClick(Sender: TObject);
        procedure cbEM_CLS_CDEnter(Sender: TObject);
        procedure dtpDateEnter(Sender: TObject);
        procedure cbDMD_CLSClick(Sender: TObject);
        procedure edtRecEnter(Sender: TObject);
        procedure edtOutKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure FormDestroy(Sender: TObject);
        procedure dbgd1DrawColumnCell(Sender: TObject; const Rect: TRect;
            DataCol: Integer; Column: TColumn; State: TGridDrawState);
        procedure ed_seqKeyPress(Sender: TObject; var Key: Char);
        procedure edtRecExit(Sender: TObject);
        procedure edtOutExit(Sender: TObject);
        procedure edtRecKeyPress(Sender: TObject; var Key: Char);
    procedure FormActivate(Sender: TObject);
    private
      { Private declarations }
        sMgtDept, AFTER_MTR_YN: string;
        nLineNo: Integer;
        pMsgTitle: PChar;
        EndData: Boolean;

        iCDSet1RecCnt: Integer;
        pop: Boolean;
        function setMTR_CD_INFO(sAssetCls, sMtrCd, sSubCd: string; INS_YN: Boolean): Boolean;
        procedure setUSER_MTR_INFO(sAssetCls, sMtrCd, sSubCd: string);
        procedure CheckDept; //2005-01-04
        procedure setEM_CLS_CD(aDEPT: string; aRECE_DEPT: string = '');
        function Order_Count_Checking: Integer;
    public
      { Public declarations }
    end;

var
    GE1101S1: TGE1101S1;

implementation

uses
    ge2_t_02_c,
    GEFunc,
    DBT0,
    GE8204T0,
    GE1105T0,
    GE8206T0,
    DBT1,
    DBT3,
    GEWait,
    GEgValue,
    GE1107T0,
    GE1103T0,
    GWFuncs;
//  ge2_t_02_c, DModule3, GEFunc, DBT0, GE8204T0, GE1107T0, GE1105T0,
//  GE8206T0, GE1103T0, Main, Main5, DBT1, GEgValue;

{$R *.DFM}

procedure TGE1101S1.setEM_CLS_CD(aDEPT: string; aRECE_DEPT: string = '');
var
    oldCode: string;
begin
    oldCode := getCombo_CODE(cbEM_CLS_CD);
    try
        with CDSet2 do
        begin
            Close;
            with SQL do
            begin
                Clear;
                ADD('select                              ');
                ADD('    EM_DEPT_CD,                     ');
                ADD('    WARD_CD                         ');
                ADD('from GEEMDEPT                       ');
                ADD('where WARD_CD    = ''' + aDEPT + ''' ');
                ADD('  and EM_DEPT_CD like isnull(rtrim(''' + aRECE_DEPT + '''), ''%'') ');
            end;
            Open;
        end;

        with DM0.CDSCode do
        begin
            Close;
            Parameters.ParamByName('I_CODEGUBN').Value := '172';
            Open;

            Filtered := False;
            Filter := '';
            Filter := ' (CODEGUBN = ''172'') ';
         {
         A	일반
         B	응급
         C	비품
         D	비품반납
         E	잉여반납
         }

            if (CDSet2.RecordCount = 0) then //비품사용부서가 아닐경우 비품/비품반납항목 제외
            begin
                if aRECE_DEPT <> gsPHM then
                begin
               //수신부서가 약국이 아닐경우 비품반납/잉여반납 항목 제외
                    Filter := Filter + ' and ((CCD <> ''D'') and (CCD <> ''E''))  ';
                end
                else
                begin
               //일반,응급
                    Filter := Filter + ' and ((CCD <> ''C'') and (CCD <> ''D''))  ';
                end;
            end
            else
            begin
                if aRECE_DEPT <> gsPHM then
                begin
               //수신부서가 약국이 아닐경우 비품반납/잉여반납 항목 제외
                    Filter := Filter + ' and ((CCD <> ''D'') and (CCD <> ''E''))  ';
                end;
            end;
            Filtered := True;

            cbEM_CLS_CD.Items.Clear;
         //청구구분
            First;
            while not (EOF) do
            begin
                addComBo_CODE(cbEM_CLS_CD, FieldByName('CODNAME').AsString, FieldByName('CCD').AsString);
                Next;
            end;
            Close;
        end;

    finally
        setCombo_CODE(cbEM_CLS_CD, oldCode);
    end;

    cbEM_CLS_CDClick(nil);

end;

(*---------------------------------------------
함수명 : CheckDept
개요   : 부서코드 체크
---------------------------------------------*)

procedure TGE1101S1.CheckDept;
var
    bVisible: Boolean;
begin
    bVisible := False;

   //2004-09-21 약국은 관리부서이면서 사용부서역할을 병행하므로 수정
    if (getCombo_CODE(cbb_DEPT, edtRec.Text) <> '') and
        (edtRec.Text <> gsPHM) then
        bVisible := True;

   // 수신부서가 관리부서로 초기치 set
    bbtDmd_Find.Visible := bVisible;
    bbtDmd_Find1.Visible := False;

   // 관리부서가 아닐 때 청구set
   {
   if (bVisible <> True) and (St_Mgt_nm.Caption <> '') then
      bbtDmd_Find1.Visible := False;
    }
end;

(*---------------------------------------------
함수명 : setUSER_MTR_INFO
개요   : 물품코드에 대해 사용부서 단위, 현재고량 조회
인수   :  sAssetCls, sMtrCd, sSubCd : 물품코드
---------------------------------------------*)

procedure TGE1101S1.setUSER_MTR_INFO(sAssetCls, sMtrCd, sSubCd: string);
begin
    with CDSet2 do
    begin
      //사용부서의 물품정보조회 -GEFunc.pas
        getUSE_MTR_INFO(CDSet2, edtOut.Text, sAssetCls, sMtrCd, sSubCd, ''
                      , FormatDateTime('YYYY-MM-DD', dtpDate.Date));
        Memo1.Text := SqL.Text;
        if (RecordCount >= 1) then
        begin
            if not (CDSet1.State in [dsInsert, dsEdit]) then
                CDSet1.Edit;
            CDSet1.FieldByName('ConvUnt').AsString := FieldByName('UNT').AsString; //부서단위=사용부서의 단위
            CDSet1.FieldByName('StckQty').AsFloat := FieldByName('B_M_STCK_QTY').AsFloat; //현재고량 = 사용부서 재고량
        end;
    end;
end;

(*---------------------------------------------
함수명 : setMTR_CD_INFO
개요   : 물품코드기본정보와 사용부서 단위, 현재고량 조회
인수   :  sAssetCls, sMtrCd, sSubCd : 물품코드
          INS_YN : 추가입력여부
---------------------------------------------*)

function TGE1101S1.setMTR_CD_INFO(sAssetCls, sMtrCd, sSubCd: string; INS_YN: Boolean): Boolean;
var
    lsMGT_DEPT: string;
begin
    Result := False;
    lsMGT_DEPT := '';

   //일반청구나, 응급청구가 아닐경우는
   //비품청구, 비품반납,잉여반납청구는 모두 약에 관련된 부분이므로 관리부서를 약제과로 설정
   //2005-01-13
    if (getCombo_CODE(cbEM_CLS_CD) <> 'A') and (getCombo_CODE(cbEM_CLS_CD) <> 'B') then
    begin
        lsMGT_DEPT := gsPHM;
    end;

    with CDSet2 do
    begin // 물품기본정보

      //자산관리부서의 물품정보조회 -GEFunc.pas
        getMTR_INFO(CDSet2, sAssetCls, sMtrCd, sSubCD, lsMGT_DEPT, FormatDateTime('YYYY-MM-DD', dtpDate.Date));
        Memo1.Text := SqL.Text;

        Result := (RecordCount <= 0);
        if Result then
        begin
            MessageBox(Self.Handle, '물품코드가 없습니다. 물품코드를 확인하십시오.', pMsgTitle, mb_IconWarning);
            CDSet1.Cancel;
            dbgd1.SelectedIndex := 0; //1022
            Exit;
        end;

        if INS_YN then //신규등록물품일경우 사후정산물품 체크
        begin
            if AFTER_MTR_YN = 'N' then
            begin
                if FieldByName('AFTER_MTR_YN').AsString = 'Y' then
                begin
                    MessageDlg('사후정산물품입니다.!! 별도로 작업하세요!!'
                        + #13 + #13 + '현재 기본물품을 청구하고 있습니다', mtWarning, [mbOK], 0);
                    CDSet1.Cancel;
                    dbgd1.SelectedIndex := 0; //1022
                    Result := True;
                    Exit;
                end;
            end;
        end;

      (*관리부서의 물품기본정보 참조하여 물품기본정보 설정*)
        if not (CDSet1.State in [dsInsert, dsEdit]) then
            CDSet1.Edit;
        sMgtDept := FieldByName('MGT_DEPT').AsString;
        CDSet1.FieldByName('ASSET_CLS').AsString := FieldByName('ASSET_CLS').AsString;
        CDSet1.FieldByName('MTR_NM_KOR').AsString := FieldByName('MTR_NM_KOR').AsString;
        CDSet1.FieldByName('SZ').AsString := FieldByName('SZ').AsString;
        CDSet1.FieldByName('Unt').AsString := FieldByName('UNT').AsString; //관리부서용 포장단위
        CDSet1.FieldByName('ConvUnt').AsString := FieldByName('CONV_UNT').AsString; //부서단위=사용부서의 단위
        CDSet1.FieldByName('StckQty').AsFloat := 0; //현재고량 = 0

    end; { with CDSet2 end }
   (*비품 반납의 경우 병동비품현황테이블에서 데이타 가져오는걸로 설정한다. 2006-07-26 *)
    //if (getCombo_CODE(cbEM_CLS_CD) = 'D') then
    if (GetEM_CLS_CD_Return(cbEM_CLS_CD.Text) = 'C') OR (GetEM_CLS_CD_Return(cbEM_CLS_CD.Text) = 'D') then
    begin
      //사용부서의 물품정보조회 -GEFunc.pas
        getUSE_MTR_INFO3(CDSet2,edtOut.Text,sAssetCls,sMtrCd,sSubCd,'',FormatDateTime('YYYY-MM-DD', dtpDate.Date));
        if (CDSet2.RecordCount >= 1) then
        begin
            if not (CDSet1.State in [dsInsert, dsEdit]) then
                CDSet1.Edit;
            CDSet1.FieldByName('ConvUnt').AsString := CDSet2.FieldByName('UNT').AsString; //부서단위=사용부서의 단위
            CDSet1.FieldByName('StckQty').AsFloat := CDSet2.FieldByName('B_M_STCK_QTY').AsFloat; //현재고량 = 사용부서 재고량
        end;
    end
    else
    begin
        setUSER_MTR_INFO(CDSet1.FieldByName('ASSET_CLS').AsString, CDSet1.FieldByName('MTR_CD').AsString, CDSet1.FieldByName('MTR_SUBCD').AsString);
    end;

    if INS_YN then //신규등록물품일경우 수신부서의 관리물품여부 체크
    begin
        with CDSet2 do
        begin
            Close;
         (*관리부서 물품인지 체크 *)
            ParamCheck := False;
            SQL.Clear;
            SQL.Add(' select MTR_CD from  GEMTCDIT                        ');
            SQL.Add('  where MTR_CD    = ''' + sMtrCd + '''                 ');
            SQL.Add('    and MTR_SUBCD = ''' + sSubCd + '''                 ');
            SQL.Add('    and MGT_DEPT  = ''' + Trim(edtRec.Text) + '''      ');
            Open;

         //수신부서가 관리부서가 아니거나, 일반/응급 청구가 아닐경우 사용부서 재고여부 체크 2005-01-24
            if (RecordCount = 0) or
                ((getCombo_CODE(cbEM_CLS_CD) <> 'A') and (getCombo_CODE(cbEM_CLS_CD) <> 'B')) then
            begin
                Close;
                ParamCheck := False;
                SQL.Clear;
                SQL.Add(' select MTR_CD from GEUSDSTT                         ');
                SQL.Add('  where MTR_CD       = ''' + sMtrCd + '''              ');
                SQL.Add('    and MTR_SUBCD    = ''' + sSubCd + '''              ');
                SQL.Add('    and USE_DEPT_CD  = ''' + Trim(edtRec.Text) + '''   ');

                Open;
                if RecordCount = 0 then
                begin
                    Close;
                    Sql.Clear;
                    Sql.Add('SELECT MGT_DEPT FROM GEMTCDIT');
                    Sql.Add(' WHERE MTR_CD = ''' + sMtrCd + ''' ');
                    Sql.Add('   AND MTR_SUBCD = ''' + sSubCd + ''' ');
                    Open;

                    if (RecordCount < 1) and (Trim(edtRec.Text) <> '') then //2005-01-24
                    begin
                        MessageBox(Self.Handle, PChar(St_Mgt_nm.Caption + '에 등록되지 않는 물품입니다. ' + #13#10 + #13#10 +
                            St_Mgt_nm.Caption + '에서 [사용부서물품등록]후 사용하십시오.'), pMsgTitle, mb_IconInformation);
                        CDSet1.Cancel;
                        Result := True;
                        dbgd1.SelectedIndex := 0;
                        exit;
                    end
                    else
                    begin
                        edtRec.Text := FieldByName('MGT_DEPT').AsString;
                        edtRecExit(edtRec);
                    end;
                end;
            end;
        end;
    end; //end-if INS_YN then
end;

//---------------------------------------------------------------------------

procedure TGE1101S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    DM0.CDS182.Close;

    DM3.CDTact.Close;
    DM3.CDDeptNM.Close;

    StrDispose(pMsgTitle);

    Action := caFree;

end;

procedure TGE1101S1.bbtExitClick(Sender: TObject);
begin
    Close;
end;

procedure TGE1101S1.bbtFindClick(Sender: TObject);
begin
   {2004-08-27
     if (Trim(ed_seq.Text) = '') or (Trim(ed_seq.Text) = '0')  then
     begin
       Showmessage('청구번호를 입력후 조회하세요');
       ed_seq.SetFocus;
       exit;
     end;
   }
    try

        lbl_Msg.Caption := '';
        ShowWait(1);
        Application.ProcessMessages;
        cbPREORDER_YN.Enabled := True;
        cbPREORDER_YN.Checked := False;
        CDSet1.Beforepost := nil;
        CDSet1.DisableControls;

        LB1.Items.Add('bbtFindClick');

        with CDSet1 do
        begin
            Close;

            ParamCheck := False;
            SQL.Clear;
            SQL.ADD('select                                                                 ');
            SQL.ADD('     A.DMD_CLS                      DMD_CLS      ,                     ');
            SQL.ADD('     A.DEPT_CD                      DEPT_CD      ,                     ');
            SQL.ADD('     A.YR                           YR           ,                     ');
            SQL.ADD('     A.SEQ                          SEQ          ,                     ');
            SQL.ADD('     A.RECE_DEPT_CD                 RECE_DEPT_CD ,                     ');
            SQL.ADD('     A.DMD_DTE                      DMD_DTE      ,                     ');
            SQL.ADD('     A.USER_DATE                    USER_DATE    ,                     ');
            // 원무과 정창우선생 요청 사용부서의 혼란으로 입력 날짜와 실제 청구받고 싶은 날짜로 구분해달라.
            SQL.ADD('     isnull(rtrim(A.EM_CLS_CD),''A'')   EM_CLS_CD    ,                 ');
            SQL.ADD('     A.MTR_CNT                      MTR_CNT      ,                     ');
            SQL.ADD('     A.TOUT_END_CD                  TOUT_END_CD  ,                     ');
            SQL.ADD('     A.EMR_CLS                      EMR_CLS      ,                     ');
            SQL.ADD('     B.LINE_NO                      LINE_NO      ,                     ');
            SQL.ADD('     B.ASSET_CLS                    ASSET_CLS    ,                     ');
            SQL.ADD('     B.MTR_CD                       MTR_CD       ,                     ');
            SQL.ADD('     B.MTR_SUBCD                    MTR_SUBCD    ,                     ');
            SQL.ADD('     D.MTR_CD                       USE_MTR_CD   ,                     ');
            SQL.ADD('     B.DMD_QTY                      DMD_QTY      ,                     ');
            SQL.ADD('     C.MTR_NM_KOR                   MTR_NM_KOR   ,                     ');
            SQL.ADD('     ISNULL(C.DEL_YN,''N'')         DEL_YN       ,                     ');
            SQL.ADD('     C.SZ                           SZ           ,                     ');
            SQL.ADD('     C.MGT_DEPT                     MGT_DEPT     ,                     ');
            SQL.ADD('     A.PREORDER_YN                  PREORDER_YN  ,                     ');
            SQL.ADD('     isnull(D.SOME_STCK, 0)         SOME_STCK,                         ');
            SQL.ADD('     isnull(D.CONV_UNT, C.UNT)      Unt,                               '); //포장단위-관리부서단위
            SQL.ADD('     isnull(D.UNT     , E.USE_UNT)  ConvUnt,                           '); //부서단위-사용부서단위
//            SQL.ADD('     isnull(D.CONV_QTY, E.USE_CONV_QTY )     ConvQty,                  ');
            SQL.ADD('     isnull(convert(numeric(10,2), D.CONV_QTY), E.USE_CONV_QTY)     ConvQty, ');
            // 원무과 이영숙 계장님 요청에 의해  GEMDPSRT 테이블의 USE_CONV_QTY 의 사이즈를 (10,2) 로 조정하였으므로,
            // GEUSDSTT 테이블의 CONV_QTY 컬럼을 (10,2) 로 조정함. 2007-04-02 
            SQL.ADD('     convert(numeric, 0)            StckQty,                           ');
            SQL.ADD('     convert(numeric, 0)            TOUT,                              ');
            SQL.ADD('     FEECD_YN = (case C.FEECD when NULL then ''N'' else ''Y'' end),    ');
            SQL.ADD('     GW_STEP                        GW_STEP,                           ');
            SQL.ADD('     GW_DOCID                       GW_DOCID,                          ');
            SQL.ADD('     ''    ''                              StateFlag                   ');
            SQL.ADD('  from GEREQCMT A, GEREQDET B, GEMTCDIT C, GEUSDSTT D, GEMDPSRT E      ');
            SQL.ADD('  where A.DMD_CLS        = ''' + cbDMD_CLS.Text + '''                      ');
            SQL.ADD('    and A.DEPT_CD        = ''' + St_Dept_cd.Caption + '''                  ');
            SQL.ADD('    and A.YR             = ''' + Se_Yr.Text + '''                          ');
            SQL.ADD('    and A.SEQ            = ' + IntToStr(StrToIntDef(ed_seq.Text, 0)));
            SQL.ADD('    and B.DMD_CLS        = A.DMD_CLS                                   ');
            SQL.ADD('    and B.DEPT_CD        = A.DEPT_CD                                   ');
            SQL.ADD('    and B.YR             = A.YR                                        ');
            SQL.ADD('    and B.SEQ            = A.SEQ                                       ');
            SQL.ADD('    and C.ASSET_CLS      = B.ASSET_CLS                                 ');
            SQL.ADD('    and C.MTR_CD         = B.MTR_CD                                    ');
            SQL.ADD('    and C.MTR_SUBCD      = B.MTR_SUBCD                                 ');
            SQL.ADD('    and E.ASSET_CLS      = B.ASSET_CLS                                 ');
            SQL.ADD('    and E.MTR_CD         = B.MTR_CD                                    ');
            SQL.ADD('    and E.MTR_SUBCD      = B.MTR_SUBCD                                 ');
            SQL.ADD('    and C.BUY_REQ_YN     = ''Y''                                       ');
            SQL.ADD('    and D.USE_DEPT_CD   =* A.DEPT_CD                                   ');
            SQL.ADD('    and D.ASSET_CLS     =* C.ASSET_CLS                                 ');
            SQL.ADD('    and D.MTR_CD        =* C.MTR_CD                                    ');
            SQL.ADD('    and D.MTR_SUBCD     =* C.MTR_SUBCD                                 ');
            SQL.ADD('   ORDER BY MTR_NM_KOR, MTR_CD                                ');
            memo1.text := Sql.text;
            Open;

            if RecordCount > 0 then
            begin
                cbPREORDER_YN.Enabled := false;
                if CDSet1.FieldByName('PREORDER_YN').AsString = 'Y' then
                    cbPREORDER_YN.Checked := True
                else
                    cbPREORDER_YN.Checked := false;
            end;

            dbgd1.Update;
            Last; // 추가 작업을 위해 마지막 line no을 가진다.
            nLineNo := FieldByName('LINE_NO').AsInteger;
            while not (BOF) do
            begin
                nLineNo := Max(nLineNo, FieldByName('LINE_NO').AsInteger);
            //마지막 line number가 가장 큰 값이 되어야 함 - 2000년 5월 26일 배병헌

                lstQty.Items.Add(FieldByName('MTR_CD').AsString +
                    FieldByName('MTR_SUBCD').AsString + '=' +
                    FieldByName('DMD_QTY').AsString);

            (*사용부서로 물품코드등록된것은  사용부서 단위, 현재고량 조회 *)
                if Trim(FieldByName('USE_MTR_CD').AsString) = FieldByName('MTR_CD').AsString then
                begin
                    CDSet1.AfterEdit := nil;
               (*물품코드 사용부서 단위, 현재고량 조회 *)
                    setUSER_MTR_INFO(FieldByName('ASSET_CLS').AsString,
                        FieldByName('MTR_CD').AsString,
                        FieldByName('MTR_SUBCD').AsString);
                    CDSet1.AfterEdit := CDSet1AfterEdit;
                end;
                Prior;
            end; //while end}
            Last; //2002.11.11
        end; //end-with CDSet1

        with CDSet1 do
        begin
            if (Trim(FieldByName('MTR_CD').AsString) = '') then
                if (TBitBtn(Sender).Name = 'bbtFind') then
                    if EndData then
                    begin
                        dtpDate.Enabled := False; // 19991122 김태훈
                        lbl_Msg.Caption := '불출된 청구번호입니다.'; (* 2001-03-02  추가 *)
                    end;
        end;

        bbtSave.Enabled := False;
        btnInsert.Enabled := True;

      //2002.06.10
        iCDSet1RecCnt := CDSet1.RecordCount;
        if CDSet1.RecordCount = 0 then
        begin
            CDSet1.Insert;
        end
        else
        begin
         //2004-09-06
            stx_MtrCnt.Caption := IntToStr(iCDSet1RecCnt);
            edtRec.Text := CDSet1.FieldByName('RECE_DEPT_CD').AsString;
        end;

      //dbgd1.SetFocus;

    finally
        HideWait;
        if CDSet1.RecordCount > 0 then
        begin
            CDSet1.First;
        end;
        CDSet1.beforepost := CDSet1BeforePost;
        CDSet1.EnableControls;
    end;
end;

procedure TGE1101S1.dbgd1ColExit(Sender: TObject);
var
    sAssetCls, sMtrCd, sSubCd: string;
begin
    if (CDSet1.State = dsBrowse) then
        Exit;

    if (St_Mgt_nm.Caption = '') then
    begin
      {    MessageBox(Self.Handle, '수신부서를 입력하세요.', pMsgTitle,
                     mb_IconInformation);
          CDSet1.Cancel;
          Abort;
          Exit;  2005-01-24 수신부서를 입력하지 않을경우 물품의 관리부서로 설정}
    end;

    case dbgd1.SelectedIndex of
        0:
            begin
                if crtMtr_cd_UseChecking(Trim(CDSet1.FieldByName('MTR_CD').AsString)) > 0 then
                begin
                    ShowMessage('현재 물품코드가 사용중지된 품목입니다. 확인하시기 바랍니다.');
                    CDSet1.Cancel;
               //Abort;
               //CDSet1.FieldByName('MTR_CD').AsString := '';
                    dbgd1.SelectedIndex := 0;
                    exit;
                end;
                dbgd1.SelectedIndex := 1;
            //CDSet1.FieldByName('DEL_YN').AsString := 'N';
            end;
        1:
            begin
                if (CDSet1.FieldByName('MTR_CD').AsString = '') then
                begin
                    Exit;
                end;

                if CDSet1.FieldByName('MTR_SUBCD').IsNull then
                    CDSet1.FieldByName('MTR_SUBCD').AsString := '01';

                sAssetCls := CDSet1.FieldByName('ASSET_CLS').AsString;
                sMtrCd := CDSet1.FieldByName('MTR_CD').AsString;
                sSubCd := CDSet1.FieldByName('MTR_SUBCD').AsString;

                //청구구분이 A:일반청구,B:응급청구 일경우는 선납체크
                if (getCombo_CODE(cbEM_CLS_CD) = 'A') or
                    (getCombo_CODE(cbEM_CLS_CD) = 'B') then
                begin
                    // 선납체크
                    CDSet2.Close;
                    with CDSet2.SQL do
                    begin
                        Clear;
                        ADD(' select ISNULL(PREORDER_YN, ''N'') PREORDER_YN         ');
                        ADD('   from GEMTCDIT                                       ');
                        ADD('  where ASSET_CLS = ''1''                              ');
                        ADD('    and MTR_CD    = ''' + sMtrCd + '''                 ');
                        ADD('    and MTR_SUBCD = ''' + sSubCd + '''                 ');
                    end;
                    CDSet2.Open;
                    if cbPREORDER_YN.Checked = True then
                    begin
                        if CDSet2.FieldByName('PREORDER_YN').AsString = 'N' then
                        begin
                            ShowMessage('해당 물품은 선납물품이 아닙니다. 선납물품으로 등록후 사용하세요');
                            CDSet1.Cancel;
                            dbgd1.SelectedIndex := 0;
                            CDSet1.Append;
                            exit;
                        end;
                    end;
                    if cbPREORDER_YN.Checked = False then
                    begin
                        if CDSet2.FieldByName('PREORDER_YN').AsString = 'Y' then
                        begin
                            ShowMessage('해당 물품은 선납물품입니다. 선납물품청구를 체크하세요');
                            CDSet1.Cancel;
                            dbgd1.SelectedIndex := 0;
                            CDSet1.Append;
                            exit;
                        end;
                    end;
                end;

            //jsr
                if CDSet1.FieldByName('LINE_NO').AsInteger < 1 then
                begin
                    Inc(nLineNo);
                    CDSet1.FieldByName('LINE_NO').AsInteger := nLineNo;
                end; // if end
            //-----------------------------------------------------------------

                if (CDSet1.State = dsInsert) then
                begin
                    CDSet_Cloned.Clone(CDSet1);
                    if CDSet_Cloned.Locate('ASSET_CLS;MTR_CD;MTR_SUBCD', VarArrayOf([sAssetCls, sMtrCd, sSubCd]), []) then
                    begin
                  (*---- 2001-02-07  추가 subcode사용하므로 0번째는 제외 ----*)
                        if dbgd1.SelectedIndex <> 0 then
                        begin
                            MessageBox(Self.Handle, '중복되는 물품코드가 있습니다.', pMsgTitle, mb_IconWarning);
                            CDSet1.Cancel;
                            CDSet1.Append;
                            Abort;
                        end;
                        Exit;
                    end;
                end;

            (*물품코드기본정보와 사용부서 단위, 현재고량 조회*)
            //2005-01-05 재고자산으로 자산구분 한정
                if setMTR_CD_INFO('1', sMtrCd, sSubCd, TRUE) then
                begin
                    CDSet1.Cancel;
                    CDSet1.Append;
                    Exit;
                end;

                if CDSet1.FieldByName('DMD_QTY').AsString = '' then
                    CDSet1.FieldByName('DMD_QTY').AsFloat := 0;
                dbgd1.SelectedIndex := 7; // 청구수량 위치로

            end; // 0..1 end

        8: cbPREORDER_YN.Enabled := false;

    end; // case end
end;

procedure TGE1101S1.dbgd1KeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    Application.ProcessMessages;
    case Key of
        vk_Return:
            begin
                SendMessage(dbgd1.Handle, wm_KeyDown, vk_Tab, 0);
                Key := 0;
            end;
        vk_Down:
            if (CDSet1.State = dsInsert) then
                Key := 0;
    end;
end;

procedure TGE1101S1.bbtMtr_findClick(Sender: TObject);
begin
    if Trim(edtRec.Text) = '' then
    begin
        showmessage('수신부서를 입력후 조회하세요');
        exit;
    end;

    if CDSet1.State in [dsEdit] then
        CDset1.Post;
    GE8204S0 := ShowClientWindow(TGE8204S0, GE8204S0);
    GE8204S0.Temp_Dept_NM := St_Mgt_nm.Caption;
    GE8204S0.hCallForm := Self.Handle;
    GE8204S0.cboDeptNM.Text := St_Mgt_nm.Caption;
    GE8204S0.FormCreate(Sender);
    GE8204S0.bbt_SelectClick(Sender);
end;

procedure TGE1101S1.bbtDmd_FindClick(Sender: TObject); //청구물품SET 테이블을 조회한다
begin
    with CDSet0 do
    begin
        DisableControls;
        Close;
        with SQL do
        begin
            Clear;
            ADD('select  distinct DEPT_CD, ');
            ADD('		    DMD_SET_CD,       ');
            ADD('		    SET_NM,            ');
//            ADD('		    CONVERT(INTEGER,DMD_SET_CD) SEQ ');
            ADD('		    DMD_SET_CD  SEQ ');
            ADD('from 	GEREQSTT                  ');
            ADD('where   DEPT_CD = ''' + edtOut.Text + '''      ');
            ADD('  and SET_NM is not null        ');
            ADD(' ORDER BY SEQ');

        end;
        Open;
        EnableControls;
    end;
end;

function TGE1101S1.Order_Count_Checking: Integer;
var
    i: Integer;
    MstSave, sFlg: string;
begin
    with CDSet1 do
    begin
        DisableControls;
        i := 0;
        if (Trim(ed_Seq.Text) = '') then
            MstSave := 'I'
        else
            MstSave := 'E';

        First;
        while not (EOF) do
        begin
         // 현재 사용중인 물품에 대해서만 청구를 혀...20050615
            sFlg := Trim(FieldByName('StateFlag').AsString);
            if Trim(FieldByName('DEL_YN').AsString) <> 'Y' then
            begin
                if ((MstSave = 'I') or (sFlg <> '')) and
                    (FieldByName('DMD_QTY').AsFloat > 0) then
                begin
                    Inc(i);
                end; { if end }
            end;
            Next;
        end; { while end }
        EnableControls;
    end; { with end }
    Result := i;
end;

procedure TGE1101S1.bbtSaveClick(Sender: TObject);
var
    rv, nTot, ii, j: LongInt;
    i, gun: Integer;
    oldQty, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, DMD_QTY, StateFlg,
        MGT_DEPT, UNT, CONV_UNT, CONV_QTY: Variant;
    sFlg, sEM, sEMR, MstSave, sYear, sDate, sNow: string;

    procedure CreateVariant;
    begin

        nTot := CDSet1.RecordCount - 1;

      //    LB1.Items.add('nTot= '+inttostr(nTot));
        LINE_NO := VarArrayCreate([0, nTot], varOleStr);
        ASSET_CLS := VarArrayCreate([0, nTot], varOleStr);
        MTR_CD := VarArrayCreate([0, nTot], varOleStr);
        MTR_SUBCD := VarArrayCreate([0, nTot], varOleStr);
        DMD_QTY := VarArrayCreate([0, nTot], varOleStr);
        oldQTY := VarArrayCreate([0, nTot], varOleStr);
        StateFlg := VarArrayCreate([0, nTot], varOleStr);
        MGT_DEPT := VarArrayCreate([0, nTot], varOleStr); //2003.09.29 kds
        UNT := VarArrayCreate([0, nTot], varOleStr); //2003.09.29 kds
        CONV_UNT := VarArrayCreate([0, nTot], varOleStr); //2003.09.29 kds
        CONV_QTY := VarArrayCreate([0, nTot], varOleStr); //2003.09.29 kds
    end;

begin
    if isGWProcessing(CDSet1, 'GEREQCMT') then
    begin
        ShowMessage('그룹웨어 결재 자료입니다.');
    end;

    try
        try
         //	CDSet1.Edit;
            if CDSet1.State in [dsInsert, dsEdit] then
                CDSet1.Post;
         // 19991122 김태훈
            if Trim(stxOut.Caption) = '' then
            begin
                ShowMessage('청구부서를 정확히 입력하세요!!');
                Exit;
            end;

            if (Trim(St_Mgt_nm.Caption) = '') then
            begin
                MessageBox(Self.Handle, '수신부서를 입력하세요.', pMsgTitle, mb_IconWarning);
                edtRec.SetFocus;
                Exit;
            end;

            if CDSet1.RecordCount = 0 then
            begin
                ShowMessage('입력된 물품이 없습니다.!!');
                Exit;
            end;

            if (Trim(ed_Seq.Text) = '') then
                MstSave := 'I'
            else
                MstSave := 'E';

            if (TBitBtn(Sender).Name = 'bbtDelete') then
            begin
                if EndData then (* 불출완료여부 2001-03-02  추가*)
                begin
                    MessageBox(Self.Handle, '불출된 청구번호입니다. 불출처리를 삭제후 작업하십시오', pMsgTitle, mb_IconWarning);
                    Exit;
                end;

                MstSave := 'D';
            {2004-09-02
                CDSet1.Edit;
                CDSet1.FieldByName('StateFlag').Value := 'A';
            }
                if MessageBox(Self.Handle,
                    '청구번호에 해당하는 모든 자료를 삭제합니다.' + #13 +
                    '삭제 작업을 계속할까요?', pMsgTitle,
                    MB_ICONQUESTION + MB_YESNO) = idNo then
                    Exit;
            end;

            ShowWait(2);
            Application.ProcessMessages;

            CreateVariant;
            nTot := 0;
            i := 0;
            j := 0;
            ii := 0; //2002.06.10

            if (MstSave = 'D') then
            begin
                i := i + 1;
                StateFlg[0] := 'A';
            end;

            if (MstSave <> 'D') then //삭제가 아니면
            begin
                if Order_Count_Checking <= 0 then
                begin
                    ShowMessage('신청수랑을 확인하시기 바랍니다.' + #13#13
                        + '신청수량이 0 인 물품에 대해서는 처리를 하지 않습니다. ');
                    exit;
                end;
                with CDSet1 do
                begin
                    DisableControls;

                    First;
                    while not (EOF) do
                    begin
                  // 현재 사용중인 물품에 대해서만 청구를 혀...20050615
                        if Trim(FieldByName('DEL_YN').AsString) <> 'Y' then
                        begin
                            sFlg := FieldByName('StateFlag').AsString;
                            if ((MstSave = 'I') or (sFlg <> '')) and
                                (FieldByName('DMD_QTY').AsFloat > 0) then
                        //if ((MstSave = 'I') or (sFlg <> ''))  then   //청구 수량을 0으로 했을경우 처리도 포함한다.
                            begin
                                LB1.Items.Add('line_no= ' + IntToStr(CDSet1.FieldByName('LINE_NO').AsInteger));
                                LB1.Items.Add('sz= ' + CDSet1.FieldByName('SZ').AsString);
                                LB1.Items.Add('asset_cls= ' + CDSet1.FieldByName('ASSET_CLS').AsString);
                                LB1.Items.Add('StateFlag= ' + CDSet1.FieldByName('StateFlag').AsString);

                                LINE_NO[i] := FieldByName('LINE_NO').AsString;
                                ASSET_CLS[i] := FieldByName('ASSET_CLS').AsString;
                                MTR_CD[i] := FieldByName('MTR_CD').AsString;
                                MTR_SUBCD[i] := FieldByName('MTR_SUBCD').AsString;
                                DMD_QTY[i] := FieldByName('DMD_QTY').AsString;
                                oldQTY[i] := lstQty.Items.Values[FieldByName('MTR_CD').AsString
                                    + FieldByName('MTR_SUBCD').AsString];
                                MGT_DEPT[i] := FieldByName('MGT_DEPT').AsString; //2003.09.29 kds
                                UNT[i] := FieldByName('UNT').AsString; //2003.09.29 kds
                                CONV_UNT[i] := FieldByName('CONVUNT').AsString; //2003.09.29 kds
                                CONV_QTY[i] := FieldByName('CONVQTY').AsString; //2003.09.29 kds

                                if (sFlg = '추가') then
                                begin
                                    StateFlg[i] := 'I';
                                    Inc(ii); //ed_seq.Text <> '0' 일때  2002.06.10
                                end
                                else
                                    if (sFlg = '수정') then
                                        StateFlg[i] := 'E'
                                    else
                                        if (sFlg = '삭제') then
                                        begin
                                            StateFlg[i] := 'D';
                                            Inc(nTot);
                                            Inc(j);
                                        end;

                                if (MstSave = 'I') then
                                    StateFlg[i] := 'I';
                                Inc(i);
                            end; { if end }
                        end
                        else
                        begin
                            MessageDlg('        "' + FieldByName('MTR_CD').AsString + '"' + #13 + #10 +
                                '사용할 수 없는 물품코드입니다.', mtInformation, [mbOK], 0);
                        end;
                        Next;
                    end; { while end }
                    EnableControls;
                end; { with end }
            end;
            if Trim(ed_seq.Text) = '' then
                gun := i
            else
                gun := ii - j + iCDSet1RecCnt;
         //else gun := CDSet1.RecordCount  2002.06.10;

            if (CDSet1.RecordCount = nTot) then
                MstSave := 'D'; // 명세의 모든것이 삭제면 공통삭제

            if (MstSave <> 'D') and (i <= 0) then
            begin
            //2004-09-06 HideWait;
                MessageBox(Self.Handle, '변경된 자료가 없습니다.', pMsgTitle, mb_IconInformation);
                bbtFind.Click; //2002.11.11
                Exit;
            end;

            sYear := Se_Yr.Text;
            sNow := FormatDateTime('YYYY-MM-DD', Date);
            sDate := FormatDateTime('YYYY-MM-DD', dtpDate.Date);

         //청구구분이 응급청구일때는 응급여부 설정
            if getCombo_CODE(cbEM_CLS_CD) = 'B' then
                sEMR := 'Y'
            else
                sEMR := '';

            rv := ge2_t_02_020(
                cbDMD_CLS.Text, // DMD_CLS,
                St_Dept_cd.Caption, // DEPT_CD,
                sYear, // YR,
                ed_seq.Text, // SEQ,
                edtRec.Text, // RECE_DEPT_CD,
                sDate, // DMD_DTE,
                getCombo_CODE(cbEM_CLS_CD), // EM_CLS_CD,청구구분으로 용도변경
                sEMR, // EMR_CLS,
                s_UserId, // ID,
                sNow, // USER_DATE,
                MstSave, // MstSave,
                gun, // MTR_CNT  gun - j 에서 gun로,
                i, // COUNT,
                LINE_NO, // LINE_NO,
                ASSET_CLS, // ASSET_CLS,
                MTR_CD, // MTR_CD,
                MTR_SUBCD, // MTR_SUBCD,
                DMD_QTY, // DMD_QTY,
                oldQTY, // OLD_QTY,
                StateFlg, // StateFlg
                MGT_DEPT, // MGT_DEPT 관리부서 2003.10.21 kds
                UNT,
                CONV_UNT,
                CONV_QTY
                );

            HideWait;
            ed_seq.Text := IntToStr(rv);
            if (TBitBtn(Sender).Name = 'bbtDelete') then
            begin
                ed_seq.Text := '';
                MessageBox(Self.Handle, '삭제 완료되었습니다..', pMsgTitle,
                    mb_IconInformation);
            end
            else
                MessageBox(Self.Handle, '변경 사항을 저장했습니다.', pMsgTitle,
                    mb_IconInformation);

            bbtFindClick(Sender); //2002.11.11
        except
            Exit;
        end;
    finally
        HideWait;
        CDSet1.EnableControls;
    end;
end;

procedure TGE1101S1.DBNavigator1BeforeAction(Sender: TObject;
    Button: TNavigateBtn);

begin
    with CDSet1 do
    begin
        if (State in [dsEdit, dsInsert]) then
            Exit;

        case Button of
            nbInsert:
                begin
                    dbgd1.SetFocus;
                end;
            nbDelete:
                begin
                    if EndData then (* 불출완료여부 2001-03-02  *)
                    begin
                        MessageBox(Self.Handle, '불출된 청구번호입니다. 불출처리를 삭제후 작업하십시오', pMsgTitle, mb_IconWarning);
                        Abort;
                    end;

                    if (FieldByName('StateFlag').AsString <> '추가') then
                    begin
                        Edit;
                        FieldByName('StateFlag').AsString := '삭제';
                        Post;
                        Abort; //장승률
                    end;
                end;
            nbRefresh:
                begin
                    if (FieldByName('StateFlag').AsString = '삭제') then
                    begin
                        Edit;
                        FieldByName('StateFlag').AsString := '';
                        Post;
                    end;
                    Abort;
                end;
        end; { case end }
    end;
end;

procedure TGE1101S1.bbtPreview1107r0Click(Sender: TObject);
begin

    GE1107S0 := ShowClientWindow(TGE1107S0, GE1107S0);
    GE1107S0.rdoType.ItemIndex := 0;
    if cbDMD_CLS.Text = 'C' then
        GE1107S0.rdoType.ItemIndex := 2;
    GE1107S0.cbDMD_CLS.ItemIndex := cbDMD_CLS.ItemIndex;
    GE1107S0.edtDept.Text := edtOut.Text;
    GE1107S0.stxName.Caption := stxOut.Caption;
    GE1107S0.edtRDept.Text := edtRec.Text;
    GE1107S0.stxRName.Caption := St_Mgt_nm.Caption;
    GE1107S0.stxDept.Caption := St_Dept_cd.Caption;
    GE1107S0.spnYear.Value := Se_Yr.Value;
    GE1107S0.edtSeqF.Text := ed_Seq.Text;
    GE1107S0.edtSeqT.Text := ed_Seq.Text;

end;

procedure TGE1101S1.ed_seqExit(Sender: TObject);
begin
    if IsDigit(ed_Seq.Text) then
        Exit;

    ed_Seq.Text := '';
end;

procedure TGE1101S1.DS1DataChange(Sender: TObject; Field: TField);
var
    bTF: Boolean;
begin

    bTF := not ((CDSet1.FieldByName('MTR_CD').AsString = '') or
        (CDSet1.FieldByName('StateFlag').AsString = '추가'));
    if (CDSet1.FieldByName('StateFlag').AsString = '추가') then
        bTF := false
    else
        bTF := true;

   //dbgd1.Columns[0].ReadOnly := bTF;
   //dbgd1.Columns[1].ReadOnly := bTF;

   //   bbtSave.Enabled := true;
end;

procedure TGE1101S1.ed_seqChange(Sender: TObject);
begin
   // dtpDate.Enabled := (ed_seq.Text = '0'); // 19991122 김태훈
    Se_Yr.Enabled := dtpDate.Enabled;
end;

procedure TGE1101S1.FormKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if (ActiveControl is TDBGrid) then
        Exit;
    if (Key = vk_Return) then
        SelectNext(ActiveControl, True, True)
    else
        if Key = VK_F12 then
        begin
            if Memo1.Visible then
                Memo1.Visible := False
            else
                Memo1.Visible := True;
        end;
end;

procedure TGE1101S1.edtRecChange(Sender: TObject);
begin
    bbtPreview1107r0.Enabled := (edtRec.Text <> '');
    St_Mgt_nm.Caption := '';
end;

procedure TGE1101S1.btnInsertClick(Sender: TObject);
begin
    stx_MtrCnt.Caption := '';
    cbPREORDER_YN.Enabled := True;
    cbPREORDER_YN.Checked := False;
    bbtDmd_Find.Visible := False;
    ed_Seq.Text := '';
    ed_SeqExit(ed_Seq);

    dtpDate.Date := Date();
    bbtFindClick(bbtFind); ////20050212 moon update 확인바람....
   //bbtFindClick(Sender);
    edtRec.Text := '';
    St_Mgt_nm.Caption := '';
    edtRec.Enabled := True;

    edtRec.SetFocus();
end;

procedure TGE1101S1.Check_Bx1Click(Sender: TObject);
begin
    with CDSet1 do
    begin
        if not (Active) then
            Exit;

        Edit;
        FieldByName('StateFlag').AsString := '수정';
        Post;
    end;
end;

procedure TGE1101S1.dtpDateExit(Sender: TObject);
begin
    dtpDate.Date := CheckSunday(Self.Handle, pMsgTitle, dtpDate.Date);
end;

procedure TGE1101S1.spbDeptClick(Sender: TObject);
begin
    Application.CreateForm(TGE8206S0, GE8206S0);
    GE8206S0.hCallForm := Self.Handle;
    pop := true;

end;

procedure TGE1101S1.N1Click(Sender: TObject);
begin // 물품청구 조회
    if GE1103S0 = nil then
    begin
      //       Application.CreateForm(TGE1103S0, GE1103S0);
        GE1103S0 := ShowClientWindow(TGE1103S0, GE1103S0);

        GE1103S0.ed_dept.Text := edtOut.Text;
        GE1103S0.ed_deptExit(Sender);
    end
    else
        BringWindowToTop(GE1103S0.Handle);
end;

procedure TGE1101S1.dtpDateChange(Sender: TObject);
var
    iCurr, iDtpDate: Integer;

begin // 19991122 김태훈
    iCurr := StrToInt(FormatDateTime('YYYY', curr_dte.Date)) + 1;
    iDtpDate := StrToInt(FormatDateTime('YYYY', dtpDate.Date));
    if iCurr < iDtpDate then
    begin
        Showmessage('물품 청구일의 연도를 점검하세요!!');
        dtpDate.Date := curr_dte.Date;
        Exit;
    end;

    if (Trim(ed_seq.Text) = '') then
        Se_Yr.Value := StrToInt(FormatDateTime('YYYY', dtpDate.Date));

    if CDSet1.Active = False then
        Exit;

    if (lbl_Msg.Caption = '') and (Trim(ed_seq.text) <> '') then // 불출되지 않은 경우
    begin
        CDSet1.Edit;
        CDSet1.FieldByName('StateFlag').AsString := '수정';
        CDSet1.Post;
    end;

end;

procedure TGE1101S1.cbb_DEPTClick(Sender: TObject);
begin

    edtRec.Text := getCombo_CODE(cbb_DEPT);

    if not (EndData) then
        CheckDept; //자산관리부서인지?
    if Trim(edtRec.Text) <> '' then
        edtRecExit(edtRec);
end;

procedure TGE1101S1.bbtSelectClick(Sender: TObject);
var
    i: integer;

begin

    CDSet0_1.Filtered := False;

    LB1.Items.Add('bbtSelectClick_Starting..');
    if CDSet1.Active = False then
        bbtFindClick(Sender);
    try
        ShowWait(1); //kds
        Application.ProcessMessages;

        if CDSet0.Active = False then
        begin
            ShowMessage('청구 SET 조회를 먼저 하십시요 !');
            Exit;
        end;

        if CDSet0.IsEmpty then
        begin
            ShowMessage('등록된 SET이 없습니다 !');
            Exit;
        end;

        with CDSet0_1 do
        begin
            Active := False;
            Close;
            SQL.Clear;
            ParamCheck := False;
            SQL.ADD(' SELECT  /*+ rule */                                                       ');
            SQL.ADD('            A.ASSET_CLS                             ASSET_CLS              ');
            SQL.ADD('        ,   A.MTR_CD                                MTR_CD                 ');
            SQL.ADD('        ,   A.MTR_SUBCD                             MTR_SUBCD              ');
            SQL.ADD('        ,   convert(float, isnull(A.QTY, 0))        QTY                    ');
            SQL.ADD('        ,   convert(float, isnull(A.SEQ, 0))        SEQ                    ');
            SQL.ADD('        ,   B.MGT_DEPT                              MGT_DEPT               ');
            SQL.ADD('        ,   B.MTR_NM_KOR                            MTR_NM_KOR             ');
            SQL.ADD('        ,   B.SZ                                    SZ                     ');
            SQL.ADD('        ,   isnull(C.CONV_UNT, B.UNT)               UNT                    '); //포장단위-관리부서단위
            SQL.ADD('        ,   isnull(C.UNT, D.USE_UNT)                ConvUnt                '); //사용부서단위-사용부서환산단위
            SQL.ADD('        ,   B.ACCT_CD                               ACCT_CD                ');
            SQL.ADD('        ,   B.PRC_CONT_YN                           PRC_CONT_YN            ');
            SQL.ADD('        ,   convert(float, isnull(C.SOME_STCK, 0))  SOME_STCK              ');
            SQL.ADD('        ,   convert(varchar, '''')                  StateFlag              ');
            SQL.ADD('        ,   C.MTR_CD 		                            USE_MTR_CD             ');
                //사용부서 물품등록여부 체크하기 위해서 추가2004-09-04
            SQL.ADD('        ,   B.PREORDER_YN 		                      PREORDER_YN            ');
            SQL.ADD('        ,   isnull(B.DEL_YN,''N'')                  DEL_YN                 ');
            SQL.ADD(' FROM    GEREQSTT A                                                        '); //물품청구set
            SQL.ADD('        ,GEMTCDIT B                                                        '); //물품코드
            SQL.ADD('        ,GEUSDSTT C                                                        '); //사용부서재고원장
            SQL.ADD('        ,GEMDPSRT D                                                        '); //관리부서재고원장
            SQL.ADD(' WHERE   B.ASSET_CLS   = A.ASSET_CLS                                       ');
            SQL.ADD('   AND   B.MTR_CD      = A.MTR_CD                                          ');
            SQL.ADD('   AND   B.MTR_SUBCD   = A.MTR_SUBCD                                       ');
            SQL.ADD('   AND   D.ASSET_CLS   = A.ASSET_CLS                                       ');
            SQL.ADD('   AND   D.MTR_CD      = A.MTR_CD                                          ');
            SQL.ADD('   AND   D.MTR_SUBCD   = A.MTR_SUBCD                                       ');
            SQL.ADD('   AND   B.BUY_REQ_YN  = ''Y''                                             ');
            SQL.ADD('   AND   C.USE_DEPT_CD =* A.DEPT_CD                                        ');
            SQL.ADD('   AND   C.ASSET_CLS   =* A.ASSET_CLS                                      ');
            SQL.ADD('   AND   C.MTR_CD      =* A.MTR_CD                                         ');
            SQL.ADD('   AND   C.MTR_SUBCD   =* A.MTR_SUBCD                                      ');
            SQL.ADD('   AND   A.DEPT_CD     = ''' + edtOut.Text + '''                               ');
            SQL.ADD('   AND   A.DMD_SET_CD  = ''' + CDSet0.FieldByName('DMD_SET_CD').AsString + ''' ');
            Memo1.Lines.Text := SQL.Text;
            Active := True;

        end;

        if CDSet0_1.IsEmpty then
        begin
            dbgd0.SetFocus;
            ShowMessage('청구 SET에 대한 입력된 물품이 없습니다 !');
            Exit;
        end;

        with CDSet1 do
        begin
            DisableControls;
            BeforePost := nil; //beforepost이벤트 잠시 죽임.
            CDSet0_1.First;

            if Trim(edtRec.Text) <> '' then
            begin
                if Trim(edtRec.Text) <> CDSet0_1.FieldByName('MGT_DEPT').AsString then
                begin
                    if MessageDlg('수신부서와 물품의 관리부서가 다릅니다.' + #13 +
                        '수신부서를 변경하시겠습니까?',
                        mtConfirmation, [mbYes, mbNo], 0) = mrNo then
                        exit;
                end;
            end;

            if (edtRec.Text = CDSet0_1.FieldByName('MGT_DEPT').AsString) and
                (RecordCount > 0) then //2005-01-20  관리부서가 같을경우는 APPEND
            begin
                if MessageDlg('현재 청구내역에 추가하시겠습니까? ',
                    mtConfirmation, [mbYes, mbNo], 0) = mrNo then
                begin
               //Active := False;
               //Active := True;
                    nLineNo := 0;
                    Exit;
                end;
            end
            else
            begin
                Active := False;
                Active := True;
                nLineNo := 0;
            end;

            edtRec.Text := CDSet0_1.FieldByName('MGT_DEPT').AsString;
            St_Mgt_nm.Caption := GetDeptNM(edtRec.Text);
            //bbtDmd_Find.Visible := True;
            bbtDmd_Find1.Visible := False;

         // 추가하기전 하는 CDSet의 상태 점검.
            if (State in [dsEdit, dsInsert]) then
                Cancel;

            for i := 0 to CDSet0_1.RecordCount - 1 do
            begin

                if (cbPREORDER_YN.Checked = True) then
                begin //선납일경우
                    if CDSet0_1.FieldByName('PREORDER_YN').AsString <> 'Y' then //선납체크되었을경우는 선납물품이 아닌것은 Skip
                    begin
                        CDSet0_1.Next;
                        Continue;
                    end;
                end; // if end

                CDSet_Cloned.Clone(CDSet1);
                if CDSet_Cloned.Locate('ASSET_CLS;MTR_CD;MTR_SUBCD',
                    VarArrayOf([CDSet0_1.FieldByName('ASSET_CLS').AsString,
                    CDSet0_1.FieldByName('MTR_CD').AsString,
                        CDSet0_1.FieldByName('MTR_SUBCD').AsString]), []) then
                begin
                    CDSet0_1.Next;
                    Continue;
                end;

                Append;
                Inc(nLineNo);
                FieldByName('LINE_NO').AsInteger := nLineNo;
                FieldByName('ASSET_CLS').Value := CDSet0_1.FieldByName('ASSET_CLS').AsString;
                FieldByName('MTR_CD').Value := CDSet0_1.FieldByName('MTR_CD').AsString;
                FieldByName('MTR_SUBCD').Value := CDSet0_1.FieldByName('MTR_SUBCD').AsString;
                FieldByName('DMD_QTY').Value := CDSet0_1.FieldByName('QTY').AsString;
                FieldByName('MTR_NM_KOR').AsString := CDSet0_1.FieldByName('MTR_NM_KOR').AsString;
                FieldByName('SZ').AsString := CDSet0_1.FieldByName('SZ').AsString;
                FieldByName('Unt').AsString := CDSet0_1.FieldByName('UNT').AsString; //관리부서용 포장단위
                FieldByName('ConvUnt').AsString := CDSet0_1.FieldByName('ConvUnt').AsString; //부서단위=사용부서의 단위
                FieldByName('StckQty').AsFloat := 0; //현재고량 = 0
                FieldByName('DEL_YN').AsString := CDSet0_1.FieldByName('DEL_YN').AsString;

                (*사용부서로 물품코드등록된것은  사용부서 단위, 현재고량 조회 *)
                if Trim(CDSet0_1.FieldByName('USE_MTR_CD').AsString) = CDSet0_1.FieldByName('MTR_CD').AsString then
                begin
                    setUSER_MTR_INFO(FieldByName('ASSET_CLS').AsString, FieldByName('MTR_CD').AsString, FieldByName('MTR_SUBCD').AsString);
                end;
                Post; //2004-08-27
                CDSet0_1.Next;
                cbPREORDER_YN.Enabled := false;
            end; // FOR END

        end // WITH GE1101S0 END
    finally
        if not CDSet0.IsEmpty then
        begin
            CDset1.First;
            CDSet1.BeforePost := CDSet1BeforePost;
            dbgd1.SelectedField := CDSet1.FieldByName('DMD_QTY');
            dbgd1.SetFocus;
        end;
        CDSet1.EnableControls;
        HideWait;
    end;
end;

procedure TGE1101S1.CDSet0_1_backupAfterOpen(DataSet: TDataSet);
begin
    if CDSet0_1.IsEmpty then
        bbtSelect.Enabled := False
    else
        bbtSelect.Enabled := True;
end;

procedure TGE1101S1.dbgd0DblClick(Sender: TObject);
var
    strDelYNMtrCd: string;
begin
    if CDSet0.IsEmpty then
        Exit;

    bbtSelectClick(Self);

    ShowWait(1);
    Application.ProcessMessages;
    with CDSet0_1 do
    begin
        Active := False;
        with SQL do
        begin
            Clear;
            ADD('SELECT  /*+ rule */                                         ');
            ADD('           A.ASSET_CLS         ASSET_CLS                    ');
            ADD('       ,   A.MTR_CD            MTR_CD                       ');
            ADD('       ,   A.MTR_SUBCD         MTR_SUBCD                    ');
            ADD('       ,   convert(float, isnull(A.QTY, 0))       QTY       ');
            ADD('       ,   convert(float, isnull(A.SEQ, 0))       SEQ       ');
            ADD('       ,   B.MGT_DEPT          MGT_DEPT                     ');
            ADD('       ,   B.MTR_NM_KOR        MTR_NM_KOR                   ');
            ADD('       ,   B.SZ                SZ                           ');
            ADD('       ,   isnull(C.UNT, B.UNT)   UNT                       ');
            ADD('       ,   C.CONV_UNT	     CASE_UNT                       ');
            ADD('       ,   B.ACCT_CD           ACCT_CD                      ');
            ADD('       ,   B.PRC_CONT_YN       PRC_CONT_YN                  ');
            ADD('       ,   convert(float, isnull(C.SOME_STCK, 0)) SOME_STCK    ');
            ADD('       ,   '''' 		     StateFlag                      ');
            ADD('FROM    GEREQSTT A                                          ');
            ADD('       ,GEMTCDIT B                                          ');
            ADD('       ,GEUSDSTT C                                          ');
            ADD('WHERE   A.ASSET_CLS   = B.ASSET_CLS                         ');
            ADD('AND     A.MTR_CD      = B.MTR_CD                            ');
            ADD('AND     A.MTR_SUBCD   = B.MTR_SUBCD                         ');
            ADD('AND     B.BUY_REQ_YN  = ''Y''                                 ');
            ADD('--AND     B.MGT_CLS     = ''N''                                 ');
            ADD('AND     A.DEPT_CD     *= C.USE_DEPT_CD                      ');
            ADD('AND     A.ASSET_CLS   *= C.ASSET_CLS                        ');
            ADD('AND     A.MTR_CD      *= C.MTR_CD                           ');
            ADD('AND     A.MTR_SUBCD   *= C.MTR_SUBCD                        ');
            ADD('AND     A.DEPT_CD     = ''' + edtOut.Text + '''                          ');
            ADD('AND     A.DMD_SET_CD  = ''' + CDSet0.FieldByName('DMD_SET_CD').AsString + '''      ');
        end;
      //    ParamByName('I_DEPT_CD').Value    := edtOut.Text;
      //    ParamByName('I_DMD_SET_CD').Value := CDSet0.FieldByName('DMD_SET_CD').AsString;
        Active := True;
      //    showmessage(inttostr(CDSet0_1.RecordCount));

    end;
   {
      with EP0_1.SelectRPC.Params, CDSet0_1 do begin
         Active := False;
         ParamByName('I_DEPT_CD').Value    := edtOut.Text;
         ParamByName('I_DMD_SET_CD').Value := CDSet0.FieldByName('DMD_SET_CD').AsString;
         Active := True;
      end;
      }

    if CDSet0_1.IsEmpty then
    begin
        ShowMessage('Set에 대한 입력된 물품이 없습니다 !');
        Exit;
    end;

    HideWait;
    dbgd0.SetFocus;

end;

procedure TGE1101S1.FormShow(Sender: TObject);
var
    i, nPos: Integer;
    sSubCD, sAsset, sCD: string;
begin
    try
        if sDeptCd <> '' then
            edtOut.text := sDeptCd
        else
            edtOut.text := s_WDeptCD;
        edtOutExit(nil);

        with DM0, CDS182 do
            if not (Active) then
            begin
                CDS182.Parameters.ParamByName('I_CODEGUBN').Value := '182';
                Open;
            end;

        with DM3.CDTact do
            if not (Active) then
                Open;
{
        if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then
            Exit;

      //2005-01-04 청구부서,수신부서만 입력후 바로 물품기본정보조회에서 선택입력시 입력안되는 오류처리로 추가
        if not CDSet1.Active then
            bbtFindClick(Sender);

        GE8204S0.hCallForm := 0;
        for i := 0 to (GE8204S0.slMarkItem.Count - 1) do
        begin // 담아온 내용을 수행
            cbPREORDER_YN.Enabled := false;
            sSubCD := GE8204S0.slMarkItem.Strings[i]; // 자산구분을 가져온다.
            nPos := Pos(':', sSubCD);
            sAsset := Copy(sSubCD, 1, (nPos - 1));
            Delete(sSubCD, 1, nPos);

            nPos := Pos(':', sSubCD); // 물품코드 7자리
            sCD := Copy(sSubCD, 1, (nPos - 1));
            Delete(sSubcd, 1, nPos);
         // 0:0:0 이므로 나머지는 자동으로 부코드로 들어간다.
            CDSet2.Close;
            with CDSet2.SQL do
            begin
                Clear;
                ADD(' select ISNULL(PREORDER_YN, ''N'') PREORDER_YN from GEMTCDIT   ');
                ADD(' where MTR_CD = ''' + sCD + '''         ');
            end;
            CDSet2.Open;

            if cbPREORDER_YN.Checked = True then
            begin
                if CDSet2.FieldByName('PREORDER_YN').AsString <> 'Y' then
                begin
                    ShowMessage('해당 물품은 선납물품이 아닙니다. 선납물품으로 등록후 사용하세요');
                    CDSet1.Cancel;
                    cbPREORDER_YN.Enabled := True;
                    dbgd1.SelectedIndex := 0;
                    CDSet1.Append;
                    exit;
                end;
            end;

            if cbPREORDER_YN.Checked = False then
            begin
                if CDSet2.FieldByName('PREORDER_YN').AsString = 'Y' then
                begin
                    ShowMessage('해당 물품은 선납물품입니다. 선납물품청구를 체크하세요');
                    CDSet1.Cancel;
                    cbPREORDER_YN.Enabled := True;
                    dbgd1.SelectedIndex := 0;
                    CDSet1.Append;
                    exit;
                end;
            end;

            with CDSet1 do
            begin
                if CDSet1.State <> dsInsert then
                    Append;
                FieldByName('ASSET_CLS').AsString := sAsset;
                FieldByName('MTR_CD').AsString := sCD;
                FieldByName('MTR_SUBCD').AsString := sSubCD;

                dbgd1.SelectedIndex := 1;
                dbgd1ColExit(dbgd1);
                dbgd1.SelectedIndex := 8;
            //dbgd1.SetFocus;
            end;
            CDSet1.Post;
        end;
}
    except
    end;

    LB1.Visible := false;

    bbtSave.Enabled := False;

    nLineNo := 0; // 장승률

   // 사후정산 물품 2002.09.16 kds
    AFTER_MTR_YN := 'N';

   // s_DeptCd := GetDept('36014');
    edtOut.Text := s_WDeptCD;
    St_Dept_cd.Caption := edtOut.Text;
    edtOutExit(sender);

    //dtpDate.Date := Date;
    dtpDate.Date := Now;
    Se_Yr.Value := StrToInt(FormatDateTime('YYYY', Date));

    pMsgTitle := StrAlloc(256);
    StrPCopy(pMsgTitle, '물품청구관리');

    curr_dte.Date := dtpDate.Date; // 현재일자

    DateTimePicker1.Date := Now;

    cbb_DEPT.Items.clear;
    with DM3.CDTact do
    begin
        Active := False;
        Active := True;
        while not Eof do
        begin //부서별계정과목테이블에서 관리부서를 조회하여 콤포넌트에 넣음..
            if FieldByName('ASSET_CLS').AsString = '1' then
                addCombo_CODE(cbb_DEPT, FieldByName('DEPT_NM').AsString, FieldByName('MGT_DEPT_CD').AsString);
            Next;
        end;
    end;

    with DM0.CDSCode do
    begin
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
    setCombo_CODE(cbEM_CLS_CD, 'A');

    bbtDmd_FindClick(Sender); //청구물품셋조회
end;

procedure TGE1101S1.dbgd1TitleClick(Column: TColumn);
begin
   //  if DS1.DataSet = CDSet1 then
   //      if CDSet1.Active then CDSet1.IndexFieldNames := Column.FieldName;
end;

procedure TGE1101S1.CDSet1NewRecord(DataSet: TDataSet);
begin
    CDSet1.FieldByName('ASSET_CLS').AsString := '1';
    CDSet1.FieldByName('StateFlag').Value := '추가';
    dbgd1.SelectedIndex := 0;

end;

procedure TGE1101S1.CDSet1AfterEdit(DataSet: TDataSet);
begin
    Se_Yr.Enabled := False;
    bbtSave.Enabled := True; //2001-06-05  수정

    with CDSet1 do
    begin
        if FieldByName('StateFlag').Value <> '추가' then
            FieldByName('StateFlag').Value := '수정';
    end;
end;

procedure TGE1101S1.cbPREORDER_YNClick(Sender: TObject);
begin
   //	showmessage('선납에 해당하는 물품만 청구됩니다.');
end;

procedure TGE1101S1.dbgd1Enter(Sender: TObject);
begin
   {
     if Trim(edtRec.Text) = '' then
     begin
       Showmessage('수신부서를 입력후 물품코드를 입력하세요!!! ');
       edtRec.SetFocus();
       exit;
     end;
   }
    if CDSet1.Active then
    begin
        if CDSet1.RecordCount = 0 then
            CDSet1.Append;
        Exit;
    end;

    bbtFindClick(Sender);
end;

procedure TGE1101S1.CDSet1AfterInsert(DataSet: TDataSet);
begin
    Se_Yr.Enabled := False;
    bbtSave.Enabled := True; //2001-06-05  수정
end;

procedure TGE1101S1.CDSet1AfterOpen(DataSet: TDataSet);
begin
    with CDSet1 do
    begin
        EndData := False;

        if (RecordCount <= 0) then
        begin
            ed_seq.Text := '';
            ed_seqChange(ed_Seq);

            Exit;
        end;
        bbtMtr_find.Enabled := True;
        bbtPreview1107r0.Enabled := True;

        setCombo_CODE(cbEM_CLS_CD, FieldByName('EM_CLS_CD').AsString);

        edtRec.Text := FieldByName('RECE_DEPT_CD').AsString;
        edtRec.Modified := True;
        edtRecExit(edtRec);

        EndData := (FieldByName('TOUT_END_CD').AsString <> '');

        try
         // 청구일자
            dtpDate.Date := StrToDate(FieldByName('DMD_DTE').AsString);
         // 등록일자
            DateTimePicker1.Date := StrToDate(FieldByName('USER_DATE').AsString);
        except

            EndData := True;
            MessageBox(Self.Handle, '마감이 끝난 자료입니다.', pMsgTitle, mb_IconInformation);
        end;

      // 청구수량을 불출완료여부에 따라 설정.
        dbgd1.Columns[7].ReadOnly := EndData;

      // 관리부서
        sMgtDept := FieldByName('MGT_DEPT').AsString;

        bbtDelete.Enabled := True;
    end;
    bbtSelect.Enabled := True;

end;

procedure TGE1101S1.CDSet1AfterPost(DataSet: TDataSet);
begin
    stx_MtrCnt.Caption := IntToStr(CDSet1.RecordCount);
    edtRec.Enabled := False;
    cbb_DEPT.Enabled := False; //2004.02.09  kds
end;

procedure TGE1101S1.CDSet1BeforePost(DataSet: TDataSet);
begin
    with CDSet1 do
    begin
        if (FieldByName('MTR_NM_KOR').AsString = '') then
        begin
            MessageBox(Self.Handle, '물품코드를 정확히 입력하세요.', pMsgTitle, mb_IconWarning);
            Abort;
            Exit;
        end;
        if FieldByName('DMD_QTY').IsNull then
        begin
            MessageBox(Self.Handle, '청구 수량을 입력하세요.',
                pMsgTitle, mb_IconWarning);
            Abort;
            Exit;
        end;
        if (FieldByName('DMD_QTY').AsFloat > 999999999) then
        begin
            MessageBox(Self.Handle, '청구수량이 너무 많습니다.',
                pMsgTitle, mb_IconWarning);
            Abort;
        end;

    end;
end;

procedure TGE1101S1.CDSet1AfterClose(DataSet: TDataSet);
begin
    stx_MtrCnt.Caption := ''; //2004-08-27
    edtRec.Enabled := True;
    cbb_DEPT.Enabled := True; //2005-01-04 조회전 활성화
    cbEM_CLS_CD.Enabled := True;

end;

procedure TGE1101S1.cbEM_CLS_CDClick(Sender: TObject);
var
    lsEM_CLS_CD, lsNEW_DMD_CLS: string;
begin
    lsEM_CLS_CD := getCombo_CODE(cbEM_CLS_CD);

//    lsNEW_DMD_CLS := lsEM_CLS_CD;
//    cbDMD_CLS.ItemIndex := cbDMD_CLS.Items.IndexOf(lsNEW_DMD_CLS);
    lsNEW_DMD_CLS := 'E';

    if (lsEM_CLS_CD = 'D') or
        (lsEM_CLS_CD = 'E') then
        lsNEW_DMD_CLS := 'C';

    cbDMD_CLS.ItemIndex := cbDMD_CLS.Items.IndexOf(lsNEW_DMD_CLS);

    if CDSet1.Active = False then
        Exit;
    if CDSet1.FieldByName('EM_CLS_CD').AsString = '' then
        Exit;

    if lsEM_CLS_CD = CDSet1.FieldByName('EM_CLS_CD').AsString then
        Exit;

    if CDSet1.FieldByName('SEQ').AsFloat <> 0 then //기존 청구자료 조회후 수정할경우
    begin
        if lsNEW_DMD_CLS <> CDSet1.FieldByName('DMD_CLS').AsString then
        begin
            setCombo_CODE(cbEM_CLS_CD, CDSet1.FieldByName('EM_CLS_CD').AsString);
            cbDMD_CLS.ItemIndex := cbDMD_CLS.Items.IndexOf(CDSet1.FieldByName('DMD_CLS').AsString);
            Exit;
        end;
    end;

    cbDMD_CLS.ItemIndex := cbDMD_CLS.Items.IndexOf(lsNEW_DMD_CLS);

    if (lbl_Msg.Caption = '') and (StrToIntDef(ed_seq.text, 0) <> 0) then // 불출되지 않은 경우
    begin
        cbDMD_CLS.ItemIndex := cbDMD_CLS.Items.IndexOf(CDSet1.FieldByName('DMD_CLS').AsString);
        CDSet1.Edit;
        CDSet1.FieldByName('StateFlag').AsString := '수정';
        CDSet1.Post;
    end;

   //비상약품일경우는 선납물품청구 체크 false    2004-09-22
    cbPREORDER_YN.Checked := False;
    cbPREORDER_YN.Enabled := ((lsEM_CLS_CD = 'A') or (lsEM_CLS_CD = 'B'));

end;

procedure TGE1101S1.cbEM_CLS_CDEnter(Sender: TObject);
begin
{
    with CDSet1 do
    begin
        if not CDSet1.Active then
            Exit;
        if state in [dsInsert, dsEdit] then
            Cancel;

        cbEM_CLS_CD.Enabled := (Trim(lbl_Msg.Caption) = '');
        cbEM_CLS_CD.Enabled := not ((CDSet1.Active) and (CDSet1.RecordCount > 0));
    end;
}
end;

procedure TGE1101S1.dtpDateEnter(Sender: TObject);
begin
    dtpDate.Enabled := (Trim(lbl_Msg.Caption) = '');
end;

procedure TGE1101S1.cbDMD_CLSClick(Sender: TObject);
begin
   {
      if Not(CDSet1.Active) then Exit;
      if CDSet1.FieldByName('DMD_CLS').AsString = '' then Exit;

      cbDMD_CLS.ItemIndex := cbDMD_CLS.Items.IndexOf(CDSet1.FieldByName('DMD_CLS').AsString);
    }
    cbEM_CLS_CDClick(Sender);

end;

procedure TGE1101S1.edtRecEnter(Sender: TObject);
begin
   //2005-01-24
    edtRec.Enabled := True;

    if not (CDSet1.Active) then
        Exit;
    if Trim(edtRec.Text) = '' then
        Exit;
    if CDSet1.RecordCount = 0 then
        Exit;
    edtRec.Enabled := False;
end;

procedure TGE1101S1.edtOutKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
//   if Key = VK_RETURN then
//      edtOutExit(nil);                            //2005-01-26
end;

procedure TGE1101S1.FormDestroy(Sender: TObject);
begin
    GE1101S1 := nil;
end;

procedure TGE1101S1.dbgd1DrawColumnCell(Sender: TObject; const Rect: TRect;
    DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
    if Trim(CDSet1.FieldByName('DEL_YN').AsString) <> 'Y' then
    begin
      //dbgd1.Columns.Items[0].Color := clWhite;
      //dbgd1.Columns.Items[1].Color := clWhite;
        dbgd1.Canvas.Brush.Color := clWhite
    end
    else
    begin
      //dbgd1.Columns.Items[0].Color := clRed;
      //dbgd1.Columns.Items[1].Color := clRed;
        dbgd1.Canvas.Brush.Color := clRed;
    end;
    dbgd1.DefaultDrawColumncell(Rect, DataCol, Column, state);
end;

procedure TGE1101S1.ed_seqKeyPress(Sender: TObject; var Key: Char);
begin
    if Key = #13 then
    begin
        bbtFindClick(self);
    end;
end;

{
   St_Mgt_nm.Caption := '';
   if Trim(edtRec.Text) = '' then
      Exit;

   if (TEdit(Sender).Name = 'edtRec') then
   begin
           if edtRec.Text = '' then
         Exit;

      st_Mgt_nm.Caption := GetDeptNm(edtRec.Text);

      if (st_Mgt_nm.Caption = '') then
      begin
         MessageBox(Self.Handle, '수신부서코드가 틀립니다.', pMsgTitle,
            mb_IconInformation);
         edtRec.SetFocus;
      end;

      if not (EndData) then
         CheckDept;                               // 자산관리부서인지?
   end
   else
   begin
      stxOut.Caption := GetDeptNm(edtOut.Text);
      St_Dept_cd.Caption := edtOut.Text;
      if (St_Dept_cd.Caption = '') then
      begin
         MessageBox(Self.Handle, '발신부서코드가 틀립니다.', pMsgTitle,
            mb_IconInformation);
         edtOut.SetFocus;
      end;
   end;

   TEdit(Sender).Modified := False;

   if (StrToIntDef(ed_Seq.Text, 0) = 0) then
   begin
      setEM_CLS_CD(edtOut.Text, edtRec.Text);

      if cbEM_CLS_CD.ItemIndex < 0 then
         setCombo_CODE(cbEM_CLS_CD, 'A');
   end;
}

procedure TGE1101S1.edtRecExit(Sender: TObject);
begin
    if (TEdit(Sender).Name = 'edtRec') then
    begin
        if edtRec.Text = '' then
            Exit;
        St_Mgt_nm.Caption := '';
        st_Mgt_nm.Caption := GetDeptNm(edtRec.Text);

        if (st_Mgt_nm.Caption = '') then
        begin
            MessageBox(Self.Handle, '수신부서코드가 틀립니다.', pMsgTitle,
                mb_IconInformation);
            edtRec.SetFocus;
        end;

        if not (EndData) then
            CheckDept; // 자산관리부서인지?
    end
    else
    begin
        stxOut.Caption := GetDeptNm(edtOut.Text);
        St_Dept_cd.Caption := edtOut.Text;
        if (St_Dept_cd.Caption = '') then
        begin
            MessageBox(Self.Handle, '발신부서코드가 틀립니다.', pMsgTitle,
                mb_IconInformation);
            edtOut.SetFocus;
        end;
    end;

    TEdit(Sender).Modified := False;

    if (StrToIntDef(ed_Seq.Text, 0) = 0) then
    begin
        setEM_CLS_CD(edtOut.Text, edtRec.Text);

        if cbEM_CLS_CD.ItemIndex < 0 then
            setCombo_CODE(cbEM_CLS_CD, 'A');
    end;
end;

procedure TGE1101S1.edtOutExit(Sender: TObject);
begin
    if Trim(edtOut.Text) = '' then
        Exit; //2004-08-24
    stxOut.Caption := '';
    St_Dept_cd.Caption := '';

    with DM3 do
    begin
        CDDeptNM.Close;
        CDDeptNM.Parameters.ParamByName('DEPTCD').Value := edtOut.Text;
        CDDeptNM.Open;

        if CDDeptNM.RecordCount < 1 then
        begin
            ShowMessage('존재하지 않는 부서코드입니다, 확인 후 다시 하세요!!');
            stxOut.Caption := '';
            St_Dept_cd.Caption := '';
            edtOut.Clear;
            edtOut.Focused; // 청구부서로 이동
            if CDSet0.Active then
            begin
                CDSet0.Active := False;
            end;
        end
        else
        begin
            if CDSet0.Active then
            begin
                if edtOut.Text <> CDSet0.FieldByName('DEPT_CD').AsString then
                begin
                    btnInsertClick(Sender);
                end;
                CDSet0.Active := False;
            end;

            stxOut.Caption := CDDeptNM.FieldByName('DEPT_NM').AsString;
            St_Dept_cd.Caption := edtOut.Text;

            if Length(edtOut.Text) > 0 then
                bbtDmd_FindClick(Sender); //청구물품셋조회
        end;
    end; // with end

    if (StrToIntDef(ed_Seq.Text, 0) = 0) then
    begin
        setEM_CLS_CD(edtOut.Text, edtRec.Text);
        setCombo_CODE(cbEM_CLS_CD, 'A');
    end;
end;

procedure TGE1101S1.edtRecKeyPress(Sender: TObject; var Key: Char);
begin
    if Key = #13 then
    begin
        edtRecExit(edtRec);
        Key := #0;
    end;
end;

procedure TGE1101S1.FormActivate(Sender: TObject);
VAR
    i, nPos: Integer;
    sSubCD, sAsset, sCD: string;
begin
        if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then
            Exit;

      //2005-01-04 청구부서,수신부서만 입력후 바로 물품기본정보조회에서 선택입력시 입력안되는 오류처리로 추가
        if not CDSet1.Active then
            bbtFindClick(Sender);

        GE8204S0.hCallForm := 0;
        for i := 0 to (GE8204S0.slMarkItem.Count - 1) do
        begin // 담아온 내용을 수행
            cbPREORDER_YN.Enabled := false;
            sSubCD := GE8204S0.slMarkItem.Strings[i]; // 자산구분을 가져온다.
            nPos := Pos(':', sSubCD);
            sAsset := Copy(sSubCD, 1, (nPos - 1));
            Delete(sSubCD, 1, nPos);

            nPos := Pos(':', sSubCD); // 물품코드 7자리
            sCD := Copy(sSubCD, 1, (nPos - 1));
            Delete(sSubcd, 1, nPos);
         // 0:0:0 이므로 나머지는 자동으로 부코드로 들어간다.
            CDSet2.Close;
            with CDSet2.SQL do
            begin
                Clear;
                ADD(' select ISNULL(PREORDER_YN, ''N'') PREORDER_YN from GEMTCDIT   ');
                ADD(' where MTR_CD = ''' + sCD + '''         ');
            end;
            CDSet2.Open;

            if cbPREORDER_YN.Checked = True then
            begin
                if CDSet2.FieldByName('PREORDER_YN').AsString <> 'Y' then
                begin
                    ShowMessage('해당 물품은 선납물품이 아닙니다. 선납물품으로 등록후 사용하세요');
                    CDSet1.Cancel;
                    cbPREORDER_YN.Enabled := True;
                    dbgd1.SelectedIndex := 0;
                    CDSet1.Append;
                    exit;
                end;
            end;

            if cbPREORDER_YN.Checked = False then
            begin
                if CDSet2.FieldByName('PREORDER_YN').AsString = 'Y' then
                begin
                    ShowMessage('해당 물품은 선납물품입니다. 선납물품청구를 체크하세요');
                    CDSet1.Cancel;
                    cbPREORDER_YN.Enabled := True;
                    dbgd1.SelectedIndex := 0;
                    CDSet1.Append;
                    exit;
                end;
            end;

            with CDSet1 do
            begin
                if CDSet1.State <> dsInsert then
                    Append;
                FieldByName('ASSET_CLS').AsString := sAsset;
                FieldByName('MTR_CD').AsString := sCD;
                FieldByName('MTR_SUBCD').AsString := sSubCD;

                dbgd1.SelectedIndex := 1;
                dbgd1ColExit(dbgd1);
                dbgd1.SelectedIndex := 8;
            //dbgd1.SetFocus;
            end;
            CDSet1.Post;
        end;
end;

end.

