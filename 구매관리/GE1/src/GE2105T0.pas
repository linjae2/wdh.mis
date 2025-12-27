//--------------------------------------------------------------------------------//
//  Form Id     : GE2105S0
//  Description : 구매요구 고정자산 구매요구관리(운영)
//  Remark      :
//  DATE        : 1999, 3, 25
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE2105T0;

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
   ADODB,
   variants;

type
   TGE2105S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      BitBtn1: TBitBtn;
      Bbt_Delete: TBitBtn;
      BitBtn6: TBitBtn;
      Bbt_Save: TBitBtn;
      Panel2: TPanel;
      Label1: TLabel;
      Label8: TLabel;
      Label6: TLabel;
      dtp_Dte: TDateTimePicker;
      Combx_MgtDept: TComboBox;
      stx_AdmDept: TStaticText;
      Label10: TLabel;
      dbgd_AdmDept: TDBGrid;
      Bbt_Search: TBitBtn;
      bbt_Insert: TBitBtn;
      DS_AdmDept: TDataSource;
      DS_MtrQry: TDataSource;
      stx_SumMony: TStaticText;
      stx_MtrCnt: TStaticText;
      DBSumList_Mony: TDBSumList;
      Panel5: TPanel;
      Label13: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label14: TLabel;
      StaticText1: TStaticText;
      ed_Dept: TEdit;
      ed_Yr: TEdit;
      ed_Seq: TEdit;
      Label2: TLabel;
      stx_BudAgNo: TStaticText;
      CDSet_AdmDept: TADOQuery;
      CDSet_AdmDeptA_BUY_CLS: TStringField;
      CDSet_AdmDeptA_DEPT_CD: TStringField;
      CDSet_AdmDeptA_YR: TStringField;
      CDSet_AdmDeptA_DTE: TStringField;
      CDSet_AdmDeptA_MTR_CNT: TIntegerField;
      CDSet_AdmDeptA_BUY_REQ_RSN: TStringField;
      CDSet_AdmDeptB_LINE_NO: TIntegerField;
      CDSet_AdmDeptB_ASSET_CLS: TStringField;
      CDSet_AdmDeptB_MTR_CD: TStringField;
      CDSet_AdmDeptB_MTR_SUBCD: TStringField;
      CDSet_AdmDeptB_MTR_NM: TStringField;
      CDSet_AdmDeptB_MTR_SZ: TStringField;
      CDSet_AdmDeptB_UNT: TStringField;
      CDSet_AdmDeptB_REQ_DTE: TStringField;
      CDSet_AdmDeptB_REQ_QTY: TFloatField;
      CDSet_AdmDeptB_MAYB_PRC: TFloatField;
      CDSet_AdmDeptB_BUY_REQ_MONY: TFloatField;
      CDSet_AdmDeptStateFlag: TStringField;
      CDSet_AdmDeptA_MGT_DEPT: TStringField;
      CDSet_AdmDeptA_SEQ: TFloatField;
      CDSet_AdmDeptB_ACCT_CD: TStringField;
      CDSet_AdmDeptA_BUD_AGRE_NO: TStringField;
      CDSet_MtrQry: TADOQuery;
      CDSet_MtrQryASSET_CLS: TStringField;
      CDSet_MtrQryMTR_CD: TStringField;
      CDSet_MtrQryMTR_SUBCD: TStringField;
      CDSet_MtrQryMTR_NM_KOR: TStringField;
      CDSet_MtrQrySZ: TStringField;
      CDSet_MtrQryUNT: TStringField;
      CDSet_MtrQryACCT_CD: TStringField;
      CDSet_Cloned: TADOQuery;
      bbt_Print: TBitBtn;
      Bbt_Preview: TBitBtn;
      Panel3: TPanel;
      ed_BuyRsn: TMemo;
      CDSet_MtrQryLST_PRC: TFloatField;
      pn_AssetCls: TPanel;
      Label5: TLabel;
      stx_AsstCls: TStaticText;
      Combx_AsstCls: TComboBox;
      bbt_Clear: TBitBtn;
      Memo1: TMemo;
      Panel8: TPanel;
      DBNavigator1: TDBNavigator;
      bbt_GWSend: TBitBtn;
      CDSet_AdmDeptBUY_CLS: TStringField;
      CDSet_AdmDeptDEPT_CD: TStringField;
      CDSet_AdmDeptYR: TStringField;
      CDSet_AdmDeptSEQ: TFloatField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtn1Click(Sender: TObject);
      procedure Combx_MgtDeptClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure Combx_MgtDeptExit(Sender: TObject);
      procedure bbt_InsertClick(Sender: TObject);
      procedure dtp_DteChange(Sender: TObject);
      procedure ed_BuyRsnExit(Sender: TObject);
      procedure Bbt_SearchClick(Sender: TObject);
      procedure Combx_AsstClsExit(Sender: TObject);
      procedure dbgd_AdmDeptColExit(Sender: TObject);
      procedure Combx_MgtDeptKeyPress(Sender: TObject; var Key: Char);
      procedure DBSumList_MonySumListChanged(Sender: TObject);
      procedure CDSet_AdmDept111AfterEdit(DataSet: TDataSet);
      procedure CDSet_AdmDept111AfterOpen(DataSet: TDataSet);
      procedure CDSet_AdmDept111BeforeInsert(DataSet: TDataSet);
      procedure Bbt_DeleteClick(Sender: TObject);
      procedure Bbt_SaveClick(Sender: TObject);
      procedure BitBtn6Click(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure CDSet_AdmDept111NewRecord(DataSet: TDataSet);
      procedure DBNavigator1BeforeAction(Sender: TObject;
         Button: TNavigateBtn);
      procedure FormShow(Sender: TObject);
      procedure dbgd_AdmDeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet_AdmDept111BeforeCancel(DataSet: TDataSet);
      procedure DS_AdmDeptStateChange(Sender: TObject);
      procedure ed_SeqKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure Combx_AsstClsClick(Sender: TObject);
      procedure Bbt_PreviewClick(Sender: TObject);
      procedure dbgd_AdmDeptEnter(Sender: TObject);
      procedure CDSet_AdmDeptBeforePost(DataSet: TDataSet);
      procedure CDSet_AdmDeptBeforeDelete(DataSet: TDataSet);
      procedure ObjEnable(UseChk: Boolean);
      procedure bbt_ClearClick(Sender: TObject);
      procedure dbgd_AdmDeptEditButtonClick(Sender: TObject);
   private
      { Private declarations }
   public
      sBuyReqRsn, sMgtDept, sAssetCls, sAskDate, sNewDte, sOldDte: string; // insert시 생기는 공백을 채우기위한 변수선언
      iRecCount: Integer; // line_no 증가 위한 변수
      dBUY_CLS, dDEPT_CD, dYR, dSEQ, dLINE_NO, dStateFlag: string; // delete 함수를 위한 변수
      REQ_DTE: Variant; // 신청날짜를 담기위한 변수
      { Public declarations }
   end;

var
   GE2105S0: TGE2105S0;

implementation

uses DBT1,
   ge1_t_01_c,
   GE8204T0,
   GeFunc,
   GEWait,
   DBT0,
   GC8000T,
   GE2401B0,
   GE2107T0,
   GE2105T0_D,
   GWFuncs;

{$R *.DFM}

procedure TGE2105S0.ObjEnable(UseChk: Boolean);
begin
   if UseChk then
   begin
      ed_Dept.Enabled := True;
      ed_Yr.Enabled := True;
      ed_Seq.Enabled := True;
      Combx_AsstCls.Enabled := True;
   end
   else
   begin
      ed_Dept.Enabled := False;
      ed_Yr.Enabled := False;
      ed_Seq.Enabled := False;
      Combx_AsstCls.Enabled := False;
   end
end;

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}

