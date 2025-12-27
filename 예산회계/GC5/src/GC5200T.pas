unit GC5200T;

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
   Grids,
   DBGrids,
   StdCtrls,
   DBCtrls,
   Mask,
   Buttons,
   ExtCtrls,
   ComCtrls,
   Db,
   Variants,
   ADODB,
   DateUtils;

type
   TGC5200S = class(TForm)
      pn_cond : TPanel;
      Label3 : TLabel;
      Label5 : TLabel;
      Label6 : TLabel;
      Label4 : TLabel;
      Label2 : TLabel;
      Label7 : TLabel;
      pn_master : TPanel;
      Bevel1 : TBevel;
      Label10 : TLabel;
      sp_act_step : TSpeedButton;
      DBGrid1 : TDBGrid;
      pn_job : TPanel;
      bbt_New : TBitBtn;
      bbt_save : TBitBtn;
      bbt_delete : TBitBtn;
      bbt_Exit : TBitBtn;
      pn_key : TPanel;
      Label1 : TLabel;
      Label8 : TLabel;
      dbed_acct : TDBEdit;
      dblcombx_acct : TDBLookupComboBox;
      dbed_Dept : TDBEdit;
      dblcombx_cost_unt : TDBLookupComboBox;
      dbed_req_mony : TDBEdit;
      pn_ctrl : TPanel;
      lbl_ctrl_caption : TLabel;
      Label9 : TLabel;
      dbed_base_bud : TDBEdit;
      dbed_ctrl_mony : TDBEdit;
      Label15 : TLabel;
      dtp_regdte : TDateTimePicker;
      Label17 : TLabel;
      bbt_undo : TBitBtn;
      StaticText1 : TStaticText;
      up_YR : TUpDown;
      ed_YR : TEdit;
      ed_Dept : TEdit;
      dblcombx_dept : TDBLookupComboBox;
      dblcombx_Bud_Cd : TDBLookupComboBox;
      ed_Acct : TEdit;
      dblcombx_Acct_cd : TDBLookupComboBox;
      dtp_From : TDateTimePicker;
      dtp_To : TDateTimePicker;
      dblcombx_Act_Step : TDBLookupComboBox;
      bbt_select : TBitBtn;
      DS1 : TDataSource;
      BitBtn3 : TBitBtn;
      BitBtn4 : TBitBtn;
      BitBtn1 : TBitBtn;
      BitBtn2 : TBitBtn;
      Label16 : TLabel;
      dbme_remk : TDBMemo;
      CDSet1 : TADOQuery;
      StringField1 : TStringField;
      StringField2 : TStringField;
      StringField3 : TStringField;
      StringField4 : TStringField;
      StringField5 : TStringField;
      StringField6 : TStringField;
      StringField7 : TStringField;
      FloatField2 : TFloatField;
      FloatField3 : TFloatField;
      FloatField4 : TFloatField;
      StringField8 : TStringField;
      StringField9 : TStringField;
      StringField10 : TStringField;
      StringField11 : TStringField;
      StringField13 : TStringField;
      StringField14 : TStringField;
      FloatField5 : TFloatField;
      StringField15 : TStringField;
      StringField16 : TStringField;
      CDSet1REMK : TStringField;
      pn_Comment : TPanel;
      Label12 : TLabel;
      dbme_comments : TDBMemo;
      CDSetSUM : TADOQuery;
      Label14 : TLabel;
      sttxt_base_bud : TStaticText;
      bbt_Excel : TBitBtn;
      CDSet1Q_NM : TStringField;
      CDSet1BASE_MONY : TBCDField;
      bbtnDateSelector : TBitBtn;
      CDSet1FIS_YR : TStringField;
      procedure bbt_selectClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure bbt_NewClick(Sender : TObject);
      procedure sp_act_stepClick(Sender : TObject);
      procedure CDSet1AfterScroll(DataSet : TDataSet);
      procedure bbt_deleteClick(Sender : TObject);
      procedure CDSet1NewRecord(DataSet : TDataSet);
      procedure DS1DataChange(Sender : TObject; Field : TField);
      procedure bbt_ExitClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure ed_DeptChange(Sender : TObject);
      procedure ed_AcctChange(Sender : TObject);
      procedure dblcombx_deptClick(Sender : TObject);
      procedure dblcombx_Acct_cdClick(Sender : TObject);
      procedure DBGrid1DblClick(Sender : TObject);
      procedure FormKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure FormCloseQuery(Sender : TObject; var CanClose : Boolean);
      procedure CDSet1BeforePost(DataSet : TDataSet);
      procedure bbt_undoClick(Sender : TObject);
      procedure dtp_regdteChange(Sender : TObject);
      procedure CDSet1ACT_STEPChange(Sender : TField);
      procedure dblcombx_Bud_CdKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure CDSet1AfterEdit(DataSet : TDataSet);
      procedure bbt_saveClick(Sender : TObject);
      procedure BitBtn2Click(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
      procedure BitBtn3Click(Sender : TObject);
      procedure BitBtn4Click(Sender : TObject);
      procedure dbed_acctChange(Sender : TObject);
      procedure dbed_DeptChange(Sender : TObject);
      procedure StringField4Change(Sender : TField);
      procedure ed_YRKeyPress(Sender : TObject; var Key : Char);
      procedure bbt_ExcelClick(Sender : TObject);
      procedure up_YRChangingEx(Sender : TObject; var AllowChange : Boolean;
         NewValue : Smallint; Direction : TUpDownDirection);
      procedure ed_YRChange(Sender : TObject);
      procedure bbtnDateSelectorClick(Sender : TObject);
   private
      sw_append : boolean;
      function IsFieldNull(ACDField, ANMField : TField;
         ACaption : string) : Boolean;
      function fc_Cdset_ChangeCount : Integer;
      procedure pc_Exec_pro(lQuery : TADOQuery; st_Bud_cd : string);
      function fc_Save_Pro : Boolean;
      procedure pc_Cdset_Select(st_Yr, st_Budseqno, st_CostUnt,
         st_Budcd, st_Acct, st_Actstep, st_From, st_To : string);
      procedure DisplayBaseBud(st_Yr, st_CostUnt, st_Acct : string);
   public
      { Public declarations }
   end;

var
   GC5200S : TGC5200S;

implementation

uses GC7DMT,
   GCCommon,
   mUtils,
   GC9003T1,
   GC9002T1;

{$R *.DFM}

procedure TGC5200S.pc_Cdset_Select(st_Yr, st_Budseqno, st_CostUnt,
   st_Budcd, st_Acct, st_Actstep, st_From, st_To : string);
begin
   try
      Screen.Cursor := crHourGlass;

      with CDSet1 do
      begin
         Close;
         Sql.Clear;
         Sql.Add(' SELECT A.FIS_YR         FIS_YR,                               ');
         Sql.Add('        A.REGDTE         REGDTE,                               ');
         Sql.Add('        A.HOSPI          HOSPI,                                ');
         Sql.Add('        A.COST_UNT       COST_UNT,                             ');
         Sql.Add('        A.BUD_CD         BUD_CD,                               ');
         Sql.Add('        A.ACCT_CD        ACCT_CD,                              ');
         Sql.Add('        CONVERT(VARCHAR(10), A.BUD_SEQNO) BUD_SEQNO,           ');
         Sql.Add('        A.FIS_MONTH      FIS_MONTH,                            ');
         Sql.Add('        CASE A.FIS_MONTH WHEN ''01'' THEN ''1분기''                ');
         Sql.Add('                         WHEN ''04'' THEN ''2분기''                ');
         Sql.Add('                         WHEN ''07'' THEN ''3분기''                ');
         Sql.Add('                         WHEN ''10'' THEN ''4분기'' ELSE ''수시'' END Q_NM,       ');
         Sql.Add('        A.COMMENTS                            COMMENTS,        ');
         Sql.Add('        A.REMK                                REMK,            ');
         Sql.Add('        A.ACT_STEP                            ACT_STEP,        ');
         Sql.Add('        A.ACT_STEP                            OLD_STEP,        ');
         Sql.Add('        ROUND(ISNULL(B.ALLO_MONY / 1000 ,0),0) BASE_MONY,       ');
         Sql.Add('        ROUND(ISNULL(A.REQ_MONY  / 1000 ,0),0) REQ_MONY ,       ');
         Sql.Add('        ROUND(ISNULL(A.CTRL_MONY / 1000 ,0),0) CTRL_MONY,       ');
         Sql.Add('        ROUND(ISNULL(A.ALLO_MONY / 1000 ,0),0) ALLO_MONY,       ');
         Sql.Add('        ROUND(ISNULL(A.ALLO_MONY / 1000 ,0),0) OLD_ALLO,        ');
         Sql.Add('        ''Q''                                   NEWUP            ');
         Sql.Add('   FROM GCBGADTT A, GCBGBGTT B                                 ');
         Sql.Add('  WHERE A.FIS_YR    *= B.FIS_YR                                 ');
         Sql.Add('    AND A.COST_UNT  *= B.COST_UNT                               ');
         Sql.Add('    AND A.BUD_CD    *= B.BUD_CD                                 ');
         Sql.Add('    AND A.ACCT_CD   *= B.ACCT_CD                                ');
         Sql.Add('    AND A.HOSPI     *= B.HOSPI                                  ');
         Sql.Add('    AND B.FIS_YR    = ''' + st_Yr + '''                         ');
         Sql.Add('    AND B.COST_UNT  LIKE ''' + st_CostUnt + '''                 ');
         Sql.Add('    AND B.ACCT_CD   LIKE ''' + st_Acct + '''                    ');
         Sql.Add('    AND B.BUD_CD    LIKE ''' + st_Budcd + '''                   ');
         Sql.Add('    AND A.FIS_YR    = ''' + st_Yr + '''                         ');
         Sql.Add('    AND A.COST_UNT  LIKE ''' + st_CostUnt + '''                 ');
         Sql.Add('    AND A.ACCT_CD   LIKE ''' + st_Acct + '''                    ');
         Sql.Add('    AND A.BUD_CD    LIKE ''' + st_Budcd + '''                   ');
         Sql.Add('    AND CONVERT(VARCHAR(10), A.BUD_SEQNO) LIKE ''' + st_Budseqno + ''' ');
         Sql.Add('    AND A.ACT_STEP  LIKE ''' + st_Actstep + '''                 ');
         Sql.Add('    AND A.REGDTE BETWEEN ''' + st_From + ''' AND ''' + st_To + '''     ');

         SQLWriter(CDSet1);

         Open;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

function TGC5200S.fc_Save_Pro : Boolean;
var
   lQuery : TADOQuery;
   llRc : Integer;
   st_Bud_cd : string;
begin
   Result := True;

   if fc_Cdset_ChangeCount = 0 then
      exit;

   Screen.Cursor := crHourGlass;

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);

   try
      with CDSet1 do
      begin
         if State in [dsEdit, dsInsert] then
            Post;
         DisableControls;
         First;
         while not EOF do
         begin
            lQuery.Sql.Clear;
            st_Bud_cd := '';
            // 추가일경우
            if FieldByName('NEWUP').AsString = 'I' then
            begin
               lQuery.Sql.Clear;
               lQuery.sql.add(' SELECT BUD_CD FROM GCCACCTT WHERE  ACCT_CD =  ''' + FieldByName('ACCT_CD').AsString + '''');
               lQuery.Open;
               st_Bud_cd := lQuery.FieldByName('BUD_CD').AsString;

               lQuery.Close;
               lQuery.Sql.Clear;
               lQuery.sql.add(' SELECT COUNT(*) AS DATACNT FROM GCBGADTT                              ');
               lQuery.sql.add(' WHERE  FIS_YR = ' + QuotedStr(ed_YR.Text)                              );
               lQuery.sql.add(' AND COST_UNT = ' + QuotedStr(FieldByName('COST_UNT').AsString)         );
               lQuery.sql.add(' AND BUD_CD = ' + QuotedStr(st_Bud_cd)                                  );
               lQuery.sql.add(' AND ACCT_CD = ' + QuotedStr(FieldByName('ACCT_CD').AsString)           );
               lQuery.sql.add(' AND FIS_MONTH = ' + QuotedStr(FieldByName('FIS_MONTH').AsString)       );
               lQuery.sql.add(' AND BUD_SEQNO = ' + FieldByName('BUD_SEQNO').AsString                  );
               lQuery.sql.add(' AND REGDTE = ' + QuotedStr(FieldByName('REGDTE').AsString)             );
               lQuery.sql.add(' AND HOSPI = ' + QuotedStr(FieldByName('HOSPI').AsString)               );

               SQLWriter(lQuery);
               lQuery.Open;

               if lQuery.FieldByName('DATACNT').AsInteger = 0 then
               begin

                  lQuery.Close;
                  lQuery.Sql.Clear;
                  lQuery.sql.add(' INSERT INTO GCBGADTT(                                                 ');
                  lQuery.sql.add('        FIS_YR                                                         ');
                  lQuery.sql.add('        ,HOSPI                                                         ');
                  lQuery.sql.add('        ,COST_UNT                                                      ');
                  lQuery.sql.add('        ,BUD_CD                                                        ');
                  lQuery.sql.add('        ,ACCT_CD                                                       ');
                  lQuery.sql.add('        ,BUD_SEQNO                                                     ');
                  lQuery.sql.add('        ,FIS_MONTH                                                     ');
                  lQuery.sql.add('        ,REGDTE                                                        ');
                  lQuery.sql.add('        ,REG_USR                                                       ');
                  lQuery.sql.add('        ,REQ_MONY                                                      ');
                  lQuery.sql.add('        ,ALLO_MONY                                                     ');
                  lQuery.sql.add('        ,CTRL_MONY                                                     ');
                  lQuery.sql.add('        ,ACT_STEP                                                      ');
                  lQuery.sql.add('        ,REMK                                                          ');
                  lQuery.sql.add('        ,COMMENTS  )                                                   ');
                  lQuery.sql.add(' VALUES( ''' + ed_YR.Text + ''',                                       ');
                  lQuery.sql.add('         rtrim(''' + FieldByName('HOSPI').AsString + '''),             ');
                  lQuery.sql.add('         rtrim(''' + FieldByName('COST_UNT').AsString + '''),          ');
                  lQuery.sql.add('         rtrim(''' + st_Bud_cd + '''),                                 ');
                  lQuery.sql.add('         rtrim(''' + FieldByName('ACCT_CD').AsString + '''),           ');
                  lQuery.sql.add('         ' + FieldByName('BUD_SEQNO').AsString + ',                    ');
                  lQuery.sql.add('         rtrim(''' + FieldByName('FIS_MONTH').AsString + '''),         ');
                  lQuery.sql.add('         rtrim(''' + FieldByName('REGDTE').AsString + '''),            ');
                  lQuery.sql.add('         rtrim(''' + gUserID + '''),                                   ');
                  lQuery.sql.add('         ' + FloatToStr(FieldByName('REQ_MONY').AsFloat * 1000) + ',   ');
                  lQuery.sql.add('         ' + FloatToStr(FieldByName('ALLO_MONY').AsFloat * 1000) + ',  ');
                  lQuery.sql.add('         ' + FloatToStr(FieldByName('CTRL_MONY').AsFloat * 1000) + ',  ');
                  lQuery.sql.add('         rtrim(''' + FieldByName('ACT_STEP').AsString + '''),          ');
                  lQuery.sql.add('         rtrim(''' + FieldByName('REMK').AsString + '''),              ');
                  lQuery.sql.add('         rtrim(''' + FieldByName('COMMENTS').AsString + ''') )         ');

                  SQLWriter(lQuery);
                  lQuery.ExecSQL;
               end
               else
               begin
                  lQuery.Sql.Clear;
                  lQuery.sql.add(' UPDATE GCBGADTT                                                                ');
                  lQuery.sql.add('    SET FIS_MONTH  = ' + QuotedStr(FieldByName('FIS_MONTH').AsString)            );
                  lQuery.sql.add('       ,REG_USR   = ' + QuotedStr(gUserID)                                       );
                  lQuery.sql.add('       ,REQ_MONY  = ' + FloatToStr(FieldByName('REQ_MONY').AsFloat * 1000)       );
                  lQuery.sql.add('       ,ALLO_MONY  = ' + FloatToStr(FieldByName('ALLO_MONY').AsFloat * 1000)     );
                  lQuery.sql.add('       ,CTRL_MONY   = ' + FloatToStr(FieldByName('CTRL_MONY').AsFloat * 1000)    );
                  lQuery.sql.add('       ,ACT_STEP   = ' + QuotedStr(FieldByName('ACT_STEP').AsString)             );
                  lQuery.sql.add('       ,REMK      = ' + QuotedStr(FieldByName('REMK').AsString)                  );
                  lQuery.sql.add('       ,COMMENTS  = ' + QuotedStr(FieldByName('COMMENTS').AsString)              );
                  lQuery.sql.add(' WHERE  FIS_YR = ' + QuotedStr(ed_YR.Text)                                       );
                  lQuery.sql.add(' AND COST_UNT = ' + QuotedStr(FieldByName('COST_UNT').AsString)                  );
                  lQuery.sql.add(' AND BUD_CD = ' + QuotedStr(st_Bud_cd)                                           );
                  lQuery.sql.add(' AND ACCT_CD = ' + QuotedStr(FieldByName('ACCT_CD').AsString)                    );
                  lQuery.sql.add(' AND FIS_MONTH = ' + QuotedStr(FieldByName('FIS_MONTH').AsString)                );
                  lQuery.sql.add(' AND BUD_SEQNO = ' + FieldByName('BUD_SEQNO').AsString                           );
                  lQuery.sql.add(' AND REGDTE = ' + QuotedStr(FieldByName('REGDTE').AsString)                      );
                  lQuery.sql.add(' AND HOSPI = ' + QuotedStr(FieldByName('HOSPI').AsString)                        );

                  SQLWriter(lQuery);

                  lQuery.ExecSQL;
               end;
            end
            else
               if FieldByName('NEWUP').AsString = 'E' then
            begin
               lQuery.Sql.Clear;
               lQuery.sql.add(' UPDATE GCBGADTT                                                                   ');
               lQuery.sql.add('    SET COMMENTS  = rtrim(''' + FieldByName('COMMENTS').AsString + '''),           ');
               lQuery.sql.add('        REMK      = rtrim(''' + FieldByName('REMK').AsString + '''),               ');
               lQuery.sql.add('        ACT_STEP  = rtrim(''' + FieldByName('ACT_STEP').AsString + '''),           ');
               lQuery.sql.add('        REQ_MONY  = ' + FloatToStr(FieldByName('REQ_MONY').AsFloat * 1000) + ',    ');
               lQuery.sql.add('        ALLO_MONY = ' + FloatToStr(FieldByName('ALLO_MONY').AsFloat * 1000) + ',   ');
               lQuery.sql.add('        CTRL_MONY = ' + FloatToStr(FieldByName('CTRL_MONY').AsFloat * 1000)         );
               lQuery.sql.add('  WHERE FIS_YR     = ''' + ed_YR.Text + '''                                        ');
               lQuery.sql.add('    AND HOSPI      = ''' + FieldByName('HOSPI').AsString + '''                     ');
               lQuery.sql.add('    AND COST_UNT   = ''' + FieldByName('COST_UNT').AsString + '''                  ');
               lQuery.sql.add('    AND BUD_CD     = ''' + FieldByName('BUD_CD').AsString + '''                    ');
               lQuery.sql.add('    AND ACCT_CD    = ''' + FieldByName('ACCT_CD').AsString + '''                   ');
               lQuery.sql.add('    AND BUD_SEQNO  = ' + FieldByName('BUD_SEQNO').AsString                          );
               lQuery.sql.add('    AND REGDTE     = ''' + FieldByName('REGDTE').AsString + '''                    ');

               SQLWriter(lQuery);
               lQuery.ExecSQL;
            end;

            if (FieldByName('NEWUP').AsString = 'I') or (FieldByName('NEWUP').AsString = 'E') then
            begin
               if Length(Trim(st_Bud_cd)) = 0 then
                  st_Bud_cd := FieldByName('BUD_CD').AsString; //                  st_Bud_cd := FieldByName('BUD_SEQNO').AsString;
                  pc_Exec_pro(lQuery, st_Bud_cd);              // 실행예산 저장루틴
            end;
            Next;

         end;
      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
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
   Result := True;
   Screen.Cursor := crDefault;
   MessageDlgTimer('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
end;

procedure TGC5200S.pc_Exec_pro(lQuery : TADOQuery; st_Bud_cd : string);
begin
   with CDSet1 do
   begin
      lQuery.Sql.Clear;
      // 실행예산 처리루틴
      lQuery.sql.add(' SELECT FIS_YR FROM  GCBGEXTT                                         ');
      lQuery.sql.add('  WHERE FIS_YR     = ''' + ed_YR.Text + '''                           ');
      lQuery.sql.add('    AND HOSPI      = ''' + FieldByName('HOSPI').AsString + '''        ');
      lQuery.sql.add('    AND COST_UNT   = ''' + FieldByName('COST_UNT').AsString + '''     ');
      lQuery.sql.add('    AND BUD_CD     = ''' + st_Bud_cd + '''                            ');
      lQuery.sql.add('    AND ACCT_CD    = ''' + FieldByName('ACCT_CD').AsString + '''      ');
      lQuery.sql.add('    AND BUD_SEQNO  = ' + FieldByName('BUD_SEQNO').AsString             );
      lQuery.sql.add('    AND FIS_MONTH  = ''' + FieldByName('FIS_MONTH').AsString + '''    ');
      lQuery.open;

      if lQuery.RecordCount > 0 then
      begin
         lQuery.Sql.Clear;
         lQuery.sql.add(' UPDATE GCBGEXTT ');
         lQuery.sql.add('    SET ADD_BUD    =   ISNULL(ADD_BUD,0) ');
         lQuery.sql.add('                     - ( CONVERT(NUMERIC(16), CASE ''' + FieldByName('OLD_STEP').AsString + ''' WHEN ''2'' THEN ISNULL(''' + FieldByName('OLD_ALLO').AsString + ''', ''0'')   ELSE ''0'' END ) * 1000 ) ');
         lQuery.sql.add('                     + ( CONVERT(NUMERIC(16), CASE ''' + FieldByName('ACT_STEP').AsString + ''' WHEN ''2'' THEN ISNULL(''' + FieldByName('ALLO_MONY').AsString + ''', ''0'')  ELSE ''0'' END ) * 1000 ) ');
         lQuery.sql.add('  WHERE FIS_YR     = ''' + ed_YR.Text + ''' ');
         lQuery.sql.add('    AND HOSPI      = ''' + FieldByName('HOSPI').AsString + ''' ');
         lQuery.sql.add('    AND COST_UNT   = ''' + FieldByName('COST_UNT').AsString + ''' ');
         lQuery.sql.add('    AND BUD_CD     = ''' + st_Bud_cd + '''                         '); //2008-12-09 modify ( FieldByName('BUD_CD').AsString => st_Bud_cd)
         lQuery.sql.add('    AND ACCT_CD    = ''' + FieldByName('ACCT_CD').AsString + ''' ');
         lQuery.sql.add('    AND BUD_SEQNO  = ' + FieldByName('BUD_SEQNO').AsString);
         lQuery.sql.add('    AND FIS_MONTH  = ''' + FieldByName('FIS_MONTH').AsString + ''' ');

         SQLWriter(lQuery);

         lQuery.ExecSQL;
      end
      else
      begin
         if FieldByName('ACT_STEP').AsString = '2' then
         begin
            lQuery.Sql.Clear;
            lQuery.sql.add(' INSERT INTO GCBGEXTT( FIS_YR          ');
            lQuery.sql.add('                     , HOSPI           ');
            lQuery.sql.add('                     , COST_UNT        ');
            lQuery.sql.add('                     , BUD_CD          ');
            lQuery.sql.add('                     , ACCT_CD         ');
            lQuery.sql.add('                     , BUD_SEQNO       ');
            lQuery.sql.add('                     , FIS_MONTH       ');
            lQuery.sql.add('                     , ADD_BUD)        ');
            lQuery.sql.add('             VALUES ( ''' + ed_YR.Text + ''',');
            lQuery.sql.add('                     rtrim(''' + FieldByName('HOSPI').AsString + '''),');
            lQuery.sql.add('                     rtrim(''' + FieldByName('COST_UNT').AsString + '''),');
            lQuery.sql.add('                     rtrim(''' + st_Bud_cd + '''),');
            lQuery.sql.add('                     rtrim(''' + FieldByName('ACCT_CD').AsString + '''),');
            lQuery.sql.add('                     ' + FieldByName('BUD_SEQNO').AsString + ',');
            lQuery.sql.add('                     rtrim(''' + FieldByName('FIS_MONTH').AsString + '''),');
            lQuery.sql.add('                     ' + FloatToSTr(FieldByName('ALLO_MONY').AsFloat * 1000) + ')');

            SQLWriter(lQuery);

            lQuery.ExecSQL;
         end;
      end;
   end;
end;

function TGC5200S.fc_Cdset_ChangeCount : Integer;
begin
   if CDSet1.Active = False then
   begin
      Result := 0;
      exit;
   end;

   with CDSet1 do
   begin
      if State in [dsEdit, dsInsert] then
         Post;
      DisableControls;
      First;
      while not EOF do
      begin
         if FieldByName('NEWUP').AsString <> 'Q' then
         begin
            Result := 1;
            exit;
         end;
         Next;
      end;
   end;
   Result := 0;
   CDSet1.EnableControls;
end;

(*---------------------------------------------------------------------
   함수명 : IsFieldNull(ACDField, ANMField: TField; ACaption: String) : Boolean;
   개요   : 기본정보의 필수입력항목 체크
   인수   : ACDField: TField (코드   필드)
            ANMField: TField (코드명 필드)
            ACaption: TString(코드오류시 Display 내용 )
-----------------------------------------------------------------------*)

function TGC5200S.IsFieldNull(ACDField, ANMField : TField;
   ACaption : string) : Boolean;
var
   sMsg : string;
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

procedure TGC5200S.bbt_deleteClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if CDSet1.State = dsInActive then
      Exit;

   if (CDSet1.FieldByName('ACT_STEP').AsString = '2') and ((gUserDept <> gsPL)  or (gUserID <> '2017147')) then
   begin
      MessageDlg('합의한 사항입니다. 삭제불가능', mtInformation, [mbOK], 0);
      Exit;
   end;

   if MessageDlg('자료를 삭제하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
      Exit;

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);

   try
      with CDSet1 do
      begin
         // 기본정보 삭제
         lQuery.Sql.Clear;
         lQuery.sql.add(' DELETE FROM GCBGADTT                                                 ');
         lQuery.sql.add('  WHERE FIS_YR     = ''' + ed_YR.Text + '''                           ');
         lQuery.sql.add('    AND HOSPI      = ''' + FieldByName('HOSPI').AsString + '''        ');
         lQuery.sql.add('    AND COST_UNT   = ''' + FieldByName('COST_UNT').AsString + '''     ');
         lQuery.sql.add('    AND BUD_CD     = ''' + FieldByName('BUD_CD').AsString + '''       ');
         lQuery.sql.add('    AND ACCT_CD    = ''' + FieldByName('ACCT_CD').AsString + '''      ');
         lQuery.sql.add('    AND BUD_SEQNO  = ' + FieldByName('BUD_SEQNO').AsString            );
         lQuery.sql.add('    AND REGDTE     = ''' + FieldByName('REGDTE').AsString + '''       ');
         lQuery.ExecSQL;
         SQLWriter(lQuery);
         // 실행예산정보수정
         if FieldByName('OLD_STEP').AsString = '2' then
         begin
            lQuery.Sql.Clear;
            lQuery.sql.add(' UPDATE GCBGEXTT                                                                                ');
            lQuery.sql.add('    SET ADD_BUD    = ISNULL(ADD_BUD,0) - ' + FloatToStr(FieldByName('OLD_ALLO').AsFloat * 1000)  );
            lQuery.sql.add('  WHERE FIS_YR     = ''' + ed_YR.Text + '''                                                     ');
            lQuery.sql.add('    AND HOSPI      = ''' + FieldByName('HOSPI').AsString + '''                                  ');
            lQuery.sql.add('    AND FIS_MONTH  = ''' + FieldByName('FIS_MONTH').AsString + '''                              ');
            lQuery.sql.add('    AND COST_UNT   = ''' + FieldByName('COST_UNT').AsString + '''                               ');
            lQuery.sql.add('    AND BUD_CD     = ''' + FieldByName('BUD_CD').AsString + '''                                 ');
            lQuery.sql.add('    AND ACCT_CD    = ''' + FieldByName('ACCT_CD').AsString + '''                                ');
            lQuery.sql.add('    AND BUD_SEQNO  = ' + FieldByName('BUD_SEQNO').AsString                                       );
            lQuery.ExecSQL;
            SQLWriter(lQuery);
         end;
      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('삭제중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet1.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;

   CDSet1.EnableControls;
   llRc := commit_work(lQuery);
   CDSet1.Close;
   CDSet1.Open;

   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
end;

procedure TGC5200S.bbt_selectClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   sw_append := True;
   CDSet1.Close;
   pc_Cdset_Select(
      ed_YR.Text,
      '1%',
      Trim(ed_Dept.Text) + '%',
      VarToStr(dblcombx_Bud_Cd.KeyValue) + '%',
      Trim(ed_Acct.Text) + '%',
      VarToStr(dblcombx_Act_Step.KeyValue) + '%',
      DateToStr2(dtp_From.Date),
      DateToStr2(dtp_To.Date));

   SQLWriter(CDSet1);

   if not (CDSet1.Eof) then
   begin
      DetailEnabledChange(Self, pn_Key, False);
      pn_Master.Enabled := True;
      DBGrid1.Color := clWindow;
      DBGrid1.SetFocus;
   end
   else
      if CDSet1.Eof then
      MessageDlg('조회자료가 존재하지 않습니다', mtInformation, [mbOK], 0);

   CDSet1.EnableControls;
   Screen.Cursor := crDefault;
end;

procedure TGC5200S.FormShow(Sender : TObject);
begin
   GC7DMS.pc_CDSet_pro('118', GC7DMS.CDSet05);
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 예산구분
   GC7DMS.pc_CDSet_pro('111', GC7DMS.CDSet03);
   GC7DMS.pc_CDSetAC_pro;                         // 계정코드 조회
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드 조회
   GC7DMS.pc_CDSET_ACBUD_pro;                     // 예산계정코드
   sw_append := False;

   dtp_From.Date := StrToDate(Copy(gSysDate_1, 1, 4) + '-01-01');
   dtp_To.Date := StrToDate(gSysDate_1);
   ed_YR.Text := IntToStr(StrToInt(Copy(gSysDate_1, 1, 4)) + 1);

   ed_Dept.Text := '';

   (* 일반 사용부서 - 확인배정 권한 없음.    *)
   (*               - 자기부서만 볼수 있음.. *)
   (* 예산과가 아닐 경우 조건에 부서 수정불가능 *)
   if (gUserDept = gsPL) or (gUserID = gsAdmin) then
      Exit;
   (* 사용자 LogIn 부서 Default 보여줌. *)
   ed_Dept.Text := gUserDept;
   dblcombx_Dept.ReadOnly := True;
   ed_Dept.ReadOnly := True;
   ed_Dept.TabStop := False;
   dblcombx_Dept.TabStop := False;
   ed_Dept.Color := $00DADADA;
   dblcombx_Dept.Color := $00DADADA;
   dbed_ctrl_mony.ReadOnly := True;
   dbed_base_bud.ReadOnly := True;
   dbme_comments.ReadOnly := True;
   DetailEnabledChange(Self, pn_ctrl, False);
   DetailEnabledChange(Self, pn_Comment, False);

   sp_Act_Step.Visible := False;                  //일반 사용부서 - 확인배정 권한 없음.
   (* 예산과 아니면 조정내역 보이지 않음 *)
   lbl_ctrl_caption.Visible := False;
   dbed_Ctrl_mony.Visible := False;
end;

procedure TGC5200S.bbt_NewClick(Sender : TObject);
begin
   if sw_append = False then
   begin
      pc_Cdset_Select('1900', 'a', 'a', 'a', 'a', 'a', 'a', 'a');
      sw_append := True;
   end;

   if CDSet1.Active then
      CDSet1.Append;
end;

procedure TGC5200S.sp_act_stepClick(Sender : TObject);
begin
   if not CDSet1.ACtive then
      Exit;

   CDSet1.Edit;
   if CDSet1.FieldByName('ACT_STEP').AsString = '2' then
      CDSet1.FieldByName('ACT_STEP').AsString := '1' (* 입력완료 *)
   else
   begin
      CDSet1.FieldByName('ACT_STEP').AsString := '2';
      dbed_base_bud.SetFocus;
   end;
end;

procedure TGC5200S.CDSet1AfterScroll(DataSet : TDataSet);
begin
   if CDSet1.FieldByName('NEWUP').AsString = 'I' then
      DetailEnabledChange(Self, pn_Key, True)
   else
      DetailEnabledChange(Self, pn_Key, False);

   dtp_regdte.Date := StrToDate2(CDSet1.FieldByName('REGDTE').AsString);
   //  DisplayBaseBud(ed_YR.Text, dbed_Dept.Text, dbed_acct.Text);
   DisplayBaseBud(CDSet1.FieldByName('FIS_YR').AsString,
      CDSet1.FieldByName('COST_UNT').AsString,
      CDSet1.FieldByName('ACCT_CD').AsString);
end;

procedure TGC5200S.CDSet1NewRecord(DataSet : TDataSet);
begin
   with CDSet1 do
   begin
      FieldByName('HOSPI').AsString := GetHospi(ed_Dept.Text);
      FieldByName('BUD_SEQNO').AsString := '1';
      FieldByName('COST_UNT').AsString := ed_Dept.Text;

      if (gUserDept <> gsPL) and (gUserID <> gsAdmin) then
         FieldByName('ACT_STEP').AsString := '1'  //입력확인
      else
         FieldByname('ACT_STEP').AsString := '2'; //확인완료

      DetailEnabledChange(Self, pn_Key, True);
      dtp_Regdte.Date := StrToDate(gSysDate_1);
      FieldByName('REGDTE').AsString := DateToStr2(dtp_RegDte.Date);
      FieldByName('NEWUP').AsString := 'I';
      dbed_acct.SetFocus;
   end;
end;

procedure TGC5200S.DS1DataChange(Sender : TObject; Field : TField);
begin
   bbt_Save.Enabled := True;
end;

procedure TGC5200S.bbt_ExitClick(Sender : TObject);
begin
   Close;
end;

procedure TGC5200S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
   GC5200S := nil;
end;

procedure TGC5200S.ed_DeptChange(Sender : TObject);
begin
   dblcombx_Dept.KeyValue := ed_Dept.Text;
end;

procedure TGC5200S.ed_AcctChange(Sender : TObject);
begin
   dblcombx_acct_cd.KeyValue := ed_acct.Text;
end;

procedure TGC5200S.dblcombx_deptClick(Sender : TObject);
begin
   ed_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC5200S.dblcombx_Acct_cdClick(Sender : TObject);
begin
   ed_acct.Text := dblcombx_acct_cd.KeyValue;
end;

procedure TGC5200S.DBGrid1DblClick(Sender : TObject);
begin
   if sp_act_Step.Visible then
      sp_act_StepClick(Sender);                   //확인배정처리
end;

procedure TGC5200S.FormKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5200S.FormCloseQuery(Sender : TObject; var CanClose : Boolean);
begin
   if (not (CDSet1.State in [dsInsert, dsEdit])) or (fc_Cdset_ChangeCount < 1) then
      Exit;

   case MessageDlg('수정한 내용을 저장하시겠습니까',
      mtConfirmation, [mbYes] + [mbNo] + [mbCancel], 0) of
      mrYes :
         begin
            if fc_save_pro = False then
            begin
               CanClose := False;
               dbed_Req_Mony.SetFocus;
            end;
         end;
      mrCancel :
         begin
            CanClose := False;
            dbed_Req_Mony.SetFocus;
         end;
   end;
end;

procedure TGC5200S.CDSet1BeforePost(DataSet : TDataSet);
begin
   (* 입력데이터 필수입력사항 체크 *)
   if IsFieldNull(CDset1.FieldByName('ACCT_CD'), CDSet1.FieldByName('LuACCT_CD'), '계정코드') then
   begin
      dbed_Acct.SetFocus;
      Abort;
   end;
   if IsFieldNull(CDset1.FieldByName('COST_UNT'), CDSet1.FieldByName('LuCOST_UNT'), '부서') then
   begin
      dbed_Dept.SetFocus;
      Abort;
   end;
   if IsFieldNull(CDset1.FieldByName('REQ_MONY'), nil, '요구금액') then
   begin
      dbed_Req_mony.SetFocus;
      Abort;
   end;

   CDSet1.FieldByName('FIS_MONTH').AsString := Format('%2.2d', [Trunc((StrToInt(Copy(DateToStr2(dtp_RegDte.Date), 5, 2)) - 1) / 3) * 3 + 1]);
end;

procedure TGC5200S.bbt_undoClick(Sender : TObject);
begin
   if CDSet1.Active then
      CDSet1.CancelUpdates;
end;

procedure TGC5200S.dtp_regdteChange(Sender : TObject);
begin
   if CDSet1.State = dsBrowse then
      CDSet1.Edit;
   CDSet1.FieldByName('REGDTE').AsString := DateToStr2(dtp_RegDte.Date);
end;

procedure TGC5200S.CDSet1ACT_STEPChange(Sender : TField);
begin
   if CDSet1.FieldByName('ACT_STEP').AsString = '1' then
      Exit;

   if CDSet1.State = dsBrowse then
      CDSet1.Edit;
   if CDSet1.FieldByName('ALLO_MONY').AsFloat = 0 then
      (* 확인완료로 변경될경우 배정액 계산*)
      CDSet1.FieldByName('ALLO_MONY').AsFloat := CDSet1.FieldByName('REQ_MONY').AsFloat -
         CDSet1.FieldByName('CTRL_MONY').AsFloat;
end;

procedure TGC5200S.dblcombx_Bud_CdKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key = VK_BACK) or (Key = VK_DELETE) then
      dblcombx_Bud_Cd.KeyValue := '';
end;

procedure TGC5200S.CDSet1AfterEdit(DataSet : TDataSet);
begin
   if CDSet1.FieldByName('NEWUP').AsString <> 'I' then
      CDSet1.FieldByName('NEWUP').AsString := 'E';
end;

procedure TGC5200S.bbt_saveClick(Sender : TObject);
begin
   if fc_save_pro = True then
   begin
      //dtp_From.Date := incYear(dtp_From.DateTime, -1);
      dtp_From.Date := incYear(dtp_From.DateTime, 0);
      bbt_selectClick(Sender);
   end;
end;

procedure TGC5200S.BitBtn2Click(Sender : TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9003S1.sDeptCd) > 0 then
      dbed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
end;

procedure TGC5200S.BitBtn1Click(Sender : TObject);
begin
   GCCommon.st_Gb := '1';
   GC9002S1 := TGC9002S1.Create(Application);
   GC9002S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9002S1.sAcctCd) > 0 then
      dbed_acct.Text := GC9002S1.sAcctCd;
   GC9002S1.Free;
end;

procedure TGC5200S.BitBtn3Click(Sender : TObject);
begin
   GCCommon.st_Gb := '1';
   GC9002S1 := TGC9002S1.Create(Application);
   GC9002S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9002S1.sAcctCd) > 0 then
      ed_Acct.Text := GC9002S1.sAcctCd;
   GC9002S1.Free;
end;

procedure TGC5200S.BitBtn4Click(Sender : TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9003S1.sDeptCd) > 0 then
      ed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
end;

procedure TGC5200S.dbed_acctChange(Sender : TObject);
begin
   dblcombx_acct.KeyValue := dbed_acct.Text;
end;

procedure TGC5200S.dbed_DeptChange(Sender : TObject);
begin
   dblcombx_cost_unt.KeyValue := dbed_Dept.Text;
end;

procedure TGC5200S.DisplayBaseBud(st_Yr, st_CostUnt, st_Acct : string);
begin
   if (st_Yr = '') or (Trim(st_CostUnt) = '') or (Trim(st_Acct) = '') then
      Exit;

   with CDSetSUM do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT FLOOR(SUM(ISNULL(BASE_BUD/1000,0))) BASE_BUD   ');
      Sql.Add('   FROM GCBGEXTT                                       ');
      Sql.Add('  WHERE FIS_YR   = ''' + st_Yr + '''           ');
      Sql.Add('    AND COST_UNT LIKE ''' + st_CostUnt + '''           ');
      Sql.Add('    AND ACCT_CD  LIKE ''' + st_Acct + '''           ');
      Open;
      sttxt_base_bud.Caption := FormatFloat('#,##0', FieldByName('BASE_BUD').AsFloat);
   end;
end;

procedure TGC5200S.StringField4Change(Sender : TField);
begin
   //   DisplayBaseBud(ed_YR.Text, dbed_Dept.Field.AsString, dbed_acct.Field.AsString);
   DisplayBaseBud(CDSet1.FieldByName('FIS_YR').AsString,
      CDSet1.FieldByName('COST_UNT').AsString,
      CDSet1.FieldByName('ACCT_CD').AsString);
end;

procedure TGC5200S.ed_YRKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if Sender = dtp_regdte then
         dbed_req_mony.SetFocus
      else
         if (Sender = dbed_req_mony) and (dbed_ctrl_mony.Visible) then
         dbed_ctrl_mony.SetFocus
      else
         if Sender = dbed_base_bud then
         dbme_remk.SetFocus
      else
         if Sender = dbme_remk then
         dbme_comments.SetFocus
      else
         if Sender = dbme_comments then
      begin
         if CDSet1.Eof then
         begin
            bbt_NewClick(Sender);
            dbed_Acct.SetFocus;
         end
         else
            CDSet1.Next;
      end
      else
         PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
   end;
end;

procedure TGC5200S.bbt_ExcelClick(Sender : TObject);
begin
   if not CDSet1.Active or (CDSet1.RecordCount <= 0) then
   begin
      MessageDlg('엑셀로 내보내기할 자료가 없습니다.' + #13 + #10 + '' + #13 + #10 + '자료조회를 먼저 실행하신 후 작업하십시오.', mtInformation, [mbOK], 0);
      exit;
   end;

   //CDSToExcel(CDSet1);
   CDSToExcel(DBGrid1);

end;

procedure TGC5200S.up_YRChangingEx(Sender : TObject;
   var AllowChange : Boolean; NewValue : Smallint;
   Direction : TUpDownDirection);
begin
   //  dtp_From.DateTime := incYear(dtp_From.DateTime, NewValue - up_YR.Position);
   //  dtp_To.DateTime := incYear(dtp_To.DateTime, NewValue - up_YR.Position);
   dtp_From.DateTime := StartOfAYear(NewValue);
   dtp_To.DateTime := EndOfAYear(NewValue);

end;

procedure TGC5200S.ed_YRChange(Sender : TObject);
begin

   //  dtp_From.DateTime := incYear(StartOfAYear(StrToInt(ed_YR.Text)), -1);
   //  dtp_To.DateTime := incYear(EndOfAYear(StrToInt(ed_YR.Text)), -1);
   dtp_From.DateTime := StartOfAYear(StrToInt(ed_YR.Text));
   dtp_To.DateTime := EndOfAYear(StrToInt(ed_YR.Text));

end;

procedure TGC5200S.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(dtp_From, dtp_To);
end;

end.

