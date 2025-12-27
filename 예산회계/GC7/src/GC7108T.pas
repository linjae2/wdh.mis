//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7108S - 고정자산년도이월작업)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7108T;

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
   ExtCtrls,
   Buttons,
   DBCtrls,
   ComCtrls,
   Gauges,
   Grids,
   DBGrids,
   Variants,
   Db,
   ADODB;

type
   TGC7108S = class(TForm)
      Panel1 : TPanel;
      Label2 : TLabel;
      Label3 : TLabel;
      Label5 : TLabel;
      ed_year_f : TEdit;
      UpDown2 : TUpDown;
      DBLCBoxCUFA : TDBLookupComboBox;
      rg1 : TRadioGroup;
      Panel3 : TPanel;
      Label1 : TLabel;
      Label4 : TLabel;
      cbo_acct_f : TComboBox;
      cbo_acct_t : TComboBox;
      Panel4 : TPanel;
      Label6 : TLabel;
      ed_mgtno : TEdit;
      ed_seqno : TEdit;
      ed_year_t : TEdit;
      UpDown1 : TUpDown;
      Label7 : TLabel;
      CDSET1 : TADOQuery;
      CDSET1MGTNO_YR : TStringField;
      CDSET1SEQNO_YR : TIntegerField;
      CDSET1CHK_YR : TStringField;
      CDSET2 : TADOQuery;
      CDSET2MGTNO1 : TStringField;
      CDSET2SEQNO1 : TIntegerField;
      CDSET2FIS_YR1 : TStringField;
      CDSET2DPRCSUM1 : TFloatField;
      CDSET2END_YR1 : TStringField;
      CDSET2CHK_YR : TStringField;
      CDSET2YN : TStringField;
      CDSET0 : TADOQuery;
      CDSET0MGTNO1 : TStringField;
      CDSET0SEQNO1 : TIntegerField;
      CDSET0FIS_YR1 : TStringField;
      CDSET0DPRCSUM1 : TBCDField;
      CDSET0END_YR1 : TStringField;
      Panel2 : TPanel;
      Gauge1 : TGauge;
      Panel5 : TPanel;
      BitBtn2 : TBitBtn;
      BitBtn3 : TBitBtn;
      DataSource1 : TDataSource;
      DataSource2 : TDataSource;
      DataSource3 : TDataSource;
      SpeedButton1 : TSpeedButton;
      pn_help : TPanel;
      Splitter1 : TSplitter;
      Splitter2 : TSplitter;
      DBGrid1 : TDBGrid;
      DBGrid2 : TDBGrid;
      DBGrid3 : TDBGrid;
      procedure BitBtn3Click(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtn2Click(Sender : TObject);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure cbo_acct_fChange(Sender : TObject);
      procedure rg1Click(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure SpeedButton1Click(Sender : TObject);
      procedure FormCloseQuery(Sender : TObject; var CanClose : Boolean);
   private
      procedure pc_cal_nextyear;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7108S : TGC7108S;

implementation

uses GC7DMT,
   mUtils,
   GCCommon;

{$R *.DFM}

procedure TGC7108S.FormShow(Sender : TObject);
begin
   ed_year_f.Text := IntToStr(StrToInt(syy) - 1);
   ed_year_t.Text := syy;
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   DBLCBoxCUFAClick(Sender);

end;

procedure TGC7108S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

//------------------------------------------------------------------------------

procedure TGC7108S.pc_cal_nextyear;
var
   lQuery, lQuery1, lQuery2 : TADOQuery;
   llRc, iPrscnt : Integer;
begin
   with CDSet2 do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT                            ');
      Sql.Add('        A.MGTNO         MGTNO1,   ');
      Sql.Add('        A.SEQNO         SEQNO1,   ');
      Sql.Add('        C.FIS_YR        FIS_YR1,  ');
      Sql.Add('        ISNULL(C.PRE_DPRC_SUM, 0) + ISNULL(C.DPRC01, 0) + ISNULL(C.DPRC02, 0) + ISNULL(C.DPRC03, 0) + ISNULL(C.DPRC04, 0)       ');
      Sql.Add('                             + ISNULL(C.DPRC05, 0) + ISNULL(C.DPRC06, 0) + ISNULL(C.DPRC07, 0) + ISNULL(C.DPRC08, 0)            ');
      Sql.Add('                             + ISNULL(C.DPRC09, 0) + ISNULL(C.DPRC10, 0) + ISNULL(C.DPRC11, 0) + ISNULL(C.DPRC12, 0)  DPRCSUM1, ');
      Sql.Add('        C.END_YR        END_YR1,                                                                                                ');
      Sql.Add('        CASE ISNULL(C.PRE_DPRC_SUM, 0) + ISNULL(C.DPRC01, 0) + ISNULL(C.DPRC02, 0) + ISNULL(C.DPRC03, 0) + ISNULL(C.DPRC04, 0)  ');
      Sql.Add('                             + ISNULL(C.DPRC05, 0) + ISNULL(C.DPRC06, 0) + ISNULL(C.DPRC07, 0) + ISNULL(C.DPRC08, 0)            ');
      Sql.Add('                             + ISNULL(C.DPRC09, 0) + ISNULL(C.DPRC10, 0) + ISNULL(C.DPRC11, 0) + ISNULL(C.DPRC12, 0)            ');
      Sql.Add('        WHEN CEILING(A.ACQ_PRC * 0.9)                                                                                           ');
      Sql.Add('        THEN ''' + ed_year_f.Text + ''' ELSE  ''0000'' END CHK_YR,                                                                              ');
      Sql.Add('        CASE SIGN(DATEDIFF(DD, CONVERT(DATE, ''19950101''), CONVERT(DATE,  A.ACQ_DTE)))                                         ');
      Sql.Add('        WHEN -1 THEN ''Y'' ELSE ''N'' END YN                                                                                    ');
      Sql.Add('        FROM GCFXASDT A, GCFXASTT B, GCFADYDT C                                                                                 ');
      Sql.Add('  WHERE                                                                                                                         ');
      Sql.Add('        A.MGTNO = B.MGTNO                                                                                                       ');
      Sql.Add('    AND A.MGTNO = C.MGTNO                                                                                                       ');
      Sql.Add('    AND A.SEQNO = C.SEQNO                                                                                                       ');
      Sql.Add('    AND A.MGTNO = ''' + ed_mgtno.Text + '''                                                                                     ');

      if Trim(ed_seqno.Text) <> '0' then
         Sql.Add('    AND A.SEQNO = CONVERT(INTEGER, ''' + ed_seqno.Text + ''')                                                                   ');

      Sql.Add('    AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + ed_year_f.Text + '''||''1231'')                                               ');
      Sql.Add('    AND B.ACCT_CD IN (SELECT ACCT_CD                                                                                            ');
      Sql.Add('                            FROM GCFXMGDT                                                                                       ');
      Sql.Add('                           WHERE COST_UNT = ''' + VarToStr(DBLCBoxCUFA.KeyValue) + ''')                                         ');
      Sql.Add('    AND C.FIS_YR = ''' + ed_year_f.Text + '''                                                                                   ');

      sqlwriter(CDSet2);

      open;
   end;
   //  CDSet2.Active := False;
   //  EP2.SelectRPC.Params.ParamByName('I_MGTNO').Value     := ed_mgtno.Text;
   //  EP2.SelectRPC.Params.ParamByName('I_SEQNO').Value     := strtoint(ed_seqno.Text);
   //  EP2.SelectRPC.Params.ParamByName('I_FIS_YR').Value    := ed_year_f.Text;
   //  EP2.SelectRPC.Params.ParamByName('I_COST_UNT').Value  := DBLCBoxCUFA.KeyValue;
   //  CDSet2.Active  := True;

   if CDSet2.RecordCount < 1 then
   begin
      Screen.Cursor := crDefault;
      MessageDlgTimer('자료가 없습니다.');
      Exit;
   end;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   //---------------------------------------------------------------------------
   try
      with CDSet2 do
      begin
         if State in [dsEdit, dsInsert] then
            Post;
         DisableControls;
         First;
         Gauge1.Minvalue := 1;
         Gauge1.Maxvalue := Recordcount;
         while not EOF do
         begin
            lQuery.Sql.Clear;
            lQuery.Sql.Add(' ');
            lQuery.Sql.Add(' SELECT MGTNO  MGTNO2  ');
            lQuery.Sql.Add('   FROM GCFADYDT        ');
            lQuery.Sql.Add('  WHERE MGTNO  = ''' + FieldByName('MGTNO1').AsString + '''');
            lQuery.Sql.Add('    AND SEQNO  = ' + FieldByName('SEQNO1').AsString + '');
            lQuery.Sql.Add('    AND FIS_YR = ''' + ed_year_t.Text + '''');
            lQuery.Open;
            if lQuery.RecordCount > 0 then
            begin
               lQuery.Sql.Clear;
               lQuery.Sql.Add('    UPDATE GCFADYDT  ');
               lQuery.Sql.Add('       SET           ');
               lQuery.Sql.Add('          PRE_DPRC_SUM = ' + FieldByName('DPRCSUM1').AsString + ', ');
               lQuery.Sql.Add('          DPRC01       = 0, ');
               lQuery.Sql.Add('          DPRC02       = 0, ');
               lQuery.Sql.Add('          DPRC03       = 0, ');
               lQuery.Sql.Add('          DPRC04       = 0, ');
               lQuery.Sql.Add('          DPRC05       = 0, ');
               lQuery.Sql.Add('          DPRC06       = 0, ');
               lQuery.Sql.Add('          DPRC07       = 0, ');
               lQuery.Sql.Add('          DPRC08       = 0, ');
               lQuery.Sql.Add('          DPRC09       = 0, ');
               lQuery.Sql.Add('          DPRC10       = 0, ');
               lQuery.Sql.Add('          DPRC11       = 0, ');
               lQuery.Sql.Add('          DPRC12       = 0, ');
               if (FieldbyName('END_YR1').AsString = '0000') and (FieldbyName('YN').AsString = 'Y') then
                  lQuery.Sql.Add(' 		   END_YR       = ''' + FieldByName('CHK_YR').AsString + ''', ')
               else
                  lQuery.Sql.Add(' 		   END_YR       = ''' + FieldByName('END_YR1').AsString + ''', ');
               lQuery.Sql.Add('          UPDT_DTE     = ''' + FormatDateTime('yyyymmdd', Date) + ''', ');
               lQuery.Sql.Add('          UPDTPS       = ''' + gUserId + ''', ');
               lQuery.Sql.Add('          UP_YD        = ''' + ed_year_t.Text + '''');
               lQuery.Sql.Add('    WHERE MGTNO 	   =   ''' + FieldByName('MGTNO1').AsString + '''');
               lQuery.Sql.Add('      AND SEQNO     =   ' + FieldByName('SEQNO1').AsString + '');
               lQuery.Sql.Add('      AND FIS_YR    =   ''' + ed_year_t.Text + '''');
               lQuery.ExecSQL;
            end
            else
            begin
               lQuery.Sql.Clear;
               lQuery.Sql.Add(' INSERT INTO GCFADYDT  ');
               lQuery.Sql.Add('     (            ');
               lQuery.Sql.Add('       MGTNO,     ');
               lQuery.Sql.Add('       SEQNO,     ');
               lQuery.Sql.Add('       FIS_YR,     ');
               lQuery.Sql.Add('       ROWNO,      ');
               lQuery.Sql.Add('       PRE_DPRC_SUM,  ');
               lQuery.Sql.Add('       DPRC01, ');
               lQuery.Sql.Add('       DPRC02, ');
               lQuery.Sql.Add('       DPRC03,  ');
               lQuery.Sql.Add('       DPRC04,  ');
               lQuery.Sql.Add('       DPRC05,  ');
               lQuery.Sql.Add('       DPRC06,  ');
               lQuery.Sql.Add('       DPRC07,  ');
               lQuery.Sql.Add('       DPRC08,  ');
               lQuery.Sql.Add('       DPRC09,  ');
               lQuery.Sql.Add('       DPRC10,  ');
               lQuery.Sql.Add('       DPRC11,  ');
               lQuery.Sql.Add('       DPRC12,  ');
               lQuery.Sql.Add('       END_YR,   ');
               lQuery.Sql.Add('       UPDT_DTE, ');
               lQuery.Sql.Add('       UPDTPS,  ');
               lQuery.Sql.Add('       UP_YD    ');
               lQuery.Sql.Add('     )   ');
               lQuery.Sql.Add('  VALUES (  ');
               lQuery.Sql.Add('       ''' + FieldByName('MGTNO1').AsString + ''', ');
               lQuery.Sql.Add(' 		  ' + FieldByName('SEQNO1').AsString + ', ');
               lQuery.Sql.Add(' 	   	''' + ed_year_t.Text + ''', ');
               lQuery.Sql.Add(' 	   	0, ');
               lQuery.Sql.Add(' 	   	' + FieldByName('DPRCSUM1').AsString + ', ');
               lQuery.Sql.Add(' 	   	0, ');
               lQuery.Sql.Add(' 	   	0, ');
               lQuery.Sql.Add(' 	   	0, ');
               lQuery.Sql.Add(' 	   	0, ');
               lQuery.Sql.Add(' 	   	0, ');
               lQuery.Sql.Add(' 	   	0, ');
               lQuery.Sql.Add(' 		  0, ');
               lQuery.Sql.Add(' 		  0, ');
               lQuery.Sql.Add(' 		  0, ');
               lQuery.Sql.Add(' 		  0, ');
               lQuery.Sql.Add(' 		  0, ');
               lQuery.Sql.Add(' 		  0, ');
               if (FieldbyName('END_YR1').AsString = '0000') and (FieldbyName('YN').AsString = 'Y') then
                  lQuery.Sql.Add(' 		  ''' + FieldByName('CHK_YR').AsString + ''', ')
               else
                  lQuery.Sql.Add(' 		  ''' + FieldByName('END_YR1').AsString + ''', ');
               lQuery.Sql.Add(' 		  ''' + FormatDateTime('yyyymmdd', Date) + ''', ');
               lQuery.Sql.Add('       ''' + gUserId + ''', ');
               lQuery.Sql.Add('       ''' + ed_year_t.Text + '''');
               lQuery.Sql.Add(' 	  )   ');
               lQuery.ExecSQL;
            end;
            next;
            iPrscnt := iPrscnt + 1;
            Gauge1.Progress := iPrscnt;
         end;
      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet2.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSet1.EnableControls;
   llRc := commit_work(lQuery);
   CDSet2.Close;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
end;

procedure TGC7108S.BitBtn3Click(Sender : TObject);
var
   lQuery, lQuery1, lQuery2 : TADOQuery;
   llRc, iPrscnt : Integer;
begin

   if ed_year_t.Text <= ed_year_f.Text then
   begin
      ShowMessage('년도이월 대상년도가 시작년도보다 작거나 같습니다.');
      ed_year_t.Text := intTostr(UpDown2.Position + 1);
      ed_year_t.SetFocus;
      exit;
   end;

   if MessageDlg(ed_year_t.Text + '년도 감가상각 자료가 모두 삭제 됩니다.' + #13
      + '년도 이월작업을 계속하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
      Exit;

   if rg1.Itemindex = 1 then
   begin
      Screen.Cursor := crHourGlass;
      pc_cal_nextyear;
      Exit;
   end;

   Panel1.Enabled := False;

   try

      Screen.Cursor := crHourGlass;
      with CDSet1 do
      begin
         sql.Clear;
         sql.Add(' SELECT                             ');
         sql.Add('        A.MGTNO         MGTNO_YR,   ');
         sql.Add('        A.SEQNO         SEQNO_YR,   ');
         sql.Add('        CASE DATEDIFF(DD, CONVERT(DATE, ''19941231''), CONVERT(DATE,  A.ACQ_DTE)) ');
         sql.Add('        WHEN  1                                                                 ');
         sql.Add('        THEN ''0000''                                                             ');
         //sql.Add(' 	      ELSE  CASE C.PRE_DPRC_SUM + C.DPRC01 + C.DPRC02 + C.DPRC03 +           ');
         //sql.Add(' 	                 C.DPRC04       + C.DPRC05 + C.DPRC06 + C.DPRC07 +           ');
         //sql.Add(' 	                 C.DPRC08       + C.DPRC09 + C.DPRC10 + C.DPRC11 +           ');
         //sql.Add(' 	                 C.DPRC12                                                    ');
         //sql.Add(' 	            WHEN CEILING(A.ACQ_PRC * 0.9)                                    ');
         //sql.Add(' 	            THEN ''' + ed_year_f.Text + '''                                  ');
         //sql.Add(' 	            ELSE ''0000''                                                   ');
         //sql.Add('              END                                                               ');
         sql.Add('        END  CHK_YR                                                             ');
         sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C                                      ');
         sql.Add('  WHERE                                                                         ');
         sql.Add('        A.MGTNO = B.MGTNO                                                       ');
         sql.Add('    AND A.MGTNO = C.MGTNO                                                       ');
         sql.Add('    AND A.SEQNO = C.SEQNO                                                       ');

         if Length(cbo_acct_f.Text) > 0 then
            sql.Add('    AND B.ACCT_CD BETWEEN ISNULL(rtrim(''' + cbo_acct_f.Text + '''), B.ACCT_CD) AND ISNULL(rtrim(''' + cbo_acct_t.Text + '''), B.ACCT_CD) ');

         sql.Add('    AND C.END_YR = ''0000''                                                                     ');
         sql.Add('    AND (ISNULL(A.DEAL_DTE, '' '') = '' '' OR A.DEAL_DTE > ''' + ed_year_f.Text + '''  ||''1231'')             ');
         sql.Add('    AND B.ACCT_CD IN (SELECT ACCT_CD                                                            ');
         sql.Add('                           FROM  GCFXMGDT                                                       ');
         sql.Add('                           WHERE COST_UNT = ''' + VarToStr(DBLCBoxCUFA.KeyValue) + ''')         ');
         sql.Add('    AND C.FIS_YR = ''' + ed_year_f.Text + '''                                                   ');

         sqlwriter(CDSet1);

         open;
      end;
      //  CDSet1.Active := False;
      //  EP1.SelectRPC.Params.ParamByName('I_ACCT_CD_F').Value   := cbo_acct_f.Text;
      //  EP1.SelectRPC.Params.ParamByName('I_ACCT_CD_T').Value   := cbo_acct_t.Text;
      //  EP1.SelectRPC.Params.ParamByName('I_FIS_YR').Value      := ed_year_f.Text;
      //  EP1.SelectRPC.Params.ParamByName('I_COST_UNT').Value    := DBLCBoxCUFA.KeyValue;
      //  CDSet1.Active := True;
      //  CDSet1.Filtered := False;
      //  CDSet1.Filter   := 'CHK_YR <> ''0000''';
      //  CDSet1.Filtered := True;

      if CDSet1.RecordCount < 1 then
      begin
         Screen.Cursor := crDefault;
         MessageDlgTimer('자료가 없습니다.');
         exit;
      end;
      lQuery := TADOQuery.Create(Application);
      lQuery.Connection := GC7DMS.ADOConnection1;
      llRc := begin_work(lQuery);
      //---------------------------------------------------------------------------
      try
         { with CDSet1 do begin - 반복처리 할필요없음 - 강대인 2005.01.21
             if State in [dsEdit, dsInsert] then Post;
             DisableControls ;
             First;
             iPrscnt := 1;
             Gauge1.Minvalue := 1;
             Gauge1.Maxvalue := Recordcount;
             While Not EOF do begin}

         CDSET0.SQL.Clear;
         CDSET0.sql.Add(' SELECT                         ');
         CDSET0.sql.Add('        A.MGTNO         MGTNO1, ');
         CDSET0.sql.Add('        A.SEQNO         SEQNO1, ');
         CDSET0.sql.Add('        C.FIS_YR        FIS_YR1,');
         CDSET0.sql.Add('        C.PRE_DPRC_SUM + C.DPRC01 + C.DPRC02 + C.DPRC03 + C.DPRC04 ');
         CDSET0.sql.Add('                       + C.DPRC05 + C.DPRC06 + C.DPRC07 + C.DPRC08 ');
         CDSET0.sql.Add('                       + C.DPRC09 + C.DPRC10 + C.DPRC11 + C.DPRC12  DPRCSUM1,');
         CDSET0.sql.Add('        C.END_YR        END_YR1                                              ');
         CDSET0.sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C                                   ');
         CDSET0.sql.Add('  WHERE                                                                      ');
         CDSET0.sql.Add('        A.MGTNO = B.MGTNO                                                    ');
         CDSET0.sql.Add('    AND A.MGTNO = C.MGTNO                                                    ');
         CDSET0.sql.Add('    AND A.SEQNO = C.SEQNO                                                    ');

         if Length(cbo_acct_f.Text) > 0 then
            CDSET0.sql.Add('    AND B.ACCT_CD BETWEEN ISNULL(rtrim(''' + cbo_acct_f.Text + '''), B.ACCT_CD) AND ISNULL(rtrim(''' + cbo_acct_t.Text + '''), B.ACCT_CD)');

         CDSET0.sql.Add('    AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + ed_year_f.Text + '''||''1231'')');
         CDSET0.sql.Add('    AND B.ACCT_CD IN (SELECT ACCT_CD                             ');
         CDSET0.sql.Add('                        FROM GCFXMGDT                            ');
         CDSET0.sql.Add('                       WHERE COST_UNT = ''' + VarToStr(DBLCBoxCUFA.KeyValue) + ''')            ');
         CDSET0.sql.Add('    AND C.FIS_YR = ''' + ed_year_f.Text + '''                    ');
         //       MessageDlgTimer('11111  : ' + inttostr(iPrscnt));

         sqlwriter(cdset0);

         CDSET0.Open;

         CDSET0.First;
         //프로그레스바 설정
         iPrscnt := 1;
         Gauge1.Minvalue := 1;
         Gauge1.Maxvalue := CDSET0.Recordcount;

         while not CDSET0.EOF do
         begin
            Sleep(0);
            Application.ProcessMessages;

            lQuery.Sql.Clear;
            lQuery.Sql.Add(' ');
            lQuery.Sql.Add(' SELECT MGTNO  MGTNO2  ');
            lQuery.Sql.Add('   FROM GCFADYDT        ');
            lQuery.Sql.Add('  WHERE MGTNO  = ''' + CDSET0.FieldByName('MGTNO1').AsString + '''');
            lQuery.Sql.Add('    AND SEQNO  = ' + CDSET0.FieldByName('SEQNO1').AsString + '');
            lQuery.Sql.Add('    AND FIS_YR = ''' + ed_year_t.Text + '''');
            lQuery.Open;
            //         MessageDlgTimer('222222222');
            if lQuery.RecordCount > 0 then
            begin

               lQuery.Sql.Clear;
               lQuery.Sql.Add(' INSERT INTO GCFADYCT(MGTNO,SEQNO,FIS_YR,UPDT_DTETM,SLPNO,ROWNO,FIS_DTE,PRE_DPRC_SUM,  ');
               lQuery.Sql.Add('                      DPRC01,DPRC02,DPRC03,DPRC04,DPRC05,DPRC06,DPRC07,DPRC08,DPRC09,DPRC10,DPRC11,DPRC12,  ');
               lQuery.Sql.Add('                      END_YR,T_DPRC_CNT,DPRC_CNT,UPDT_DTE,UPDTPS,UP_YD )  ');
               lQuery.Sql.Add(' SELECT MGTNO,SEQNO,FIS_YR,GETDATE(),SLPNO,ROWNO,FIS_DTE,PRE_DPRC_SUM,  ');
               lQuery.Sql.Add('        DPRC01,DPRC02,DPRC03,DPRC04,DPRC05,DPRC06,DPRC07,DPRC08,DPRC09,DPRC10,DPRC11,DPRC12,  ');
               lQuery.Sql.Add('        END_YR,T_DPRC_CNT,DPRC_CNT,UPDT_DTE,UPDTPS,UP_YD        ');
               lQuery.Sql.Add('   FROM GCFADYDT  ');
               lQuery.Sql.Add('  WHERE MGTNO     =   ''' + CDSET0.FieldByName('MGTNO1').AsString + '''');
               lQuery.Sql.Add('    AND SEQNO     =   ' + CDSET0.FieldByName('SEQNO1').AsString + '');
               lQuery.Sql.Add('    AND FIS_YR    =   ''' + ed_year_t.Text + '''');

               try
                  lQuery.ExecSQL;
               except
                  sqlwriter(lQuery);
               end;

               lQuery.Sql.Clear;
               lQuery.Sql.Add('    UPDATE GCFADYDT  ');
               lQuery.Sql.Add('       SET           ');
               lQuery.Sql.Add('          PRE_DPRC_SUM = ' + CDSET0.FieldByName('DPRCSUM1').AsString + ', ');
               lQuery.Sql.Add('          DPRC01       = 0, ');
               lQuery.Sql.Add('          DPRC02       = 0, ');
               lQuery.Sql.Add('          DPRC03       = 0, ');
               lQuery.Sql.Add('          DPRC04       = 0, ');
               lQuery.Sql.Add('          DPRC05       = 0, ');
               lQuery.Sql.Add('          DPRC06       = 0, ');
               lQuery.Sql.Add('          DPRC07       = 0, ');
               lQuery.Sql.Add('          DPRC08       = 0, ');
               lQuery.Sql.Add('          DPRC09       = 0, ');
               lQuery.Sql.Add('          DPRC10       = 0, ');
               lQuery.Sql.Add('          DPRC11       = 0, ');
               lQuery.Sql.Add('          DPRC12       = 0, ');
               lQuery.Sql.Add('          END_YR       = ''' + CDSET0.FieldByName('END_YR1').AsString + ''', ');
               lQuery.Sql.Add('          UPDT_DTE     = ''' + FormatDateTime('yyyymmdd', Date) + ''', ');
               lQuery.Sql.Add('          UPDTPS       = ''' + gUserId + ''', ');
               lQuery.Sql.Add('          UP_YD        = ''' + ed_year_f.Text + '''');
               lQuery.Sql.Add('    WHERE MGTNO 	   =   ''' + CDSET0.FieldByName('MGTNO1').AsString + '''');
               lQuery.Sql.Add('      AND SEQNO     =   ' + CDSET0.FieldByName('SEQNO1').AsString + '');
               lQuery.Sql.Add('      AND FIS_YR    =   ''' + ed_year_t.Text + '''');
               try
                  lQuery.ExecSQL;
               except
                  sqlwriter(lQuery);
               end;
            end
            else
            begin
               lQuery.Sql.Clear;
               lQuery.Sql.Add(' INSERT INTO GCFADYDT  ');
               lQuery.Sql.Add('     (            ');
               lQuery.Sql.Add('       MGTNO,     ');
               lQuery.Sql.Add('       SEQNO,     ');
               lQuery.Sql.Add('       FIS_YR,     ');
               lQuery.Sql.Add('       ROWNO,      ');
               lQuery.Sql.Add('       PRE_DPRC_SUM,  ');
               lQuery.Sql.Add('       DPRC01, ');
               lQuery.Sql.Add('       DPRC02, ');
               lQuery.Sql.Add('       DPRC03,  ');
               lQuery.Sql.Add('       DPRC04,  ');
               lQuery.Sql.Add('       DPRC05,  ');
               lQuery.Sql.Add('       DPRC06,  ');
               lQuery.Sql.Add('       DPRC07,  ');
               lQuery.Sql.Add('       DPRC08,  ');
               lQuery.Sql.Add('       DPRC09,  ');
               lQuery.Sql.Add('       DPRC10,  ');
               lQuery.Sql.Add('       DPRC11,  ');
               lQuery.Sql.Add('       DPRC12,  ');
               lQuery.Sql.Add('       END_YR,   ');
               lQuery.Sql.Add('       UPDT_DTE, ');
               lQuery.Sql.Add('       UPDTPS,  ');
               lQuery.Sql.Add('       UP_YD    ');
               lQuery.Sql.Add('     )   ');
               lQuery.Sql.Add('  VALUES (  ');
               lQuery.Sql.Add('       ''' + CDSET0.FieldByName('MGTNO1').AsString + ''', ');
               lQuery.Sql.Add(' 		  ' + CDSET0.FieldByName('SEQNO1').AsString + ', ');
               lQuery.Sql.Add(' 	   	''' + ed_year_t.Text + ''', ');
               lQuery.Sql.Add(' 	   	0, ');
               lQuery.Sql.Add(' 	   	' + CDSET0.FieldByName('DPRCSUM1').AsString + ', ');
               lQuery.Sql.Add(' 	   	0, ');
               lQuery.Sql.Add(' 	   	0, ');
               lQuery.Sql.Add(' 	   	0, ');
               lQuery.Sql.Add(' 	   	0, ');
               lQuery.Sql.Add(' 	   	0, ');
               lQuery.Sql.Add(' 	   	0, ');
               lQuery.Sql.Add(' 		  0, ');
               lQuery.Sql.Add(' 		  0, ');
               lQuery.Sql.Add(' 		  0, ');
               lQuery.Sql.Add(' 		  0, ');
               lQuery.Sql.Add(' 		  0, ');
               lQuery.Sql.Add(' 		  0, ');
               lQuery.Sql.Add(' 		  ''' + CDSET0.FieldByName('END_YR1').AsString + ''', ');
               lQuery.Sql.Add(' 		  ''' + FormatDateTime('yyyymmdd', Date) + ''', ');
               lQuery.Sql.Add('       ''' + gUserId + ''', ');
               lQuery.Sql.Add('       ''' + ed_year_f.Text + '''');
               lQuery.Sql.Add(' 	  )   ');

               try
                  lQuery.ExecSQL;
               except
                  sqlwriter(lQuery);
               end;
            end;
            CDSET0.Next;
            iPrscnt := iPrscnt + 1;
            Gauge1.Progress := iPrscnt;

         end;
         {// 90%완료분 Setting -정액법계산만하므로 필료없음 2005-01-19 강대인
         if FieldbyName('CHK_YR').AsString <> '0000' then begin
            lQuery.Sql.Clear;
            lQuery.SQL.Add('   UPDATE GCFADYDT  ');
            lQuery.SQL.Add('       SET          ');
            lQuery.SQL.Add('          END_YR    = ''' + FieldbyName('CHK_YR').AsString   + '''');
            lQuery.SQL.Add('    WHERE MGTNO 	   = ''' + FieldbyName('MGTNO_YR').AsString + '''');
            lQuery.SQL.Add('      AND SEQNO     = ''' + FieldbyName('SEQNO_YR').AsString + '''');
            lQuery.SQL.Add('      AND FIS_YR    = ''' + ed_year_f.Text + '''');
            lQuery.ExecSQL;
         end;
         next;

         iPrscnt := iPrscnt + 1;
         Gauge1.Progress := iPrscnt;
      end;
   end;}
      except
         on E : Exception do
         begin
            llRc := rollback_work(lQuery);
            MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
            lQuery.Destroy;
            //        CDSet1.EnableControls ;
            Screen.Cursor := crDefault;
            Exit;
         end;
      end;
      //  MessageDlgTimer('11111111111111');
      //  CDSet1.EnableControls ;
      llRc := commit_work(lQuery);
      CDSet1.Close;
      CDSet1.Open;
      lQuery.Destroy;
      Screen.Cursor := crDefault;
      MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
      Gauge1.Progress := 0;

   finally
      Panel1.Enabled := True;
   end;

end;

procedure TGC7108S.BitBtn2Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7108S.DBLCBoxCUFAClick(Sender : TObject);
begin
   GC7DMS.pc_CDSET_ACC_pro(DBLCBoxCUFA.KeyValue);
   with GC7DMS.CDSET_ACC do
   begin
      First;
      cbo_acct_f.Clear;
      cbo_acct_t.Clear;
      while not EOF do
      begin
         cbo_acct_f.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         cbo_acct_t.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         Next;
      end;
   end;
end;

procedure TGC7108S.cbo_acct_fChange(Sender : TObject);
begin
   if Cbo_Acct_T.Text = '' then
      Cbo_Acct_T.Text := Cbo_Acct_F.Text;
end;

procedure TGC7108S.rg1Click(Sender : TObject);
begin
   Panel3.Visible := (rg1.ItemIndex = 0);
   Panel4.Visible := (rg1.ItemIndex = 1);
end;

procedure TGC7108S.SpeedButton1Click(Sender : TObject);
begin
   pn_help.Visible := not pn_help.Visible;

   if pn_help.Visible then
      pn_help.SetBounds(10, 10, 500, 350);

end;

procedure TGC7108S.FormCloseQuery(Sender : TObject; var CanClose : Boolean);
begin
   CanClose := self.Panel1.Enabled;
end;

end.
