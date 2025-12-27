//--------------------------------------------------------------------------------//
//  Form Id     : GE2107S0
//  Description : 구매요구 고정자산 구매요구관리(요구)
//  Remark      : 물품코드조회시 자산구분코드를 확인함(2,3,4)
//                (운영부서)구매요구번호를 취합한후 물품코드부여및 기타 편집작업을 하여
//                구매요구번호(요구부서)를 생성한다.  그리고, 요구부서에서 새로운 구매요구번호를
//                추가 할 수 있다.
//                구매요구구분을 1(일반)으로 셋팅....
//               예산항목번호는 자산종류에 따라 Server 에서 Query 후 셋팅함.
//  DATE        : 1999, 3, 30
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE2107T0;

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
   variants,
   ADODB;

type
   TGE2107S0 = class(TForm)
      Panel7: TPanel;
      DS_ReqMgt: TDataSource;
      DS_MtrQry: TDataSource;
      DBSumList_Mony: TDBSumList;
      CDSet_ReqMgt: TADOQuery;
      CDSet_ReqMgtA_LINE_NO: TIntegerField;
      CDSet_ReqMgtA_ASSET_CLS: TStringField;
      CDSet_ReqMgtA_MTR_CD: TStringField;
      CDSet_ReqMgtA_MTR_SUBCD: TStringField;
      CDSet_ReqMgtA_REQ_QTY: TFloatField;
      CDSet_ReqMgtA_MAYB_PRC: TFloatField;
      CDSet_ReqMgtB_MTR_CNT: TIntegerField;
      CDSet_ReqMgtB_TOT_MONY: TFloatField;
      CDSet_ReqMgtB_BUY_REQ_RSN: TStringField;
      CDSet_ReqMgtBUD_AGRE_YN: TStringField;
      CDSet_ReqMgtFXASSET_MGTNO: TStringField;
      CDSet_ReqMgtBUD_AGRE_NO: TStringField;
      CDSet_ReqMgtStateFlag: TStringField;
      CDSet_ReqMgtBUY_REQ_MONY: TFloatField;
      CDSet_ReqMgtAUTH_QTY: TFloatField;
      CDSet_ReqMgtMTR_NM: TStringField;
      CDSet_ReqMgtMTR_SZ: TStringField;
      CDSet_ReqMgtUNT: TStringField;
      CDSet_ReqMgtACCT_CD: TStringField;
      CDSet_ReqMgtDTE: TStringField;
      CDSet_ReqMgtB_ACPTNO: TStringField;
      CDSet_Cloned: TADOQuery;
      CDSet_MtrQry: TADOQuery;
      CDSet_MtrQryASSET_CLS: TStringField;
      CDSet_MtrQryMTR_CD: TStringField;
      CDSet_MtrQryMTR_SUBCD: TStringField;
      CDSet_MtrQryMTR_NM_KOR: TStringField;
      CDSet_MtrQrySZ: TStringField;
      CDSet_MtrQryUNT: TStringField;
      CDSet_MtrQryACCT_CD: TStringField;
      CDSet_MgtNo: TADOQuery;
      CDSet_MtrQryLST_PRC: TFloatField;
      dbgd_ReqMgt: TDBGrid;
      Panel1: TPanel;
      BitBtn1: TBitBtn;
      Bbt_Delete: TBitBtn;
      BitBtn6: TBitBtn;
      BitBtn2: TBitBtn;
      Bbt_Preview: TBitBtn;
      Bbt_Save: TBitBtn;
      bbt_Insert: TBitBtn;
      Bbt_Transmit: TBitBtn;
      bbt_EZ_Print: TBitBtn;
      CDSet_ReqMgtPROC_END_YN: TStringField;
      CDSet_ReqMgtBUY_NO: TStringField;
      CDSet_ReqMgtBUY_REQ_CLS: TStringField;
      Label21: TLabel;
      Panel2: TPanel;
      Label8: TLabel;
      Label10: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      Panel6: TPanel;
      Panel5: TPanel;
      Label13: TLabel;
      ed_Trans_Result: TEdit;
      ed_Cancel_Result: TEdit;
      Bbt_Cancel_Reason: TBitBtn;
      Bbt_ReqNoSearch: TBitBtn;
      rgBUY_REQ_CLS: TRadioGroup;
      dtp_Dte: TDateTimePicker;
      Combx_AsstCls: TComboBox;
      Panel4: TPanel;
      ed_BuyRsn: TMemo;
      Label1: TLabel;
      Label9: TLabel;
      Label6: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label5: TLabel;
      Label17: TLabel;
      stx_AcptNo: TStaticText;
      stx_AskDept: TStaticText;
      stx_BudAgNo: TStaticText;
      stx_BudAgYN: TStaticText;
      stx_SumMony: TStaticText;
      stx_MtrCnt: TStaticText;
      Bbt_Search: TBitBtn;
      Panel3: TPanel;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      StaticText1: TStaticText;
      ed_AdmDept: TEdit;
      ed_Yr: TEdit;
      ed_Seq: TEdit;
      DBNavigator1: TDBNavigator;
      Label14: TLabel;
      Label15: TLabel;
      Label16: TLabel;
      StaticText2: TStaticText;
      ed_Dept: TEdit;
      ed_ReqYr: TEdit;
      ed_ReqSeq: TEdit;
      Panel8: TPanel;
      ADOQuery1: TADOQuery;
      IntegerField1: TIntegerField;
      StringField1: TStringField;
      StringField2: TStringField;
      StringField3: TStringField;
      FloatField1: TFloatField;
      FloatField2: TFloatField;
      IntegerField2: TIntegerField;
      FloatField3: TFloatField;
      StringField4: TStringField;
      StringField5: TStringField;
      StringField6: TStringField;
      StringField7: TStringField;
      StringField8: TStringField;
      FloatField4: TFloatField;
      FloatField5: TFloatField;
      StringField9: TStringField;
      StringField10: TStringField;
      StringField11: TStringField;
      StringField12: TStringField;
      StringField13: TStringField;
      StringField14: TStringField;
      StringField15: TStringField;
      StringField16: TStringField;
      StringField17: TStringField;
      DataSource1: TDataSource;
      ADOQuery1A_DEPT_CD: TStringField;
      ADOQuery1SEQ: TIntegerField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtn1Click(Sender: TObject);
      procedure Bbt_PreviewClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure Bbt_SearchClick(Sender: TObject);
      procedure dtp_DteChange(Sender: TObject);
      procedure ed_BuyRsnExit(Sender: TObject);
      procedure ed_BuyRsnKeyPress(Sender: TObject; var Key: Char);
      procedure dbgd_ReqMgtColExit(Sender: TObject);
      procedure CDSet_ReqMgt1AfterEdit(DataSet: TDataSet);
      procedure CDSet_ReqMgt1BeforeDelete(DataSet: TDataSet);
      procedure CDSet_ReqMgt1BeforeInsert(DataSet: TDataSet);
      procedure bbt_InsertClick(Sender: TObject);
      procedure Bbt_DeleteClick(Sender: TObject);
      procedure Bbt_SaveClick(Sender: TObject);
      procedure DBSumList_MonySumListChanged(Sender: TObject);
      procedure BitBtn6Click(Sender: TObject);
      procedure Combx_AsstClsExit(Sender: TObject);
      procedure Bbt_ReqNoSearchClick(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure CDSet_ReqMgt1NewRecord(DataSet: TDataSet);
      procedure dbgd_ReqMgtKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed_ReqSeqKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBNavigator1BeforeAction(Sender: TObject;
         Button: TNavigateBtn);
      procedure ed_AdmDeptChange(Sender: TObject);
      procedure DS_ReqMgtStateChange(Sender: TObject);
      procedure CDSet_ReqMgt1BeforeCancel(DataSet: TDataSet);
      procedure ed_SeqKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet_ReqMgt1AfterDelete(DataSet: TDataSet);
      procedure Bbt_TransmitClick(Sender: TObject);
      procedure Bbt_Cancel_ReasonClick(Sender: TObject);
      procedure Send_Check;
      procedure bbt_EZ_PrintClick(Sender: TObject);
      procedure dbgd_ReqMgtEnter(Sender: TObject);
      procedure CDSet_ReqMgtAfterClose(DataSet: TDataSet);
      procedure CDSet_ReqMgtBeforePost(DataSet: TDataSet);
      procedure Combx_AsstClsEnter(Sender: TObject);
   private
      { Private declarations }
      procedure Select_Search(Sender: TObject);
   public
      sBuyReqRsn, sReqDept, sAssetCls, sAskDate, sNewDte, sOldDte: string; // insert시 생기는 공백을 채우기위한 변수선언
      iRecCount: Integer;                         // line_no 증가 위한 변수
      dBUY_CLS, dDEPT_CD, dYR, dSEQ, dLINE_NO, dStateFlag, dBUD_DTE, dBUY_REQ_NO, dMONY: string; // delete 함수를 위한 변수
      REQ_DTE: Variant;                           // 신청날짜를 담기위한 변수
      kind: string;                               //전송 체크를 위한 변수
      ACPTNO, ACPT_DTE: string;                   //전송시 접수번호 및 접수(전송) 날짜 변수
      hCallForm: THandle;
      { Public declarations }
   end;

var
   GE2107S0: TGE2107S0;
   ProviderName: string;
   jsr: string;

implementation

uses GE2401B0,
   DBT1,
   ge1_t_01_c,
   GE8204T0,
   GeFunc,
   GEWait,
   GE2101T0,
   DBT0,
   ge1_ez_module,
   GE2108T0, GE2105T0_D, GE2105T0;

{$R *.DFM}

procedure TGE2107S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   ge2107S0 := nil;
end;

procedure TGE2107S0.BitBtn1Click(Sender: TObject);
begin
   close;
end;

procedure TGE2107S0.Bbt_PreviewClick(Sender: TObject);
begin
   if (Trim(ed_ReqSeq.Text) = '') or (ed_Dept.Text = '') then
   begin
      MessageDlg('구매요구번호를 입력하십시요.!!', mtWarning, [mbOK], 0);
      exit;
   end;

   GE2401R0 := TGE2401R0.Create(Application);
   GE2401R0.QuickRep1.PreviewInitialState := wsMaximized;
   GE2401R0.Send_Dept_Gubn := 'G';
   with GE2401R0.CDSet_Buy do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT   A.BUY_CLS            A_BUY_CLS                                               '
         + '        , A.DEPT_CD            A_DEPT_CD                                                      '
         + '        , A.YR                 A_YR                                                           '
         + '        , A.SEQ                A_SEQ                                                          '
         + '        , A.DTE                A_DTE                                                          '
         + '        , isnull(A.TOT_MONY,0) A_TOT_MONY                                                     '
         + '        , A.MTR_CNT            A_MTR_CNT                                                      '
         + '        , A.BUY_REQ_RSN        A_BUY_REQ_RSN                                                  '
         + '        , A.BUD_AGRE_NO        A_BUD_AGRE_NO                                                  '
         + '        , C.ACCT_CD            C_ACCT_CD                                                      '
         + '        , isnull(B.MAYB_PRC,0) B_MAYB_PRC                                                     '
         + '        , isnull(B.MONY,0)     B_MONY                                                         '
         + '        , B.REQ_DTE            B_REQ_DTE                                                      '
         + '        , B.CASE_UNT           B_CASE_UNT                                                     '
         + '        , isnull(B.AUTH_QTY,0) B_REQ_QTY                                                      '
         + '        , isnull(B.CONV_QTY,1) CONV_QTY                                                       '
         + '        , C.ASSET_CLS          C_ASSET_CLS                                                    '
         + '        , C.MTR_CD             C_MTR_CD                                                       '
         + '        , C.MTR_SUBCD          C_MTR_SUBCD                                                    '
         + '        , C.MTR_NM_KOR         C_MTR_NM_KOR                                                   '
         + '        , C.SZ                 C_SZ                                                           '
         + '        , C.UNT                C_UNT                                                          '
         + '        , C.CMT                C_CMT                                                          '
         + '        , A.HOSPI              A_HOSPI                                                        '
         + '        , A.BUD_SEQNO          A_BUD_SEQNO                                                    '
         + '        , B.BUD_ACCT_MP        BUD_ACCT_MP                                                    '
         + '        , A.BUY_CLS||''-''||A.DEPT_CD||''-''||A.YR ||''-''||convert(varchar,A.SEQ)  BuyReqNO  '
         + '        , C.MGT_DEPT           MGT_DEPT                                                       '
         + '        , Str_Replace(substring(A.BUY_NO, 2,5),''-'','''')  USE_DEPT                          '
         + '        , D.DTE                                             USE_REQ_DTE                       '
         + ' FROM  	GEBRCMST      A                                                                      '
         + '        ,GEBRDEST     B                                                                       '
         + '        ,GEMTCDIT     C                                                                       '
         + '        ,GEBRCMOT     D                                                                       '
         + ' WHERE   A.BUY_CLS    = B.BUY_CLS                                                             '
         + '   AND   A.DEPT_CD    = B.DEPT_CD                                                             '
         + '   AND   A.YR         = B.YR                                                                  '
         + '   AND   A.SEQ        = B.SEQ                                                                 '
         + '   AND   C.ASSET_CLS  = B.ASSET_CLS                                                           '
         + '   AND   C.MTR_CD     = B.MTR_CD                                                              '
         + '   AND   C.MTR_SUBCD  = B.MTR_SUBCD                                                           '
         + '   AND   C.BUY_REQ_YN = ''Y''                                                                 '
//         + '   And   C.ASSET_CLS <> ''1''                                                                 ' //재고자산 제외2005-01-25
      + '   AND   A.BUY_CLS    = :I_BUY_CLS                                                            '
         + '   AND   A.DEPT_CD    = :I_DEPT_CD                                                            '
         + '   AND   A.YR         = :I_YR                                                                 '
         + '   AND   A.SEQ        = :I_SEQ                                                                '
         + '   AND   D.BUY_CLS    =* substring(A.BUY_NO, 1,1)                                             '
         + '   AND   D.DEPT_CD    =* Str_Replace(substring(A.BUY_NO, 2,5),''-'','''')                     '
         + '   AND   D.YR         =* substring(A.BUY_NO, 7,4)                                             '
         + '   AND   D.SEQ        =* convert(int, substring(A.BUY_NO, 11,5))                              ';

      Parameters.ParamByName('I_BUY_CLS').value := 'K'; //구매
      Parameters.ParamByName('I_DEPT_CD').value := GE2107S0.ed_Dept.Text;
      Parameters.ParamByName('I_YR').value      := GE2107S0.ed_ReqYr.Text;
      Parameters.ParamByName('I_SEQ').value     := StrToIntDef(GE2107S0.ed_ReqSeq.Text, 0);

      Open;
      if RecordCount < 1 then
      begin
         MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
         exit;
      end;

     // if Trim(FieldByName('USE_DEPT').AsString) <> '' then

   end;

    with GE2401R0 do
    begin
     QuickRep1.Prepare;
     nTotPage := IntToStr(QuickRep1.Printer.PageCount);
     end;


   if TBitBtn(Sender).Name = 'Bbt_Preview' then   // 미리보기 버튼 클릭...
      GE2401R0.QuickRep1.PreviewModal
   else
      GE2401R0.QuickRep1.Print;

   GE2401R0.Close;
end;

procedure TGE2107S0.FormCreate(Sender: TObject);
begin
   dtp_dte.Date := Date;
   //  CDSet_ReqMgt.Open;
   //  CDSet_ReqMgt.Insert;
       //접수번호, 전송(접수) 날짜 초기화설정
   ACPTNO := '';
   ACPT_DTE := '';
   Combx_AsstCls.Items.Clear;
   addCombo_CODE(Combx_AsstCls, '재고자산', '1');
   addCombo_CODE(Combx_AsstCls, '유형자산', '2');
   addCombo_CODE(Combx_AsstCls, '부외자산', '3');
   addCombo_CODE(Combx_AsstCls, '직접비용', '4');
   Combx_AsstCls.ItemIndex := 0;
end;

procedure TGE2107S0.Bbt_SearchClick(Sender: TObject);
begin
   ed_ReqSeq.Text := '';
   stx_SumMony.Caption := '0';
   if ed_Dept.Text = '' then
   begin
      MessageDlg('부서코드를 입력하십시요.!!', mtWarning, [mbOK], 0);
      Exit;
   end;

   with CDSet_ReqMgt do
   begin
      Active := False;
      ProviderName := 'EP_ReqMgt';
      with SQL do
      begin
         Clear;
         ADD(' select                                                       ');
         ADD('        A.LINE_NO               A_LINE_NO,                    ');
         ADD('        A.ASSET_CLS             A_ASSET_CLS,                  ');
         ADD('        A.MTR_CD                A_MTR_CD,                     ');
         ADD('        A.MTR_SUBCD             A_MTR_SUBCD,                  ');
         ADD('        A.MTR_NM                MTR_NM,                       ');
         ADD('        A.MTR_SZ                MTR_SZ,                       ');
         ADD('        A.UNT                   UNT,                          ');
         ADD('        A.REQ_QTY               A_REQ_QTY,                    ');
         ADD('        A.MAYB_PRC              A_MAYB_PRC,                   ');
         ADD('        A.BUY_REQ_MONY          BUY_REQ_MONY,                 ');
         ADD('        B.MTR_CNT               B_MTR_CNT,                    ');
         ADD('        B.TOT_MONY              B_TOT_MONY,                   ');
         ADD('        B.BUY_REQ_RSN           B_BUY_REQ_RSN,                ');
         ADD('        B.DTE                   DTE,                          ');
         ADD('        convert(varchar,'''')   BUD_AGRE_YN,                  ');
         ADD('        A.ACCT_CD               ACCT_CD,                      ');
         ADD('        B.BUD_AGRE_NO           BUD_AGRE_NO,                  ');
         ADD('        convert(varchar,'''')   B_ACPTNO,                     ');
         ADD('        convert(varchar,'''')   FXASSET_MGTNO,                ');
         ADD('        A.REQ_QTY               AUTH_QTY,                     '); //2005-01-24 Default로 요청수량으로
         ADD('        B.PROC_END_YN           PROC_END_YN,                  '); //2004-08-12
         ADD('        B.SUM_BUY_NO            BUY_NO,                       '); //2004-08-12
         ADD('        convert(varchar,''1'')   BUY_REQ_CLS,                 ');
         ADD('        '' '' StateFlag                                       ');
         ADD('  from  GEBRDEOT A, GEBRCMOT B                                ');
         ADD('  Where A.BUY_CLS =  B.BUY_CLS                                ');
         ADD('   And  A.DEPT_CD =  B.DEPT_CD                                ');
         ADD('   And  A.YR      =  B.YR                                     ');
         ADD('   And  A.SEQ     =  B.SEQ                                    ');
         ADD('   And  A.BUY_CLS = ''K''                                     ');
         ADD('   And  A.DEPT_CD = ''' + ed_AdmDept.Text + '''                   ');
         ADD('   And  A.YR      = ''' + ed_Yr.Text + '''                        ');
         ADD('   And  A.SEQ     = convert(integer, ''' + ed_Seq.Text + ''')     ');
         //ADD('   And  B.MGT_DEPT = '''+ed_Dept.Text+'''                     ');
         ADD(' order by A_LINE_NO                                           ');
      end;
      Active := True;
      if (FieldByName('PROC_END_YN').AsString = 'Y') then
      begin
         MessageDlg('관리부서에서 ' + FieldByName('BUY_NO').AsString + ' 으로 이미 처리한 구매요구번호입니다.!!', mtError, [mbOK], 0);
         Close;
         Abort;
      end;

      iRecCount := 0;
      // 처음에 data 를 display 하는 루틴
      setCombo_CODE(Combx_AsstCls, FieldbyName('A_ASSET_CLS').AsString);
      ed_BuyRsn.Lines.Text := FieldbyName('B_BUY_REQ_RSN').AsString;
      if FieldbyName('DTE').AsString <> '' then
         dtp_Dte.Date := StrToDate(FieldbyName('DTE').AsString);
      stx_BudAgYn.Caption := FieldbyName('BUD_AGRE_YN').AsString;
      stx_BudAgNo.Caption := FieldbyName('BUD_AGRE_NO').AsString;

      // 출력순서 정하기 order by
      if RecordCount > 0 then
      begin
         //      IndexFieldNames := 'A_LINE_NO';

                   // insert할때 line_no 증가위해 체크하기위한 것.
         Last;
         iRecCount := FieldByName('A_LINE_NO').AsInteger;
      end;
   end;

   //구매요구번호(운영) 조회할때는 전송하고 상관없음....
   //EZ 전송 Default
   ed_Trans_Result.text := '';
   ed_Cancel_Result.text := '';
   Bbt_Cancel_Reason.Visible := False;
   Send_Check;
end;

procedure TGE2107S0.dtp_DteChange(Sender: TObject);
var
   TempMark: TBookMark;
begin
   // 요청날짜가 변경되면 모든레코드에 적용하는 루틴.
   sNewDte := DateToStr(dtp_Dte.Date);
   if sOldDte <> sNewDte then                     // sOldDte := 처음 조회해서 가져온 날짜
   begin
      with CDSet_ReqMgt do
      begin
         if not (Active) then
            exit;

         TempMark := GetBookmark;
         First;
         DisableControls;
         while not EOF do
         begin
            Edit;
            if FieldByName('StateFlag').AsString <> 'I' then // 삽입되는 레코드는 삽입상태로 유지..
               FieldByName('StateFlag').AsString := 'E';
            REQ_DTE := sNewDte;
            //           Post;
            Next;
         end;
         EnableControls;
         GotoBookmark(TempMark);
         FreeBookmark(TempMark);
      end;
   end;

   dbgd_ReqMgt.SelectedIndex := 0;

end;

procedure TGE2107S0.ed_BuyRsnExit(Sender: TObject);
var
   TempMark: TBookMark;
begin
   with CDSet_ReqMgt do
   begin
      if not (Active) then
         exit;

      TempMark := GetBookmark;
      First;
      DisableControls;
      while not EOF do
      begin
         Edit;
         FieldByName('B_BUY_REQ_RSN').Value := ed_BuyRsn.Lines.Text;
         Next;
      end;
      EnableControls;
      GotoBookmark(TempMark);
      FreeBookmark(TempMark);
   end;
end;

procedure TGE2107S0.ed_BuyRsnKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then
      ed_BuyRsnExit(Sender);
end;

procedure TGE2107S0.dbgd_ReqMgtColExit(Sender: TObject);
var
   sAssetCls, sMtrCd, sSubCd, A_ASSET_CLS, A_MTR_CD, A_MTR_SUBCD: string;
   i: Integer;
begin
   // tab을 누르면 물품코드로 조회 및 금액계산하는 루틴...
   if CDSet_ReqMgt.State = dsBrowse then
   begin
      if dbgd_ReqMgt.SelectedIndex = 8 then
      begin
         if not (CDSet_ReqMgt.EOF) then
         begin
            SendMessage(dbgd_ReqMgt.handle, WM_KEYDOWN, VK_HOME, 1);
         end
         else
            Abort;
      end;
      exit;
   end;

   case dbgd_ReqMgt.SelectedIndex of
      0:
         begin                                    // 입력한 자료의 Duplication을 방지/감지하는 Routine ....
            if (Trim(dbgd_ReqMgt.Fields[0].text) = '') then
            begin
               MessageDlg('물품코드를 입력하십시요.!!', mtWarning, [mbOK], 0);
               CDSet_ReqMgt.Cancel;
               exit;
            end
            else
            begin
               sAssetCls := getCombo_CODE(Combx_AsstCls);
               sMtrCd := CDSet_ReqMgt.FieldByName('A_MTR_CD').Asstring;
               sSubCd := '01';
               CDSet_ReqMgt.Edit;
               dbgd_ReqMgt.Fields[12].text := sSubCd;

               CDSet_Cloned.Clone(CDSet_ReqMgt);  // 새로운 DataSet을 생성, 커서를 가짐.

               if CDSet_Cloned.Locate('A_ASSET_CLS;A_MTR_CD', VarArrayOf([sAssetCls, sMtrCd]), []) then
               begin
                  ShowMessage('물품코드가 이미 존재합니다.!!');
                  CDSet_ReqMgt.Edit;
                  CDSet_ReqMgt.Cancel;
                  dbgd_ReqMgt.SelectedIndex := 0; // 커서의 위치를 맨앞으로 이동
                  exit;
               end;

               // 물품코드를 입력시 오른쪽 칼럼에 조회결과를 보여준다.
               if (dbgd_ReqMgt.Fields[0].text <> '') then // 물품코드필드 내용이 있는지 여부 체크..
               begin
                  CDSet_MtrQry.Active := False;
                  with CDSet_MtrQry.SQL do
                  begin
                     Clear;
                     ADD('select 	ASSET_CLS,                ');
                     ADD('		MTR_CD,         							  ');
                     ADD('		MTR_SUBCD,        ');
                     ADD('		MTR_NM_KOR,       ');
                     ADD('		SZ,               ');
                     ADD('		UNT,              ');
                     ADD('  LST_PRC,          ');
                     ADD('		ACCT_CD           ');
                     ADD('   from                           ');
                     ADD('	 GEMTCDIT                 ');
                     ADD('  Where                           ');
                     ADD('        BUY_REQ_YN   = ''Y''        ');
                     ADD('   And  ASSET_CLS = ''' + getCombo_CODE(Combx_AsstCls) + '''  ');
                     ADD('   And  MTR_CD    = ''' + dbgd_ReqMgt.Fields[0].text + '''     ');
                     ADD('   And  MTR_SUBCD = ''' + sSubCd + '''  ');

                  end;
                  CDSet_MtrQry.Active := True;

                  //  DBGrid의 한 컬럼에서 물품코드를 입력하면 다음 컬럼들에서 그 조회결과를 display 함.
                  if CDSet_MtrQry.RecNo = 1 then
                  begin
                     CDSet_MtrQry.Edit;
                     with dbgd_ReqMgt.Columns do
                     begin
                        Items[1].Field.Value := CDSet_MtrQry.FieldByName('MTR_NM_KOR').value;
                        Items[2].Field.Value := CDSet_MtrQry.FieldByName('SZ').value;
                        Items[3].Field.Value := CDSet_MtrQry.FieldByName('UNT').value;
                        if Items[6].Field.AsFloat = 0 then
                           Items[6].Field.Value := CDSet_MtrQry.FieldByName('LST_PRC').value; (*2004-07-02 물품등록시 Default 물품코드의 단가를 표시*)
                        Items[11].Field.Value := CDSet_MtrQry.FieldByName('ACCT_CD').value;
                     end;
                  end
                  else
                  begin
                     // 이미 선택한 자산구분에 현재 입력된 물품 코드가 없을경우 자산구분에 제한없이 전체물품을 조회해본다..
                     CDSet_MtrQry.Close;
                     with CDSet_MtrQry.SQL do
                     begin
                        Clear;
                        ADD('select MTR_NM_KOR,  ');
                        ADD('	    	MTR_CD,         						               	');
                        ADD('	   	MTR_SUBCD,        ');
                        ADD('	   	ASSET_CLS,        ');
                        ADD('	   	SZ,               ');
                        ADD('	   	UNT,              ');
                        ADD('	   	ACCT_CD,          ');
                        ADD('       LST_PRC           '); //2004-09-30 추정단가를 기존 단가로 일단 보여줌
                        ADD('  FROM                   ');
                        ADD('	 GEMTCDIT               ');
                        ADD('  WHERE                  ');
                        ADD('        BUY_REQ_YN   = ''Y''             ');
                        ADD('   AND  ASSET_CLS IN (''2'',''3'',''4'') ');
                        ADD('   AND  MTR_CD    = ''' + dbgd_ReqMgt.Fields[0].text + '''     ');
                        ADD('   AND  MTR_SUBCD = ''01''  ');
                     end;

                     sqlwriter(CDSet_MtrQry);

                     CDSet_MtrQry.Open;

                     //  DBGrid의 한 컬럼에서 물품코드를 입력하면 다음 컬럼들에서 그 조회결과를 display 함.
                     if not CDSet_MtrQry.IsEmpty then
                     begin

                        GE2105S0_D := TGE2105S0_D.Create(Self);
                        try
                           GE2105S0_D.DBGrid1.DataSource := self.DS_MtrQry;

                           GE2105S0_D.lbl_msg.Caption := '현재 구매요구중인 자산구분은 [' +
                              Combx_AsstCls.Text + '] 입니다.';

                           GE2105S0_D.ShowModal;

                           if GE2105S0_D.ModalResult = mrOk then
                           begin
                              Combx_AsstCls.ItemIndex := CDSet_MtrQry.FieldByName('ASSET_CLS').AsInteger - 1;

                              if not (CDSet_ReqMgt.Active) then
                                 Bbt_SearchClick(Sender);

                              with CDSet_ReqMgt do
                              begin
                                 if not (State in [dsInsert, dsEdit]) then
                                    Insert;

                                 FieldByName('A_ASSET_CLS').AsString := CDSet_MtrQry.FieldByName('ASSET_CLS').AsString;
                                 FieldByName('A_MTR_CD').AsString := CDSet_MtrQry.FieldByName('MTR_CD').AsString;
                                 FieldByName('A_MTR_SUBCD').AsString := CDSet_MtrQry.FieldByName('MTR_SUBCD').AsString;
                                 dbgd_ReqMgtColExit(dbgd_ReqMgt);
                              end;

                           end
                           else
                           begin

                              CDSet_ReqMgt.Cancel; // record를 삭제
                              dbgd_ReqMgt.SelectedIndex := 0; // 커서의 위치를 맨앞으로 이동
                              exit;

                           end;

                        finally
                           GE2105S0_D.Free;
                           GE2105S0_D := nil;
                        end;

                     end
                     else
                     begin
                        MessageDlg('물품코드가 존재하지 않습니다. 물품코드를 확인후 입력하세요.!!', mtWarning, [mbOK], 0);
                        CDSet_ReqMgt.Cancel;     // record를 삭제
                        dbgd_ReqMgt.SelectedIndex := 0; // 커서의 위치를 맨앞으로 이동
                        exit;
                     end;
                  end;
               end;
            end;
         end;
      5:
         begin                                    // 요구수량 * 추정단가 = 금액
            if (dbgd_ReqMgt.Fields[5].text <> '') and (dbgd_ReqMgt.Fields[5].AsFloat > 0) then
            begin
               //2004-08-12
               dbgd_ReqMgt.Columns.Items[7].Field.Value := dbgd_ReqMgt.Fields[5].Value
                  * dbgd_ReqMgt.Fields[6].Value;
               //               CDSet_ReqMgt.Post;
               SendMessage(dbgd_ReqMgt.handle, WM_KEYDOWN, VK_TAB, 1);
            end
            else
            begin
               MessageDlg('''' + '0' + '''' + ' 이 아닌 승인수량을 입력하세요.!!', mtWarning, [mbOK], 0);
               //               SendMessage(dbgd_ReqMgt.handle, WM_KEYDOWN, VK_End,1);
               SendMessage(dbgd_ReqMgt.Handle, WM_KeyDown, Vk_Left, 0);
               PostMessage(dbgd_ReqMgt.handle, WM_KEYDOWN, VK_Right, 1);
            end;
         end;
      6:
         begin                                    // 요구수량 * 추정단가 = 금액
            if (Trim(dbgd_ReqMgt.Fields[6].text) <> '') and (dbgd_ReqMgt.Fields[6].AsFloat > 0) then
            begin
               dbgd_ReqMgt.Columns.Items[7].Field.Value := dbgd_ReqMgt.Fields[5].Value
                  * dbgd_ReqMgt.Fields[6].Value;
               //               CDSet_ReqMgt.Post;
               SendMessage(dbgd_ReqMgt.handle, WM_KEYDOWN, VK_TAB, 1);
            end
            else
            begin
               if Trim(dbgd_ReqMgt.Fields[0].AsString) <> '' then
               begin
                  MessageDlg('''' + '0' + '''' + ' 이 아닌 추정단가를 입력하세요.!!', mtWarning, [mbOK], 0);
                  SendMessage(dbgd_ReqMgt.handle, WM_KEYDOWN, VK_End, 1);
                  for i := 0 to 1 do
                     PostMessage(dbgd_ReqMgt.Handle, WM_KeyDown, Vk_Left, 0);
               end;
            end;
         end;
      8:
         begin
            // 고정자산관리번호 체크
            if Trim(dbgd_ReqMgt.Fields[8].text) <> '' then
            begin
               CDSet_MgtNo.Close;
               CDSet_MgtNo.Parameters.ParamByName('I_MGTNO').Value := dbgd_ReqMgt.Fields[8].text;
               CDSet_MgtNo.Open;
               if CDSet_MgtNo.RecordCount = 0 then
               begin
                  ShowMessage('존재하지 않는 유형자산관리번호입니다.'#13 + #13 + '확인후 다시 입력하세요!!');
                  dbgd_ReqMgt.SelectedIndex := 8; // 커서의 위치를 맨앞으로 이동
               end;
               //               SendMessage(dbgd_ReqMgt.handle, WM_KEYDOWN, VK_DOWN,1);
               //               SendMessage(dbgd_ReqMgt.handle, WM_KEYDOWN, VK_HOME,1);

            end;
         end;
   end;                                           // case ends....

end;

procedure TGE2107S0.CDSet_ReqMgt1AfterEdit(DataSet: TDataSet);
begin
   with CDSet_ReqMgt do
   begin
      if FieldByName('StateFlag').Value <> 'I' then
         FieldByName('StateFlag').Value := 'E';
   end;
end;

procedure TGE2107S0.CDSet_ReqMgt1BeforeDelete(DataSet: TDataSet);
var
   DTE: string;
   rv: longint;
begin
   if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(Date)), dtp_Dte.Date) then
      Abort;                                      // 마감일 채크
   //  if (stx_AcptNo.Caption <> '') or (stx_BudAgNo.Caption <> '') then
   if (stx_AcptNo.Caption <> '') and (ed_Cancel_Result.text <> 'Y') then
   begin
      MessageDlg('구매과에 이미 접수된 구매요구번호입니다.!!' + #13 + #13 + '삭제가 불가능합니다.', mtError, [mbOK], 0);
      Abort;
   end;

   if CDSet_ReqMgt.FieldByName('StateFlag').AsString = 'I' then
      Exit;                                       //행추가한것은 그냥 디비삭제 없이 그리드만 Delete하면 된다. 2004-07-08

   //전송여부에 다른 삭제 제한
   if ed_Trans_Result.text = '전송' then
   begin
      if ed_Cancel_Result.text = 'N' then
      begin
         MessageDlg('이미 전송된 구매요구자료입니다. ' + #13 + #13 + '삭제는 불가능합니다.!!', mtWarning, [mbOK], 0);
         Abort;
      end
      else
         if ed_Cancel_Result.text = 'Y' then
      begin
         MessageDlg('이미 전송되어 반려된 구매요구자료로 삭제는 불가능합니다. ' + #13 + #13 +
            '새로 입력하여 전송하여 주시기 바랍니다. .!!', mtWarning, [mbOK], 0);
         Abort;
      end;
   end;

   if MessageDlg('물품코드 ' + '''' + dbgd_ReqMgt.Fields[0].Text + '''' + ' 의 구매요구를 취소하시겠습니까?', mtWarning, [mbYES, mbNO], 0) = mrYes then
   begin
      with CDSet_ReqMgt do
      begin
         if ProviderName <> 'EP_ReqNo' then       // EP_ReqNo = 구매요구번호(요구부서)가 쓰고 있는 provider 임
         begin
            ShowMessage('운영구매요구번호는 이 화면에서 삭제할 수 없습니다.');
            exit;
         end
         else
         begin
            dBUY_CLS := 'K';
            dDEPT_CD := ed_Dept.Text;
            dYR := ed_ReqYr.Text;
            dSEQ := ed_ReqSeq.Text;
            dLINE_NO := FieldByName('A_LINE_NO').AsString; // 예산추가지출 테이블 삭제 위한 변수 정의
            dBUD_DTE := DateToStr2(dtp_Dte.Date);
            dBUY_REQ_NO := dBUY_CLS + dDEPT_CD + dYR + dSEQ; // 예산추산지출
            dMONY := FieldByName('BUY_REQ_MONY').AsString;
         end;
      end;
      rv := ge1_t_01_002(dBUY_CLS, dDEPT_CD, dYR, dSEQ, dLINE_NO, dBUD_DTE, dBUY_REQ_NO, dMONY);
      //    RpcCallNoError(Del, rv, 'ge1_t_01_002', RpcErrorMsg);
      if rv <= 0 then
      begin
         MessageDlg('삭제가 되지 않았습니다.!!', mtError, [mbOK], 0);
         Abort;
      end
      else
      begin
         MessageDlg('성공적으로 삭제되었습니다.!!', mtInformation, [mbOK], 0);
      end;
   end
   else
      Abort;
end;

procedure TGE2107S0.CDSet_ReqMgt1BeforeInsert(DataSet: TDataSet);
begin
   if CDSet_ReqMgt.RecordCount <= 0 then          // null 이 들어가는 것 방지
      ed_Seq.Text := '';

   if Trim(ed_ReqSeq.Text) <> '' then
   begin
      //전송된 상태 check
      if ed_Trans_Result.text = '전송' then
      begin
         if ed_Cancel_Result.text = 'N' then
         begin
            MessageDlg('이미 전송된 구매요구자료입니다.' + #13 + #13 + ' 입력은 불가능합니다.!!', mtWarning, [mbOK], 0);
            Abort;
         end;
      end;
   end;

   if Trim(ed_Seq.Text) <> '' then
   begin
      // Query 후 line 추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 1
      CDSet_ReqMgt.First;
      sBuyReqRsn := CDSet_ReqMgt.FieldByName('B_BUY_REQ_RSN').AsString;
      sReqDept := ed_AdmDept.Text;                //CDSet_ReqMgt.FieldByName('A_DEPT_CD').Value ;
      sAssetCls := getCombo_CODE(Combx_AsstCls);
      sAskDate := CDSet_ReqMgt.FieldByName('DTE').Value;
   end
   else                                           // Query 하지 않고 막바로 추가 버튼 클릭하여 SEQ 생성할때... 루틴 1'
   begin
      CDSet_ReqMgt.First;
      sBuyReqRsn := ed_BuyRsn.Lines.Text;
      sReqDept := ed_AdmDept.Text;
      sAssetCls := getCombo_CODE(Combx_AsstCls);
      sAskDate := DateToStr(dtp_Dte.Date);
   end;

   sOldDte := DateToStr(dtp_Dte.Date);            // 요구날짜의 변경유무를 확인하기위해 먼저 변수에 넣어둠.
   //   SendMessage(dbgd_ReqMgt.Handle, WM_KEYDOWN, VK_HOME,1);

end;

procedure TGE2107S0.bbt_InsertClick(Sender: TObject);
begin
   // 요구부서 구매요구번호의 추가를 의미한다.
   jsr := 'N';
   bbt_Save.Enabled := true;
   ed_ReqSeq.Text := '';
   Bbt_ReqNoSearchClick(bbt_Insert);
   ed_BuyRsn.Lines.Text := '';
   stx_BudAgNo.Caption := '';
   stx_BudAgYN.Caption := '';
   CDSet_ReqMgt.Insert;
   CDSet_ReqMgt.FieldByName('StateFlag').Value := 'I';
   rgBUY_REQ_CLS.ItemIndex := 0;

   //전송 초기화
   ed_Trans_Result.text := '';
   ed_Cancel_Result.text := '';
   Bbt_Cancel_Reason.Visible := False;

   dbgd_ReqMgt.SelectedIndex := 0;
   dbgd_ReqMgt.SetFocus;
end;

procedure TGE2107S0.Bbt_DeleteClick(Sender: TObject);
var
   ROW_CNT, BUY_CLS, DEPT_CD, YR, SEQ, BUD_DTE, BUY_REQ_NO: string;
   LINE_NO: Variant;
   rv, i: integer;
begin

   if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(dtp_Dte.Date)), dtp_Dte.Date) then
      exit;                                       // 마감일 채크

   //  if (stx_AcptNo.Caption <> '') or (stx_BudAgNo.Caption <> '') then
   if (stx_AcptNo.Caption <> '') and (ed_Cancel_Result.text <> 'Y') then
   begin
      if stx_AcptNo.Caption = '' then
      begin
         MessageDlg('예산합의번호가 부여된 구매요구번호입니다.!!' + #13 + #13 + '수정이 불가능합니다.', mtError, [mbOK], 0);
         Exit;
      end
      else
         if stx_BudAgNo.Caption = '' then
      begin
         MessageDlg('구매과에 이미 접수된 구매요구번호입니다.!!' + #13 + #13 + '수정이 불가능합니다.', mtError, [mbOK], 0);
         Exit;
      end
      else
      begin
         MessageDlg('예산합의 및 구매과에 이미 접수된 구매요구번호입니다.!!' + #13 + #13 + '수정이 불가능합니다.', mtError, [mbOK], 0);
         Exit;
      end;
      if ed_Trans_Result.text = '전송' then
      begin
         MessageDlg('이미 전송된 구매요구자료입니다. ' + #13 + #13 + '삭제는 불가능합니다.!!', mtWarning, [mbOK], 0);
         Abort;
      end;
   end;

   // 요구부서 구매요구번호의 삭제를 의미함(운영구매번호를  삭제할 수는 없다.)
   with CDSet_ReqMgt do
   begin
      if ProviderName <> 'EP_ReqNo' then          // EP_ReqNo = 구매요구번호(요구부서)가 쓰고 있는 provider 임
      begin
         ShowMessage('운영구매요구번호는 이 화면에서 삭제할 수 없습니다.');
         exit;
      end
      else
      begin
         if RecordCount = 0 then
            exit;
         First;
         BUY_CLS := 'K';
         DEPT_CD := ed_Dept.Text;
         YR := ed_ReqYr.Text;
         SEQ := ed_ReqSeq.Text;
         BUD_DTE := DateToStr2(dtp_Dte.Date);
         BUY_REQ_NO := BUY_CLS + DEPT_CD + YR + SEQ;
      end;
   end;

   //삭제여부를 재확인한다.
   if MessageDlg('구매요구번호를 정말로 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      rv := ge1_t_01_004(BUY_CLS, DEPT_CD, YR, SEQ, BUD_DTE, BUY_REQ_NO);
      if rv <= 0 then
         showmessage('삭제가 되지 않았습니다.')
      else
      begin
         showmessage('성공적으로 삭제되었습니다.');
         ed_ReqSeq.Text := '';
         ed_BuyRsn.Lines.Text := '';
         Bbt_ReqNoSearchClick(Sender);
      end;
   end;

end;

procedure TGE2107S0.Bbt_SaveClick(Sender: TObject);
var
   ROW_CNT, BUY_CLS, DEPT_CD, YR, SEQ, DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN, BUY_NO,
   BUD_AGRE_YN, BUD_AGRE_NO, BUY_REQ_CLS, ID, USER_DATE, I_SLP_CLS, I_DEPT_CD, I_YR, BUD_DTE, FIS_YR,
   FIS_MONTH, AGRE_STEP, COST_UNT, REGDTE: string;

   LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ, UNT, REQ_DTE, REQ_QTY,
   AUTH_QTY, MAYB_PRC, MONY, FXASSET_MGTNO, StateFlag, ACCT_CD: Variant;

   rv, i: integer;
   EZ_SEND: string;
begin
     if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(dtp_Dte.Date)), dtp_Dte.Date) then
        Exit;                                       // 마감일 채크

     if not (CDSet_ReqMgt.Active) then
        Exit;

     if CDSet_ReqMgt.State in [dsEdit, dsInsert] then
        CDSet_ReqMgt.Post;


     with CDSet_ReqMgt do begin
          if RecordCount < 1 then begin
             MessageDlg('구매요구할 물품을 입력하십시요.!!', mtWarning, [mbOK], 0);
             Exit;
          end;

          First;
          Edit;
          Post;

          ROW_CNT := IntToStr(RecordCount);
          BUY_CLS := 'K';
          DEPT_CD := ed_Dept.Text;
          YR      := ed_ReqYr.Text;

          I_SLP_CLS := 'K';
          I_DEPT_CD := ed_Dept.Text;
          I_YR      := ed_ReqYr.Text;

          SEQ := ed_ReqSeq.Text;

          LINE_NO       := VarArrayCreate([0, RecordCount - 1], VarOleStr);
          ASSET_CLS     := VarArrayCreate([0, RecordCount - 1], VarOleStr);
          MTR_CD        := VarArrayCreate([0, RecordCount - 1], VarOleStr);
          MTR_SUBCD     := VarArrayCreate([0, RecordCount - 1], VarOleStr);
          MTR_NM        := VarArrayCreate([0, RecordCount - 1], VarOleStr);
          MTR_SZ        := VarArrayCreate([0, RecordCount - 1], VarOleStr);
          UNT           := VarArrayCreate([0, RecordCount - 1], VarOleStr);
          REQ_DTE       := VarArrayCreate([0, RecordCount - 1], VarOleStr);
          REQ_QTY       := VarArrayCreate([0, RecordCount - 1], VarOleStr);
          AUTH_QTY      := VarArrayCreate([0, RecordCount - 1], VarOleStr);
          MAYB_PRC      := VarArrayCreate([0, RecordCount - 1], VarOleStr);
          FXASSET_MGTNO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
          MONY          := VarArrayCreate([0, RecordCount - 1], VarOleStr);
          StateFlag     := VarArrayCreate([0, RecordCount - 1], VarOleStr);
          ACCT_CD       := VarArrayCreate([0, RecordCount - 1], VarOleStr); // 예산추산지출테이블

          DTE         := DateToStr(dtp_Dte.Date);
          TOT_MONY    := CurrToStr(DBSumList_Mony.SumCollection.items[0].SumValue);
          BUD_AGRE_YN := stx_BudAgYn.Caption;
          BUD_AGRE_NO := stx_BudAgNo.Caption;
          MTR_CNT     := IntToStr(RecordCount);
          
          if Trim(ed_Seq.Text) = '' then
             BUY_NO := ''
          else
              BUY_NO := 'K' + concatDept(ed_AdmDept.Text) + ed_Yr.Text + ed_Seq.Text; //2004-08-12 concat추가
              
          BUY_REQ_CLS := IntToStr(rgBUY_REQ_CLS.ItemIndex + 1); // 2005-02-14 일반게약, 단가계약선택하게 수정
          BUY_REQ_RSN := ed_BuyRsn.Lines.Text;
          ID          := s_UserId;
          USER_DATE   := DateToStr(Date);
          
          BUD_DTE   := copy(DTE, 1, 4) + copy(DTE, 6, 2) + copy(DTE, 9, 2); // 1999-12-31(string)을 19991231로 바꿈.
          REGDTE    := copy(USER_DATE, 1, 4) + copy(USER_DATE, 6, 2) + copy(USER_DATE, 9, 2); // 1999-12-31(string)을 19991231로 바꿈.
          FIS_YR    := Copy(USER_DATE, 1, 4);
          COST_UNT  := ed_Dept.Text;
          FIS_MONTH := Copy(USER_DATE, 6, 2);
          AGRE_STEP := '6';
          
          ///단가계약이고 직접 비용이 아닌 계정에 대해...
          //if ((rgBUY_REQ_CLS.ItemIndex = 1) and (Trim(Combx_AsstCls.Text) <> '4')) then  BUD_AGRE_YN := 'Y';

          for i := 0 to RecordCount - 1 do begin
              if Trim(FieldByName('A_MTR_CD').AsString) = '' then begin
                 ShowMessage('물품코드를 등록하십시오');
                 dbgd_ReqMgt.SelectedField := FieldByName('A_MTR_CD');
                 dbgd_ReqMgt.SetFocus;
                 Abort;
              end;
          
              if Trim(ed_ReqSeq.Text) <> '' then begin
                 if Trim(FieldByName('A_LINE_NO').AsString) = '' then begin
                    inc(iRecCount);
                    LINE_NO[i] := iRecCount;
                 end
                 else
                     LINE_NO[i] := FieldByName('A_LINE_NO').AsString;
              end

              else begin
                   if iRecCount > 0 then
                      LINE_NO[i] := iRecCount + i + 1
                   else
                       LINE_NO[i] := i + 1;
              end;

              ASSET_CLS[i] := getCombo_CODE(Combx_AsstCls); // needs to be changed with FILEDBYNAME....
              MTR_CD[i]    := FieldByName('A_MTR_CD').AsString;
              MTR_SUBCD[i] := dbgd_ReqMgt.Fields[12].text;
              MTR_NM[i]    := FieldByName('MTR_NM').AsString;
              MTR_SZ[i]    := FieldByName('MTR_SZ').AsString;
              UNT[i]       := FieldByName('UNT').AsString;
              REQ_DTE[i]   := DTE;
              REQ_QTY[i]   := FieldByName('A_REQ_QTY').AsString;
              AUTH_QTY[i]  := FieldByName('AUTH_QTY').AsString;

              if (AUTH_QTY[i] = '0') or (AUTH_QTY[i] = '') then begin
                 MessageDlg('''' + '0' + '''' + ' 이 아닌 승인수량을 입력하세요.!!', mtWarning, [mbOK], 0);
                 Exit;
              end;

              MAYB_PRC[i]      := FieldByName('A_MAYB_PRC').AsString;
              FXASSET_MGTNO[i] := FieldByName('FXASSET_MGTNO').AsString;
              MONY[i]          := FieldByName('BUY_REQ_MONY').AsString;
              StateFlag[i]     := FieldByName('StateFlag').AsString;
              ACCT_CD[i]       := FieldByName('ACCT_CD').AsString;

              Next;
          end;
     end;                                           // with cdset end...

     
     //-------------------------------------------------------
     // 기존 구매요구번호(요구부서) SEQ 수정, 업데이트...
     //-------------------------------------------------------
     if Trim(ed_ReqSeq.Text) <> '' then begin
        if (Trim(stx_AcptNo.Caption) <> '') and (Trim(ed_Cancel_Result.text) <> 'Y') then begin
           if stx_AcptNo.Caption = '' then begin
              MessageDlg('예산합의번호가 부여된 구매요구번호입니다.!!' + #13 + #13 + '수정이 불가능합니다.', mtError, [mbOK], 0);
              Exit;
           end

           else if stx_BudAgNo.Caption = '' then begin
                MessageDlg('구매과에 이미 접수된 구매요구번호입니다.!!' + #13 + #13 + '수정이 불가능합니다.', mtError, [mbOK], 0);
                Exit;
           end

           else begin
                MessageDlg('예산합의 및 구매과에 이미 접수된 구매요구번호입니다.!!' + #13 + #13 + '수정이 불가능합니다.', mtError, [mbOK], 0);
                Exit;
           end;
        end;


        //-------------------------------
        //전송되었으나 반려된 자료 저장
        //-------------------------------        
        if (ed_Trans_Result.text = '전송') and (ed_Cancel_Result.text = 'Y') then begin
           //기존 SEQ 수정, 삭제, 업데이트가 되었어도 반려된 자료이므로 새로  SEQ받아서 저장한다.
           MessageDlg('이미 전송되어 반려된 자료이므로 새로운 번호로 저장됩니다.!! ' + #13 + #13
                    + '저장후에 전송을 다시 해주시기 바랍니다. ', mtInformation, [mbOK], 0);
           ShowWait(2);
           Application.ProcessMessages;

           rv := ge1_t_01_006(ROW_CNT, BUY_CLS, DEPT_CD, YR, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
                              MTR_NM, MTR_SZ, UNT, REQ_DTE, REQ_QTY, AUTH_QTY, MAYB_PRC, FXASSET_MGTNO,
                              MONY, DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN, BUY_NO, BUD_AGRE_YN, BUD_AGRE_NO,
                              BUY_REQ_CLS, ID, USER_DATE, I_SLP_CLS, I_DEPT_CD, I_YR, StateFlag, FIS_YR, ACCT_CD, FIS_MONTH,
                              AGRE_STEP, COST_UNT, BUD_DTE, REGDTE);
           HideWait;
           if rv <= 0 then
              MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK], 0)
           else begin
                MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
                ed_ReqSeq.Text := inttostr(rv);       // 새로운 Seq 부여
                Bbt_ReqNoSearchClick(Sender);
           end;
        end


        //-------------------------------
        //
        //-------------------------------
        else begin
             ShowWait(2);
             Application.ProcessMessages;
             if ed_Trans_Result.text = '전송' then
                EZ_SEND := 'Y'
             else
                 EZ_SEND := 'N';

             rv := ge1_t_01_005(ROW_CNT, BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
                                MTR_NM, MTR_SZ, UNT, REQ_DTE, REQ_QTY, AUTH_QTY, MAYB_PRC, FXASSET_MGTNO,
                                MONY, DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN, BUY_NO, BUD_AGRE_YN, BUD_AGRE_NO,
                                ID, USER_DATE, StateFlag, FIS_YR, ACCT_CD, FIS_MONTH, AGRE_STEP, COST_UNT,
                                BUD_DTE, REGDTE, ACPTNO, ACPT_DTE, EZ_SEND);
             HideWait;
             if rv <= 0 then
                MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK], 0)
             else begin
                  MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
                  Bbt_ReqNoSearchClick(Sender);
             end;
        end;
     end

     // 구매요구번호(운영부서)로부터 구매요구번호(요구부서) SEQ 로 생성되는 루틴
     else begin
          ShowWait(2);
          Application.ProcessMessages;
          rv := ge1_t_01_006(ROW_CNT, BUY_CLS, DEPT_CD, YR, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
                             MTR_NM, MTR_SZ, UNT, REQ_DTE, REQ_QTY, AUTH_QTY, MAYB_PRC, FXASSET_MGTNO,
                             MONY, DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN, BUY_NO, BUD_AGRE_YN, BUD_AGRE_NO,
                             BUY_REQ_CLS, ID, USER_DATE, I_SLP_CLS, I_DEPT_CD, I_YR, StateFlag, FIS_YR, ACCT_CD, FIS_MONTH,
                             AGRE_STEP, COST_UNT, BUD_DTE, REGDTE);
          HideWait;
          if rv <= 0 then
             MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK], 0)
          else begin
               MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
               ed_ReqSeq.Text := inttostr(rv);          // 새로운 Seq 부여
               Bbt_ReqNoSearchClick(Sender);
          end;
     end;
end;

procedure TGE2107S0.DBSumList_MonySumListChanged(Sender: TObject);
begin
     if not (CDSet_ReqMgt.Active) then
        exit;

     stx_SumMony.Caption := format('%m', [DBSumList_Mony.SumCollection.items[0].SumValue]); // 합계금액
     stx_MtrCnt.Caption := IntToStr(CDSet_ReqMgt.RecordCount);
end;

procedure TGE2107S0.BitBtn6Click(Sender: TObject);
begin
     GE8204S0 := ShowClientWindow(TGE8204S0, GE8204S0);
     GE8204S0.Temp_Dept_CD := ed_Dept.Text;
     GE8204S0.hCallForm := Self.Handle;
     GE8204S0.cboDeptNM.Text := ed_Dept.Text;
     GE8204S0.FormCreate(Sender);
end;

procedure TGE2107S0.Combx_AsstClsExit(Sender: TObject);
var
   TempMark: TBookMark;
begin
   with CDSet_ReqMgt do
   begin
      if not (Active) then
         exit;

      if RecordCount <= 0 then
         Exit;
      TempMark := GetBookmark;
      First;
      DisableControls;
      while not EOF do
      begin
         Edit;
         FieldByName('A_ASSET_CLS').Value := getCombo_CODE(Combx_AsstCls); //IntToStr(Combx_AsstCls.ItemIndex + 1);
         //FieldByName('A_ASSET_CLS').Value := Combx_AsstCls.Text;
         Post;
         Next;
      end;
      EnableControls;
      GotoBookmark(TempMark);
      FreeBookmark(TempMark);
   end;
end;

procedure TGE2107S0.Bbt_ReqNoSearchClick(Sender: TObject);
begin
   if TBitBtn(Sender).Name = 'Bbt_ReqNoSearch' then
   begin
      ShowWait(1);
      Application.ProcessMessages;
   end;
   ed_BuyRsn.Lines.Text := '';
   ed_Seq.Text := '';
   stx_AcptNo.Caption := '';
   stx_SumMony.Caption := '0';

   with CDSet_ReqMgt do
   begin
      Active := False;
      ProviderName := 'EP_ReqNo';                 // 구매요구번호(요구부서)를 조회하는 RPC가 들어있음.
      with SQL do
      begin
         Clear;
         ADD('select                                                        ');
         ADD('        A.LINE_NO               A_LINE_NO,                    ');
         ADD('        A.ASSET_CLS             A_ASSET_CLS,                  ');
         ADD('        A.MTR_CD                A_MTR_CD,                     ');
         ADD('        A.MTR_SUBCD             A_MTR_SUBCD,                  ');
         ADD('        C.MTR_NM_KOR            MTR_NM,                       ');
         ADD('        C.SZ                    MTR_SZ,                       ');
         ADD('        C.UNT                   UNT,                          ');
         ADD('        C.ACCT_CD               ACCT_CD,                      ');
         ADD('        isnull(A.REQ_QTY,0)     A_REQ_QTY,                    ');
         ADD('        isnull(A.MAYB_PRC,0)    A_MAYB_PRC,                   ');
         ADD('        isnull(A.MONY,0)        BUY_REQ_MONY,                 ');
         ADD('        A.FXASSET_MGTNO         FXASSET_MGTNO,                ');
         ADD('        isnull(A.AUTH_QTY,0)    AUTH_QTY,                     ');
         ADD('        B.MTR_CNT               B_MTR_CNT,                    ');
         ADD('        B.TOT_MONY              B_TOT_MONY,                   ');
         ADD('        B.BUY_REQ_RSN           B_BUY_REQ_RSN,                ');
         ADD('        B.ACPTNO                B_ACPTNO,                     ');
         ADD('        B.DTE                   DTE,                          ');
         ADD('        B.BUD_AGRE_YN           BUD_AGRE_YN,                  ');
         ADD('        B.BUD_AGRE_NO           BUD_AGRE_NO,                  ');
         ADD('        B.PROC_END_YN           PROC_END_YN,                  '); //2004-08-12
         ADD('        B.BUY_CLS||B.DEPT_CD||B.YR||convert(varchar,B.SEQ) BUY_NO,  '); //2004-08-12
         ADD('        B.BUY_REQ_CLS           BUY_REQ_CLS,                  '); //2005-02-14
         ADD('        '' ''                   StateFlag                     ');
         ADD('   from GEBRDEST A, GEBRCMST B, GEMTCDIT C                    ');
         ADD('  Where A.BUY_CLS =  B.BUY_CLS                                ');
         ADD('   And  A.DEPT_CD =  B.DEPT_CD                                ');
         ADD('   And  A.YR      =  B.YR                                     ');
         ADD('   And  A.SEQ     =  B.SEQ                                    ');
         ADD('   And  A.ASSET_CLS = C.ASSET_CLS                             ');
         ADD('   And  A.MTR_CD    = C.MTR_CD                                ');
         ADD('   And  A.MTR_SUBCD = C.MTR_SUBCD                             ');
//         ADD('   And  A.ASSET_CLS <> ''1''                                  '); //재고자산 제외2005-01-25
//       2006-05-18 중앙공급실 단가계약 때문에 재고자산 포함..
         ADD('   And  C.BUY_REQ_YN   = ''Y''                                ');
         ADD('   And  A.BUY_CLS = ''K''                                     ');
         ADD('   And  A.DEPT_CD = ''' + ed_Dept.Text + '''                      ');
         ADD('   And  A.YR      = ''' + ed_ReqYr.Text + '''                     ');
         ADD('   And  A.SEQ     = convert(integer, ''' + ed_ReqSeq.Text + ''')  ');
         ADD(' order by A_LINE_NO                                           ');

      end;
      Active := True;
      if TBitBtn(Sender).Name = 'Bbt_ReqNoSearch' then
         HideWait;

      iRecCount := 0;

      if (RecordCount < 1) then
      begin
         if jsr <> 'N' then
            MessageDlg('자료가  없습니다.!!', mtInformation, [mbOK], 0);
         ed_ReqSeq.SelectAll;
         ed_ReqSeq.SetFocus;

         //EZ 전송 Default
         ed_Trans_Result.text := '';
         ed_Cancel_Result.text := '';
         Bbt_Cancel_Reason.Visible := False;
         bbt_Save.Enabled := False;
         if StrToIntDef(ed_Seq.Text, 0) = 0 then
            bbt_Save.Enabled := True;             //2005-01-25

         exit;
      end;

      // 처음에 data 를 display 하는 루틴
      setCombo_CODE(Combx_AsstCls, FieldbyName('A_ASSET_CLS').AsString);
      ed_BuyRsn.Lines.Text := FieldbyName('B_BUY_REQ_RSN').AsString;
      ed_AdmDept.Text := ed_AdmDept.Text;
      stx_BudAgYn.Caption := FieldbyName('BUD_AGRE_YN').AsString;
      stx_BudAgNo.Caption := FieldbyName('BUD_AGRE_NO').AsString;
      dtp_Dte.Date := StrToDate(FieldbyName('DTE').AsString);
      stx_AcptNo.Caption := FieldByName('B_ACPTNO').AsString;
      rgBUY_REQ_CLS.ItemIndex := StrToIntDef(FieldByName('BUY_REQ_CLS').AsString, 0) - 1; //2005-02-14

      // 출력순서 정하기 order by
      if RecordCount > 0 then
      begin
         //        IndexFieldNames := 'A_LINE_NO';

                   // insert할때 line_no 증가위해 체크하기위한 것.
         Last;
         iRecCount := FieldByName('A_LINE_NO').Value;
         //EZ전송 여부 Chdck
         Send_Check;
      end;
   end;

   // 예산합의 여부가 'Y'이고 예산합의 번호가 있으면 수정할수 없도록 한다.
   if SameText(Trim(stx_BudAgYN.Caption), 'Y') and not SameText(Trim(stx_BudAgNo.Caption), EmptyStr) then
   begin
      dbgd_ReqMgt.Options := dbgd_ReqMgt.Options + [dgRowSelect] - [dgEditing];
   end
   else
   begin
      dbgd_ReqMgt.Options := dbgd_ReqMgt.Options - [dgRowSelect] + [dgEditing];
   end;
end;

procedure TGE2107S0.FormActivate(Sender: TObject);
var
   i, nPos: Integer;
   sSubCD, sAsset, sCD: string;
begin
   //2004-09-16 기존 GE8201S0  -> GE8204S0로 물품조회 화면 수정
   if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then
      Exit;

   for i := 0 to (GE8204S0.slMarkItem.Count - 1) do
   begin                                          // 담아온 내용을 수행
      sSubCD := GE8204S0.slMarkItem.Strings[i];   // 자산구분을 가져온다.
      nPos := Pos(':', sSubCD);
      sAsset := Copy(sSubCD, 1, (nPos - 1));
      Delete(sSubCD, 1, nPos);

      nPos := Pos(':', sSubCD);                   // 물품코드 7자리
      sCD := Copy(sSubCD, 1, (nPos - 1));
      Delete(sSubcd, 1, nPos);
      // 0:0:0 이므로 나머지는 자동으로 부코드로 들어간다.
      if not (CDSet_ReqMgt.Active) then
         Bbt_ReqNoSearchClick(Sender);

      with CDSet_ReqMgt do
      begin
         if Trim(FieldByName('A_MTR_CD').AsString) <> '' then
            Append;
         if not (State in [dsInsert, dsEdit]) then
            Edit;
         FieldByName('A_ASSET_CLS').AsString := sAsset;
         FieldByName('A_MTR_CD').AsString := sCD;
         FieldByName('A_MTR_SUBCD').AsString := sSubCD;

         dbgd_ReqMgt.SelectedIndex := 0;
         dbgd_ReqMgtColExit(dbgd_ReqMgt);
         if (State = dsInsert) then
            Post;
      end;
   end;

   dbgd_ReqMgt.SelectedIndex := 5;
   dbgd_ReqMgt.SetFocus;
end;

procedure TGE2107S0.FormShow(Sender: TObject);
begin
   ed_Dept.Text := GetDept(s_UserId);
   ed_ReqYr.Text := Copy(DateToStr(Date), 1, 4);
   ed_Yr.Text := Copy(DateToStr(Date), 1, 4);
end;

procedure TGE2107S0.CDSet_ReqMgt1NewRecord(DataSet: TDataSet);
begin
   with CDSet_ReqMgt do
   begin
      Edit;

      if Trim(ed_Seq.Text) <> '' then
      begin
         //추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 2
         FieldByName('B_BUY_REQ_RSN').Value := sBuyReqRsn;
         FieldByName('A_ASSET_CLS').Value := getCombo_CODE(Combx_AsstCls);
      end
      else                                        // SEQ를 신규로 생성하는 경우.
      begin
         ed_AdmDept.Text := sReqDept;
         ed_BuyRsn.Lines.Text := sBuyReqRsn;
         FieldByName('A_ASSET_CLS').Value := getCombo_CODE(Combx_AsstCls);
         dtp_Dte.Date := StrToDate(sAskDate);
      end;
      FieldByName('StateFlag').Value := 'I';      // insert 될때 Flag 을 삽입...

   end;
   dbgd_ReqMgt.SelectedIndex := 0;
   dbgd_ReqMgt.SetFocus;

end;

procedure TGE2107S0.dbgd_ReqMgtKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = VK_ESCAPE then
      CDSet_ReqMgt.Cancel;
   if key = VK_RETURN then
      SendMessage(dbgd_ReqMgt.handle, WM_KEYDOWN, VK_TAB, 0);

end;

procedure TGE2107S0.ed_ReqSeqKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      Bbt_ReqNoSearchClick(Bbt_ReqNoSearch);

end;

procedure TGE2107S0.DBNavigator1BeforeAction(Sender: TObject;
   Button: TNavigateBtn);
begin
   if Button = nbDelete then
   begin
      if CDSet_ReqMgt.RecordCount = 1 then
      begin
         Bbt_DeleteClick(Sender);
         Abort;
      end;
   end;

end;

procedure TGE2107S0.ed_AdmDeptChange(Sender: TObject);
begin
   stx_AskDept.Caption := GetDeptNm(ed_AdmDept.Text);
end;

procedure TGE2107S0.DS_ReqMgtStateChange(Sender: TObject);
begin
   if CDSet_ReqMgt.State = dsInsert then
   begin
      //    inc(iRecCount);
      //    CDSet_ReqMgt.FieldByName('A_LINE_NO').Value := iRecCount;
   end;

end;

procedure TGE2107S0.CDSet_ReqMgt1BeforeCancel(DataSet: TDataSet);
begin
   //  if DataSet.State = dsInsert then  dec(iRecCount);

end;

procedure TGE2107S0.ed_SeqKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      Bbt_SearchClick(Bbt_Search);
end;

procedure TGE2107S0.CDSet_ReqMgt1AfterDelete(DataSet: TDataSet);
begin
   //2004-07-08   Bbt_ReqNoSearchClick(Bbt_ReqNoSearch);
   DBSumList_MonySumListChanged(nil);
end;

procedure TGE2107S0.Bbt_TransmitClick(Sender: TObject);
var
   BUY_CLS, DEPT_CD, YR, SEQ, DTE, BUY_REQ_CLS, REG_CD: string;
   rv: Integer;

begin
   BUY_CLS := 'K';
   DEPT_CD := ed_Dept.Text;
   YR := ed_ReqYr.Text;
   SEQ := ed_ReqSeq.Text;
   DTE := FormatDateTime('YYYYMMDD', dtp_Dte.Date);
   BUY_REQ_CLS := IntToStr(rgBUY_REQ_CLS.ItemIndex + 1); // 2005-02-14 계약구분선택하게 수정
   REG_CD := '2';                                 //수시(추가)

   //전송여부 체크
   if ed_Trans_Result.text = '전송' then
   begin
      MessageDlg('이미 전송된 구매요구자료입니다.' + #13 + #13 + '재전송은 불가능합니다.!!', mtWarning, [mbOK], 0);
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
         Bbt_ReqNoSearchClick(Sender);
         bbt_SaveClick(Sender);
      end;
   end;

end;

procedure TGE2107S0.Send_Check;
begin
   kind := ge1_ez_module_Gebr_Check('K', ed_Dept.Text, ed_ReqYr.Text, ed_ReqSeq.text, FormatDateTime('YYYYMMDD', dtp_Dte.Date));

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
   else
      if kind = '1' then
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

procedure TGE2107S0.Bbt_Cancel_ReasonClick(Sender: TObject);
begin
   MessageDlg(copy(kind, 9, 200) + #13 + #13
      + '반려일자 : ' + copy(kind, 1, 4) + '년 ' + copy(kind, 5, 2) + '월 '
      + copy(kind, 7, 2) + '일', mtInformation, [mbOK], 0);
end;

procedure TGE2107S0.bbt_EZ_PrintClick(Sender: TObject);
begin
   if (GE2108S0 = nil) then
      Application.CreateForm(TGE2108S0, GE2108S0)
   else
      BringWindowToTop(GE2108S0.Handle);
   GE2108S0.hCallForm := Self.Handle;
end;

procedure TGE2107S0.dbgd_ReqMgtEnter(Sender: TObject);
begin
   if CDSet_ReqMgt.Active = true then
      exit;
   bbt_InsertClick(Sender);

end;

procedure TGE2107S0.Select_Search(Sender: TObject);
begin
   ed_BuyRsn.Lines.Text := '';
   ed_Seq.Text := '';
   stx_AcptNo.Caption := '';
   stx_SumMony.Caption := '0';

   with CDSet_ReqMgt do
   begin
      Active := False;
      ProviderName := 'EP_ReqNo';                 // 구매요구번호(요구부서)를 조회하는 RPC가 들어있음.
      with SQL do
      begin
         Clear;
         ADD('select                                                        ');
         ADD('        A.LINE_NO               A_LINE_NO,                    ');
         ADD('        A.ASSET_CLS             A_ASSET_CLS,                  ');
         ADD('        A.MTR_CD                A_MTR_CD,                     ');
         ADD('        A.MTR_SUBCD             A_MTR_SUBCD,                  ');
         ADD('        C.MTR_NM_KOR            MTR_NM,                       ');
         ADD('        C.SZ                    MTR_SZ,                       ');
         ADD('        C.UNT                   UNT,                          ');
         ADD('        C.ACCT_CD               ACCT_CD,                      ');
         ADD('        isnull(A.REQ_QTY,0)     A_REQ_QTY,                    ');
         ADD('        isnull(A.MAYB_PRC,0)    A_MAYB_PRC,                   ');
         ADD('        isnull(A.MONY,0)        BUY_REQ_MONY,                 ');
         ADD('        A.FXASSET_MGTNO         FXASSET_MGTNO,                ');
         ADD('        isnull(A.AUTH_QTY,0)    AUTH_QTY,                     ');
         ADD('        B.MTR_CNT               B_MTR_CNT,                    ');
         ADD('        B.TOT_MONY              B_TOT_MONY,                   ');
         ADD('        B.BUY_REQ_RSN           B_BUY_REQ_RSN,                ');
         ADD('        B.ACPTNO                B_ACPTNO,                     ');
         ADD('        B.DTE                   DTE,                          ');
         ADD('        B.BUD_AGRE_YN           BUD_AGRE_YN,                  ');
         ADD('        B.BUD_AGRE_NO           BUD_AGRE_NO,                  ');
         ADD('        B.PROC_END_YN           PROC_END_YN,                  '); //2004-08-12
         ADD('        B.BUY_CLS||B.DEPT_CD||B.YR||convert(varchar,B.SEQ) BUY_NO,  '); //2004-08-12
         ADD('        '' ''                   StateFlag                     ');
         ADD('   from GEBRDEST A, GEBRCMST B, GEMTCDIT C                    ');
         ADD('  Where A.BUY_CLS =  B.BUY_CLS                                ');
         ADD('   And  A.DEPT_CD =  B.DEPT_CD                                ');
         ADD('   And  A.YR      =  B.YR                                     ');
         ADD('   And  A.SEQ     =  B.SEQ                                    ');
         ADD('   And  A.ASSET_CLS = C.ASSET_CLS                             ');
         ADD('   And  A.MTR_CD    = C.MTR_CD                                ');
         ADD('   And  A.MTR_SUBCD = C.MTR_SUBCD                             ');
         ADD('   And  C.BUY_REQ_YN   = ''Y''                                ');
         ADD('   And  A.BUY_CLS = ''K''                                     ');
         ADD('   And  A.DEPT_CD = ''' + ed_Dept.Text + '''                      ');
         ADD('   And  A.YR      = ''' + ed_ReqYr.Text + '''                     ');
         ADD('   And  A.SEQ     = convert(integer, ''' + ed_ReqSeq.Text + ''')  ');
         ADD(' order by A_LINE_NO                                           ');

      end;
      Active := True;

      iRecCount := 0;

      if (RecordCount < 1) then
      begin
         ed_ReqSeq.SelectAll;
         ed_ReqSeq.SetFocus;

         //EZ 전송 Default
         ed_Trans_Result.text := '';
         ed_Cancel_Result.text := '';
         Bbt_Cancel_Reason.Visible := False;
         exit;
      end;

      // 처음에 data 를 display 하는 루틴
      setCombo_CODE(Combx_AsstCls, FieldbyName('A_ASSET_CLS').AsString);
      ed_BuyRsn.Lines.Text := FieldbyName('B_BUY_REQ_RSN').AsString;
      ed_AdmDept.Text := ed_AdmDept.Text;
      stx_BudAgYn.Caption := FieldbyName('BUD_AGRE_YN').AsString;
      stx_BudAgNo.Caption := FieldbyName('BUD_AGRE_NO').AsString;
      dtp_Dte.Date := StrToDate(FieldbyName('DTE').AsString);
      stx_AcptNo.Caption := FieldByName('B_ACPTNO').AsString;

      // 출력순서 정하기 order by
      if RecordCount > 0 then
      begin
         // insert할때 line_no 증가위해 체크하기위한 것.
         Last;
         iRecCount := FieldByName('A_LINE_NO').Value;
         //EZ전송 여부 Chdck
         Send_Check;
      end;
   end;
end;

procedure TGE2107S0.CDSet_ReqMgtAfterClose(DataSet: TDataSet);
begin
   //2004-07-07
   stx_AcptNo.Caption := '';
   stx_BudAgNo.Caption := '';
   stx_BudAgYN.Caption := '';

end;

procedure TGE2107S0.CDSet_ReqMgtBeforePost(DataSet: TDataSet);
begin
   with DataSet do
   begin

      //2005-01-27
      if not (State in [dsInsert, dsEdit]) then
         Edit;
      FieldByName('BUY_REQ_MONY').AsFloat := FieldByName('AUTH_QTY').AsFloat * FieldByName('A_MAYB_PRC').AsFloat;
   end;
end;

procedure TGE2107S0.Combx_AsstClsEnter(Sender: TObject);
begin
   Combx_AsstCls.Enabled := True;
   if not (CDSet_ReqMgt.Active) then
      Exit;
   //운영부서 구매요구 번호 조회후에는 자산구분 수정불가능
   Combx_AsstCls.Enabled := not ((StrToIntDef(ed_Seq.Text, 0) <> 0) and (CDSet_ReqMgt.recordCount > 0));
end;

end.

