unit GC5220T4;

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
   StdCtrls,
   Buttons,
   Mask,
   DBCtrls,
   ComCtrls,
   ExtCtrls,
   DBCGrids,
   Db,
   Variants,
   Grids,
   DBGridEH,
   ADODB;

type
   TGC5220S4 = class(TForm)
      Panel1: TPanel;
      Label1: TLabel;
      Label7: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Panel2: TPanel;
      Label5: TLabel;
      dtp_BudDte: TDateTimePicker;
      Panel3: TPanel;
      bbt_Print1: TBitBtn;
      bbt_Exit: TBitBtn;
      Label4: TLabel;
      Label6: TLabel;
      Label8: TLabel;
      Panel4: TPanel;
      Label17: TLabel;
      Label25: TLabel;
      Label26: TLabel;
      Label16: TLabel;
      Label10: TLabel;
      Label11: TLabel;
      Label36: TLabel;
      sttxt_YrBud: TStaticText;
      sttxt_QBud: TStaticText;
      sttxt_YrEst1: TStaticText;
      sttxt_QEst1: TStaticText;
      sttxt_YrRslt: TStaticText;
      sttxt_QRslt: TStaticText;
      DS1: TDataSource;
      DS2: TDataSource;
      pn_data: TPanel;
      DBGridEH1: TDBGridEH;
      Panel5: TPanel;
      Panel6: TPanel;
      Panel7: TPanel;
      Panel8: TPanel;
      Panel9: TPanel;
      Panel10: TPanel;
      Panel11: TPanel;
      Panel12: TPanel;
      Panel13: TPanel;
      Panel14: TPanel;
      Panel15: TPanel;
      Panel16: TPanel;
      Panel17: TPanel;
      Panel18: TPanel;
      Panel19: TPanel;
      Panel20: TPanel;
      Panel21: TPanel;
      DBCtrlGrid1: TDBCtrlGrid;
      dtp_From: TDateTimePicker;
      dtp_To: TDateTimePicker;
      ed_Dept: TEdit;
      dblcombx_Dept: TDBLookupComboBox;
      ed_buy_cls: TEdit;
      ed_Dept_cd: TEdit;
      ed_YR: TEdit;
      ed_Seq: TEdit;
      bbt_Select1: TBitBtn;
      bbt_Select2: TBitBtn;
      CDSet1: TADOQuery;
      CDSet1LuCOST_UNT: TStringField;
      CDSet2: TADOQuery;
      CDSet2BUY_CLS: TStringField;
      CDSet2DEPT_CD: TStringField;
      CDSet2YR: TStringField;
      CDSet2FIS_DTE: TStringField;
      CDSet2TOT_MONY: TFloatField;
      CDSet2MTR_CNT: TIntegerField;
      CDSet2BUY_REQ_RSN: TStringField;
      CDSet2BUD_AGRE_NO: TStringField;
      CDSet2ACCT_CD: TStringField;
      CDSet2MAYB_PRC: TFloatField;
      CDSet2MONY: TFloatField;
      CDSet2REQ_DTE: TStringField;
      CDSet2CASE_UNT: TStringField;
      CDSet2REQ_QTY: TFloatField;
      CDSet2CONV_QTY: TFloatField;
      CDSet2ASSET_CLS: TStringField;
      CDSet2MTR_CD: TStringField;
      CDSet2MTR_SUBCD: TStringField;
      CDSet2MTR_NM_KOR: TStringField;
      CDSet2SZ: TStringField;
      CDSet2UNT: TStringField;
      CDSet2CMT: TStringField;
      CDSet2CaYR_BUD: TFloatField;
      CDSet2CaYR_ESTI: TFloatField;
      CDSet2CaYR_RSLT: TFloatField;
      CDSet2CaQ_BUD: TFloatField;
      CDSet2CaQ_ESTI: TFloatField;
      CDSet2CaQ_RSLT: TFloatField;
      CDSet2LuACCT_CD: TStringField;
      CDSet2CaRecNo: TIntegerField;
      CDSet1SEQ: TIntegerField;
      CDSet1BUY_CLS: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1YR: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1BUD_REQ_NO: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1BUD_AGRE_NO: TStringField;
      CDSet1BUD_AGRE_YN: TStringField;
      CDSet1BUY_REQ_RSN: TStringField;
      CDSet1ACPTNO: TStringField;
      CDSet1TOT_MONY: TFloatField;
      CDSet1AGRE_FLAG: TStringField;
      CDSet1BUD_DTE: TStringField;
      CDSet1VENDOR: TStringField;
      CDSet2SEQ: TIntegerField;
      BitBtn1: TBitBtn;
      DBEdit3: TDBEdit;
      DBEdit2: TDBEdit;
      DBEdit1: TDBEdit;
      DBEdit4: TDBEdit;
      DBEdit5: TDBEdit;
      DBEdit6: TDBEdit;
      DBEdit7: TDBEdit;
      DBEdit8: TDBEdit;
      DBEdit9: TDBEdit;
      DBEdit11: TDBEdit;
      DBEdit10: TDBEdit;
      DBEdit12: TDBEdit;
      DBEdit13: TDBEdit;
      DBEdit14: TDBEdit;
      DBEdit17: TDBEdit;
      DBEdit16: TDBEdit;
      DBEdit15: TDBEdit;
      bbtnDateSelector: TBitBtn;
      procedure bbt_Select1Click(Sender: TObject);
      procedure ed_DeptChange(Sender: TObject);
      procedure dblcombx_DeptClick(Sender: TObject);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure DBGridEH1DblClick(Sender: TObject);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure CDSet1AGRE_FLAGChange(Sender: TField);
      procedure CDSet2CalcFields(DataSet: TDataSet);
      procedure CDSet1BeforeInsert(DataSet: TDataSet);
      procedure FormShow(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure DBCtrlGrid1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_Print1Click(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
   private
      { Private declarations }
      fiSelTag: Integer;                          (* 합의내역조회인지, 미합의내역 조회인지 구분하는 Tag(합의내역=3, 미합의내역=2) *)

      procedure pc_Bud_Display;                   //상단에 예산배정내역 Display해줌
      function fc_Save_Setting: Boolean;
      function fc_BudcdSel_pro: string;
   public
      { Public declarations }
   end;

var
   GC5220S4: TGC5220S4;

implementation

uses GC7DMT,
   GCCommon,
   mUtils,
   GC5220T1,
   GC9003T1,
   GC5101T,
   GC5000T;

{$R *.DFM}

function TGC5220S4.fc_BudcdSel_pro: string;
var
   lQuery: TADOQuery;
begin

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   with CDSet1 do
   begin
      lQuery.Close;
      lQuery.SQL.Clear;
      lQuery.SQL.Add(' SELECT B.BUD_CD BUD_CD                                         ');
      lQuery.SQL.Add('   FROM GEBRDEST A,                                             ');
      lQuery.SQL.Add('        GCCACCTT B,                                             ');
      lQuery.SQL.Add('        GEMTCDIT C                                              ');
      lQuery.SQL.Add('  WHERE A.BUY_CLS = ''' + FieldByName('BUY_CLS').AsString + ''' ');
      lQuery.SQL.Add('    AND A.DEPT_CD = ''' + FieldByName('DEPT_CD').AsString + ''' ');
      lQuery.SQL.Add('    AND A.YR      = ''' + FieldByName('YR').AsString + ''' ');
      lQuery.SQL.Add('    AND A.SEQ     = ' + FieldByName('SEQ').AsString + '   ');
      lQuery.SQL.Add('    AND A.ACCT_CD = ''' + CDSet2.FieldByName('ACCT_CD').AsString + '''');
      lQuery.SQL.Add('    AND A.ACCT_CD   = B.ACCT_CD                                 ');
      lQuery.SQL.Add('    AND C.ASSET_CLS = A.ASSET_CLS                               ');
      lQuery.SQL.Add('    AND C.MTR_CD    = A.MTR_CD                                  ');
      lQuery.SQL.Add('    AND C.MTR_SUBCD = A.MTR_SUBCD                               ');
      lQuery.SQL.Add('    AND CASE ISNULL(A.BUD_ACCT_MP, '' '') WHEN '' '' THEN C.ACCT_CD ELSE A.BUD_ACCT_MP END = B.ACCT_CD  ');
      lQuery.Open;
      Result := lQuery.FieldByName('BUD_CD').AsString;
   end;
   lQuery.Close;
   lQuery.Destroy;
end;

function TGC5220S4.fc_Save_Setting: Boolean;
var
   lQuery: TADOQuery;
   llRc: Integer;
   st_Bud_AgrNo: string;
begin
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);

   try
      with CDSet1 do
      begin
         st_Bud_AgrNo := '';

         // 합의번호채번  (04-09-09 수정)
         if FieldByName('BUD_AGRE_YN').AsString = 'Y' then
         begin
            lQuery.Sql.Clear;
            lQuery.Sql.Add('SELECT ISNULL(MAX(AGRENO),0)+1 FROM GCBGAGRT');
            lQuery.sql.add(' WHERE BUD_DTE  = ''' + FieldByName('BUD_DTE').AsString + '''');
            lQuery.Open;
            if lQuery.RecordCount > 0 then
            begin
               st_Bud_AgrNo := FieldByName('BUD_DTE').AsString + Format('%4.4d', [lQuery.Fields[0].AsInteger]);
            end;
            lQuery.Close;
         end;

         // 구매요구
         lQuery.Sql.Clear;
         lQuery.sql.add(' UPDATE GEBRCMST ');
         lQuery.sql.add('   SET  BUD_AGRE_YN = ''' + FieldByName('BUD_AGRE_YN').AsString + '''');
         lQuery.sql.add('      , BUD_AGRE_NO = CASE ''' + FieldByName('BUD_AGRE_YN').AsString + ''' WHEN ''Y'' THEN ''' + st_Bud_AgrNo + ''' ELSE  NULL END');
         lQuery.sql.add('  WHERE BUY_CLS = ''' + FieldByName('BUY_CLS').AsString + '''');
         lQuery.sql.add('    AND DEPT_CD = ''' + FieldByName('DEPT_CD').AsString + '''');
         lQuery.sql.add('    AND YR      = ''' + FieldByName('YR').AsString + '''');
         lQuery.sql.add('    AND SEQ     = ' + FieldByName('SEQ').AsString);

         SQLWriter(lQuery);

         lQuery.ExecSQL;
      end;

   except
      on E: Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('구매요구 공통 자산 테이블 수정시 오류발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet1.EnableControls;
         Screen.Cursor := crDefault;
         Result := False;
         Exit;
      end;
   end;

   CDSet1.EnableControls;
   llRc := commit_work(lQuery);
   CDSet1.Close;
   CDSet1.Open;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
   Result := True;
end;

(*---------------------------------------------------------------*)
(* 함수명 : Bud_Display                                          *)
(* 개요   : 상단에 전체 조회조건에 대한 예산배정내역을 Display   *)
(*---------------------------------------------------------------*)

procedure TGC5220S4.pc_Bud_Display;
var
   lQuery: TADOQuery;
   llRc: Integer;
   st_budcd: string;
begin
   st_budcd := fc_BudcdSel_pro;                   //편성구분을 조회한다.

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   pc_Budget_Display(lQuery, Copy(DateToStr2(dtp_From.Date), 1, 4), ed_Dept.Text,
      '', st_budcd, Copy(DateToStr2(dtp_From.Date), 5, 2), Copy(DateToStr2(dtp_To.Date), 5, 2));
   lQuery.Open;
   with lQuery do
   begin
      if lQuery.RecordCount > 0 then
      begin
         sttxt_YrBud.Caption := FloatToStrF(lQuery.FieldByName('ALLO_MONY').AsFloat, ffCurrency, 15, 0); //연간예산배정액
         sttxt_QBud.Caption := FloatToStrF(lQuery.FieldByName('BASE_BUD').AsFloat, ffCurrency, 15, 0); //분기예산배정액
         sttxt_YrEst1.Caption := FloatToStrF(lQuery.FieldByName('ESTI_MONY').AsFloat, ffCurrency, 15, 0); //연간예산추산액
         sttxt_QEst1.Caption := FloatToStrF(lQuery.FieldByName('Q_ESTI_MONY').AsFloat, ffCurrency, 15, 0); //분기예산추산액
         sttxt_YrRslt.Caption := FloatToStrF(To_Number(sttxt_YrBud.Caption)
            - To_Number(sttxt_YrEst1.Caption), ffCurrency, 15, 0); //연간예산추산잔액
         sttxt_QRslt.Caption := FloatToStrF(To_Number(sttxt_QBud.Caption)
            - To_Number(sttxt_QEst1.Caption), ffCurrency, 15, 0); //분기예산추산잔액
      end;
   end;
   lQuery.Destroy;
end;

procedure TGC5220S4.bbt_Select1Click(Sender: TObject);
var
   st_FisYr, st_Budcls, st_Deptcd, st_Seq, st_ArgYn: string;
begin
     st_FisYr := Trim(ed_YR.Text + '%');
     st_Budcls := Trim(ed_Buy_cls.Text + '%');
     st_Deptcd := Trim(ed_Dept.Text + '%');
     st_Seq := Trim(ed_Seq.Text + '%');

     fiSelTag := TBitBtn(Sender).Tag;               (* 조회버튼을 무엇을 눌렀는지 Tag값 가짐*)

     ShowWait(001);
     Application.ProcessMessages;

     if fiSelTag = 2 then
        st_ArgYn := 'N'                             (* 미합의내역 조회*)
     else if fiSelTag = 3 then
          st_ArgYn := 'Y';                          (* 합의내역 조회  *)

     // 상세내역을 CLOSE한다.
     CDSet2.Close;

     with CDSet1 do begin
          Close;

          sql.Clear;
          sql.Add(' SELECT DISTINCT   ');
          sql.Add('          A.BUY_CLS                                                                           BUY_CLS    ,  ');
          sql.Add('          A.DEPT_CD                                                                           DEPT_CD    ,  ');
          sql.Add('          A.YR                                                                                YR         ,  ');
          sql.Add('          A.SEQ                                                                               SEQ        ,  ');
          sql.Add('          CASE ISNULL(A.BUD_AGRE_NO,'''') WHEN '''' THEN '''' ELSE ''3. 예산협의'' END        AGRE_FLAG  ,  ');
          sql.Add('          A.BUD_AGRE_YN                                                                       BUD_AGRE_YN,  ');
          sql.Add('          SUBSTRING(A.BUD_AGRE_NO, 1,8)                                                       BUD_DTE    ,  ');
          sql.Add('          A.DTE                                                                               FIS_DTE    ,  ');
          sql.Add('          A.BUY_CLS + ''-'' + A.DEPT_CD + ''-'' + A.YR + ''-'' + CONVERT(VARCHAR(5),A.SEQ)    BUD_REQ_NO ,  ');
          sql.Add('          A.BUY_REQ_RSN                                                                       BUY_REQ_RSN,  ');
          sql.Add('          CASE A.MTR_CNT WHEN  1 THEN B.ACCT_NM ELSE B.ACCT_NM + ''외 ''+ CONVERT(VARCHAR(5), A.MTR_CNT-1)+ ''건'' END  ACCT_NM    ,');
          // 금액 가져오는 부분 수정함 (04-10-13)
          sql.Add('          ISNULL(B.MONY,0)                                                                    TOT_MONY   ,  ');
          sql.Add('          A.BUD_AGRE_NO                                                                       BUD_AGRE_NO,  ');
          sql.Add('          A.ACPTNO                                                                            ACPTNO     ,  ');
          sql.Add('          ISNULL(C.VENDOR, D.DEPT_NM)                                                         VENDOR        ');
          sql.Add('    FROM GCBGAGRT C,                                                                                        ');
          sql.Add('         CCDEPART D,                                                                                        ');
          sql.Add('         GEBRCMST A,                                                                                        ');
          sql.Add('          ( SELECT C.BUY_CLS,                                                                               ');
          sql.Add('                   C.DEPT_CD,                                                                               ');
          sql.Add('                   C.YR,                                                                                    ');
          sql.Add('                   C.SEQ,                                                                                   ');
          sql.Add('                   MAX(B.ACCT_NM )        ACCT_NM,                                                          ');
          sql.Add('                   ISNULL(SUM(A.MONY),0)  MONY                                                              ');
          //    sql.Add('               FROM GEBRDEST A, GCCACCTT B, GEBRCMST C, GEMTCDIT D                                          ');
          sql.Add('               FROM GEBRDEST A, GCCACCTT B, GEBRCMST C                                                      ');
          sql.Add('              WHERE C.BUY_CLS   LIKE ''' + st_Budcls + '''                                                  ');
          sql.Add('                AND C.DEPT_CD   LIKE ''' + st_Deptcd + '''                                                  ');
          sql.Add('                AND C.YR        LIKE ''' + st_FisYr + '''                                                   ');
          sql.Add('                AND CONVERT(VARCHAR(10), C.SEQ) LIKE ''' + st_Seq + '''                                     ');
          sql.Add('                AND C.DTE BETWEEN ''' + DateToStr(dtp_From.Date) + '''  AND ''' + DateToStr(dtp_To.Date) + '''      ');
          sql.Add('                AND A.BUY_CLS = C.BUY_CLS                                                                   ');
          sql.Add('                AND A.DEPT_CD = C.DEPT_CD                                                                   ');
          sql.Add('                AND A.YR      = C.YR                                                                        ');
          sql.Add('                AND A.SEQ     = C.SEQ                                                                       ');
          sql.Add('                AND A.ACCT_CD = B.ACCT_CD                                                                   ');
          // 의료기기도 구매예산에서 처리한다. (2004-09-24)
          // sql.Add('                AND A.ACCT_CD != ''12350''                                                               ');
          
          // 단가계약데이터를 조회하기 위해서
          // 1: 일반계약건, 2: 단가계약건
          sql.Add('                AND C.BUY_REQ_CLS = ''1''                                                                       ');
          sql.Add('                AND B.BUD_CD <> ''3''                                                                       ');
          sql.Add('                AND B.BUD_YN  = ''Y''                                                                       ');
          {
              // 금액 가져오는 부분 수정함 (04-10-13)
              sql.Add('                AND D.ASSET_CLS  = A.ASSET_CLS                                                              ');
              sql.Add('                AND D.MTR_CD     = A.MTR_CD                                                                 ');
              sql.Add('                AND D.MTR_SUBCD  = A.MTR_SUBCD                                                              ');
              sql.Add('                AND D.BUY_REQ_YN = ''Y''                                                                    ');
          }
          sql.Add('           GROUP BY C.BUY_CLS, C.DEPT_CD, C.YR, C.SEQ     ) B                                               ');
          sql.Add('   WHERE A.DTE       BETWEEN ''' + DateToStr(dtp_From.Date) + '''  AND ''' + DateToStr(dtp_To.Date) + '''   ');
          sql.Add('     AND A.BUY_CLS   LIKE ''' + st_Budcls + '''                                                             ');
          sql.Add('     AND A.DEPT_CD   LIKE ''' + st_Deptcd + '''                                                             ');
          sql.Add('     AND A.YR        LIKE ''' + st_FisYr + '''                                                              ');
          sql.Add('     AND CONVERT(VARCHAR(10),A.SEQ)       LIKE ''' + st_Seq + '''                                           ');
          sql.Add('     AND CASE ISNULL(A.BUD_AGRE_YN, ''N'') WHEN ''N'' THEN ''N'' WHEN '' '' THEN ''N'' ELSE ''Y'' END LIKE  ''' + st_ArgYn + '''');
          sql.Add('     AND A.BUY_CLS     = B.BUY_CLS                                                                          ');
          sql.Add('     AND A.DEPT_CD     = B.DEPT_CD                                                                          ');
          sql.Add('     AND A.YR          = B.YR                                                                               ');
          sql.Add('     AND A.SEQ         = B.SEQ                                                                              ');
          sql.Add('     AND C.BUD_DTE     =* SUBSTRING(A.BUD_AGRE_NO, 1,8)                                                     ');
          sql.Add('     AND C.COST_UNT    =* A.DEPT_CD                                                                         ');
          sql.Add('     AND C.BUD_REQ_NO  =*(A.BUY_CLS +  (A.DEPT_CD + replicate('' '' ,5 - char_length(A.DEPT_CD)))  + A.YR + ');
          sql.Add('                         (replicate(''0'' ,5-LEN(CONVERT(VARCHAR(5),A.SEQ)))) + CONVERT(VARCHAR(5),A.SEQ))  ');
          sql.Add('     AND CONVERT(VARCHAR(5), C.AGRENO)      =* SUBSTRING(A.BUD_AGRE_NO, 9, 5)                               ');
          sql.Add('     AND D.DEPT_CD     =* A.DEPT_CD                                                                         ');
          sql.Add(' ORDER BY A.DTE                                                                                             ');
          
          SQLWriter(CDset1);
          
          open;
     end;

     (* 상단 조회조건에 대한 예산배정현황 Display *)
     if CDSet1.RecordCount > 0 then
        pc_Bud_Display;

     HideWait;

     if CDSet1.Eof then begin
        MessageDlg('조건에 해당하는 자료가 없습니다.', mtInformation, [mbOK], 0);
        ed_Dept.SetFocus;
     end

     else begin
          DetailEnabledChange(Self, pn_Data, True);
          DBGridEH1.SelectedIndex := 0;               (* 채주란으로 이동함 *)
          DBGridEH1.Color := clWindow;
          DBGridEH1.SetFocus;
     end;
end;

procedure TGC5220S4.ed_DeptChange(Sender: TObject);
begin
   dblcombx_Dept.KeyValue := ed_Dept.Text;
   ed_Dept_cd.Text := ed_Dept.Text;
end;

procedure TGC5220S4.dblcombx_DeptClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC5220S4.CDSet1AfterScroll(DataSet: TDataSet);
begin
   if CDSet1.IsEmpty then
      Exit;

   CDSet1.FieldByName('BUD_DTE').ReadOnly := (CDSet1.FieldByName('BUD_AGRE_NO').AsString <> '');
   CDSet1.FieldByName('VENDOR').ReadOnly := (CDSet1.FieldByName('BUD_AGRE_NO').AsString <> '');

   with CDSet2 do
   begin
      Close;
      sql.Clear;
      sql.Add('  SELECT A.BUY_CLS            BUY_CLS    ,   ');
      sql.Add(' 	       A.DEPT_CD            DEPT_CD    ,   ');
      sql.Add(' 	       A.YR                 YR         ,   ');
      sql.Add(' 	       A.SEQ                SEQ        ,   ');
      sql.Add(' 	       A.DTE                FIS_DTE    ,   ');
      sql.Add(' 	       A.TOT_MONY           TOT_MONY   ,   ');
      sql.Add(' 	       A.MTR_CNT            MTR_CNT    ,   ');
      sql.Add(' 	       A.BUY_REQ_RSN        BUY_REQ_RSN,   ');
      sql.Add(' 	       A.BUD_AGRE_NO        BUD_AGRE_NO,   ');
      sql.Add(' 	       C.ACCT_CD            ACCT_CD    ,   ');
      sql.Add(' 	       B.MAYB_PRC           MAYB_PRC   ,   ');
      sql.Add(' 	       B.MONY               MONY       ,   ');
      sql.Add(' 	       B.REQ_DTE            REQ_DTE    ,   ');
      sql.Add(' 	       B.CASE_UNT           CASE_UNT   ,   ');
      sql.Add(' 	       B.AUTH_QTY           REQ_QTY    ,   ');
      sql.Add(' 	       B.CONV_QTY           CONV_QTY   ,   ');
      sql.Add(' 	       C.ASSET_CLS          ASSET_CLS  ,   ');
      sql.Add(' 	       C.MTR_CD             MTR_CD     ,   ');
      sql.Add(' 	       C.MTR_SUBCD          MTR_SUBCD  ,   ');
      sql.Add('         C.MTR_NM_KOR         MTR_NM_KOR ,   ');
      sql.Add('         C.SZ                 SZ         ,   ');
      sql.Add(' 	       C.UNT                UNT        ,   ');
      sql.Add(' 	       C.CMT                CMT            ');
      sql.Add('    FROM GEBRCMST A, GEBRDEST B, GEMTCDIT C  ');
      sql.Add('   WHERE A.BUY_CLS = B.BUY_CLS               ');
      sql.Add('     AND A.DEPT_CD = B.DEPT_CD               ');
      sql.Add('     AND A.YR      = B.YR                    ');
      sql.Add('     AND A.SEQ     = B.SEQ                   ');
      sql.Add('     AND C.ASSET_CLS = B.ASSET_CLS           ');
      sql.Add('     AND C.MTR_CD    = B.MTR_CD              ');
      sql.Add('     AND C.MTR_SUBCD = B.MTR_SUBCD           ');
      sql.Add('     AND C.BUY_REQ_YN   = ''Y''              ');
      //     sql.Add('   AND C.ACCT_CD   != ''12350''            ');
      sql.Add('     AND A.BUY_CLS  = ''' + CDSet1.FieldByName('BUY_CLS').AsString + '''            ');
      sql.Add('     AND A.DEPT_CD  = ''' + CDSet1.FieldByName('DEPT_CD').AsString + '''            ');
      sql.Add('     AND A.YR       = ''' + CDSet1.FieldByName('YR').AsString + '''                 ');
      sql.Add('     AND CONVERT(VARCHAR(10),A.SEQ) = ''' + CDSet1.FieldByName('SEQ').AsString + '''');

      SQLWriter(CDset2);

      open;
   end;
end;

procedure TGC5220S4.DBGridEH1DblClick(Sender: TObject);
var
   wMsg: string;
begin
   if CDSet1.State = dsInActive then
      Exit;

   (* 합의일자란에 DblClick할경우만 작업함 *)
   if (DBGridEH1.SelectedIndex <> 1) then
      Exit;

   (* 예산합의된것은 합의일자 수정안함 *)
   if (CDSet1.FieldByName('BUD_AGRE_NO').AsString <> '') then
      Exit;

   // Message처리요구 이영숙선생님 (04-10-11)
   if MessageDlg(wMsg + '예산협의 작업을 하시겠습니까 ?', mtInformation, [mbOK, mbCancel], 0) = mrCancel then
   begin
      CDSet1.CancelUpdates;
      Exit;
   end;

   CDSet1.Tag := 1;
   if CDSet1.State = dsBrowse then
      CDSet1.Edit;
   CDSet1.FieldByName('BUD_DTE').AsString := DateToStr2(dtp_BudDte.Date);
   CDSet1.FieldByName('AGRE_FLAG').AsString := '3 예산협의';
end;

procedure TGC5220S4.CDSet1AfterClose(DataSet: TDataSet);
begin
   //배정액
   sttxt_YrBud.Caption := '';
   sttxt_QBud.Caption := '';
   //추산액
   sttxt_YrEst1.Caption := '';
   sttxt_QEst1.Caption := '';
   //예산잔액
   sttxt_YrRslt.Caption := '';
   sttxt_QRslt.Caption := '';
   DetailEnabledChange(Self, pn_Data, False);
   DBGridEH1.Color := $00DADADA;
end;

procedure TGC5220S4.CDSet1AGRE_FLAGChange(Sender: TField);
var
   rc: LongInt;
   wMsg: string;
begin
   if Sender.AsString = EmptyStr then
      Exit;
   (* 합의내역조회시 합의로 바꾸거나, 미합의내역에서 반려로 바꿀경우는 Exit *)
   if fiSelTag = StrToInt(Copy(Sender.AsString, 1, 1)) then
      Exit;

   if Sender.AsString = EmptyStr then
      Exit;

   if CDSet1.Tag <> 1 then
   begin

      // Message처리요구 이영숙선생님 (04-10-11)
      if (Copy(CDSet1.FieldByName('AGRE_FLAG').AsString, 1, 1) = '2') then
         wMsg := '예산반려'
      else
         wMsg := '예산협의';

      if MessageDlg(wMsg + ' 작업을 하시겠습니까 ?', mtInformation, [mbOK, mbCancel], 0) = mrCancel then
      begin
         CDSet1.CancelUpdates;
         Exit;
      end;

   end;

   // 구매요구접수번호가 있으면 예산반려를 할수 없다. (04-12-23)
   if ((Copy(CDSet1.FieldByName('AGRE_FLAG').AsString, 1, 1) = '2')) and (trim(CDSet1.FieldByName('ACPTNO').AsString) <> '') then
   begin
      MessageDlgTimer('구매요구서가 이미 접수처리되었습니다. ' + #13 + '예산반려작업을 하실 수 없습니다.');
      CDSet1.CancelUpdates;
      Exit;
   end;

   CDSet1.Tag := 0;

   try
      CDSet1.AfterScroll := nil;

      if CDSet1.State = dsBrowse then
         CDSet1.Edit;

      CDSet1.DisableControls;
      CDSet1.FieldByName('BUD_DTE').ReadOnly := False;

      if Copy(Sender.AsString, 1, 1) = '2' then   (* 예산반려 *)
      begin
         CDSet1.FieldByName('BUD_DTE').AsString := '';
         CDSet1.FieldByName('BUD_AGRE_YN').AsString := 'N';
      end
      else
         if Copy(Sender.AsString, 1, 1) = '3' then (* 예산합의 *)
      begin

         if CDSet1.FieldByName('BUD_DTE').AsString = EmptyStr then
         begin
            CDSet1.FieldByName('BUD_DTE').AsString := DateToStr2(dtp_BudDte.Date);
         end;

         CDSet1.FieldByName('BUD_AGRE_YN').AsString := 'Y';
      end;
      CDSet1.Post;
      CDSet1.AfterScroll := CDSet1AfterScroll;
      CDSet1.EnableControls;

      if fc_Save_Setting = True then
      begin
         if fiSelTag = 3 then
            bbt_Select1Click(bbt_Select2)         //합의내역으로 재조회
         else
            if fiSelTag = 2 then
            bbt_Select1Click(bbt_Select1);        //미합의내역으로 재조회
      end
      else
      begin
         DBGridEH1.SelectedIndex := 0;            (*채주란으로 이동 *)
         Exit;
      end;

   finally
   end;
end;

procedure TGC5220S4.CDSet2CalcFields(DataSet: TDataSet);
var
   lQuery: TADOQuery;
   YR_BUD, YR_ESTI, YR_RSLT, Q_BUD, Q_ESTI, Q_RSLT: Double;
begin
   YR_BUD := 0;
   YR_ESTI := 0;
   YR_RSLT := 0;
   Q_BUD := 0;
   Q_ESTI := 0;
   Q_RSLT := 0;

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;

   // 예산현황조회
   pc_Budget_Display(lQuery, Copy(DateToStr2(dtp_From.Date), 1, 4),
      CDSet2.FieldByName('DEPT_CD').AsString,
      CDSet2.FieldByName('ACCT_CD').AsString,
      '2',
      Copy(DateToStr2(dtp_From.Date), 5, 2),
      Copy(DateToStr2(dtp_To.Date), 5, 2));

   SQLWriter(lQuery, True);

   lQuery.Open;

   if lQuery.RecordCount > 0 then
   begin
      YR_BUD := lQuery.FieldByName('ALLO_MONY').AsFloat; //연간예산배정액
      YR_ESTI := lQuery.FieldByName('ESTI_MONY').AsFloat; //분기예산배정액
      YR_RSLT := YR_BUD - YR_ESTI;                //연간예산 추산잔액
      Q_BUD := lQuery.FieldByName('BASE_BUD').AsFloat; //연간예산추산액
      Q_ESTI := lQuery.FieldByName('Q_ESTI_MONY').AsFloat; //연간예산추산액
      Q_RSLT := Q_BUD - Q_ESTI;                   //분기예산 추산잔액
   end;

   with CDSet2 do
   begin
      if CDSet2.RecNo < 0 then
         FieldByName('CaRecNo').AsInteger := 1
      else
         FieldByName('CaRecNo').AsInteger := CDSet2.RecNo;

      FieldByName('CaYR_BUD').AsFloat := YR_BUD;
      FieldByName('CaYR_ESTI').AsFloat := YR_ESTI;
      FieldByName('CaYR_RSLT').AsFloat := YR_RSLT;
      FieldByName('CaQ_BUD').AsFloat := Q_BUD;
      FieldByName('CaQ_ESTI').AsFloat := Q_ESTI;
      FieldByName('CaQ_RSLT').AsFloat := Q_RSLT;
   end;
end;

procedure TGC5220S4.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   Abort;
end;

procedure TGC5220S4.FormShow(Sender: TObject);
begin
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 예산구분
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드 조회
   GC7DMS.pc_CDSET_ACBUD_pro;                     // 예산계정코드 조회

   ed_Dept.Text := '';
   dtp_From.Date := StrToDate(gSysDate_1);
   dtp_To.Date := dtp_From.Date;
   dtp_BudDte.Date := dtp_From.Date;
   // Default설정
   ed_Buy_cls.Text := 'K';
   bbt_Select1.Tag := 2;
   bbt_Select2.Tag := 3;
   // 미합의인지, 합의내역인지 구분하는 Tag값 Default = 0
   fiSelTag := 0;
end;

procedure TGC5220S4.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC5220S4 := nil;
end;

procedure TGC5220S4.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5220S4.DBCtrlGrid1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_DOWN then
      CDSet2.Next
   else
      if Key = VK_UP then
      CDSet2.Prior;
end;

procedure TGC5220S4.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5220S4.bbt_Print1Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC5101S), TGC5101S, GC5000S.GC5101);
   GC5101S.rdg_RepKbn.ItemIndex := 7;

   GC5101S.ed_Dept.Text := Self.ed_Dept.Text;
   GC5101S.ed_Acct.Text := EmptyStr;

   GC5101S.dtp_From.Date := Self.dtp_from.Date;
   GC5101S.dtp_To.Date := Self.dtp_To.Date;
   {
     ShowWait(005); //출력할 자료를 조회중입니다.
     Application.ProcessMessages;

     GC5220S1 := TGC5220S1.Create(Application);
     with GC5220S1 do begin
       qrme_term.Lines.Clear;
       qrme_term.Lines.Text := DateToStr(dtp_From.Date) + '~' + DateToStr(dtp_To.Date);

       pc_gca_sel_GCBGAGRT2_Select(CDSet1, DateToStr2(dtp_From.Date), DateToStr2(dtp_To.Date), '',
         ed_Dept.Text, '', '3', '3', '', 'K');

       SQLWriter(CDset1);

       CDSet1.Open;

       // 조건추가 (04-12-15)
       CDSet1.Filtered := False;
       CDSet1.Filter := ' BUD_DTE > ''''';
       CDSet1.Filtered := True;

       HideWait;

       if not (CDSet1.Eof) then begin
         BringToFront;
         HideWait;
         QuickRep1.Preview;
       end
       else MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0);
       Application.ProcessMessages;
       Free;
     end;
     GC5220S1 := nil;
   }
end;

procedure TGC5220S4.BitBtn1Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   if Length(GC9003S1.sDeptCd) > 0 then
      ed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
end;

procedure TGC5220S4.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_From, dtp_To);
end;

end.
