unit GC1291T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   StdCtrls,
   Buttons,
   DBCtrls,
   ComCtrls,
   ExtCtrls,
   DB,
   ADODB,
   ImgList,
   DBGrids;

type
   TGC1291S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Panel3: TPanel;
      lv_BudData: TListView;
      Label1: TLabel;
      Label7: TLabel;
      Label3: TLabel;
      bbt_Exit: TBitBtn;
      Label2: TLabel;
      Label4: TLabel;
      CDSetAC: TADOQuery;
      CDSetCU: TADOQuery;
      DSAC: TDataSource;
      ImageList1: TImageList;
      dblcombx_BudCd: TDBLookupComboBox;
      dtp_from: TDateTimePicker;
      dtp_to: TDateTimePicker;
      ed_DEPT: TEdit;
      dblcombx_dept_cd: TDBLookupComboBox;
      ed_Acct: TEdit;
      dblcombx_acct_cd: TDBLookupComboBox;
      bbtn_Trans: TBitBtn;
      cbx_AllCheck: TCheckBox;
      CDSet1: TADOQuery;
      CDSet1REGDTE: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1FIS_YR: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1BUD_CD: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet1VENDOR_CD: TStringField;
      CDSet1FIS_MONTH: TStringField;
      CDSet1ESTI_MONY: TFloatField;
      CDSet1MONY: TFloatField;
      CDSet1TEXT: TStringField;
      CDSet1GCSLNPYT_NO: TStringField;
      CDSet1BUD_KEY: TStringField;
      bbt_NoneProcess: TBitBtn;
      rg_ProcessGubun: TRadioGroup;
      CDSet1VENDOR: TStringField;
      CDSet1ORDER_DTE: TStringField;
      bbtnDateSelector: TBitBtn;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormDestroy(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbt_ProcessClick(Sender: TObject);
      procedure bbt_ExitClick(Sender: TObject);
      procedure dblcombx_dept_cdClick(Sender: TObject);
      procedure dblcombx_acct_cdClick(Sender: TObject);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure ed_DEPTChange(Sender: TObject);
      procedure ed_AcctChange(Sender: TObject);
      procedure cbx_AllCheckClick(Sender: TObject);
      procedure bbtn_TransClick(Sender: TObject);
      procedure dblcombx_KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure rg_ProcessGubunClick(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
   private
      { Private declarations }
      procedure pc_Cdset_pro(st_regdat1, st_regdat2, st_CosUnt,
         st_budcd, st_acctcd, st_step1, st_step2, st_budseq, st_ProcessGubun: string);
   public
      { Public declarations }
   end;

var
   GC1291S: TGC1291S;

implementation

uses GCCMNDMT,
   GCCommon,
   mUtils,
   GC1290T;

{$R *.dfm}

procedure TGC1291S.pc_Cdset_pro(st_regdat1, st_regdat2, st_CosUnt,
   st_budcd, st_acctcd, st_step1, st_step2, st_budseq, st_ProcessGubun: string);
var
   i, j, li_ColWidth: integer;
   st_acctcd1, st_Data: string;

   lvColumn: TListColumn;
   lvItem: TListItem;

begin
   st_CosUnt := Trim(st_CosUnt) + '%';
   st_budcd := Trim(st_budcd) + '%';
   st_acctcd1 := Trim(st_acctcd) + '%';

   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT   A.BUD_DTE                        FIS_DTE   ,    ');
      Sql.Add('          CONVERT(VARCHAR(10), A.BUD_SEQ)  BUD_SEQ   ,    ');
      Sql.Add('          CONVERT(VARCHAR(8), GETDATE(),112) ORDER_DTE,   ');
      Sql.Add('          A.FIS_YR                         FIS_YR    ,    ');
      Sql.Add('          A.HOSPI                          HOSPI     ,    ');
      Sql.Add('          A.COST_UNT                       COST_UNT  ,    ');
      Sql.Add('          A.BUD_CD                         BUD_CD    ,    ');
      Sql.Add('          A.ACCT_CD                        ACCT_CD   ,    ');
      Sql.Add('          CONVERT(VARCHAR(10), A.BUD_SEQNO) BUD_SEQNO ,    ');
      Sql.Add('          A.FIS_MONTH                      FIS_MONTH ,    ');
      Sql.Add('          A.REGDTE                         REGDTE    ,    ');
      Sql.Add('          A.BUD_REQ_NO                     BUD_REQ_NO,    ');
      Sql.Add('          A.ROWNO                          ROWNO     ,    ');
      Sql.Add('          A.AGRE_STEP                      AGRE_STEP ,    ');
      Sql.Add('          CONVERT(VARCHAR(10), A.AGRENO)   AGRENO    ,    ');
      Sql.Add('          ISNULL(VENDOR_NM, VENDOR)        VENDOR    ,    ');
      Sql.Add('          ISNULL(V.BIZSNO, ''0000000000'') VENDOR_CD ,    ');
      Sql.Add('          ISNULL(A.ESTI_MONY,0)            ESTI_MONY,     ');
      Sql.Add('          ISNULL(A.USED_MONY,0)            MONY,          ');
      Sql.Add('          A.TITLE                          TEXT,                  ');
      // 예산데이터의 키컬럼을 조합해서 불러온다. 이 값은 회계처리 데이터에 update및 insert 한다.
      // 조회시 미처리건, 처리건 의 분류 기준이 된다.
      Sql.Add('          A.BUD_DTE + SUBSTRING(A.ACCT_CD+''     '',1,9)          ');
      Sql.Add('        + RIGHT(''0000''+CONVERT(VARCHAR,A.AGRENO),5)             ');
      Sql.Add('        + RIGHT(''000''+CONVERT(VARCHAR,A.ROWNO),4)               ');
      Sql.Add('        + A.AGRE_STEP                        BUD_KEY,             ');
      Sql.Add('          ''Q''                            NEWUP,                  ');

      // 미처리건 조회조건일때.
      if st_ProcessGubun = '0' then
      begin
         // 회계쪽 자료에대한 정보를 나타내는 컬럼은 필요없다.
         Sql.Add('          CONVERT(VARCHAR(18),'''')    GCSLNPYT_NO           ');
         Sql.Add('     FROM GCBGAGRT A, GCCACCTT C, GEVNDIFT V                                  ');
      end
      else
      begin
         // 처리건조회시는 회계처리 데이터와 조인하여 해당테이블의   pk컬럼값을 조합하여 가져온다.
         Sql.Add('          B.PUTIN_NO + RIGHT(''000''+CONVERT(VARCHAR,B.ROWNO),3)    GCSLNPYT_NO           ');
         Sql.Add('     FROM GCBGAGRT A, GCSLNPYT B, GCCACCTT C, GEVNDIFT V                                  ');
      end;

      Sql.Add('    WHERE A.BUD_DTE BETWEEN ''' + st_regdat1 + ''' AND ''' + st_regdat2 + ''' ');
      Sql.Add('      AND A.COST_UNT  LIKE ''' + st_CosUnt + '''                  ');
      Sql.Add('      AND A.BUD_CD    LIKE ''' + st_budcd + '''                   ');
      Sql.Add('      AND A.ACCT_CD   LIKE ''' + st_acctcd1 + '''                 ');
      Sql.Add('      AND A.ACCT_CD   = C.ACCT_CD                                 ');
      Sql.Add('      AND C.IN_ACCT_YN = ''Y''                                    ');
      Sql.Add('      AND A.AGRE_STEP BETWEEN ''' + st_step1 + '''  AND ''' + st_step2 + '''');
      Sql.Add('      AND A.BUD_SEQ = ' + st_budseq);

      // 미처리건 예산 합의 자료를 불러온다.
      if st_ProcessGubun = '0' then
      begin
         // 회계데이터중 예산쪽 정보에 키값이 존재하지 않는 예산자료를 조회한다.
         Sql.Add('      AND NOT EXISTS (         ');
         Sql.Add('      SELECT ''*'' FROM GCSLNPYT         ');
         Sql.Add('      WHERE A.BUD_DTE = SUBSTRING(GCBGAGRT_NO,1,8)         ');
         Sql.Add('      AND A.ACCT_CD = SUBSTRING(GCBGAGRT_NO,9,9)         ');
         Sql.Add('      AND A.AGRENO = CONVERT(NUMERIC,SUBSTRING(GCBGAGRT_NO,18,5))         ');
         Sql.Add('      AND A.ROWNO = CONVERT(NUMERIC,SUBSTRING(GCBGAGRT_NO,23,4))         ');
         Sql.Add('      AND A.AGRE_STEP = SUBSTRING(GCBGAGRT_NO,27,1))         ');
         {/*
               Sql.Add('      AND A.BUD_DTE *= SUBSTRING(B.GCBGAGRT_NO,1,8)         ');
               Sql.Add('      AND A.ACCT_CD *= SUBSTRING(B.GCBGAGRT_NO,9,9)                     ');
               Sql.Add('      AND A.AGRENO *= CONVERT(NUMERIC,SUBSTRING(B.GCBGAGRT_NO,18,5))         ');
               Sql.Add('      AND A.ROWNO *= CONVERT(NUMERIC,SUBSTRING(B.GCBGAGRT_NO,23,4))         ');
               Sql.Add('      AND A.AGRE_STEP *= SUBSTRING(B.GCBGAGRT_NO,27,1)         ');
         */}
             // 예산합의번호가 일치하는 자료가 있는것만 조회한다.
      end
      else
         if st_ProcessGubun = '1' then
      begin
         // 예산합의자료와 회계처리 자료를 조인하여 회계처리된 예산합의 직접입력 자료를 불러온다.
         Sql.Add('      AND A.BUD_DTE = SUBSTRING(B.GCBGAGRT_NO,1,8)         ');
         Sql.Add('      AND A.ACCT_CD = SUBSTRING(B.GCBGAGRT_NO,9,9)         ');
         Sql.Add('      AND A.AGRENO = CONVERT(NUMERIC,SUBSTRING(B.GCBGAGRT_NO,18,5))         ');
         Sql.Add('      AND A.ROWNO = CONVERT(NUMERIC,SUBSTRING(B.GCBGAGRT_NO,23,4))         ');
         Sql.Add('      AND A.AGRE_STEP = SUBSTRING(B.GCBGAGRT_NO,27,1)         ');

      end;

      Sql.Add('      AND A.CANCEL_DTE IS NULL                                   ');
      Sql.Add('      AND (A.VENDOR *= V.BIZSNO OR A.VENDOR *= V.VENDOR_NM)      ');
      Sql.Add('    ORDER BY A.BUD_DTE, A.COST_UNT, A.ACCT_CD                    ');

      SQLWriter(CDSet1);

      Open;

      lv_BudData.DoubleBuffered := True;

      // 컬럼제목이 설정되었는지 확인...
      if lv_BudData.Tag = 0 then
      begin
         lvColumn := lv_BudData.Columns.Add;
         lvColumn.Caption := 'No';

         for i := 1 to Fields.Count do
         begin
            if Fields.Fields[i - 1].Tag = 0 then
               Continue;

            lvColumn := lv_BudData.Columns.Add;
            lvColumn.Caption := Fields.Fields[i - 1].DisplayLabel;
         end;

         // 컬럼을 설정했음을 표시해 둔다.
         lv_BudData.Tag := 1;
      end;

      // 자료가 있으면...
      if not isEmpty then
      begin
         while not Eof do
         begin
            lvItem := lv_BudData.Items.Add;

            lvItem.Caption := IntTostr(RecNo);
            lvItem.StateIndex := 0;

            j := 1;
            for i := 1 to Fields.Count do
            begin
               // 조회된 자료중 화면에 display할지를 판단.
               if Fields.Fields[i - 1].Tag = 0 then
                  Continue;

               st_Data := Fields.Fields[i - 1].AsString;

               // 숫자(금액)컬럼의 경우 우측정렬한다.
               if Fields.Fields[i - 1].DataType = ftFloat then
               begin
                  lv_BudData.Columns.Items[j].Alignment := taRightJustify;
                  lvItem.SubItems.Add(FormatFloat('#,##0', Fields.Fields[i - 1].AsFloat))
               end
               else
                  lvItem.SubItems.Add(st_Data);

               // 데이터의 길이에 맞게 컬럼의 넓이를 조절한다.
               li_ColWidth := lv_BudData.Canvas.TextWidth(st_Data) + 30;

               if (lv_BudData.Columns.Items[j].Width - 10) < li_ColWidth then
                  lv_BudData.Columns.Items[j].Width := li_ColWidth;

               // 다음 컬럼을 위해 인덱스값 증가.
               inc(j);
            end;

            Next;
         end;
      end;
   end;
end;

procedure TGC1291S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC1291S.FormDestroy(Sender: TObject);
begin
   GC1291S := nil;
end;

procedure TGC1291S.FormShow(Sender: TObject);
begin

   //비용을 기본값으로..
   dblcombx_BudCd.KeyValue := '2';

end;

procedure TGC1291S.FormCreate(Sender: TObject);
begin
   // 계정코드
   CDSetAC.Close;
   CDSetAC.Open;
   // 계정코드
   GCCmnDMS.CDSetAC.Close;
   GCCmnDMS.CDSetAC.Open;
   //  거래처코드
   GCCmnDMS.CDSetVC.Close;
   GCCmnDMS.CDSetVC.Open;
   // 자금종류코드
   GCCmnDMS.CDSet01.Close;
   GCCmnDMS.CDSet01.Open;

   // 예산분류코드
   GCCmnDMS.CDSet03.Close;
   GCCmnDMS.CDSet03.Open;

   // 계정에 해당하는 부서가져오기
   CDSetCU.Close;
   CDSetCU.SQL.Text := 'select DEPT_CD, DEPT_NM FROM CCDEPART '
      + ' ORDER BY DEPT_NM                     ';
   CDSetCU.Open;

end;

//추산합의내역에서 직접입력 내역을 불러온다.

procedure TGC1291S.bbt_ProcessClick(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      lv_BudData.Items.Clear;

      ShowWait(001);                              //자료를 조회중입니다.
      Application.ProcessMessages;

      CDSet1.DisableControls;
      CDSet1.Active := False;

      pc_Cdset_pro(DateToStr2(dtp_From.Date), DateToStr2(dtp_To.Date), ed_Dept.Text,
         VarToStr(dblcombx_BudCd.KeyValue), ed_Acct.Text, '3', '3', '2', intTostr(rg_ProcessGubun.ItemIndex));

      if CDSet1.RecordCount <= 0 then
      begin
         HideWait;
         MessageDlg('조회자료가 존재하지 않습니다', mtInformation, [mbOK], 0);
         CDSet1.EnableControls;
         HideWait;
         exit;
      end;

      CDSet1.First;

      CDSet1.EnableControls;

   finally
      bbtn_Trans.Enabled := (lv_BudData.Items.Count > 0);
      Screen.Cursor := crDefault;
      HideWait;
   end;

end;

procedure TGC1291S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1291S.dblcombx_dept_cdClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_dept_cd.KeyValue;

end;

procedure TGC1291S.dblcombx_acct_cdClick(Sender: TObject);
begin
   ed_Acct.Text := dblCombx_acct_cd.KeyValue;
end;

procedure TGC1291S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = ed_DEPT then
         dblcombx_dept_cd.KeyValue := ed_DEPT.Text;
      if TEdit(Sender) = ed_ACCT then
         dblcombx_acct_cd.KeyValue := ed_ACCT.Text;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;

end;

procedure TGC1291S.ed_DEPTChange(Sender: TObject);
begin
   dblCombx_dept_cd.KeyValue := ed_Dept.Text;

end;

procedure TGC1291S.ed_AcctChange(Sender: TObject);
begin
   dblCombx_acct_cd.KeyValue := ed_Acct.Text;

end;

procedure TGC1291S.cbx_AllCheckClick(Sender: TObject);
var
   i: integer;
begin
   for i := 0 to lv_BudData.Items.Count - 1 do
   begin
      lv_BudData.Items.Item[i].Checked := cbx_AllCheck.Checked;
   end;
end;

procedure TGC1291S.bbtn_TransClick(Sender: TObject);
var
   i, j, RowCnt: integer;
begin

   if rg_ProcessGubun.ItemIndex > 0 then
      if IDYES <> MessageBox(Self.Handle, '이미 처리된 자료를 조회하셨습니다.' + '전송작업을 재실행 하시겠습니까?', '자료복사 확인', MB_ICONWARNING + MB_YESNO + MB_DEFBUTTON2) then
         exit;

   Self.CDSet1.First;
   RowCnt := 0;

   // 메인폼의 추가버튼 클릭...
   GC1290S.BitBtnNew.Click;

   while not Self.CDSet1.Eof do
   begin

      // 선택된 자료인지 판단한다.
      if not Self.lv_BudData.Items[RowCnt].Checked then
      begin
         inc(RowCnt);
         Self.CDSet1.Next;
         Continue;
      end;

      // 중복처리를 피하기위해 선택을 해제한다.
      Self.lv_BudData.Items[RowCnt].Checked := False;

      for i := 0 to GC1290S.CDSet1.FieldCount - 1 do
      begin
         for j := 0 to Self.CDSet1.FieldCount - 1 do
         begin
            // 메인 폼의 데이터 셋으로 선택된 데이터중 필드명이 같은자료끼리 복사해준다.
            if GC1290S.CDSet1.Fields.Fields[i].FieldName =
               Self.CDSet1.Fields.Fields[j].FieldName then
            begin
               // Tag가 1인자료만 display 하므로 display 한 컬럼만 전송하고자 할때 사용..
               if                                 //(Self.CDSet1.Fields.Fields[j].Tag = 1) and
               (self.CDSet1.Fields.Fields[j].FieldKind <> fkLookup) then
               begin
                  // 실제 컬럼값 복사..
                  GC1290S.CDSet1.Fields.Fields[i].AsString := Trim(Self.CDSet1.Fields.Fields[j].AsString);
               end;
            end
         end;
      end;
      // 다음행 처리를 위해 인덱스 증가.
      inc(RowCnt);
      Self.CDSet1.Next;

      // 메인폼의 그리드에 새로운 신규행 추가를 위해
      // 추가버튼 클릭..
      GC1290S.BitBtnNew.Click;
   end;

end;

procedure TGC1291S.dblcombx_KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Delete then
   begin
      TDBLookUpComboBox(Sender).KeyValue := EmptyStr;
      if Sender = dblcombx_dept_cd then
         Self.ed_DEPT.Clear;
      if Sender = dblcombx_acct_cd then
         Self.ed_Acct.Clear;
   end;
end;

procedure TGC1291S.rg_ProcessGubunClick(Sender: TObject);
begin
   self.lv_BudData.Items.Clear;
end;

procedure TGC1291S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_from, dtp_to);
end;

end.