procedure TGE2105S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   ge2105S0 := nil;
end;

procedure TGE2105S0.BitBtn1Click(Sender: TObject);
begin
   close;
end;

procedure TGE2105S0.Combx_MgtDeptClick(Sender: TObject);
begin
   if Combx_MgtDept.Text = '' then
      exit;

   with DM1 do
   begin
      CDSet_Eqal.Active := False;
      CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
      CDSet_Eqal.Active := True;
      stx_AdmDept.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
   end;

end;

procedure TGE2105S0.FormCreate(Sender: TObject);
begin
   dtp_Dte.Date := Date;
   //  Combx_AsstCls.Text := '';
   //  stx_AsstCls.Caption := '';
   Combx_AsstCls.ItemIndex := 1;
   stx_AsstCls.Caption := '유형자산';
   //  CDSet_AdmDept.Open;
   //  CDSet_AdmDept.Insert;

   with DM1.CDSet_onlyMgtDept do
   begin
      if not (Active) then
         Open;
      First;

      Combx_MgtDept.Items.Clear;
      while not EOF do
      begin
         Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
         Next;
      end;
   end;

end;

procedure TGE2105S0.Combx_MgtDeptExit(Sender: TObject);
var
   TempMark: TBookMark;
begin
   with CDSet_AdmDept do
   begin
      if not (Active) then
         exit;

      TempMark := GetBookmark;
      First;
      DisableControls;
      while not EOF do
      begin
         Edit;
         FieldByName('A_MGT_DEPT').Value := Combx_MgtDept.Text;
         Next;
      end;
      EnableControls;
      GotoBookmark(TempMark);
      FreeBookmark(TempMark);
   end;

end;

procedure TGE2105S0.bbt_InsertClick(Sender: TObject);
begin

   ed_Seq.Text := '';
   ed_BuyRsn.Lines.CLear;
   Bbt_SearchClick(Sender);
   CDSet_AdmDept.Insert;

   dbgd_AdmDept.SelectedIndex := 1;
   dbgd_AdmDept.SetFocus;

end;

procedure TGE2105S0.dtp_DteChange(Sender: TObject);
var
   TempMark: TBookMark;
begin
   with CDSet_AdmDept do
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
         Post;
         Next;
      end;
      EnableControls;
      GotoBookmark(TempMark);
      FreeBookmark(TempMark);
   end;
end;

procedure TGE2105S0.ed_BuyRsnExit(Sender: TObject);
var
   TempMark: TBookMark;
begin
   with CDSet_AdmDept do
   begin
      if not (Active) then
         exit;

      TempMark := GetBookmark;
      First;
      DisableControls;
      while not EOF do
      begin
         Edit;
         FieldByName('A_BUY_REQ_RSN').Value := ed_BuyRsn.Lines.Text;
         Next;
      end;
      EnableControls;
      GotoBookmark(TempMark);
      FreeBookmark(TempMark);
   end;

end;

