unit GC5240T;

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
   Mask,
   DBCtrls,
   DBCGrids,
   Db,
   Variants,
   Buttons,
   ComCtrls,
   ExtCtrls,
   ADODB,
   Menus;

type
   TGC5240S = class(TForm)
      Panel1: TPanel;
      Label1: TLabel;
      Label2: TLabel;
      Panel3: TPanel;
      bbt_Exit: TBitBtn;
      DS1: TDataSource;
      DBCtrlGrid1: TDBCtrlGrid;
      Panel2: TPanel;
      Panel6: TPanel;
      Label9: TLabel;
      Label10: TLabel;
      bbt_Print1: TBitBtn;
      Label12: TLabel;
      dbed_bud_dte: TDBEdit;
      DBEdit1: TDBEdit;
      DBEdit11: TDBEdit;
      dbed_Bud_Reqno: TDBEdit;
      DBEdit14: TDBEdit;
      DBEdit6: TDBEdit;
      DBEdit12: TDBEdit;
      DBEdit2: TDBEdit;
      DBEdit13: TDBEdit;
      DBEdit9: TDBEdit;
      DBEdit8: TDBEdit;
      DBEdit10: TDBEdit;
      Panel11: TPanel;
      Label15: TLabel;
      Label16: TLabel;
      Panel12: TPanel;
      Label17: TLabel;
      Label18: TLabel;
      DBEdit3: TDBEdit;
      bbt_Print2: TBitBtn;
      Label14: TLabel;
      DBEdit7: TDBEdit;
      Label20: TLabel;
      Label21: TLabel;
      dtp_from: TDateTimePicker;
      dtp_to: TDateTimePicker;
      ed_Dept: TEdit;
      dblcombx_Dept: TDBLookupComboBox;
      ed_Acct: TEdit;
      dblcombx_Acct: TDBLookupComboBox;
      combx_Kbn: TComboBox;
      combx_RegDept: TComboBox;
      bbt_select: TBitBtn;
      BitBtn1: TBitBtn;
      BitBtn2: TBitBtn;
      CDSet1: TADOQuery;
      CDSet1LuACCT_CD: TStringField;
      CDSet1LuVENDOR_CD: TStringField;
      CDSet1caVENDOR: TStringField;
      CDSet1BUD_DTE: TStringField;
      CDSet1BUD_SEQ: TStringField;
      CDSet1FIS_YR: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1BUD_CD: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1FIS_MONTH: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1BUD_REQ_NO: TStringField;
      CDSet1ROWNO: TIntegerField;
      CDSet1AGRE_STEP: TStringField;
      CDSet1AGRENO: TStringField;
      CDSet1VENDOR: TStringField;
      CDSet1ESTI_MONY: TFloatField;
      CDSet1USED_MONY: TFloatField;
      CDSet1TITLE: TStringField;
      CDSet1OLD_EST1: TFloatField;
      CDSet1OLD_USED: TFloatField;
      CDSet1LuBUD_CD: TStringField;
      CDSet1LuAGRE_STEP: TStringField;
      CDSet1CaBUD_REQ_NO: TStringField;
      CDSet1REG_DEPT: TStringField;
      Panel5: TPanel;
      Label6: TLabel;
      Label7: TLabel;
      Panel8: TPanel;
      Label24: TLabel;
      Label25: TLabel;
      Panel9: TPanel;
      Label26: TLabel;
      Label27: TLabel;
      Panel7: TPanel;
      Label11: TLabel;
      Label13: TLabel;
      Panel10: TPanel;
      Label5: TLabel;
      Label8: TLabel;
      Panel13: TPanel;
      Label19: TLabel;
      Label28: TLabel;
      Panel4: TPanel;
      Label3: TLabel;
      Label4: TLabel;
      Panel14: TPanel;
      Label29: TLabel;
      Label30: TLabel;
      PopupMenu1: TPopupMenu;
      bbtnDateSelector: TBitBtn;
      cbx_AutoData: TCheckBox;
      procedure bbt_selectClick(Sender: TObject);
      procedure bbt_Print1Click(Sender: TObject);
      procedure ed_DeptChange(Sender: TObject);
      procedure dblcombx_DeptClick(Sender: TObject);
      procedure DBCtrlGrid1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1_1CalcFields(DataSet: TDataSet);
      procedure CDSet1_1AfterScroll(DataSet: TDataSet);
      procedure FormShow(Sender: TObject);
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure ed_AcctChange(Sender: TObject);
      procedure dblcombx_AcctClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_Print2Click(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure BitBtn2Click(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure bbtnDateSelectorClick(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC5240S: TGC5240S;

implementation

uses GCCommon,
   mUtils,
   GC5220T1,
   GC7DMT,
   GC5240T2,
   GC9003T1,
   GC9002T1,
   GC5101T,
   GC5000T
, DebugPrint, uLoggerConst, uLogger;

{$R *.DFM}

procedure TGC5240S.bbt_selectClick(Sender: TObject);
var
   step1, step2: string;
begin
   STEP1 := '3';                                  //예산합의분
   case combx_Kbn.ItemIndex of
      0: STEP2 := '3';                            //예산합의분
      1:
         begin
            STEP1 := '4';                         //예산합의취소
            STEP2 := '6';                         //회계반려
         end;
      2: STEP2 := '8';                            //지출완료
   end;

   try
      ShowWait(001);
      Application.ProcessMessages;

      CDSet1.Close;
      CDSet1.Filtered := False;
      CDSet1.Filter := '';

      with CDSet1.SQL do
      begin
         Clear;
         ADD('select a.BUD_DTE	                  BUD_DTE	  ,                                                                                           ');
         ADD('	      convert(char, a.BUD_SEQ)    BUD_SEQ   ,                                                                                           ');
         ADD('		    a.FIS_YR	                  FIS_YR	  ,                                                                                           ');
         ADD('		    a.HOSPI	                    HOSPI	  ,                                                                                             ');
         ADD(' 		  a.COST_UNT	                COST_UNT  ,                                                                                           ');
         ADD(' 		  a.BUD_CD	                  BUD_CD	  ,                                                                                           ');
         ADD(' 		  a.ACCT_CD	                  ACCT_CD	  ,                                                                                           ');
         ADD(' 		  convert(char, a.BUD_SEQNO)	BUD_SEQNO ,                                                                                           ');
         ADD(' 		  a.FIS_MONTH	                FIS_MONTH ,                                                                                           ');
         ADD(' 		  a.REGDTE	                  REGDTE	  ,                                                                                           ');
         ADD(' 		  a.BUD_REQ_NO	              BUD_REQ_NO,                                                                                           ');
         ADD(' 		  a.ROWNO                     ROWNO     ,                                                                                           ');
         ADD(' 		  a.AGRE_STEP	                AGRE_STEP ,                                                                                           ');
         ADD(' 		  convert(char, a.AGRENO)     AGRENO	  ,                                                                                           ');
         ADD(' 		  a.VENDOR	                  VENDOR    ,                                                                                           ');
         ADD('       isnull(sum(isnull(a.ESTI_MONY, 0)),0)	ESTI_MONY,                                                                                  ');
         ADD('       isnull(sum(isnull(a.USED_MONY, 0)),0)	USED_MONY,                                                                                  ');
         ADD('    	  TITLE = (case when count(a.ACCT_CD)=1 then max(a.TITLE) else (max(a.TITLE)+''외''+convert(char,(count(a.ACCT_CD)-1))+''건'') end),');
         ADD(' 	    a.BUD_DTE                   OLD_BUD_DTE  ,                                                                                        ');
         ADD(' 	    a.COST_UNT	                OLD_COST_UNT ,                                                                                        ');
         ADD(' 	    a.BUD_CD	                  OLD_BUD_CD   ,                                                                                        ');
         ADD(' 	    a.ACCT_CD	                  OLD_ACCT_CD  ,                                                                                        ');
         ADD('  	    isnull(sum(isnull(a.ESTI_MONY, 0)),0)  OLD_EST1,                                                                                  ');
         ADD('   	  isnull(sum(isnull(a.USED_MONY, 0)),0)  OLD_USED,                                                                                  ');
         ADD('   	  isnull(c.DEPT_NM,case when a.REG_USR = ''DBADM'' then ''※ 자동처리'' else a.REG_USR end)         REG_DEPT          ');
         ADD('	 from GCBGAGRT a, GAINSAMV b, CCDEPART c                                                                                                            ');
         ADD(' where a.BUD_DTE between ''' + DateToStr2(dtp_From.Date) + ''' and ''' + DateToStr2(dtp_To.Date) + '''                                           ');
         ADD('   and	a.COST_UNT like rtrim(''' + ed_Dept.Text + ''') + ''%''                                                                               ');
         ADD('   and a.BUD_CD   like ''%''                                                                                                             ');
         ADD('   and	(a.ACCT_CD in (SELECT A.ACCT_CD FROM GCCACCTT A,                                                                                  ');
         ADD('                             ( select ACCT1, ACCT2, ACCT3, ACCT4, ACCT5 from GCCACCTT_CON WHERE ACCT_CD = ''' + Trim(ed_Acct.Text) + ''') V  ');
         ADD('                                WHERE A.ACCT_CD IN (V.ACCT1, V.ACCT2, V.ACCT3, V.ACCT4, V.ACCT5)                                         ');
         ADD('                                  AND A.IN_ACCT_YN = ''Y'' ) OR                                                                          ');

         if Length(Trim(ed_Acct.Text)) = 0 then
         begin
            ADD(' a.ACCT_CD IN (  SELECT A.ACCT_CD                     ');
            ADD('                   FROM GCCACCTT_CON A, GCCACCTT B    ');
            ADD('                  WHERE A.ACCT_CD Like ''%''          ');
            ADD('                    AND A.ACCT_CD = B.ACCT_CD         ');
            ADD('                    AND B.IN_ACCT_YN = ''Y'' ) )      ');
         end
         else
         begin
            ADD(' a.ACCT_CD IN (  SELECT A.ACCT_CD                     ');
            ADD('                   FROM GCCACCTT_CON A, GCCACCTT B    ');
            ADD('                  WHERE A.ACCT_CD Like ''' + Trim(ed_Acct.Text) + '''+''%''');
            ADD('                    AND A.ACCT_CD = B.ACCT_CD         ');
            ADD('                    AND B.IN_ACCT_YN = ''Y'') )       ');
         end;

         ADD('	  and a.AGRE_STEP between ''' + step1 + ''' and ''' + step2 + '''                                                                               ');
         ADD('	  and convert(char, a.BUD_SEQ) like ''%''                                                                                               ');
         ADD('	  and b.DEPT_CD *= c.DEPT_CD                                                                             ');

         (* 예산합의 등록부서별로 조회처리 추가 *)
         case combx_RegDept.ItemIndex of
            1: ADD('	  and c.DEPT_CD = ' + QuotedStr(gsAC) + '                                                                            ');
            2: ADD('	  and c.DEPT_CD = ' + QuotedStr(gsPL) + '                                                                            ');
         end;

         // 자동심사건 포함처리
         if cbx_AutoData.Checked then
            ADD('	  and a.REG_USR  *= b.ID                                                                                                                ')
         else
         begin
            ADD('	  and a.REG_USR  *= b.ID                                                                        ');
            ADD('	  and a.REG_USR  <> ''DBADM''                                                                      ');
         end;

         ADD(' group by a.BUD_DTE, a.BUD_SEQ,                                                                                                          ');
         ADD('          a.FIS_YR , a.HOSPI  ,a.COST_UNT ,                                                             ');
         ADD('          a.BUD_CD , a.ACCT_CD   , a.BUD_SEQNO, a.FIS_MONTH,                                             ');
         ADD('          a.REGDTE , a.BUD_REQ_NO, a.ROWNO    ,                                                                                          ');
         ADD('          a.AGRE_STEP, a.AGRENO, a.VENDOR, c.DEPT_NM, a.REG_USR                                       ');
         ADD(' order by a.BUD_DTE, a.BUD_REQ_NO, a.ROWNO                                                                             	');

         SQLWriter(CDset1);
         LogWrite(TraceValue, 'TGC5240S', 'bbt_selectClick' + CRLF + SQLDebug(CDset1));
         try
            CDSet1.Open;
         except
            on e: exception do
            begin
               MessageDlgTimer('다음과 같은 이유로 합의내역 조회를 할 수 없습니다.' + #13 + e.Message);
            end;
         end;
      end;

      if not (CDSet1.Eof) then
      begin
         DBCtrlGrid1.PanelIndex := 0;
      end
      else
         MessageDlg('조회 자료가 없습니다', mtWarning, [mbOK], 0);

   finally
      HideWait;
   end;
end;

procedure TGC5240S.bbt_Print1Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC5101S), TGC5101S, GC5000S.GC5101);
   GC5101S.rdg_RepKbn.ItemIndex := 7;

   GC5101S.ed_Dept.Text := Self.ed_Dept.Text;
   GC5101S.ed_Acct.Text := Self.ed_Acct.Text;

   GC5101S.dtp_From.Date := Self.dtp_from.Date;
   GC5101S.dtp_To.Date := Self.dtp_To.Date;

   {
      ShowWait(005);                                 //출력할 자료를 조회중입니다.
      Application.ProcessMessages;

      GC5220S1 := TGC5220S1.Create(Application);
      with GC5220S1 do
      begin
         st_Budseqno := '1';

         pc_getBudSum(DateToStr2(dtp_From.Date), DateToStr2(dtp_To.Date),
            ed_Acct.Text, ed_Dept.Text, '', '3', '3', '', '');

         pc_gca_sel_GCBGAGRT2_Select(CDSet1, DateToStr2(dtp_From.Date), DateToStr2(dtp_To.Date), ed_Acct.Text,
            ed_Dept.Text, '', '3', '3', '', '');

         SQLWriter(CDSet1);

         //CDSet1.Open;
         HideWait;

         CDSet1.Filter := 'BUD_DTE <> '''' ';
         CDSet1.Filtered := True;
         if not (CDSet1.Eof) then
         begin
            BringToFront;
            HideWait;
            QuickRep1.Preview;
         end
         else
            MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0);
         Application.ProcessMessages;

         Free;
      end;
      GC5220S1 := nil;
     }
end;

procedure TGC5240S.ed_DeptChange(Sender: TObject);
begin
   dblcombx_Dept.KeyValue := ed_Dept.Text;
end;

procedure TGC5240S.dblcombx_DeptClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC5240S.DBCtrlGrid1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin

   if Key = VK_DOWN then
      CDSet1.Next
   else
      if Key = VK_UP then
      CDSet1.Prior
   else
      if Key = VK_RETURN then
   begin
      DBCtrlGrid1.DoKey(gkNull);
      Key := VK_TAB;
   end;

end;

procedure TGC5240S.CDSet1_1CalcFields(DataSet: TDataSet);
begin
   (* 채주는 입력된것 단, 거래처일경우는 거래처명 *)
   CDSet1.FieldByName('caVENDOR').AsString := CDSet1.FieldByName('VENDOR').AsString;
   if CDSet1.FieldByName('LuVENDOR_CD').AsString <> '' then
      CDSet1.FieldByName('caVENDOR').AsString := CDSet1.FieldByName('LuVENDOR_CD').AsString;

   if Length(CDSet1.FieldByName('BUD_REQ_NO').AsString) = 12 then
      CDSet1.FieldByName('BUD_REQ_NO').EditMask := '########-#-###;0;'
   else
      if Length(CDSet1.FieldByName('BUD_REQ_NO').AsString) = 15 then
      CDSet1.FieldByName('BUD_REQ_NO').EditMask := '#-#####-####-###;0;'
   else
      CDSet1.FieldByName('BUD_REQ_NO').EditMask := '';

   CDSet1.FieldByName('CaBUD_REQ_NO').AsString :=
      CDSet1.FieldByName('BUD_REQ_NO').DisplayText + '-' + CDSet1.FieldByName('ROWNO').AsString;

   //합의취소(합의금액0)은 font색깔 변경
   if CDSet1.FieldByName('ESTI_MONY').AsFloat = 0 then
   begin
      dbed_Bud_Reqno.Font.Color := clRed;
      CDSet1.FieldByName('CaBUD_REQ_NO').AsString :=
         CDSet1.FieldByName('CaBUD_REQ_NO').AsString + '(합의취소)';
   end
   else
      dbed_Bud_Reqno.Font.Color := clBlack;

end;

procedure TGC5240S.CDSet1_1AfterScroll(DataSet: TDataSet);
begin
   dbed_bud_dte.SetFocus;
end;

procedure TGC5240S.FormShow(Sender: TObject);
begin
   //CDSetAC에 대해 예산계정만  필터링을 실시해야 한다.
   GC7DMS.pc_CDSet_pro('118', GC7DMS.CDSet05);
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 예산구분
   GC7DMS.pc_CDSet_pro('111', GC7DMS.CDSet03);
   GC7DMS.pc_CDSet_pro('103', GC7DMS.CDSet04);

   GC7DMS.pc_CDSetAC_pro;                         // 계정코드 조회
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드 조회
   GC7DMS.pc_CDSET_ACBUD_pro;                     // 예산계정코드

   ed_Dept.Text := '';
   dtp_From.Date := StrToDate(gSysDate_1);
   dtp_To.Date := dtp_From.Date;
   combx_Kbn.ItemIndex := 0;                      //합의단계      (합의)
   combx_RegDept.ItemIndex := 0;                  //합의등록부서 (전체)

   ed_Dept.Enabled := ((gUserDept = gsPL) or (gUserID = gsAdmin));
   dblcombx_Dept.Enabled := ((gUserDept = gsPL) or (gUserID = gsAdmin));
end;

procedure TGC5240S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5240S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC5240S := nil;
end;

procedure TGC5240S.ed_AcctChange(Sender: TObject);
begin
   dblcombx_Acct.KeyValue := ed_Acct.Text;
end;

procedure TGC5240S.dblcombx_AcctClick(Sender: TObject);
begin
   ed_Acct.Text := dblcombx_Acct.KeyValue;
end;

procedure TGC5240S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5240S.bbt_Print2Click(Sender: TObject);
begin
   try
      ShowWait(005);                              //출력할 자료를 조회중입니다.
      Application.ProcessMessages;

      GC5240S2 := TGC5240S2.Create(Application);
      with GC5240S2 do
      begin
         with CDSet1 do
         begin
            Close;
            Sql.Clear;
            Sql.ADD('	select  a.BUD_DTE	   	   BUD_DTE,                                ');
            Sql.ADD('     		a.BUD_SEQ	   	   BUD_SEQ,	                               ');
            Sql.ADD('		      a.FIS_YR	   	   FIS_YR,	                               ');
            Sql.ADD(' 		    a.COST_UNT   	   COST_UNT,	                             ');
            Sql.ADD(' 		    d.DEPT_NM    	   COST_NM,                                ');
            Sql.ADD(' 		    a.BUD_CD	   	   BUD_CD,                                 ');
            Sql.ADD(' 		    a.ACCT_CD	   	   ACCT_CD,                                ');
            Sql.ADD(' 		    b.ACCT_NM    	   ACCT_NM,	 		                           ');
            Sql.ADD(' 		    a.BUD_REQ_NO 	   BUD_REQ_NO,                             ');
            Sql.ADD(' 		    a.ROWNO      	   ROWNO,	 		                             ');
            Sql.ADD(' 		    isnull(a.ESTI_MONY,0) ESTI_MONY,	                       ');
            Sql.ADD(' 		    a.AGRE_STEP	 	   AGRE_STEP,                              ');
            Sql.ADD(' 		    c.CODNAME    	   AGRE_STEPNM,                            ');
            Sql.ADD(' 		    isnull(a.USED_MONY,0) USED_MONY,                         ');
            Sql.ADD(' 		    a.CANCEL_DTE	   CANCEL_DTE,                             ');
            Sql.ADD(' 	      a.CANCEL_STEP	   CANCEL_STEP,                            ');
            Sql.ADD(' 	      CONVERT(VARCHAR(10), a.AGRENO)    AGRENO,                ');
            //        Sql.ADD(' 	      a.VENDOR         VENDOR                                  ');
            Sql.ADD(' 	      ISNULL(Z.DEPT_NM, a.VENDOR)  VENDOR                      ');
            Sql.ADD('	   from GCBGAGRT a, GCCACCTT b, CCCODEST c, CCDEPART d, CCDEPART Z           ');
            Sql.ADD('   where a.BUD_DTE  between ''' + DateToStr2(dtp_From.Date) + ''' and ''' + DateToStr2(dtp_To.Date) + '''');
            Sql.ADD('	    and	a.COST_UNT  like rtrim(''' + ed_Dept.Text + ''') + ''%''     ');
            Sql.ADD('	    and a.BUD_CD    like ''%''                                   ');
            Sql.ADD('	    and	a.ACCT_CD   like rtrim(''' + ed_Acct.Text + ''') + ''%''     ');
            Sql.ADD('     and a.AGRE_STEP in (''4'',''6'')                             ');
            Sql.ADD('	    and b.ACCT_CD     =  a.ACCT_CD                               ');
            Sql.ADD('	    and c.CODEGUBN    = ''103''                                  ');
            Sql.ADD('	    and c.CCD         = a.AGRE_STEP                              ');
            Sql.ADD('	    and d.DEPT_CD     = a.COST_UNT                               ');
            Sql.ADD('	    and Z.DEPT_CD     =* a.VENDOR                                ');
            Sql.ADD('   order by a.BUD_DTE, a.COST_UNT                                 ');

            SQLWriter(CDset1);

            Open;
            if RecordCount > 0 then
               QuickRep1.Preview
            else
            begin
               HideWait;
               MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0);
            end;
         end;
      end;

   finally
      HideWait;
      GC5240S2 := nil;
   end;
end;

procedure TGC5240S.BitBtn1Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9003S1.sDeptCd) > 0 then
      ed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;

end;

procedure TGC5240S.BitBtn2Click(Sender: TObject);
begin
   GCCommon.st_Gb := '1';
   GC9002S1 := TGC9002S1.Create(Application);
   GC9002S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9002S1.sAcctCd) > 0 then
      ed_Acct.Text := GC9002S1.sAcctCd;

   GC9002S1.Free;

end;

procedure TGC5240S.CDSet1CalcFields(DataSet: TDataSet);
begin
   (* 채주는 입력된것 단, 거래처일경우는 거래처명 *)
   CDSet1.FieldByName('caVENDOR').AsString := CDSet1.FieldByName('VENDOR').AsString;
   if CDSet1.FieldByName('LuVENDOR_CD').AsString <> '' then
      CDSet1.FieldByName('caVENDOR').AsString := CDSet1.FieldByName('LuVENDOR_CD').AsString;

   if Length(CDSet1.FieldByName('BUD_REQ_NO').AsString) = 12 then
      CDSet1.FieldByName('BUD_REQ_NO').EditMask := '########-#-###;0;'
   else
      if Length(CDSet1.FieldByName('BUD_REQ_NO').AsString) = 15 then
      CDSet1.FieldByName('BUD_REQ_NO').EditMask := '#-#####-####-#####;0;'
   else
      CDSet1.FieldByName('BUD_REQ_NO').EditMask := '';

   if CDSet1.FieldByName('BUD_REQ_NO').DisplayText <> '' then
      CDSet1.FieldByName('CaBUD_REQ_NO').AsString := CDSet1.FieldByName('BUD_REQ_NO').DisplayText + '-' + CDSet1.FieldByName('ROWNO').AsString;

   //합의취소(합의금액0)은 font색깔 변경
   if (CDSet1.FieldByName('ESTI_MONY').AsFloat = 0) and (CDSet1.FieldByName('USED_MONY').AsFloat = 0) then
   begin
      dbed_Bud_Reqno.Font.Color := clRed;
      CDSet1.FieldByName('CaBUD_REQ_NO').AsString := CDSet1.FieldByName('CaBUD_REQ_NO').AsString + '(합의취소)';
   end
   else
      dbed_Bud_Reqno.Font.Color := clBlack;
end;

procedure TGC5240S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_From, dtp_To);
end;

end.
