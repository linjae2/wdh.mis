unit GC5210T;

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
   myDialogs,
   ComCtrls,
   StdCtrls,
   Buttons,
   DBCtrls,
   ExtCtrls,
   Db,
   Variants,
   Mask,
   DBCGrids,
   ADODB;

type
   TGC5210S = class(TForm)
      DS1: TDataSource;
      Panel5: TPanel;
      Panel8: TPanel;
      Panel14: TPanel;
      Panel15: TPanel;
      Panel21: TPanel;
      Panel6: TPanel;
      pn_cond: TPanel;
      Label3: TLabel;
      Label5: TLabel;
      Label4: TLabel;
      Label2: TLabel;
      Label7: TLabel;
      dtp_From: TDateTimePicker;
      dtp_To: TDateTimePicker;
      ed_Dept: TEdit;
      dblcombx_dept: TDBLookupComboBox;
      dblcombx_Bud_Cd: TDBLookupComboBox;
      ed_Acct: TEdit;
      dblcombx_Acct_cd: TDBLookupComboBox;
      bbt_select: TBitBtn;
      DBCtrlGrid1: TDBCtrlGrid;
      Panel3: TPanel;
      bbt_New: TBitBtn;
      BitBtnUnd: TBitBtn;
      bbt_save: TBitBtn;
      bbt_delete: TBitBtn;
      bbt_Exit: TBitBtn;
      Panel1: TPanel;
      Panel2: TPanel;
      dbed_trans_dte: TDBEdit;
      dbed_cost_unt: TDBEdit;
      DBEdit3: TDBEdit;
      dbed_acct_cd: TDBEdit;
      DBEdit9: TDBEdit;
      dbed_to_cost: TDBEdit;
      DBEdit4: TDBEdit;
      dbed_to_acct: TDBEdit;
      DBEdit11: TDBEdit;
      dbed_trans_mony: TDBEdit;
      dbme_rsn: TDBMemo;
      CDSet1: TADOQuery;
      BitBtn2: TBitBtn;
      BitBtn1: TBitBtn;
      CDSet1FIS_YR: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1FIS_MONTH: TStringField;
      CDSet1BUD_CD: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1BUD_SEQNO: TStringField;
      CDSet1TRANS_DTE: TStringField;
      CDSet1TRANS_SEQNO: TStringField;
      CDSet1TRANS_MONY: TBCDField;
      CDSet1TRANS_RSN: TStringField;
      CDSet1TO_COST_UNT: TStringField;
      CDSet1TO_BUD_CD: TStringField;
      CDSet1TO_ACCT_CD: TStringField;
      CDSet1TO_BUD_SEQNO: TStringField;
      CDSet1OLD_COST_UNT: TStringField;
      CDSet1OLD_BUD_CD: TStringField;
      CDSet1OLD_ACCT_CD: TStringField;
      CDSet1OLD_BUD_SEQNO: TStringField;
      CDSet1OLD_TRANS_MONY: TBCDField;
      CDSet1GUBUN: TStringField;
      CDSet1NEWUP: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet1LuTO_ACCT: TStringField;
      CDSet1LuBUD_CD: TStringField;
      CDSet1LuTO_BUD_CD: TStringField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1LuTO_COST_UNT: TStringField;
      CDSet1LuBUD_KBN: TStringField;
      CDSet1LuOld_BUD_KBN: TStringField;
      CDSet1LuTO_BUD_KBN: TStringField;
      CDSet1CaQUARTER: TStringField;
      Label1: TLabel;
      StaticText1: TStaticText;
      StaticText2: TStaticText;
      bbtnDateSelector: TBitBtn;
      procedure bbt_NewClick(Sender: TObject);
      procedure bbt_selectClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure ed_DeptChange(Sender: TObject);
      procedure dblcombx_deptClick(Sender: TObject);
      procedure ed_AcctChange(Sender: TObject);
      procedure dblcombx_Acct_cdClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBCtrlGrid1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure bbt_ExitClick(Sender: TObject);
      procedure BitBtnUndClick(Sender: TObject);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure BitBtn2Click(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
   private
      { Private declarations }
      sw_append: boolean;
      function IsFieldNull(ACDField, ANMField: TField;
         ACaption: string): Boolean;
      function fc_Save_Pro: Boolean;
      procedure pc_Cdset_Select(st_Budseqno, st_Dept, st_Budcd,
         st_Acct, st_Frdt, st_Todt, st_Gubn: string);

      function fc_AcctToAcct_pro: string;         // 편성구분 검사
   public
      { Public declarations }
   end;

var
   GC5210S: TGC5210S;

implementation

uses GC7DMT,
   mUtils,
   GCCommon,
   GC9003T1,
   GC9002T1,
   gca_p_40;

{$R *.DFM}

function TGC5210S.fc_AcctToAcct_pro: string;
var
   lQuery: TADOQuery;
   st_Frmacct, st_Toacct: string;
   sName, eName: string;
begin
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   with CDSet1 do
   begin
      DisableControls;
      First;
      while not EOF do
      begin
         lQuery.SQL.Clear;
         lQuery.sql.add('SELECT BUD_CD, ACCT_NM FROM GCCACCTT ');
         lQuery.sql.add(' WHERE ACCT_CD = ''' + FieldByName('ACCT_CD').AsString + '''');
         lQuery.Open;
         st_Frmacct := lQuery.FieldByName('BUD_CD').AsString;
         sName := lQuery.FieldByname('ACCT_NM').AsString;

         lQuery.SQL.Clear;
         lQuery.sql.add('SELECT BUD_CD, ACCT_NM FROM GCCACCTT ');
         lQuery.sql.add(' WHERE ACCT_CD = ''' + FieldByName('TO_ACCT_CD').AsString + '''');
         lQuery.Open;

         st_Toacct := lQuery.FieldByName('BUD_CD').AsString;
         eName := lQuery.FieldByname('ACCT_NM').AsString;
         if st_Frmacct <> st_Toacct then
         begin
            Result := '[' + sName + ']와 [' + eName + ']의 편성구분이 일치하지 않습니다.';
            Exit;
         end;
         Next;
      end;
      EnableControls;
   end;
   Result := '';
end;

procedure TGC5210S.pc_Cdset_Select(st_Budseqno, st_Dept, st_Budcd,
   st_Acct, st_Frdt, st_Todt, st_Gubn: string);
begin
   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT 	FIS_YR	        ,                                            ');
      Sql.Add('         HOSPI          ,                                             ');
      Sql.Add('         FIS_MONTH	,                                                  ');
      Sql.Add('         BUD_CD	        ,                                            ');
      Sql.Add('         COST_UNT	,                                                  ');
      Sql.Add('         ACCT_CD	,                                                    ');
      Sql.Add('         CONVERT(VARCHAR(10), BUD_SEQNO) BUD_SEQNO	,                  ');
      Sql.Add('         TRANS_DTE      ,                                             ');
      Sql.Add('         TRANS_SEQNO	,                                                ');
      Sql.Add('         ROUND(TRANS_MONY / 1000,0) AS TRANS_MONY	,                    ');
      Sql.Add('         TRANS_RSN	,                                                  ');
      Sql.Add('         TO_COST_UNT  ,                                               ');
      Sql.Add('         TO_BUD_CD    ,                                               ');
      Sql.Add('         TO_ACCT_CD   ,                                               ');
      Sql.Add('         TO_BUD_SEQNO ,                                               ');
      Sql.Add('         ISNULL(TO_COST_UNT, ''*'')  OLD_COST_UNT,                    ');
      Sql.Add('         ISNULL(TO_BUD_CD, ''*'')    OLD_BUD_CD  ,                    ');
      Sql.Add('         ISNULL(TO_ACCT_CD, ''*'')   OLD_ACCT_CD ,                    ');
      Sql.Add('         ISNULL(TO_BUD_SEQNO, ''0'') OLD_BUD_SEQNO,                   ');
      Sql.Add('         ISNULL(ROUND(TRANS_MONY / 1000,0), 0)   OLD_TRANS_MONY,      ');
      Sql.Add('         GUBUN,                                                       ');
      Sql.Add('         ''Q''        NEWUP                                           ');
      Sql.Add('    FROM GCBGTRDT                                                     ');
      Sql.Add('   WHERE COST_UNT  LIKE ''' + st_Dept + '''                          ');
      Sql.Add('     AND BUD_CD    LIKE ''' + st_Budcd + '''                          ');
      Sql.Add('     AND ACCT_CD   LIKE ''' + st_Acct + '''                          ');
      Sql.Add('     AND TRANS_DTE BETWEEN ''' + st_Frdt + ''' AND ''' + st_Todt + '''');
      Sql.Add('     AND GUBUN     LIKE ''' + st_Gubn + '''                           ');
      Sql.Add('   ORDER BY TRANS_DTE                                                 ');

      SQLWriter(CDSet1);

      Open;
   end;

end;

function TGC5210S.fc_Save_Pro: Boolean;
var
   rc: LongInt;
   RecCnt: Integer;
   vfis_yr,
      vhospi,
      vfis_month,
      vcost_unt,
      vbud_cd,
      vacct_cd,
      vbud_seqno,
      vuserID,
      vtrans_dte,
      vtrans_seqno,
      vtrans_mony,
      vtrans_rsn,
      vto_cost_unt,
      vto_bud_cd,
      vto_acct_cd,
      vto_bud_seqno,
      vold_cost_unt,
      vold_bud_cd,
      vold_acct_cd,
      vold_bud_seqno,
      vold_trans_mony,
      vgubun: Variant;
   iLp: Integer;
   strSQL: string;
begin
   RecCnt := 0;
   Result := False;

   vfis_yr := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vhospi := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vfis_month := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vcost_unt := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vbud_cd := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vacct_cd := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vbud_seqno := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vuserID := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vtrans_dte := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vtrans_seqno := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vtrans_mony := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vtrans_rsn := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vto_cost_unt := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vto_bud_cd := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vto_acct_cd := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vto_bud_seqno := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vold_cost_unt := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vold_bud_cd := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vold_acct_cd := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vold_bud_seqno := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vold_trans_mony := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);
   vgubun := VarArrayCreate([0, CDSet1.RecordCount], VarOleStr);

   CDSet1.DisableControls;
   CDSet1.First;
   CDSet1.AfterScroll := nil;

   for iLp := 0 to (CDSet1.RecordCount - 1) do
   begin
      if CDSet1.FieldByName('NEWUP').AsString <> 'Q' then
      begin
         vfis_yr[RecCnt] := CDSet1.FieldByName('FIS_YR').AsString;
         vhospi[RecCnt] := CDSet1.FieldByName('HOSPI').AsString;
         vfis_month[RecCnt] := CDSet1.FieldByName('FIS_MONTH').AsString;
         vcost_unt[RecCnt] := CDSet1.FieldByName('COST_UNT').AsString;
         vbud_cd[RecCnt] := CDSet1.FieldByName('LuBUD_KBN').AsString;
         vacct_cd[RecCnt] := CDSet1.FieldByName('ACCT_CD').AsString;
         vbud_seqno[RecCnt] := CDSet1.FieldByName('BUD_SEQNO').AsString;
         vuserID[RecCnt] := gUserID;
         vtrans_dte[RecCnt] := CDSet1.FieldByName('TRANS_DTE').AsString;
         vtrans_seqno[RecCnt] := CDSet1.FieldByName('TRANS_SEQNO').AsString;
         vtrans_mony[RecCnt] := floatTostr(CDSet1.FieldByName('TRANS_MONY').AsFloat * 1000);
         vtrans_rsn[RecCnt] := CDSet1.FieldByName('TRANS_RSN').AsString;
         vto_cost_unt[RecCnt] := CDSet1.FieldByName('TO_COST_UNT').AsString;
         vto_bud_cd[RecCnt] := CDSet1.FieldByName('LuTO_BUD_KBN').AsString;
         vto_acct_cd[RecCnt] := CDSet1.FieldByName('TO_ACCT_CD').AsString;
         vto_bud_seqno[RecCnt] := CDSet1.FieldByName('TO_BUD_SEQNO').AsString;
         vold_cost_unt[RecCnt] := CDSet1.FieldByName('OLD_COST_UNT').AsString;
         vold_bud_cd[RecCnt] := CDSet1.FieldByName('OLD_BUD_CD').AsString;
         vold_acct_cd[RecCnt] := CDSet1.FieldByName('OLD_ACCT_CD').AsString;
         vold_bud_seqno[RecCnt] := CDSet1.FieldByName('OLD_BUD_SEQNO').AsString;
         vold_trans_mony[RecCnt] := floatTostr(CDSet1.FieldByName('OLD_TRANS_MONY').AsFloat * 1000);
         Reccnt := RecCnt + 1;
      end;
      CDSet1.Next;
   end;

   CDSet1.EnableControls;
   CDSet1.AfterScroll := CDSet1AfterScroll;

   (* RPC 서버: gca_p_40_c.pas  (gca_p_41.pc)  *)
   strSQL := EmptyStr;

   rc := gca_p_saveGCBGTRDT(IntToStr(RecCnt),
      vfis_yr,
      vfis_month,
      vcost_unt,
      vbud_cd,
      vacct_cd,
      vbud_seqno,
      vuserID,
      vtrans_dte,
      vtrans_seqno,
      vtrans_mony,
      vtrans_rsn,
      vto_cost_unt,
      vto_bud_cd,
      vto_acct_cd,
      vto_bud_seqno,
      vold_cost_unt,
      vold_bud_cd,
      vold_acct_cd,
      vold_bud_seqno,
      vold_trans_mony,
      strSQL);

   SQLWriter(strSQL);

   if rc > 0 then
      Result := True;
end;

(*------------------------------------------------------------------------------
   함수명 : IsFieldNull(ACDField, ANMField: TField; ACaption: String) : Boolean;
   개요   : 기본정보의 필수입력항목 체크
   인수   : ACDField: TField (코드   필드)
            ANMField: TField (코드명 필드)
            ACaption: TString(코드오류시 Display 내용 )
------------------------------------------------------------------------------*)

function TGC5210S.IsFieldNull(ACDField, ANMField: TField;
   ACaption: string): Boolean;
var
   sMsg: string;
begin
   sMsg := '';
   Result := False;

   if (ACDField.AsString = '') then
      sMsg := ' 을 입력하십시오'
   else
   begin
      if ANMField = nil then
         Exit
      else
         if (ANMField.AsString <> '') then
         Exit;

      sMsg := ' 을 정확히 입력하십시오';
   end;

   if sMsg <> '' then
   begin
      Result := True;
      MessageDlg(ACaption + sMsg, mtWarning, [mbOK], 0);
   end;
end;

procedure TGC5210S.bbt_NewClick(Sender: TObject);
begin
   if sw_append = False then
   begin
      pc_Cdset_Select('z', 'z', 'z', 'z', 'z', 'z', 'z');
      sw_append := True;
   end;

   if not (CDSet1.Active) then
   begin
      CDSet1.Open;
   end;
   CDSet1.Append;
   dbed_trans_dte.SetFocus;
end;

procedure TGC5210S.bbt_selectClick(Sender: TObject);
begin
   sw_append := True;
   pc_Cdset_Select('1', Trim(ed_Dept.Text + '%'), Trim(VarToStr(dblcombx_Bud_cd.KeyValue) + '%'),
      Trim(ed_Acct.Text + '%'), DateToStr2(dtp_From.Date), DateToStr2(dtp_To.Date), Trim('%'));
   if CDSet1.Eof then
      MessageDlg('조회자료가 없습니다. ', mtInformation, [mbOK], 0)
   else
      dbed_trans_dte.SetFocus;

   bbt_Save.Enabled := not (CDSet1.EOF);
   bbt_Delete.Enabled := not (CDSet1.EOF);
   CDSet1.EnableControls;
end;

procedure TGC5210S.bbt_saveClick(Sender: TObject);
begin
   try
      ShowWait(502);
      Application.ProcessMessages;

      // 전용처리는 계정과목 편성구분 비용은 비용 구매는 구매 자본은 자본
      // 비용은 비용끼리 전용할수 있다.
      if Length(fc_AcctToAcct_pro) > 0 then
      begin
         MessageDlgTimer(fc_AcctToAcct_pro);
         Exit;
      end;

      if fc_Save_Pro = True then
      begin
         MessageDlgTimer('예산전용작업이 완료되었습니다.');
         bbt_selectClick(Sender);
      end;

   finally
      HideWait;
   end;
end;

procedure TGC5210S.bbt_deleteClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc: Integer;
begin
   if MessageDlg('자료를 삭제하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
      Exit;

   wQuery := TADOQuery.Create(Application);
   wQuery.Connection := GC7DMS.ADOConnection1;
   wRc := begin_work(wQuery);

   try
      with wQuery do
      begin
         // 기본정보 삭제
         Sql.Clear;
         sql.add('DELETE FROM GCBGTRDT  ');
         sql.add(' WHERE FIS_YR      = ''' + CDSet1.FieldByName('FIS_YR').AsString + '''');
         sql.add('   AND FIS_MONTH   = ''' + CDSet1.FieldByName('FIS_MONTH').AsString + '''');
         sql.add('   AND HOSPI       = ''' + CDSet1.FieldByName('HOSPI').AsString + '''');
         sql.add('   AND COST_UNT    = ''' + CDSet1.FieldByName('COST_UNT').AsString + '''');
         sql.add('   AND BUD_CD      = ''' + CDSet1.FieldByName('BUD_CD').AsString + '''');
         sql.add('   AND ACCT_CD     = ''' + CDSet1.FieldByName('ACCT_CD').AsString + '''');
         sql.add('   AND TRANS_DTE   = ''' + CDSet1.FieldByName('TRANS_DTE').AsString + '''');
         sql.add('   AND TRANS_SEQNO = ''' + CDSet1.FieldByName('TRANS_SEQNO').AsString + '''');
         sql.add('   AND BUD_SEQNO   = ' + CDSet1.FieldByName('BUD_SEQNO').AsString);

         ExecSQL;

         // 실행예산정보수정

         // 전용대상-from (삭제금액만큼 더해준다)
         Sql.Clear;
         sql.add('UPDATE GCBGEXTT  ');
         sql.add('   SET TRANS_BUD = ISNULL(TRANS_BUD,0) + ISNULL(CONVERT(NUMERIC,''' + floatTostr(CDSet1.FieldByName('OLD_TRANS_MONY').AsFloat * 1000) + '''), 0) ');
         sql.add(' WHERE FIS_YR     = ''' + CDSet1.FieldByName('FIS_YR').AsString + '''');
         sql.add('   AND FIS_MONTH  = ''' + CDSet1.FieldByName('FIS_MONTH').AsString + '''');
         sql.add('   AND COST_UNT   = ''' + CDSet1.FieldByName('COST_UNT').AsString + '''');
         sql.add('   AND BUD_CD     = ''' + CDSet1.FieldByName('BUD_CD').AsString + '''');
         sql.add('   AND ACCT_CD    = ''' + CDSet1.FieldByName('ACCT_CD').AsString + '''');
         sql.add('   AND BUD_SEQNO  = ' + CDSet1.FieldByName('BUD_SEQNO').AsString);
         sql.add('   AND HOSPI      = ''' + CDSet1.FieldByName('HOSPI').AsString + '''');
         ExecSQL;

         // 전용대상-to (삭제금액만큼 빼준다)
         Sql.Clear;
         sql.add('UPDATE GCBGEXTT  ');
         sql.add('   SET TRANS_BUD = ISNULL(TRANS_BUD,0) - ISNULL(CONVERT(NUMERIC, ''' + floatTostr(CDSet1.FieldByName('OLD_TRANS_MONY').AsFloat * 1000) + '''), 0)');
         sql.add(' WHERE FIS_YR    = ''' + CDSet1.FieldByName('FIS_YR').AsString + '''');
         sql.add('   AND HOSPI     = ''' + CDSet1.FieldByName('HOSPI').AsString + '''');
         sql.add('   AND FIS_MONTH = ''' + CDSet1.FieldByName('FIS_MONTH').AsString + '''');
         sql.add('   AND COST_UNT  = ''' + CDSet1.FieldByName('OLD_COST_UNT').AsString + '''');
         sql.add('   AND BUD_CD    = ''' + CDSet1.FieldByName('OLD_BUD_CD').AsString + '''');
         sql.add('   AND ACCT_CD   = ''' + CDSet1.FieldByName('OLD_ACCT_CD').AsString + '''');
         sql.add('   AND BUD_SEQNO = ' + CDSet1.FieldByName('OLD_BUD_SEQNO').AsString);
         ExecSQL;
      end;

   except
      on E: Exception do
      begin
         wRc := rollback_work(wQuery);
         MessageDlgTimer('삭제중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         wQuery.Destroy;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;

   wRc := commit_work(wQuery);
   wQuery.Destroy;
   Screen.Cursor := crDefault;
   bbt_selectClick(Sender);
   MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
end;

procedure TGC5210S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC5210S := nil;
end;

procedure TGC5210S.FormShow(Sender: TObject);
begin
   GC7DMS.pc_CDSet_pro('118', GC7DMS.CDSet05);
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 예산구분
   GC7DMS.pc_CDSet_pro('111', GC7DMS.CDSet03);
   GC7DMS.pc_CDSetAC_pro;                         // 계정코드 조회
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드 조회
   GC7DMS.pc_CDSET_ACBUD_pro;                     // 예산계정코드
   sw_append := False;

   dtp_From.Date := StrToDate(gSysDate_1);
   dtp_To.Date := StrToDate(gSysDate_1);
   ed_Dept.Text := '';
end;

procedure TGC5210S.ed_DeptChange(Sender: TObject);
begin
   dblcombx_Dept.KeyValue := ed_Dept.Text;
end;

procedure TGC5210S.dblcombx_deptClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC5210S.ed_AcctChange(Sender: TObject);
begin
   dblcombx_Acct_cd.KeyValue := ed_Acct.Text;
end;

procedure TGC5210S.dblcombx_Acct_cdClick(Sender: TObject);
begin
   ed_Acct.Text := dblcombx_Acct_Cd.KeyValue;
end;

procedure TGC5210S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5210S.DBCtrlGrid1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   case Key of
      VK_RETURN:
         begin
            DBCtrlGrid1.DoKey(gkNull);
            Key := VK_TAB;
         end;
      VK_DOWN:
         if CDSet1.Eof then
            bbt_NewClick(Sender)
         else
            CDSet1.Next;
      VK_UP: CDSet1.Prior;
   end;
end;

procedure TGC5210S.CDSet1BeforePost(DataSet: TDataSet);
var
   iMonth: Integer;
begin
   (* 월 = 전용일자에 해당되는 분기 시작월 구하기*)
   with CDSet1 do
   begin
      iMonth := Trunc((To_Number(Copy(FieldByName('TRANS_DTE').AsString, 5, 2)) - 1) / 3) * 3 + 1;
      if State = dsInsert then
      begin
         FieldByName('FIS_YR').AsString := Copy(FieldByName('TRANS_DTE').AsString, 1, 4);
         FieldByName('BUD_SEQNO').AsString := '1';
         FieldByName('TO_BUD_SEQNO').AsString := '1';
         FieldByName('FIS_MONTH').AsString := strPAD(InttoStr(iMonth), 2, '0', 'L');
      end;
      if IsFieldNull(FieldByName('COST_UNT'), FieldByName('LuCOST_UNT'), '전용대상 부서') then
      begin
         dbed_Cost_unt.SetFocus;
         Abort;
      end;
      if IsFieldNull(FieldByName('ACCT_CD'), FieldByName('LuACCT_CD'), '전용대상 계정과목') then
      begin
         dbed_Acct_cd.SetFocus;
         Abort;
      end;

      if IsFieldNull(FieldByName('TO_COST_UNT'), FieldByName('LuTO_COST_UNT'), '전용 상대부서') then
      begin
         dbed_TO_Cost.SetFocus;
         Abort;
      end;

      if IsFieldNull(FieldByName('TO_ACCT_CD'), FieldByName('LuTO_ACCT'), '전용 상대계정과목') then
      begin
         dbed_TO_Acct.SetFocus;
         Abort;
      end;
      if IsFieldNull(FieldByName('TRANS_MONY'), nil, '전용금액') then
      begin
         dbed_Trans_Mony.SetFocus;
         Abort;
      end;

      if FieldByName('TRANS_MONY').AsFloat = 0 then
      begin
         MessageDlg('전용금액을 입력하십시오', mtWarning, [mbOK], 0);
         dbed_Trans_Mony.SetFocus;
         Abort;
      end;
   end;
end;

procedure TGC5210S.CDSet1AfterScroll(DataSet: TDataSet);
begin
   dbed_Trans_Dte.ReadOnly := not (CDSet1.State = dsInsert);
   dbed_Cost_unt.ReadOnly := not (CDSet1.State = dsInsert);
   dbed_Acct_cd.ReadOnly := not (CDSet1.State = dsInsert);
   if (CDSet1.RecordCount > 0) then
      dbed_Trans_Dte.SetFocus;
end;

procedure TGC5210S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5210S.BitBtnUndClick(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.CancelUpdates;
end;

procedure TGC5210S.DS1DataChange(Sender: TObject; Field: TField);
begin
   if bbt_Save.Enabled then
      Exit;

   bbt_Save.Enabled := True;
   bbt_Delete.Enabled := True;
end;

procedure TGC5210S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if (not (CDSet1.State in [dsInsert, dsEdit])) then
      Exit;

   case MessageDlg('수정된 사항을 저장하시겠습니까?',
      mtConfirmation, [mbYes] + [mbNo] + [mbCancel], 0) of
      mrYes:
         begin
            if fc_Save_Pro = False then
            begin
               CanClose := False;
               Exit;
            end;
         end;
      mrCancel:
         begin
            dbed_Trans_Dte.SetFocus;
            CanClose := False;
            Exit;
         end;
   end;
end;

procedure TGC5210S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('HOSPI').AsString := GetHospi(CDSet1.FieldByName('COST_UNT').AsString);
   CDSet1.FieldByName('BUD_SEQNO').AsString := '1';
   CDSet1.FieldByName('NEWUP').AsString := 'I';
end;

procedure TGC5210S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('NEWUP').AsString <> 'I' then
      CDSet1.FieldByName('NEWUP').AsString := 'U'
end;

procedure TGC5210S.BitBtn2Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9003S1.sDeptCd) > 0 then
      ed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
end;

procedure TGC5210S.BitBtn1Click(Sender: TObject);
begin
   GCCommon.st_Gb := '1';
   GC9002S1 := TGC9002S1.Create(Application);
   GC9002S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9002S1.sAcctCd) > 0 then
      ed_Acct.Text := GC9002S1.sAcctCd;
   GC9002S1.Free;
end;

procedure TGC5210S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_From, dtp_To);
end;

end.