procedure TGE2105S0.Bbt_SearchClick(Sender: TObject);
begin

   stx_SumMony.Caption := '0';
   //Combx_AsstCls.Text  := '';
   ed_BuyRsn.Lines.Clear;
   stx_BudAgNo.Caption := '';

   if (ed_Dept.Text = '') then
   begin
      MessageDlg('구매번호의 부서 코드를 입력하십시요.!!', mtWarning, [mbOK], 0);
      ed_Dept.SetFocus;
      Exit;
   end;

   if (ed_Yr.Text = '') then
   begin
      MessageDlg('구매번호의 연도를 입력하십시요.!!', mtWarning, [mbOK], 0);
      ed_Yr.SetFocus;
      Exit;
   end;
   {
       if (ed_Seq.Text = '') then
       begin
         MessageDlg('구매번호의 순번을 입력하십시요.!!', mtWarning, [mbOK],0);
         ed_Seq.SetFocus;
         Exit;
       end;
   }
   ObjEnable(False);

   if TBitBtn(Sender).Name = 'Bbt_Search' then
   begin
      ShowWait(1);
      Application.ProcessMessages;
   end;

   with CDSet_AdmDept do
   begin
      Active := False;
      with SQL do
      begin
         Clear;
         // 그룹웨어 전송작업에 사용하기위해서 추가
         ADD(' select                        ');
         ADD('  	A.BUY_CLS          BUY_CLS,                       ');
         ADD('		A.DEPT_CD          DEPT_CD,                       ');
         ADD('		A.YR               YR,                            ');
         ADD('		convert(float, A.SEQ)              SEQ,           ');
         ADD('  	A.BUY_CLS          A_BUY_CLS,                       ');
         ADD('		A.DEPT_CD          A_DEPT_CD,                       ');
         ADD('		A.YR               A_YR,                            ');
         ADD('		convert(float, A.SEQ)              A_SEQ,           ');
         ADD('		A.DTE              A_DTE,                           ');
         ADD('		A.MTR_CNT          A_MTR_CNT,                       ');
         ADD('		A.MGT_DEPT         A_MGT_DEPT,                      ');
         ADD('		A.BUY_REQ_RSN      A_BUY_REQ_RSN,                   ');
         ADD('		B.LINE_NO       	 B_LINE_NO,     			            ');
         ADD('		B.ASSET_CLS        B_ASSET_CLS,                     ');
         ADD('		B.MTR_CD           B_MTR_CD,                        ');
         ADD('		B.MTR_SUBCD        B_MTR_SUBCD,                     ');
         ADD('		B.MTR_NM           B_MTR_NM,                        ');
         ADD('		B.MTR_SZ           B_MTR_SZ,                        ');
         ADD('		B.UNT              B_UNT,                           ');
         ADD('		B.REQ_DTE          B_REQ_DTE,                       ');
         ADD('		B.ACCT_CD          B_ACCT_CD,                       ');
         ADD('		A.BUD_AGRE_NO      A_BUD_AGRE_NO,                   ');
         ADD('		B.REQ_QTY          B_REQ_QTY,                       ');
         ADD('		B.MAYB_PRC         B_MAYB_PRC,                      ');
         ADD('		B.BUY_REQ_MONY     B_BUY_REQ_MONY,                  ');
         ADD('		'' '' StateFlag             						            ');
         ADD('   from                                                ');
         ADD('	GEBRCMOT A, GEBRDEOT B              			           	');
         ADD('  Where A.BUY_CLS = B.BUY_CLS                         	');
         ADD('   And  A.DEPT_CD = B.DEPT_CD                         	');
         ADD('   And  A.YR      = B.YR                              	');
         ADD('   And  A.SEQ     = B.SEQ                             	');
         ADD('   And  A.BUY_CLS = ''K''                              ');
         ADD('   And  A.DEPT_CD = ''' + ed_Dept.Text + '''               ');
         ADD('   And  A.YR      = ''' + ed_Yr.Text + '''                 ');
         ADD('   And  A.SEQ     = convert(integer, ''' + ed_Seq.Text + ''')      ');
         ADD(' order by B_LINE_NO                          					');

         sqlwriter(CDSet_AdmDept);

         if memo1.Visible then
            memo1.Lines.Add(sql.Text);

         //        ParamByName('I_DEPT_CD').value := ed_Dept.Text;
         //        ParamByName('I_YR').value      := ed_Yr.Text;
         //        ParamByName('I_SEQ').value     := ed_Seq.Text;
      end;
      //Active := True;
      Open;
      last;
      first;
      iRecCount := 0;
      if (RecordCount < 1) and (TBitBtn(Sender).Name = 'Bbt_Search') then
      begin
         MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
         HideWait;
         exit;
      end;

      if RecordCount < 1 then
         exit;
   //  Combx_AsstCls.ItemIndex := 1;
      Combx_AsstCls.ItemIndex := StrToInt(FieldbyName('B_ASSET_CLS').AsString) - 1; // 자산 구분 셋팅
      Combx_AsstClsClick(Sender);
      Combx_MgtDept.Text := FieldbyName('A_MGT_DEPT').AsString; // 관리부서 셋팅
      Combx_MgtDeptClick(Sender);
      ed_BuyRsn.Lines.Text := FieldbyName('A_BUY_REQ_RSN').AsString; // 구매사유 셋팅
      stx_BudAgNo.Caption := FieldbyName('A_BUD_AGRE_NO').AsString;

      // 출력순서 정하기 order by
      if RecordCount > 0 then
      begin
         //        IndexFieldNames := 'B_LINE_NO';

                 // insert할때 line_no 증가위해 체크하기위한 것.
         Last;
         iRecCount := FieldByName('B_LINE_NO').Value;
      end;
   end;
   HideWait;
end;

procedure TGE2105S0.Combx_AsstClsExit(Sender: TObject);
var
   TempMark: TBookMark;
begin
   with CDSet_AdmDept do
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
         FieldByName('B_ASSET_CLS').Value := IntToStr(Combx_AsstCls.ItemIndex + 2);
         //FieldByName('B_ASSET_CLS').Value := Combx_AsstCls.Text;
         Post;
         Next;
      end;
      EnableControls;
      GotoBookmark(TempMark);
      FreeBookmark(TempMark);
   end;

end;

procedure TGE2105S0.dbgd_AdmDeptColExit(Sender: TObject);
var
   sAssetCls, sMtrCd, sSubCd, A_ASSET_CLS, A_MTR_CD, A_MTR_SUBCD: string;
begin
   // tab을 누르면 물품코드로 조회 및 금액계산하는 루틴...
   if CDSet_AdmDept.State = dsBrowse then
   begin
      if dbgd_AdmDept.SelectedIndex = 7 then
      begin
         if not (CDSet_AdmDept.EOF) then
         begin
            SendMessage(dbgd_AdmDept.Handle, WM_KEYDOWN, VK_TAB, 1);
            //        SendMessage(dbgd_AdmDept.handle, WM_KEYDOWN, VK_HOME,1);
         end
         else
            Abort;
      end;
      exit;
   end;

   // 입력한 자료의 Duplication을 방지/감지하는 Routine ....
   case dbgd_AdmDept.SelectedIndex of
      0:
         begin
            if (dbgd_AdmDept.Fields[0].text = '') then
            begin
               SendMessage(dbgd_AdmDept.handle, WM_KEYDOWN, VK_TAB, 1);
            end
            else
            begin
               sAssetCls := Combx_AsstCls.Text;
               sMtrCd := CDSet_AdmDept.FieldByName('B_MTR_CD').Asstring;
               if dbgd_AdmDept.Fields[1].text = '' then
                  sSubCd := '01'
               else
                  sSubCd := dbgd_AdmDept.Fields[1].text;
               CDSet_AdmDept.Edit;
               dbgd_AdmDept.Fields[1].text := sSubCd;

               CDSet_Cloned.Clone(CDSet_AdmDept); // 새로운 DataSet을 생성, 커서를 가짐.
               if CDSet_Cloned.Locate('B_ASSET_CLS;B_MTR_CD;B_MTR_SUBCD', VarArrayOf([sAssetCls, sMtrCd, sSubCd]), [])
                  then
               begin
                  MessageDlg('물품코드가 이미 존재합니다.!!', mtWarning, [mbOK], 0);
                  CDSet_AdmDept.Edit;
                  CDSet_AdmDept.Cancel; // record를 삭제
                  dbgd_AdmDept.SelectedIndex := 0; // 커서의 위치를 맨앞으로 이동
                  exit;
               end;
               // 물품코드를 입력시 오른쪽 칼럼에 조회결과를 보여준다.
               if (dbgd_AdmDept.Fields[0].text <> '') then // 물품코드필드 내용이 있는지 여부 체크..
               begin
                  CDSet_MtrQry.Close;
                  with CDSet_MtrQry.SQL do
                  begin
                     Clear;
                     ADD('select 	ASSET_CLS,                ');
                     ADD('		MTR_CD,         							  ');
                     ADD('		MTR_SUBCD,        ');
                     ADD('		MTR_NM_KOR,       ');
                     ADD('		SZ,               ');
                     ADD('		UNT,              ');
                     ADD('		ACCT_CD,          ');
                     ADD('  LST_PRC           '); //2004-09-30 추정단가를 기존 단가로 일단 보여줌
                     ADD('   from                           ');
                     ADD('	 GEMTCDIT                 ');
                     ADD('  Where                           ');
                     ADD('        BUY_REQ_YN   = ''Y''        ');
                     ADD('   And  ASSET_CLS = ''' + Combx_AsstCls.Text + '''  ');
                     ADD('   And  MTR_CD    = ''' + dbgd_AdmDept.Fields[0].text + '''     ');
                     ADD('   And  MTR_SUBCD = ''01''  ');
                  end;
                  CDSet_MtrQry.Open;

                  //  DBGrid의 한 컬럼에서 물품코드를 입력하면 다음 컬럼들에서 그 조회결과를 display 함.
                  if CDSet_MtrQry.RecNo = 1 then
                  begin
                     CDSet_AdmDept.Edit;
                     with dbgd_AdmDept.Columns do
                     begin
                        Items[2].Field.Value := CDSet_MtrQry.FieldByName('MTR_NM_KOR').AsString;
                        Items[3].Field.Value := CDSet_MtrQry.FieldByName('SZ').AsString;
                        Items[4].Field.Value := CDSet_MtrQry.FieldByName('UNT').AsString;
                        if CDSet_AdmDept.FieldByName('B_MAYB_PRC').AsFloat = 0 then
                           Items[6].Field.Value := CDSet_MtrQry.FieldByName('LST_PRC').AsFloat;
                        Items[10].Field.Value := CDSet_MtrQry.FieldByName('ACCT_CD').AsString;
                     end;
                  end
                  else
                  begin
                     // 이미 선택한 자산구분에 현재 입력된 물품 코드가 없을경우 자산구분에 제한없이 전체물품을 조회해본다..
                     CDSet_MtrQry.Close;
                     with CDSet_MtrQry.SQL do
                     begin
                        Clear;
                        ADD('select MTR_NM_KOR,  MTR_CD,MTR_SUBCD,ASSET_CLS, SZ,  ');
                        ADD('	   	  UNT,	ACCT_CD, LST_PRC FROM GEMTCDIT               ');
                        ADD('  WHERE BUY_REQ_YN   = ''Y''             ');
                        if Trim(Combx_MgtDept.Text) <> '21CA' then
                           ADD('   AND  ASSET_CLS IN (''2'',''3'',''4'') ')
                        else
                           ADD('   AND  ASSET_CLS IN (''1'',''2'',''3'',''4'') ');
                        ADD('   AND  MTR_CD    = ''' + dbgd_AdmDept.Fields[0].text + '''     ');
                        ADD('   AND  MTR_SUBCD = ''01''  ');
                     end;
                     CDSet_MtrQry.Open;

                     //  DBGrid의 한 컬럼에서 물품코드를 입력하면 다음 컬럼들에서 그 조회결과를 display 함.
                     if not CDSet_MtrQry.IsEmpty then
                     begin

                        GE2105S0_D := TGE2105S0_D.Create(Self);
                        try
                           GE2105S0_D.DBGrid1.DataSource := self.DS_MtrQry;

                           GE2105S0_D.lbl_msg.Caption := '현재 구매요구중인 자산구분은 ' +
                              stx_AsstCls.Caption + ' (' +
                              Combx_AsstCls.Text + ') 입니다.';

                           GE2105S0_D.ShowModal;

                           if GE2105S0_D.ModalResult = mrOk then
                           begin
                              GE2105S0.Combx_AsstCls.ItemIndex := CDSet_MtrQry.FieldByName('ASSET_CLS').AsInteger - 1;
                              Combx_AsstClsClick(NIL);

                              if not (CDSet_AdmDept.Active) then
                                 Bbt_SearchClick(Sender);

                              with CDSet_AdmDept do
                              begin
                                 if not (State in [dsInsert, dsEdit]) then
                                    Insert;

                                 FieldByName('B_ASSET_CLS').AsString := CDSet_MtrQry.FieldByName('ASSET_CLS').AsString;
                                 FieldByName('B_MTR_CD').AsString := CDSet_MtrQry.FieldByName('MTR_CD').AsString;
                                 FieldByName('B_MTR_SUBCD').AsString := CDSet_MtrQry.FieldByName('MTR_SUBCD').AsString;
                                 dbgd_AdmDeptColExit(dbgd_AdmDept);
                              end;

                           end
                           else
                           begin

                              CDSet_AdmDept.Cancel; // record를 삭제
                              dbgd_AdmDept.SelectedIndex := 0; // 커서의 위치를 맨앞으로 이동
                              exit;

                           end;

                        finally
                           GE2105S0_D.Free;
                           GE2105S0_D := nil;
                        end;

                     end
                     else
                     begin
                        MessageDlg('물품코드가 존재하지 않습니다. 물품코드를 확인후 입력하세요.!!', mtWarning, [mbOK],
                           0);
                        CDSet_AdmDept.Cancel; // record를 삭제
                        dbgd_AdmDept.SelectedIndex := 0; // 커서의 위치를 맨앞으로 이동
                        exit;
                     end;

                  end;
               end;
            end; //  0...
         end;
      5:
         begin // 요구수량 * 추정단가 = 금액
            if (dbgd_AdmDept.Fields[5].text <> '') and (dbgd_AdmDept.Fields[5].AsFloat > 0) then
            begin
               dbgd_AdmDept.Columns.Items[7].Field.Value := dbgd_AdmDept.Fields[5].Value
                  * dbgd_AdmDept.Fields[6].Value;
               CDSet_AdmDept.Post;
               SendMessage(dbgd_AdmDept.handle, WM_KEYDOWN, VK_TAB, 1);
            end
            else
            begin
               MessageDlg('''' + '0' + '''' + ' 이 아닌 요구수량을 입력하십시요.!!', mtWarning, [mbOK], 0);
               Exit;
               //            SendMessage(dbgd_AdmDept.handle, WM_KEYDOWN, VK_Left,1);
               //            PostMessage(dbgd_AdmDept.Handle,WM_KeyDown, Vk_Right,0);
            end;
         end;
      6:
         begin // 요구수량 * 추정단가 = 금액
            if (dbgd_AdmDept.Fields[6].text <> '') and (dbgd_AdmDept.Fields[6].AsFloat > 0) then
            begin
               dbgd_AdmDept.Columns.Items[7].Field.Value := dbgd_AdmDept.Fields[5].AsFloat
                  * dbgd_AdmDept.Fields[6].AsFloat;
               CDSet_AdmDept.Post;
               if Trim(ed_Seq.Text) = '' then
                  SendMessage(dbgd_AdmDept.handle, WM_KEYDOWN, VK_DOWN, 1);
               SendMessage(dbgd_AdmDept.handle, WM_KEYDOWN, VK_HOME, 1);
            end
            else
            begin
               MessageDlg('''' + '0' + '''' + ' 이 아닌 추정단가를 입력하세요.!!', mtWarning, [mbOK], 0);
               Exit;
               //             SendMessage(dbgd_AdmDept.handle, WM_KEYDOWN, VK_Right,1);
               //             PostMessage(dbgd_AdmDept.Handle,WM_KeyDown, Vk_Left,0);
            end;
         end;
   end; // case ends....

end;

procedure TGE2105S0.Combx_MgtDeptKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then
      Combx_MgtDeptClick(Sender);
end;

procedure TGE2105S0.DBSumList_MonySumListChanged(Sender: TObject);
begin
   if not (CDSet_AdmDept.Active) then
      exit;

   stx_SumMony.Caption := format('%m', [DBSumList_Mony.SumCollection.items[0].SumValue]); // 합계금액
   stx_MtrCnt.Caption := IntToStr(CDSet_AdmDept.RecordCount);

end;

procedure TGE2105S0.CDSet_AdmDept111AfterEdit(DataSet: TDataSet);
begin
   with CDSet_AdmDept do
   begin
      if FieldByName('StateFlag').Value <> 'I' then
         FieldByName('StateFlag').Value := 'E';
   end;

end;

procedure TGE2105S0.CDSet_AdmDept111AfterOpen(DataSet: TDataSet);
begin
   if CDSet_AdmDept.RecordCount <= 0 then
      exit;

   // 처음에 date 를 가져올때...
   if CDSet_AdmDept.FieldByName('A_DTE').AsString <> '' then
      dtp_Dte.Date := StrToDate(CDSet_AdmDept.FieldByName('A_DTE').AsString);

end;

procedure TGE2105S0.CDSet_AdmDept111BeforeInsert(DataSet: TDataSet);
begin
   if CDSet_AdmDept.RecordCount <= 0 then // null 이 들어가는 것 방지
      ed_Seq.Text := '';

   if ed_Seq.Text <> '' then
   begin
      // Query 후 line 추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 1
      CDSet_AdmDept.First;
      sBuyReqRsn := CDSet_AdmDept.FieldByName('A_BUY_REQ_RSN').AsString;
      sMgtDept := CDSet_AdmDept.FieldByName('A_MGT_DEPT').AsString;
      sAssetCls := Combx_AsstCls.Text;
      sAskDate := CDSet_AdmDept.FieldByName('A_DTE').AsString;
   end
   else // Query 하지 않고 막바로 추가 버튼 클릭하여 SEQ 생성할때... 루틴 1'
   begin
      CDSet_AdmDept.First;
      sBuyReqRsn := ed_BuyRsn.Lines.Text;
      sMgtDept := Combx_MgtDept.Text;
      sAssetCls := Combx_AsstCls.Text;
      sAskDate := DateToStr(dtp_Dte.Date);
   end;

   sOldDte := DateToStr(dtp_Dte.Date); // 요구날짜의 변경유무를 확인하기위해 먼저 변수에 넣어둠.

end;

procedure TGE2105S0.Bbt_DeleteClick(Sender: TObject);
var
   BUY_CLS, DEPT_CD, YR, SEQ: string;
   rv, i: integer;
begin
   if DateToStr(Date) > '2004-05-31' then
      if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(dtp_Dte.Date)), dtp_Dte.Date) then
         exit; // 마감일 채크

   if (stx_BudAgNo.Caption <> '') then
   begin
      MessageDlg('예산합의 번호가 부여된 구매요구번호입니다.!!' + #13 + #13 + '삭제가 불가능합니다.', mtError, [mbOK],
         0);
      Exit;
   end;

   with CDSet_AdmDept do
   begin
      if RecordCount = 0 then
         exit;
      First;
      BUY_CLS := 'K';
      DEPT_CD := ed_Dept.Text;
      YR := ed_Yr.Text;
      SEQ := ed_Seq.Text;
   end;

   //삭제여부를 재확인한다.
   if MessageDlg('구매요구번호를 정말로 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      rv := ge1_t_01_014(BUY_CLS, DEPT_CD, YR, SEQ);
      //     RpcCallNoError(Upd, rv, 'ge1_t_01_014', RpcErrorMsg);

      if rv <= 0 then
         MessageDlg('삭제중 에러가 발생했습니다.!!', mtError, [mbOK], 0)
      else
      begin
         MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
         ed_Seq.Text := '';
         Bbt_SearchClick(Sender);
      end;
   end;

end;

procedure TGE2105S0.Bbt_SaveClick(Sender: TObject);
var
   ROW_CNT, BUY_CLS, DEPT_CD, YR, SEQ, TOT_MONY, MTR_CNT, MGT_DEPT, DTE, BUY_REQ_RSN, ID, USER_DATE, I_SLP_CLS,
      I_DEPT_CD, I_YR: string;
   LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ, UNT, REQ_DTE, MAYB_PRC, REQ_QTY, BUY_REQ_MONY, StateFlag,
      ACCT_CD: Variant;
   rv, i: integer;
begin
   if DateToStr(Date) > '2004-05-31' then
      if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(dtp_Dte.Date)), dtp_Dte.Date) then
         exit; // 마감일 채크
   if (Combx_MgtDept.Text = '') then
   begin
      MessageDlg('관리부서를  입력하세요.!!', mtWarning, [mbOK], 0);
      exit;
   end
   else
   begin
      with CDSet_AdmDept do
      begin
         First;
         Edit;
         Post;

         ROW_CNT := IntToStr(RecordCount);
         BUY_CLS := 'K';
         DEPT_CD := ed_Dept.Text;
         YR := ed_Yr.Text;

         I_SLP_CLS := 'K';
         I_DEPT_CD := ed_Dept.Text;
         I_YR := ed_Yr.Text;

         SEQ := ed_Seq.Text;
         LINE_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         ASSET_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_SUBCD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_NM := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_SZ := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         UNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         REQ_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         REQ_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MAYB_PRC := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         BUY_REQ_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         ACCT_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         StateFlag := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         DTE := DateToStr(dtp_Dte.Date);
         TOT_MONY := CurrToStr(DBSumList_Mony.SumCollection.items[0].SumValue);
         MTR_CNT := IntToStr(RecordCount);
         MGT_DEPT := Combx_MgtDept.Text;
         BUY_REQ_RSN := ed_BuyRsn.Lines.Text;
         ID := s_UserId;
         USER_DATE := DateToStr(Date);

         for i := 0 to RecordCount - 1 do
         begin
            //물품코드가 등록되지않으면 저장자료에서 제외한다.
            if Trim(FieldByName('B_MTR_CD').AsString) <> '' then
            begin

               if Trim(ed_Seq.Text) <> '' then
               begin
                  if Trim(FieldByName('B_LINE_NO').AsString) = '' then
                  begin
                     inc(iRecCount);
                     LINE_NO[i] := iRecCount;
                  end
                  else
                     LINE_NO[i] := FieldByName('B_LINE_NO').AsString;
               end
               else
               begin
                  if iRecCount > 0 then
                     LINE_NO[i] := iRecCount + i + 1
                  else
                     LINE_NO[i] := i + 1;
               end;
               //          LINE_NO[i]       := FieldByName('B_LINE_NO').AsString;
               if ed_Seq.Text <> '' then
                  ASSET_CLS[i] := FieldByName('B_ASSET_CLS').AsString
               else
                  ASSET_CLS[i] := Combx_AsstCls.Text;
               MTR_CD[i] := FieldByName('B_MTR_CD').AsString;
               MTR_SUBCD[i] := FieldByName('B_MTR_SUBCD').AsString;
               MTR_NM[i] := FieldByName('B_MTR_NM').AsString;
               MTR_SZ[i] := FieldByName('B_MTR_SZ').AsString;
               UNT[i] := FieldByName('B_UNT').AsString;
               REQ_QTY[i] := FieldByName('B_REQ_QTY').AsString;
               MAYB_PRC[i] := FieldByName('B_MAYB_PRC').AsString;
               REQ_DTE[i] := DTE;
               BUY_REQ_MONY[i] := FieldByName('B_BUY_REQ_MONY').AsString;
               ACCT_CD[i] := FieldByName('B_ACCT_CD').AsString;
               StateFlag[i] := FieldByName('StateFlag').AsString;
            end;
            Next;
         end;

      end; // with cdset end...

      // 기존 SEQ 수정, 삭제, 업데이트...
      if Trim(ed_Seq.Text) <> '' then
      begin
         if (stx_BudAgNo.Caption <> '') then
         begin
            MessageDlg('예산합의 번호가 부여된 구매요구번호입니다.!!' + #13 + #13 + '수정이 불가능합니다.', mtError,
               [mbOK], 0);
            Exit;
         end;
         rv := ge1_t_01_015(ROW_CNT, BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS,
            MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ, UNT, REQ_DTE, MAYB_PRC,
            REQ_QTY, BUY_REQ_MONY, DTE, TOT_MONY, MTR_CNT, MGT_DEPT,
            BUY_REQ_RSN, ID, USER_DATE, StateFlag, ACCT_CD);
         //       RpcCallNoError(Upd, rv, 'ge1_t_01_015', RpcErrorMsg);

         if rv <= 0 then
            MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK], 0)
         else
         begin
            MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
            Bbt_SearchClick(Sender);
         end;
      end
      else // 새로생성되는 SEQ....
      begin
         rv := ge1_t_01_016(ROW_CNT, BUY_CLS, DEPT_CD, YR, LINE_NO, ASSET_CLS,
            MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ, UNT, REQ_DTE, MAYB_PRC,
            REQ_QTY, BUY_REQ_MONY, DTE, TOT_MONY, MTR_CNT, MGT_DEPT,
            BUY_REQ_RSN, ID, USER_DATE, StateFlag, I_SLP_CLS, I_DEPT_CD, I_YR, ACCT_CD);
         //      RpcCallNoError(Upd, rv, 'ge1_t_01_016', RpcErrorMsg);

         if rv <= 0 then
            MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK], 0)
         else
         begin
            MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
            ed_Seq.Text := inttostr(rv); // 새로운 Seq 부여
            //		      Bbt_SearchClick(Sender);
            with CDSet_AdmDept do
            begin
               Active := False;
               with SQL do
               begin
                  Clear;
                  ADD(' select 	A.BUY_CLS    A_BUY_CLS,             ');
                  ADD('   A.BUY_CLS          BUY_CLS,               ');
                  ADD('		A.DEPT_CD          DEPT_CD,               ');
                  ADD('		A.DEPT_CD          A_DEPT_CD,             ');
                  ADD('		A.YR               YR,                    ');
                  ADD('		convert(float, A.SEQ)  SEQ,               ');
                  ADD('		A.YR               A_YR,                  ');
                  ADD('		convert(float, A.SEQ)  A_SEQ,             ');
                  ADD('		A.DTE              A_DTE,                 ');
                  ADD('		A.MTR_CNT          A_MTR_CNT,             ');
                  ADD('		A.MGT_DEPT         A_MGT_DEPT,            ');
                  ADD('		A.BUY_REQ_RSN      A_BUY_REQ_RSN,         ');
                  ADD('		B.LINE_NO       	 B_LINE_NO,     			  ');
                  ADD('		B.ASSET_CLS        B_ASSET_CLS,           ');
                  ADD('		B.MTR_CD           B_MTR_CD,              ');
                  ADD('		B.MTR_SUBCD        B_MTR_SUBCD,           ');
                  ADD('		B.MTR_NM           B_MTR_NM,              ');
                  ADD('		B.MTR_SZ           B_MTR_SZ,              ');
                  ADD('		B.UNT              B_UNT,                 ');
                  ADD('		B.REQ_DTE          B_REQ_DTE,             ');
                  ADD('		B.ACCT_CD          B_ACCT_CD,             ');
                  ADD('		A.BUD_AGRE_NO      A_BUD_AGRE_NO,         ');
                  ADD('		B.REQ_QTY          B_REQ_QTY,             ');
                  ADD('		B.MAYB_PRC         B_MAYB_PRC,            ');
                  ADD('		B.BUY_REQ_MONY     B_BUY_REQ_MONY,        ');
                  ADD('		'' '' StateFlag               ');
                  ADD('   from                                     ');
                  ADD('	GEBRCMOT A, GEBRDEOT B              ');
                  ADD('  Where A.BUY_CLS = B.BUY_CLS               ');
                  ADD('   And  A.DEPT_CD = B.DEPT_CD               ');
                  ADD('   And  A.YR      = B.YR                    ');
                  ADD('   And  A.SEQ     = B.SEQ                   ');
                  ADD('   And  A.BUY_CLS = ''K''                     ');
                  ADD('   And  A.DEPT_CD = ''' + ed_Dept.Text + '''              ');
                  ADD('   And  A.YR      = ''' + ed_Yr.Text + '''                   ');
                  ADD('   And  A.SEQ     = convert(integer, ''' + ed_Seq.Text + ''')           ');
                  ADD(' order by B_LINE_NO                              ');
               end;
               Active := True;
            end;
            //          FlagClear(CDSet_AdmDept, 'StateFlag'); // 저장버튼클릭후 stateflag를 지워주는 루틴(DBT1.pas에 선언됨)
         end;
      end;
   end;
end;

procedure TGE2105S0.BitBtn6Click(Sender: TObject);
begin

   if (Combx_MgtDept.ItemIndex = -1) or (stx_AdmDept.Caption = '') then
   begin
      MessageDlg('관리부서를 선택하세요.!!', mtWarning, [mbOK], 0);
      exit;
   end;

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

procedure TGE2105S0.FormActivate(Sender: TObject);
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

      if not (CDSet_AdmDept.Active) then
         Bbt_SearchClick(Sender);
      with CDSet_AdmDept do
      begin
         Insert;
         FieldByName('B_ASSET_CLS').AsString := sAsset;
         FieldByName('B_MTR_CD').AsString := sCD;
         FieldByName('B_MTR_SUBCD').AsString := sSubCD;
         dbgd_AdmDept.SelectedIndex := 0;
         dbgd_AdmDeptColExit(dbgd_AdmDept);
         //         if (State = dsInsert) then Post;
      end;
   end;

   dbgd_AdmDept.SelectedIndex := 5; // 신청수량.
   dbgd_AdmDept.SetFocus;

end;

procedure TGE2105S0.CDSet_AdmDept111NewRecord(DataSet: TDataSet);
begin
   with CDSet_AdmDept do
   begin
      Edit;

      if ed_Seq.Text <> '' then
      begin
         //추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 2
         FieldByName('A_BUY_REQ_RSN').Value := sBuyReqRsn;
         FieldByName('A_MGT_DEPT').Value := sMgtDept;
         FieldByName('B_ASSET_CLS').Value := Combx_AsstCls.Text;
         FieldByName('A_DTE').Value := sAskDate;
         //  		line_no 입력
         //      iRecCount := iRecCount +1 ;
         //      FieldByName('B_LINE_NO').Value := iRecCount;
      end
      else // SEQ를 신규로 생성하는 경우.
      begin
         Combx_MgtDept.Text := sMgtDept;
         ed_BuyRsn.Lines.Text := sBuyReqRsn;
         FieldByName('B_ASSET_CLS').Value := Combx_AsstCls.Text;
         dtp_Dte.Date := StrToDate(sAskDate);
         //  line_no 입력
//      iRecCount :=  RecordCount;
//      iRecCount := iRecCount +1 ;
//      FieldByName('B_LINE_NO').Value := iRecCount;
      end;
      FieldByName('StateFlag').Value := 'I'; // insert 될때 Flag 을 삽입...

   end;

end;

procedure TGE2105S0.DBNavigator1BeforeAction(Sender: TObject;
   Button: TNavigateBtn);
begin
   if Button = nbDelete then
   begin
      if CDSet_AdmDept.RecordCount = 1 then
      begin
         Bbt_DeleteClick(Sender);
         Abort;
      end;
   end;

end;

procedure TGE2105S0.FormShow(Sender: TObject);
begin
   ed_Dept.Text := GetDept(s_UserId);
   ed_Yr.Text := Copy(DateToStr(Date), 1, 4);
end;

procedure TGE2105S0.dbgd_AdmDeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = VK_ESCAPE then
      CDSet_AdmDept.Cancel;
   if key = VK_RETURN then
      SendMessage(dbgd_AdmDept.handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGE2105S0.CDSet_AdmDept111BeforeCancel(DataSet: TDataSet);
begin
   //  if DataSet.State = dsInsert then  dec(iRecCount);
end;

procedure TGE2105S0.DS_AdmDeptStateChange(Sender: TObject);
begin
   if CDSet_AdmDept.State = dsInsert then
   begin
      //    inc(iRecCount);
      //    CDSet_AdmDept.FieldByName('B_LINE_NO').Value := iRecCount;
   end;
end;

procedure TGE2105S0.ed_SeqKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      Bbt_SearchClick(Bbt_Search);
end;

procedure TGE2105S0.Combx_AsstClsClick(Sender: TObject);
begin
   case Combx_AsstCls.ItemIndex of
      0: stx_AsstCls.Caption := '재고자산';
      1: stx_AsstCls.Caption := '유형자산';
      2: stx_AsstCls.Caption := '부외자산';
      3: stx_AsstCls.Caption := '직접비용';
   end;
end;

procedure TGE2105S0.Bbt_PreviewClick(Sender: TObject);
var
   UList: TStringList; // 사용부서결재라인용
   i: Integer;
begin

   if (Trim(ed_Seq.Text) = '') or (ed_Dept.Text = '') then
   begin
      MessageDlg('구매요구번호를 입력하십시요.!!', mtWarning, [mbOK], 0);
      exit;
   end;

   // 걸재라인을 세팅한다.
   try
      UList := TStringList.Create;
      GC8000S := TGC8000S.Create(Application);
      GC8000S.ShowModal;
      // 사용부서 결재라인을 세팅.
      for i := 0 to GC8000S.LSB_Line.Items.Count - 1 do
      begin
         UList.Add(GC8000S.LSB_Line.Items[i]);
      end;

   finally
      GC8000S.Free;
   end;

   GE2401R0 := TGE2401R0.Create(Application);
   GE2401R0.Send_Dept_Gubn := 'S';
   GE2401R0.fUList := UList; //사용부서 결재라인

   GE2401R0.CDSet_Buy.Active := False;

   with GE2401R0.CDSet_Buy do
   begin
      SQL.Clear;
      SQL.Clear;
      SQL.Text := ' SELECT   A.BUY_CLS            A_BUY_CLS       '
         + '        , A.DEPT_CD            A_DEPT_CD       '
         + '        , A.YR                 A_YR            '
         + '        , A.SEQ                A_SEQ           '
         + '        , A.DTE                A_DTE           '
         + '        , isnull(A.TOT_MONY,0) A_TOT_MONY      '
         + '        , A.MTR_CNT            A_MTR_CNT       '
         + '        , A.BUY_REQ_RSN        A_BUY_REQ_RSN   '
         + '        , A.BUD_AGRE_NO        A_BUD_AGRE_NO   '
         + '        , C.ACCT_CD            C_ACCT_CD       '
         + '        , isnull(B.MAYB_PRC,0) B_MAYB_PRC      '
         + '        , isnull(B.BUY_REQ_MONY,0)   B_MONY    '
         + '        , B.REQ_DTE            B_REQ_DTE       '
         + '        , B.CASE_UNT           B_CASE_UNT      '
         + '        , isnull(B.REQ_QTY,0)  B_REQ_QTY       '
         + '        , isnull(B.CONV_QTY,0) CONV_QTY        '
         + '        , C.ASSET_CLS          C_ASSET_CLS     '
         + '        , C.MTR_CD             C_MTR_CD        '
         + '        , C.MTR_SUBCD          C_MTR_SUBCD     '
         + '        , C.MTR_NM_KOR         C_MTR_NM_KOR    '
         + '        , C.SZ                 C_SZ            '
         + '        , C.UNT                C_UNT           '
         + '        , C.CMT                C_CMT           '
         + '        , A.HOSPI              A_HOSPI         '
         + '        , A.BUD_SEQNO          A_BUD_SEQNO     '
         + '        , B.BUD_ACCT_MP        BUD_ACCT_MP     '
         + '        , A.BUY_CLS||''-''||A.DEPT_CD||''-''||A.YR ||''-''||convert(varchar,A.SEQ)  BuyReqNO '
         + '        , C.MGT_DEPT           MGT_DEPT        '
         + '        , A.DEPT_CD            USE_DEPT        '
         + '        , A.DTE                USE_REQ_DTE     '
         + ' FROM  	GEBRCMOT      A                        '
         + '        ,GEBRDEOT     B                        '
         + '        ,GEMTCDIT     C                        '
         + ' WHERE   A.BUY_CLS    = B.BUY_CLS              '
         + '   AND   A.DEPT_CD    = B.DEPT_CD              '
         + '   AND   A.YR         = B.YR                   '
         + '   AND   A.SEQ        = B.SEQ                  '
         + '   AND   C.ASSET_CLS  = B.ASSET_CLS            '
         + '   AND   C.MTR_CD     = B.MTR_CD               '
         + '   AND   C.MTR_SUBCD  = B.MTR_SUBCD            '
         + '   AND   C.BUY_REQ_YN = ''Y''                  '
         + '   AND   A.BUY_CLS    = :I_BUY_CLS             '
         + '   AND   A.DEPT_CD    = :I_DEPT_CD             '
         + '   AND   A.YR         = :I_YR                  '
         + '   AND   A.SEQ        = :I_SEQ                 ';

      Parameters.ParamByName('I_BUY_CLS').value := 'K'; //구매
      Parameters.ParamByName('I_DEPT_CD').value := GE2105S0.ed_Dept.Text;
      Parameters.ParamByName('I_YR').value := GE2105S0.ed_Yr.Text;
      Parameters.ParamByName('I_SEQ').value := StrToIntDef(GE2105S0.ed_Seq.Text, 0);
   end;

   GE2401R0.CDSet_Buy.Active := True;
   if GE2401R0.CDSet_Buy.RecordCount < 1 then
   begin
      MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
      exit;
   end;

   if TBitBtn(Sender).Name = 'Bbt_Preview' then // 미리보기 버튼 클릭...
      GE2401R0.QuickRep1.PreviewModal
   else if Sender = bbt_Print then
      GE2401R0.QuickRep1.Print
   else if Sender = bbt_GWSend then
      GWFuncs.ReportSend2GW('BUY', dbgd_AdmDept, 'GEBRCMOT');

   GE2401R0.Close;

end;

procedure TGE2105S0.dbgd_AdmDeptEnter(Sender: TObject);
begin
   {
    if CDSet_AdmDept.Active = true then exit;

   //  Bbt_ReqNoSearchClick(Sender);
     Bbt_SearchClick(Sender);
     CDSet_AdmDept.Insert;
    }
end;

procedure TGE2105S0.CDSet_AdmDeptBeforePost(DataSet: TDataSet);
begin
   with DataSet do
   begin
      //2005-01-27
      if not (State in [dsInsert, dsEdit]) then
         Edit;
      FieldByName('B_BUY_REQ_MONY').AsFloat := FieldByName('B_REQ_QTY').AsFloat * FieldByName('B_MAYB_PRC').AsFloat;
   end;
end;

procedure TGE2105S0.CDSet_AdmDeptBeforeDelete(DataSet: TDataSet);
var
   rv: longint;
   dMONY, dID, dUSER_DATE: string;
begin
   if DateToStr(Date) > '2004-05-31' then
      if EndDayCheck(EndDay(ed_Dept.Text, DateToStr(dtp_Dte.Date)), dtp_Dte.Date) then
         Abort; // 마감일 채크

   if MessageDlg('물품코드 ' + '''' + dbgd_AdmDept.Fields[0].Text + '''' + ' 의 구매요구를 취소하시겠습니까?',
      mtWarning, [mbYES, mbNO], 0) = mrYes then
   begin
      with CDSet_AdmDept do
      begin
         dBUY_CLS := 'K';
         dDEPT_CD := ed_Dept.Text;
         dYR := ed_Yr.Text;
         dSEQ := ed_Seq.Text;
         dLINE_NO := FieldByName('B_LINE_NO').AsString;
         dStateFlag := 'D';
         dMONY := FieldByName('B_BUY_REQ_MONY').AsString;
         dID := s_UserId;
         dUSER_DATE := DateToStr(Date);

      end;
      rv := ge1_t_01_013(dBUY_CLS, dDEPT_CD, dYR, dSEQ, dLINE_NO, dMONY, dID, dUSER_DATE);
      //    RpcCallNoError(Del, rv, 'ge1_t_01_013', RpcErrorMsg);

      if rv <= 0 then
      begin
         MessageDlg('삭제중 에러가 발생했습니다.!!', mtError, [mbOK], 0);
         Abort;
      end
      else
      begin
         MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
      end;
   end
   else
      Abort;
end;

procedure TGE2105S0.bbt_ClearClick(Sender: TObject);
begin
   ObjEnable(True);
   ed_Dept.Text := s_DeptCd;
   ed_Yr.Enabled := True;
   ed_Seq.Text := '';
   dtp_Dte.Date := Date;
   Combx_AsstCls.ItemIndex := 0;
   Combx_AsstClsClick(Combx_AsstCls);

   Combx_MgtDept.Text := '';
   stx_AdmDept.Caption := '';
   stx_AsstCls.Caption := '';
   stx_SumMony.Caption := '';
   stx_MtrCnt.Caption := '';
   CDSet_AdmDept.Close;
   ed_BuyRsn.Text := '';
   ed_Dept.SetFocus;
end;

procedure TGE2105S0.dbgd_AdmDeptEditButtonClick(Sender: TObject);
begin
   self.BitBtn6.Click;
end;

end.

