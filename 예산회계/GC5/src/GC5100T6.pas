unit GC5100T6;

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
   Db,
   StdCtrls,
   Buttons,
   Grids,
   DBGrids,
   ExtCtrls,
   ADODB;

type
   TGC5100S6 = class(TForm)
      Panel1: TPanel;
      Panel3: TPanel;
      bbt_save: TBitBtn;
      bbt_delete: TBitBtn;
      bbt_Exit: TBitBtn;
      StaticText1: TStaticText;
      Panel2: TPanel;
      pn_pldept: TPanel;
      pn_etcdept: TPanel;
      Panel6: TPanel;
      Panel7: TPanel;
      Panel8: TPanel;
      dbg_ManageDept: TDBGrid;
      ds_MedBud: TDataSource;
      dbg_UseDept: TDBGrid;
      CDsetMedBud: TADOQuery;
      CDsetMedBudFIS_YR: TStringField;
      CDsetMedBudHOSPI: TStringField;
      CDsetMedBudCOST_UNT: TStringField;
      CDsetMedBudSEQNO: TIntegerField;
      CDsetMedBudPRIOR_SEQ: TIntegerField;
      CDsetMedBudRQDTE: TStringField;
      CDsetMedBudVALID: TStringField;
      CDsetMedBudREGDTE: TStringField;
      CDsetMedBudREG_USR: TStringField;
      CDsetMedBudBUD_IN_YN: TStringField;
      CDsetMedBudCHK_YN: TStringField;
      CDsetMedBudEQUIP_FRCT_CD: TStringField;
      CDsetMedBudMED_EQUIP_NM: TStringField;
      CDsetMedBudQTY: TBCDField;
      CDsetMedBudALLO_MONY: TBCDField;
      CDsetMedBudCUR_CD: TStringField;
      CDsetMedBudREQ_MONY: TBCDField;
      CDsetMedBudFORIN_AMT: TBCDField;
      CDsetMedBudREQ_CD: TStringField;
      CDsetMedBudFUNDS_KND_CD: TStringField;
      CDsetMedBudCONT_CD: TStringField;
      CDsetMedBudPURPOSE: TStringField;
      CDsetMedBudBUD_AGRE_NO: TStringField;
      CDsetMedBudCONT_NO: TStringField;
      CDsetMedBudFXASSET_MGTNO: TStringField;
      CDsetMedBudCONT_KND_CD: TIntegerField;
      CDsetMedBudRNK: TStringField;
      CDsetMedBudCOMMENTS: TStringField;
      CDsetMedBudREASON: TStringField;
      CDsetMedBudSINGLE_YN: TStringField;
      CDsetMedBudRPLC_FXASSET_NO: TStringField;
      CDsetMedBudCOST_NM: TStringField;
      CDsetMedBudHOSPI_NM: TStringField;
      CDsetMedBudBUY_REQ_NO: TStringField;
      CDsetMedBudCOMMENTS_T: TStringField;
      CDsetMedBudREQ_MONY_T: TBCDField;
      CDsetMedBudCHG_RSN_T: TStringField;
      CDsetMedBudLuCOST_UNT: TStringField;
      CDsetMedBudLuREQ_CD: TStringField;
      CDsetMedBudLuCUR_EXCRAT: TStringField;
      CDsetMedBudLuFUNDS_KND_CD: TStringField;
      CDsetMedBudLuCONT_CD: TStringField;
      CDsetMedBudLuCUR_CD: TStringField;
      CDsetMedBudRECORD_TYPE: TStringField;
      CDsetMedBudSEQNO_1: TIntegerField;
      Label2: TLabel;
      Label3: TLabel;
      Label7: TLabel;
      Label1: TLabel;
      Label4: TLabel;
      Label8: TLabel;
      pn_YR: TPanel;
      sttxt_dept: TStaticText;
      sttxt_acct: TStaticText;
      sttxt_BudSum: TStaticText;
      sttxt_Bud: TStaticText;
      procedure bbt_saveClick(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DS2DataChange(Sender: TObject; Field: TField);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure FormShow(Sender: TObject);
      procedure CDSet2AfterOpen(DataSet: TDataSet);
      procedure CDsetMedBudAfterOpen(DataSet: TDataSet);
      procedure CDsetMedBudBeforeInsert(DataSet: TDataSet);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormDestroy(Sender: TObject);
   private
      { Private declarations }
      procedure pc_Save_pro;
   public
      { Public declarations }
      procedure pc_Select_pro(st_Yr, st_Hospi, st_CostUnit, st_Acctcd, st_Budcd: string);
   end;

var
   GC5100S6: TGC5100S6;

implementation

uses GCCommon,
   GC7DMT,
   GC5100T;

{$R *.DFM}

procedure TGC5100S6.pc_Save_pro;
var
   lQuery: TADOQuery;
   llRc: Integer;
   wCOMMENTS: string;
   iBudSum, bud_amo: Double;
begin
   if CDsetMedBud.State in [dsInsert, dsEdit] then
      CDsetMedBud.Post;

   CDsetMedBud.DisableControls;
   CDsetMedBud.First;
   iBudSum := 0;
   while not (CDsetMedBud.Eof) do
   begin
      iBudSum := iBudSum + CDsetMedBud.FieldByName('REQ_MONY_T').AsFloat;
      CDsetMedBud.Next;
   end;
   CDsetMedBud.EnableControls;

   if s_DEPT_CD = gsPL  then
      bud_amo := To_Number(sttxt_Bud.Caption)
   else
      bud_amo := To_Number(sttxt_BudSum.Caption);

   // 금액 검사
   if iBudSum <> bud_amo then
   begin
      if s_DEPT_CD = gsPL then
      begin
         MessageDlg('총배정금액과 입력한 금액이 일치하지 않습니다.' + char(13) +
            FloatToStrF(bud_amo - iBudSum, ffCurrency, 16, 0),
            mtWarning, [mbOK], 0);
         dbg_ManageDept.SetFocus;
      end
      else
      begin
         MessageDlg('총요구액과 입력한 금액이 일치하지 않습니다.' + char(13) +
            FloatToStrF(bud_amo - iBudSum, ffCurrency, 16, 0),
            mtWarning, [mbOK], 0);
         dbg_UseDept.SetFocus;
      end;
      Abort;
   end;

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);

   try
      with CDsetMedBud do
      begin
         DisableControls;
         First;
         while not EOF do
         begin
            lQuery.Sql.Clear;
            // 추가일경우

            // 사용부서 산출내역 = 부서명 + 장비명으로 세팅...2004-08-23
            wCOMMENTS := FieldByName('LuCOST_UNT').AsString + '-' + FieldByname('MED_EQUIP_NM').AsString;

            if FieldByName('RECORD_TYPE').AsString = 'I' then
            begin
               //  기본정보 처리함수 호출
               lQuery.sql.add(' INSERT INTO GCBGBGDT ( FIS_YR,     ');
               lQuery.sql.add('                        SLIP_DEPT,  ');
               lQuery.sql.add('                        HOSPI,      ');
               lQuery.sql.add('                        COST_UNT,   ');
               lQuery.sql.add('                        BUD_CD,     ');
               lQuery.sql.add('                        ACCT_CD,    ');
               lQuery.sql.add('                        BUD_SEQNO,  ');
               lQuery.sql.add('                        SEQNO,      ');
               lQuery.sql.add('                        COMMENTS,   ');
               lQuery.sql.add('                        REQ_MONY,   ');
               lQuery.sql.add('                        CHG_RSN,    ');
               lQuery.sql.add('                        COMMENTS_T, ');
               lQuery.sql.add('                        REQ_MONY_T, ');
               lQuery.sql.add('                        CHG_RSN_T ) ');
               lQuery.sql.add('                SELECT  rtrim(''' + GC5100S.CDSet1.FieldByName('FIS_YR').AsString + '''), ');
               lQuery.sql.add('                        rtrim(''' + s_DEPT_CD + '''), ');
               lQuery.sql.add('                        rtrim(''' + GC5100S.CDSet1.FieldByName('HOSPI').AsString + '''), ');
               lQuery.sql.add('                        rtrim(''' + GC5100S.CDSet1.FieldByName('COST_UNT').AsString + '''), ');
               lQuery.sql.add('                        rtrim(''' + GC5100S.CDSet1.FieldByName('BUD_CD').AsString + '''), ');
               lQuery.sql.add('                        rtrim(''' + GC5100S.CDSet1.FieldByName('ACCT_CD').AsString + '''), ');
               lQuery.sql.add('                        ' + IntToStr(GC5100S.CDSet1.FieldByName('BUD_SEQNO').AsInteger) + ',');
               lQuery.sql.add('                        ISNULL(MAX(SEQNO),0) +1,                                            ');
               // 사용부서 산출내역, 금액, 증감사유 세팅
               lQuery.sql.add('                        rtrim(''' + wCOMMENTS + '''),                                        ');
               lQuery.sql.add('                        CONVERT(NUMERIC(16),''' + FieldByName('REQ_MONY').AsString + ''')*1000,');
               lQuery.sql.add('                        rtrim(''' + FieldByName('LuREQ_CD').AsString + '''),                 ');
               // ---------------------------------------------------------------------------------------------------
               lQuery.sql.add('                        rtrim(''' + FieldByName('COMMENTS_T').AsString + '''),               ');
               lQuery.sql.add('                        CONVERT(NUMERIC(16),''' + FieldByName('REQ_MONY_T').AsString + ''')*1000,');
               lQuery.sql.add('                        rtrim(''' + FieldByName('CHG_RSN_T').AsString + ''')                 ');
               lQuery.sql.add('                   FROM GCBGBGDT   ');
               lQuery.sql.add('                  WHERE FIS_YR      = ''' + GC5100S.CDSet1.FieldByName('FIS_YR').AsString + '''');
               lQuery.sql.add('                    AND HOSPI       = ''' + GC5100S.CDSet1.FieldByName('HOSPI').AsString + '''');
               lQuery.sql.add('                    AND COST_UNT    = ''' + GC5100S.CDSet1.FieldByName('COST_UNT').AsString + '''');
               lQuery.sql.add('                    AND ACCT_CD     = ''' + GC5100S.CDSet1.FieldByName('ACCT_CD').AsString + '''');
               lQuery.sql.add('                    AND BUD_CD      = ''' + GC5100S.CDSet1.FieldByName('LuACCT_BUD').AsString + '''');
               lQuery.sql.add('                    AND BUD_SEQNO   = ' + GC5100S.CDSet1.FieldByName('BUD_SEQNO').AsString + '');
               lQuery.ExecSQL;
            end
            else
               if FieldByName('RECORD_TYPE').AsString = 'E' then
            begin
               lQuery.sql.add('     UPDATE GCBGBGDT ');
               lQuery.sql.add('           	SET COMMENTS_T = rtrim(''' + FieldByName('COMMENTS_T').AsString + ''')');
               lQuery.sql.add('           	   ,CHG_RSN_T  = rtrim(''' + FieldByName('CHG_RSN_T').AsString + ''')');
               lQuery.sql.add('           	   ,REQ_MONY_T = CONVERT(NUMERIC(16), ''' + FieldByName('REQ_MONY_T').AsString + ''') * 1000');
               lQuery.sql.add('        	WHERE FIS_YR      = ''' + GC5100S.CDSet1.FieldByName('FIS_YR').AsString + '''');
               lQuery.sql.add('            AND HOSPI      = ''' + GC5100S.CDSet1.FieldByName('HOSPI').AsString + '''');
               lQuery.sql.add('            AND COST_UNT   = ''' + GC5100S.CDSet1.FieldByName('COST_UNT').AsString + '''');
               lQuery.sql.add('            AND BUD_CD     = ''' + GC5100S.CDSet1.FieldByName('LuACCT_BUD').AsString + '''');
               lQuery.sql.add('            AND ACCT_CD    = ''' + GC5100S.CDSet1.FieldByName('ACCT_CD').AsString + '''');
               lQuery.sql.add('            AND BUD_SEQNO  = ' + GC5100S.CDSet1.FieldByName('BUD_SEQNO').AsString);
               lQuery.sql.add('            AND SEQNO      = ' + IntToStr(FieldByName('SEQNO_1').AsInteger));
               lQuery.ExecSQL;
            end;

            // 각각의 부서별예산신청내역에 배정액을 넣어준다.
            lQuery.Sql.Clear;
            lQuery.sql.add('UPDATE GCBMBADT ');
            lQuery.sql.add('   SET BASE_BUD  = ' + FloatToStr(FieldByName('REQ_MONY_T').AsFloat) + ' * 1000');
            lQuery.sql.add(' WHERE FIS_YR    = ''' + FieldByName('FIS_YR').AsString + '''');
            lQuery.sql.add('   AND PRIOR_SEQ = ' + IntToStr(FieldByName('PRIOR_SEQ').AsInteger));
            lQuery.sql.add('   AND COST_UNT  = ''' + FieldByName('COST_UNT').AsString + '''');
            lQuery.ExecSQL;

            Next;
         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         CDsetMedBud.EnableControls;
         lQuery.Destroy;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;

   CDsetMedBud.EnableControls;
   llRc := commit_work(lQuery);
   CDsetMedBud.Close;
   CDsetMedBud.Open;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
end;

procedure TGC5100S6.pc_Select_pro(st_Yr, st_Hospi, st_CostUnit, st_Acctcd, st_Budcd: string);
var
   st_slpDept: string;
begin
   st_Budcd := Trim(st_Budcd + '%');
   if s_DEPT_CD = gsPL then
      st_slpDept := 'PL'
   else
      st_slpDept := GC5100S.CDSet1.FieldByName('COST_UNT').AsString;

   with CDsetMedBud do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT  A.FIS_YR                                            FIS_YR,           ');
      Sql.Add('  	      A.HOSPI                                             HOSPI,            ');
      Sql.Add(' 	      A.COST_UNT                                          COST_UNT,         ');
      Sql.Add(' 	      A.SEQNO                                             SEQNO,            ');
      Sql.Add(' 	      A.PRIOR_SEQ                                         PRIOR_SEQ,        ');
      Sql.Add(' 	      A.RQDTE                                             RQDTE,            ');
      Sql.Add('      	  A.VALID                                             VALID,            ');
      Sql.Add('      	  A.REGDTE                                            REGDTE,           ');
      Sql.Add('      	  A.REG_USR                                           REG_USR,          ');
      Sql.Add(' 	      A.BUD_IN_YN                                         BUD_IN_YN,        ');
      Sql.Add(' 	      A.CHK_YN                                            CHK_YN,           ');
      Sql.Add(' 	      A.EQUIP_FRCT_CD                                     EQUIP_FRCT_CD,    ');
      Sql.Add(' 	      A.MED_EQUIP_NM                                      MED_EQUIP_NM ,    ');
      Sql.Add(' 	      CONVERT(NUMERIC(10), ISNULL(A.QTY,0))               QTY,              ');
      Sql.Add('         ISNULL(A.ALLO_MONY, 0)                              ALLO_MONY,        ');
      Sql.Add(' 	      A.CUR_CD                                            CUR_CD	,         ');
      Sql.Add('         ISNULL(A.REQ_MONY,0)/1000                           REQ_MONY,         ');
      Sql.Add('         A.FORIN_AMT                                         FORIN_AMT,        ');
      Sql.Add(' 	      A.REQ_CD                                            REQ_CD,           ');
      Sql.Add(' 	      A.FUNDS_KND_CD                                      FUNDS_KND_CD,     ');
      Sql.Add(' 	      A.CONT_CD                                           CONT_CD ,         ');
      Sql.Add('     	  A.PURPOSE                                           PURPOSE ,         ');
      Sql.Add(' 	      A.BUD_AGRE_NO                                       BUD_AGRE_NO ,     ');
      Sql.Add('     	  A.CONT_NO                                           CONT_NO ,         ');
      Sql.Add(' 	      A.FXASSET_MGTNO                                     FXASSET_MGTNO,    ');
      Sql.Add('     	  A.CONT_KND_CD                                       CONT_KND_CD  ,    ');
      Sql.Add(' 	      A.RNK                                               RNK	   ,          ');
      Sql.Add(' 	      A.COMMENTS                                          COMMENTS     ,    ');
      Sql.Add(' 	      A.REASON                                            REASON       ,    ');
      Sql.Add('      	  A.SINGLE_YN                                         SINGLE_YN    ,    ');
      Sql.Add('      	  A.RPLC_FXASSET_NO                                   RPLC_FXASSET_NO,  ');
      Sql.Add(' 	      B.DEPT_NM                                           COST_NM      ,    ');
      Sql.Add(' 	      C.CODNAME                                           HOSPI_NM     ,    ');
      Sql.Add(' 	      A.BUY_REQ_NO                                        BUY_REQ_NO,       ');
      Sql.Add(' 	      CASE ISNULL(E.REQ_MONY_T,0) WHEN 0 THEN ''I'' ELSE ''E'' END RECORD_TYPE,');
      Sql.Add(' 	      E.COMMENTS_T                                        COMMENTS_T,       ');
      Sql.Add(' 	      ISNULL(E.REQ_MONY_T,0)/1000                         REQ_MONY_T,       ');
      Sql.Add(' 	      E.CHG_RSN_T                                         CHG_RSN_T,        ');
      Sql.Add(' 	      E.SEQNO                                             SEQNO_1           ');
      Sql.Add('    FROM GCBMBADT A, CCDEPART B, CCCODEST C,  CCDEPART_CON D, (SELECT * FROM GCBGBGDT WHERE ACCT_CD = ''12350'') E '); // 의료기기상세내역만 조회...
      Sql.Add('   WHERE A.FIS_YR = ''' + st_Yr + '''                                          ');
      Sql.Add('     AND A.HOSPI  = ''' + st_Hospi + '''                                       ');
      Sql.Add('     AND A.COST_UNT = D.DEPT_CD                                                ');
      Sql.Add('     AND A.FIS_YR    *= E.FIS_YR                                               ');
      Sql.Add('     AND A.HOSPI     *= E.HOSPI                                                ');
      Sql.Add('     AND A.COST_UNT  *= E.COST_UNT                                             ');
      Sql.Add('     AND A.PRIOR_SEQ *= E.SEQNO                                                ');
      Sql.Add('     AND ''' + st_CostUnit + ''' IN (D.DEPT1, D.DEPT2, D.DEPT3, D.DEPT4, D.DEPT5, D.DEPT6) ');
      Sql.Add('     AND A.COST_UNT LIKE ''' + st_CostUnit + '''                                ');
      Sql.Add('     AND B.DEPT_CD  = A.COST_UNT                                               ');
      Sql.Add('     AND C.CODEGUBN = ''101''                                                  ');
      Sql.Add('     AND C.CCD      = A.HOSPI                                                  ');
      Sql.Add('     ORDER BY A.COST_UNT, A.PRIOR_SEQ                                          ');
      Open;
   end;
end;

procedure TGC5100S6.bbt_saveClick(Sender: TObject);
begin
   if not CDsetMedBud.Active then
      Exit;
   pc_Save_pro;
end;

procedure TGC5100S6.bbt_deleteClick(Sender: TObject);
var
   lQuery: TADOQuery;
   llRc: Integer;
begin
   if MessageDlg('삭제하시겠습니까', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
      Exit;

   with CDsetMedBud do
   begin
      if FieldByName('RECORD_TYPE').AsString <> 'I' then
      begin
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := GC7DMS.ADOConnection1;
         llRc := begin_work(lQuery);

         try
            lQuery.Sql.Clear;
            lQuery.sql.add('DELETE FROM GCBGBGDT ');
            lQuery.sql.add(' WHERE FIS_YR     = ''' + FieldByName('FIS_YR').AsString + '''');
            lQuery.sql.add('   AND HOSPI      = ''' + FieldByName('HOSPI').AsString + '''');
            lQuery.sql.add('   AND COST_UNT   = ''' + FieldByName('COST_UNT').AsString + '''');
            lQuery.sql.add('   AND BUD_CD     = ''' + FieldByName('BUD_CD').AsString + '''');
            lQuery.sql.add('   AND ACCT_CD    = ''' + FieldByName('ACCT_CD').AsString + '''');
            lQuery.sql.add('   AND BUD_SEQNO  = ' + FieldByName('BUD_SEQNO').AsString);
            lQuery.sql.add('   AND SEQNO      = ' + FieldByName('SEQNO').AsString);
            lQuery.ExecSQL;
         except
            on E: Exception do
            begin
               llRc := rollback_work(lQuery);
               MessageDlgTimer('삭제중 에러가 발생했습니다.!!' + #13#10 + E.Message);
               lQuery.Destroy;
               Exit;
            end;
         end;
         llRc := commit_work(lQuery);
         lQuery.Destroy;
      end;
   end;
   CDsetMedBud.Delete;
   MessageDlg('삭제되었습니다', mtInformation, [mbOK], 0);
   CDsetMedBud.Close;
   CDsetMedBud.Open;
end;

procedure TGC5100S6.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5100S6.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5100S6.DS2DataChange(Sender: TObject; Field: TField);
begin
   bbt_Delete.Enabled := True;
   bbt_Save.Enabled := True;
end;

procedure TGC5100S6.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if CDsetMedBud.State in [dsEdit, dsInsert] then
   begin
      case MessageDlg('수정된 사항을 저장하시겠습니까?',
         mtConfirmation, [mbYes] + [mbNo] + [mbCancel], 0) of
         mrYes: bbt_SaveClick(Sender);
         mrCancel:
            begin
               dbg_UseDept.SetFocus;
               CanClose := False;
               Exit;
            end;
      end;
   end;
end;

procedure TGC5100S6.FormShow(Sender: TObject);
begin
   pc_Select_pro(GC5100S.ed_YR.Text, GC5100S.CDSet1.FieldByName('HOSPI').AsString, GC5100S.CDSet1.FieldByName('COST_UNT').AsString,
      GC5100S.CDSet1.FieldByName('ACCT_CD').AsString, GC5100S.CDSet1.FieldByName('BUD_CD').AsString);

   if (GC5100S.CDSet1.FieldByName('ACT_STEP').AsString = '2') then
   begin
      CDsetMedBud.DisableControls;
      dbg_UseDept.Color := $00DADADA;
      dbg_ManageDept.Color := $00DADADA;
   end;

   if CDsetMedBud.RecordCount <= 0 then
      CDsetMedBud.Append;

   if s_DEPT_CD = gsPL then
   begin
      dbg_UseDept.Color := $00DADADA;
      dbg_ManageDept.Color := clWindow;
      dbg_UseDept.ReadOnly := True;
      dbg_ManageDept.ReadOnly := False;

      dbg_UseDept.Options := dbg_UseDept.Options + [dgRowSelect];
      dbg_ManageDept.Options := dbg_ManageDept.Options - [dgRowSelect] + [dgEditing] + [dgAlwaysShowSelection] + [dgAlwaysShowEditor];
      dbg_ManageDept.ReadOnly := False;
      dbg_ManageDept.SelectedIndex := 0;
      //    dbg_ManageDept.Setfocus;
   end
   else
   begin
      dbg_UseDept.Color := clWindow;
      dbg_ManageDept.Color := $00DADADA;
      dbg_ManageDept.ReadOnly := True;
      dbg_UseDept.ReadOnly := False;
      dbg_UseDept.Options := dbg_UseDept.Options - [dgRowSelect] + [dgEditing] + [dgAlwaysShowSelection] + [dgAlwaysShowEditor];
      dbg_ManageDept.Options := dbg_ManageDept.Options + [dgRowSelect];
      dbg_UseDept.ReadOnly := False;
      dbg_UseDept.SelectedIndex := 0;
      //    dbg_UseDept.Setfocus;
   end;
end;

procedure TGC5100S6.CDSet2AfterOpen(DataSet: TDataSet);
begin
   bbt_Delete.Enabled := not (CDsetMedBud.Eof);
end;

procedure TGC5100S6.CDsetMedBudAfterOpen(DataSet: TDataSet);
begin
   bbt_Delete.Enabled := not (CDsetMedBud.Eof);
end;

procedure TGC5100S6.CDsetMedBudBeforeInsert(DataSet: TDataSet);
begin
   Abort;
end;

procedure TGC5100S6.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC5100S6.FormDestroy(Sender: TObject);
begin
   GC5100S6 := nil;
end;

end.
