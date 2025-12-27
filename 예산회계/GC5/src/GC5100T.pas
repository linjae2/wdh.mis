unit GC5100T;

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
   Variants,
   Grids,
   DBGrids,
   StdCtrls,
   Buttons,
   DBCtrls,
   ExtCtrls,
   Db,
   DBClient,
   Mask,
   ComCtrls,
   ADODB;

type
   TGC5100S = class(TForm)
      DS1: TDataSource;
      Panel9: TPanel;
      Panel3: TPanel;
      Panel5: TPanel;
      Panel7: TPanel;
      Panel6: TPanel;
      Panel8: TPanel;
      StaticText1: TStaticText;
      pn_cond: TPanel;
      Label2: TLabel;
      Label3: TLabel;
      Label5: TLabel;
      Label6: TLabel;
      Label4: TLabel;
      ed_Dept: TEdit;
      dblcombx_dept: TDBLookupComboBox;
      dblcombx_Bud_Cd: TDBLookupComboBox;
      ed_Acct: TEdit;
      dblcombx_Acct_cd: TDBLookupComboBox;
      dblcombx_Act_Step: TDBLookupComboBox;
      bbt_select: TBitBtn;
      pn_master: TPanel;
      Bevel1: TBevel;
      Label10: TLabel;
      Label12: TLabel;
      Label15: TLabel;
      sp_kbn: TSpeedButton;
      pn_key: TPanel;
      Label1: TLabel;
      Label8: TLabel;
      dbed_acct: TDBEdit;
      dblcombx_acct: TDBLookupComboBox;
      dbed_Dept: TDBEdit;
      dblcombx_cost_unt: TDBLookupComboBox;
      dbed_chg_rsn: TDBEdit;
      dbme_comments: TDBMemo;
      dbed_req_mony: TDBEdit;
      dbed_req_Q1: TDBEdit;
      dbed_req_Q2: TDBEdit;
      dbed_req_Q3: TDBEdit;
      dbed_req_Q4: TDBEdit;
      pn_ctrl: TPanel;
      Label9: TLabel;
      lbl_ctrl_caption: TLabel;
      dbed_ctrl_mony: TDBEdit;
      dbed_ctrl_rsn: TDBEdit;
      dbed_base_bud: TDBEdit;
      dbed_allo_Q1: TDBEdit;
      dbed_allo_Q2: TDBEdit;
      dbed_allo_Q3: TDBEdit;
      dbed_allo_Q4: TDBEdit;
      dbed_allo_Q5: TDBEdit;
      pn_job: TPanel;
      bbt_New: TBitBtn;
      bbt_save: TBitBtn;
      bbt_delete: TBitBtn;
      bbt_print: TBitBtn;
      bbt_view: TBitBtn;
      bbt_Detail: TBitBtn;
      bbt_Exit: TBitBtn;
      bbt_undo: TBitBtn;
      ed_YR: TEdit;
      up_YR: TUpDown;
      Label17: TLabel;
      DBEdit2: TDBEdit;
      BitBtn1: TBitBtn;
      CDSet1: TADOQuery;
      CDSet2: TADOQuery;
      CDSet2LuBUD_CD: TStringField;
      CDSet2LuCOST_UNT: TStringField;
      CDSet2LuACCT_CD: TStringField;
      CDSet2LuACT_STEP: TStringField;
      CDSet2caACT_STEP: TStringField;
      CDSet2ACT_STEP: TStringField;
      CDSet2LuACCT_BUD: TStringField;
      CDSet2FIS_YR: TStringField;
      CDSet2COST_UNT: TStringField;
      CDSet2ACCT_CD: TStringField;
      CDSet2BUD_CD: TStringField;
      CDSet2COMMENTS: TStringField;
      CDSet2PRE_ALLO_MONY: TFloatField;
      CDSet2REQ_MONY: TFloatField;
      CDSet2CTRL_MONY: TFloatField;
      CDSet2ALLO_MONY: TFloatField;
      CDSet2REQ_Q1: TFloatField;
      CDSet2REQ_Q2: TFloatField;
      CDSet2REQ_Q3: TFloatField;
      CDSet2REQ_Q4: TFloatField;
      CDSet2BASE_BUD: TFloatField;
      CDSet2ALLO_Q1: TFloatField;
      CDSet2ALLO_Q2: TFloatField;
      CDSet2ALLO_Q3: TFloatField;
      CDSet2ALLO_Q4: TFloatField;
      CDSet2ALLO_Q5: TFloatField;
      CDSet2BUD_SEQNO: TStringField;
      CDSet2LuBUD_CALC: TStringField;
      CDSet2PRE_COMMENTS: TStringField;
      CDSet2CHG_RSN: TStringField;
      CDSet2CTRL_RSN: TStringField;
      CDSet2REL_MONY: TFloatField;
      CDSet2HOSPI: TStringField;
      DBGrid1: TDBGrid;
      pn_view: TPanel;
      CDSet1LuBUD_CD: TStringField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet1caACT_STEP: TStringField;
      CDSet1ACT_STEP: TStringField;
      CDSet1LuACCT_BUD: TStringField;
      CDSet1FIS_YR: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1BUD_CD: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1PRE_ALLO_MONY: TFloatField;
      CDSet1LuACT_STEP: TStringField;
      CDSet1REQ_MONY: TFloatField;
      CDSet1CTRL_MONY: TFloatField;
      CDSet1ALLO_MONY: TFloatField;
      CDSet1REQ_Q1: TFloatField;
      CDSet1REQ_Q2: TFloatField;
      CDSet1REQ_Q3: TFloatField;
      CDSet1REQ_Q4: TFloatField;
      CDSet1BASE_BUD: TFloatField;
      CDSet1ALLO_Q1: TFloatField;
      CDSet1ALLO_Q2: TFloatField;
      CDSet1ALLO_Q3: TFloatField;
      CDSet1ALLO_Q4: TFloatField;
      CDSet1ALLO_Q5: TFloatField;
      CDSet1REL_MONY: TFloatField;
      CDSet1LuBUD_CALC: TStringField;
      CDSet1CHG_RSN: TStringField;
      CDSet1PRE_COMMENTS: TStringField;
      CDSet1CTRL_RSN: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1LUHOSPI: TStringField;
      CDSet1RECORD_TYPE: TStringField;
      CDSet1BUD_SEQNO: TStringField;
      BitBtn2: TBitBtn;
      BitBtn4: TBitBtn;
      BitBtn3: TBitBtn;
      Edit1: TEdit;
      bbt_Excel: TBitBtn;
      Panel1: TPanel;
      Panel2: TPanel;
      Label13: TLabel;
      Label7: TLabel;
      ed_viewYR: TEdit;
      UpDown2: TUpDown;
      ed_RpcAcct: TEdit;
      dblcombx_RpcAcct: TDBLookupComboBox;
      bbt_Cancel: TBitBtn;
      BitBtn5: TBitBtn;
      Panel4: TPanel;
      DS2: TDataSource;
      DBGrid2: TDBGrid;
      Panel10: TPanel;
      bbt_Add: TBitBtn;
      bbt_Replace: TBitBtn;
      BitBtn6: TBitBtn;
      cb_rptkind: TComboBox;
      pl_dept: TPanel;
      Label11: TLabel;
      ed_RpcDept: TEdit;
      dblcombx_RpcDept: TDBLookupComboBox;
      BitBtn7: TBitBtn;
      CDSet1caDetailExists: TStringField;
      procedure bbt_selectClick(Sender: TObject);
      procedure ed_AcctChange(Sender: TObject);
      procedure dblcombx_Acct_cdClick(Sender: TObject);
      procedure ed_DeptChange(Sender: TObject);
      procedure dblcombx_deptClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure bbt_DetailClick(Sender: TObject);
      procedure bbt_NewClick(Sender: TObject);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure bbt_saveClick(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure bbt_viewClick(Sender: TObject);
      procedure bbt_AddClick(Sender: TObject);
      procedure bbt_ReplaceClick(Sender: TObject);
      procedure bbt_CancelClick(Sender: TObject);
      procedure bbt_ExitClick(Sender: TObject);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure dblcombx_Bud_CdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_printClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure dbed_req_Q4KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbed_req_monyExit(Sender: TObject);
      procedure CDSet1ACT_STEPChange(Sender: TField);
      procedure sp_kbnClick(Sender: TObject);
      procedure bbt_undoClick(Sender: TObject);
      procedure ed_RpcAcctChange(Sender: TObject);
      procedure dblcombx_RpcAcctClick(Sender: TObject);
      procedure CDSet1BASE_BUDSetText(Sender: TField; const Text: string);
      procedure dbed_allo_Q5KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed_viewYRExit(Sender: TObject);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure BitBtn1Click(Sender: TObject);
      procedure dblcombx_acctClick(Sender: TObject);
      procedure dblcombx_cost_untClick(Sender: TObject);
      procedure dbed_acctChange(Sender: TObject);
      procedure BitBtn2Click(Sender: TObject);
      procedure BitBtn3Click(Sender: TObject);
      procedure BitBtn4Click(Sender: TObject);
      procedure BitBtn5Click(Sender: TObject);
      procedure dblcombx_cost_untKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dblcombx_acctKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbed_DeptChange(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure BitBtn6Click(Sender: TObject);
      procedure ed_RpcDeptChange(Sender: TObject);
      procedure dblcombx_RpcDeptClick(Sender: TObject);
      procedure BitBtn7Click(Sender: TObject);
    procedure ed_YRChange(Sender: TObject);

   private
      { Private declarations }
      sw_append: boolean;

      sw_Auto: boolean;

      procedure CheckPriorBUDGET(AKbn: string);
      function IsFieldNull(ACDField, ANMField: TField;
         ACaption: string): Boolean;
      procedure pc_Cdset_pro(CDSet: TADOQuery; st_Yr, st_Budseq, st_CostUnit, st_Acctcd, st_Budcd, st_ActStep: string);
      function fc_Cdset_ChangeCount: Integer;
      function fc_ExecBudProc_pro(lQuery: TADOQuery; st_step: string; st_del: string): Integer; // 실행예산 저장루틴
      procedure pc_ExecBud_pro(lQuery: TADOQuery; st_base_bud: Double; st_Mon: string);
      function fc_Save_Pro: Boolean;
      function fc_CesetDelete_pro: Boolean;       // 참조대체일경우 삭제루틴


///// 2007-07-16 (+)
      procedure InitControl;
      function  IsBetweenDate(dtNow: String): Boolean;

//////////

   public
      { Public declarations }
   end;

var
   GC5100S: TGC5100S;

implementation

uses GCCommon,
   mUtils,
   GC7DMT,
   GC5100T3,
   GC5100T1,
   GC5100T5,
   GC5100T6,
   GC9003T1,
   GC9002T1,
   GC5100T7
, DebugPrint, uLoggerConst, uLogger;

{$R *.DFM}

function TGC5100S.fc_CesetDelete_pro: Boolean;    // 참조대체일경우 삭제루틴
var
   lQuery: TADOQuery;
   llRc: Integer;
begin
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);

   try
      with CDSet1 do
      begin
         First;
         while not EOF do
         begin
            lQuery.Sql.Clear;
            lQuery.sql.add('DELETE FROM GCBGBGTT ');
            lQuery.sql.add(' WHERE FIS_YR     = ''' + FieldByName('FIS_YR').AsString + '''');
            lQuery.sql.add('   AND HOSPI      = ''' + FieldByName('HOSPI').AsString + '''');
            lQuery.sql.add('   AND COST_UNT   = ''' + FieldByName('COST_UNT').AsString + '''');
            lQuery.sql.add('   AND BUD_CD     = ''' + FieldByName('LuACCT_BUD').AsString + '''');
            lQuery.sql.add('   AND ACCT_CD    = ''' + FieldByName('ACCT_CD').AsString + '''');
            lQuery.sql.add('   AND BUD_SEQNO  = ' + FieldByName('BUD_SEQNO').AsString);
            lQuery.ExecSQL;
            //  실행예산 정보 처리함수 호출
            lQuery.Sql.Clear;
            lQuery.sql.add('UPDATE GCBGEXTT       ');
            lQuery.sql.add('   SET BASE_BUD   = 0 ');
            lQuery.sql.add('	WHERE FIS_YR     = ''' + FieldByName('FIS_YR').AsString + '''');
            lQuery.sql.add('   AND HOSPI      = ''' + FieldByName('HOSPI').AsString + '''');
            lQuery.sql.add('   AND COST_UNT   = ''' + FieldByName('COST_UNT').AsString + '''');
            lQuery.sql.add('   AND BUD_CD     = ''' + FieldByName('LuACCT_BUD').AsString + '''');
            lQuery.sql.add('   AND ACCT_CD    = ''' + FieldByName('ACCT_CD').AsString + '''');
            lQuery.sql.add('   AND BUD_SEQNO  = ' + FieldByName('BUD_SEQNO').AsString);
            lQuery.ExecSQL;
            Delete;
            Next;
         end;
      end;

   except
      on E: Exception do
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
   llRc := commit_work(lQuery);
   CDSet1.EnableControls;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   Result := True;
end;

function TGC5100S.fc_Save_Pro: Boolean;
var
   lQuery: TADOQuery;
   llRc: Integer;
   iCtrn_Mony, iBud_Based: Double;
begin
   Result := True;

   if fc_Cdset_ChangeCount = 0 then
      exit;

   if CDSet1.State in [dsInsert, dsEdit] then
      CDSet1.Post;

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);

   try
      with CDSet1 do
      begin
         DisableControls;
         First;
         while not EOF do
         begin
            lQuery.Sql.Clear;
            if Length(FieldByName('CTRL_MONY').AsString) = 0 then
               iCtrn_Mony := FieldByName('REQ_MONY').AsFloat
            else
               iCtrn_Mony := FieldByName('CTRL_MONY').AsFloat;
            if Length(FieldByName('BASE_BUD').AsString) = 0 then
               iBud_Based := 0
            else
               iBud_Based := FieldByName('BASE_BUD').AsFloat;

            // 추가일경우
            if FieldByName('RECORD_TYPE').AsString = 'I' then
            begin
               //  기본정보 처리함수 호출
               lQuery.sql.add(' INSERT INTO GCBGBGTT( FIS_YR ');
               lQuery.sql.add('                      ,HOSPI    ');
               lQuery.sql.add('                      ,COST_UNT  ');
               lQuery.sql.add('                      ,BUD_CD    ');
               lQuery.sql.add('                      ,ACCT_CD   ');
               lQuery.sql.add('                      ,BUD_SEQNO ');
               lQuery.sql.add('                      ,REGDTE    ');
               lQuery.sql.add('                      ,REG_USR   ');
               lQuery.sql.add('                      ,REQ_MONY  ');
               lQuery.sql.add('                      ,ALLO_MONY ');
               lQuery.sql.add('                      ,CTRL_MONY ');
               lQuery.sql.add('                      ,CTRL_RSN  ');
               lQuery.sql.add('                      ,ACT_STEP  ');
               lQuery.sql.add('                      ,COMMENTS  ');
               lQuery.sql.add('                      ,CHG_RSN   ');
               lQuery.sql.add('                      ,Q1        ');
               lQuery.sql.add('                      ,Q2        ');
               lQuery.sql.add('                      ,Q3        ');
               lQuery.sql.add('                      ,Q4)       ');
               lQuery.sql.add('       VALUES (          ');
               lQuery.sql.add('             rtrim(''' + FieldByName('FIS_YR').AsString + '''),');
               lQuery.sql.add('             rtrim(''' + FieldByName('HOSPI').AsString + '''),');
               lQuery.sql.add('             rtrim(''' + FieldByName('COST_UNT').AsString + '''),');
               lQuery.sql.add('             rtrim(''' + FieldByName('LuACCT_BUD').AsString + '''),');
               lQuery.sql.add('             rtrim(''' + FieldByName('ACCT_CD').AsString + '''),');
               lQuery.sql.add('             ' + FieldByName('BUD_SEQNO').AsString + ',');
               lQuery.sql.add('             CONVERT(VARCHAR(08), GETDATE(), 112),');
               lQuery.sql.add('             rtrim(''' + gUserId + '''),');
               lQuery.sql.add('             ' + FloatToSTr(FieldByName('REQ_MONY').AsFloat * 1000) + ',');
               lQuery.sql.add('             ' + FloatToSTr(iBud_Based * 1000) + ',');
               lQuery.sql.add('             ' + FloatToSTr(iCtrn_Mony * 1000) + ',');
               lQuery.sql.add('             rtrim(''' + FieldByName('CHG_RSN').AsString + '''),');
               lQuery.sql.add('             rtrim(''' + FieldByName('ACT_STEP').AsString + '''),');
               lQuery.sql.add('             rtrim(''' + FieldByName('COMMENTS').AsString + '''),');
               lQuery.sql.add('             rtrim(''' + FieldByName('CTRL_RSN').AsString + '''),');
               lQuery.sql.add('             ' + FloatToStr(FieldByName('REQ_Q1').AsFloat * 1000) + ',');
               lQuery.sql.add('             ' + FloatToStr(FieldByName('REQ_Q2').AsFloat * 1000) + ',');
               lQuery.sql.add('             ' + FloatToStr(FieldByName('REQ_Q3').AsFloat * 1000) + ',');
               lQuery.sql.add('             ' + FloatToStr(FieldByName('REQ_Q4').AsFloat * 1000) + ')');

               SQLWriter(lQuery);

               lQuery.ExecSQL;
            end
            else
               if FieldByName('RECORD_TYPE').AsString = 'E' then
            begin
               lQuery.sql.add(' UPDATE GCBGBGTT ');
               lQuery.sql.add('   	SET COMMENTS  = ''' + FieldByName('COMMENTS').AsString + ''',');
               lQuery.sql.add('   	    CHG_RSN   = ''' + FieldByName('CHG_RSN').AsString + ''',');
               lQuery.sql.add('   	    ACT_STEP  = ''' + FieldByName('ACT_STEP').AsString + ''',');
               lQuery.sql.add('   	    REQ_MONY  = ' + FloatToStr(FieldByName('REQ_MONY').AsFloat * 1000) + ',');
               lQuery.sql.add('   	    ALLO_MONY = ' + FloatToStr(iBud_Based * 1000) + ',');
               lQuery.sql.add('   	    CTRL_MONY = ' + FloatToStr(iCtrn_Mony * 1000) + ',');
               lQuery.sql.add('   	    CTRL_RSN  = ''' + FieldByName('CTRL_RSN').AsString + ''',');
               lQuery.sql.add('   	    Q1        = ' + FloatToStr(FieldByName('REQ_Q1').AsFloat * 1000) + ',');
               lQuery.sql.add('   	    Q2        = ' + FloatToStr(FieldByName('REQ_Q2').AsFloat * 1000) + ',');
               lQuery.sql.add('   	    Q3        = ' + FloatToStr(FieldByName('REQ_Q3').AsFloat * 1000) + ',');
               lQuery.sql.add('   	    Q4        = ' + FloatToStr(FieldByName('REQ_Q4').AsFloat * 1000) + '');
               lQuery.sql.add(' 	WHERE FIS_YR    = ''' + FieldByName('FIS_YR').AsString + '''');
               lQuery.sql.add('    AND HOSPI     = ''' + FieldByName('HOSPI').AsString + '''');
               lQuery.sql.add('    AND COST_UNT  = ''' + FieldByName('COST_UNT').AsString + '''');
               lQuery.sql.add('    AND BUD_CD    = ''' + FieldByName('LuACCT_BUD').AsString + '''');
               lQuery.sql.add('    AND ACCT_CD   = ''' + FieldByName('ACCT_CD').AsString + '''');

               SQLWriter(lQuery);

               lQuery.ExecSQL;
            end;

            //  실행예산 정보 처리함수 호출
            if FieldByName('RECORD_TYPE').AsString <> 'D' then
               fc_ExecBudProc_pro(lQuery, FieldByName('ACT_STEP').AsString, 'A');

            Next;
         end;
      end;

   except
      on E: Exception do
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
   llRc := commit_work(lQuery);
   CDSet1.Close;
   CDSet1.Open;
   CDSet1.EnableControls;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
   bbt_selectClick(nil);
   Result := True;
end;

procedure TGC5100S.pc_ExecBud_pro(lQuery: TADOQuery; st_base_bud: Double; st_Mon: string);
begin
  with CDSet1 do begin
    lQuery.Sql.Clear;
    lQuery.sql.add(' SELECT * FROM GCBGEXTT ');
    lQuery.sql.add('  WHERE FIS_YR     = ''' + FieldByName('FIS_YR').AsString + '''');
    lQuery.sql.add('    AND HOSPI      = ''' + FieldByName('HOSPI').AsString + '''');
    lQuery.sql.add('    AND COST_UNT   = ''' + FieldByName('COST_UNT').AsString + '''');
    lQuery.sql.add('    AND BUD_CD     = ''' + FieldByName('LuACCT_BUD').AsString + '''');
    lQuery.sql.add('    AND ACCT_CD    = ''' + FieldByName('ACCT_CD').AsString + '''');
    lQuery.sql.add('    AND BUD_SEQNO  = ' + FieldByName('BUD_SEQNO').AsString + '');
    lQuery.sql.add('    AND FIS_MONTH  = ''' + st_Mon + '''');
    SQLWriter(lQuery);
    lQuery.open;

    if lQuery.RecordCount > 0 then begin
      lQuery.Sql.Clear;
      lQuery.sql.add(' UPDATE GCBGEXTT   ');
      lQuery.sql.add('   SET BASE_BUD    = ' + FloatToSTr(st_base_bud * 1000));
      lQuery.sql.add('  WHERE FIS_YR     = ''' + FieldByName('FIS_YR').AsString + '''');
      lQuery.sql.add('    AND HOSPI      = ''' + FieldByName('HOSPI').AsString + '''');
      lQuery.sql.add('    AND COST_UNT   = ''' + FieldByName('COST_UNT').AsString + '''');
      lQuery.sql.add('    AND BUD_CD     = ''' + FieldByName('LuACCT_BUD').AsString + '''');
      lQuery.sql.add('    AND ACCT_CD    = ''' + FieldByName('ACCT_CD').AsString + '''');
      lQuery.sql.add('    AND BUD_SEQNO  = ' + FieldByName('BUD_SEQNO').AsString + '');
      lQuery.sql.add('   AND FIS_MONTH   = ''' + st_Mon + '''');
    end else
    begin
      // 기등록된걸 삭제하기 위함...(04-10-11)
      if (st_base_bud = 0) then Exit;
      lQuery.Sql.Clear;
      lQuery.sql.add(' INSERT INTO GCBGEXTT( FIS_YR       ');
      lQuery.sql.add('                      ,HOSPI        ');
      lQuery.sql.add('                      ,COST_UNT     ');
      lQuery.sql.add('                      ,BUD_CD       ');
      lQuery.sql.add('                      ,ACCT_CD      ');
      lQuery.sql.add('                      ,BUD_SEQNO    ');
      lQuery.sql.add('                      ,FIS_MONTH    ');
      lQuery.sql.add('                      ,BASE_BUD)    ');
      lQuery.sql.add('            VALUES (rtrim(''' + FieldByName('FIS_YR').AsString + '''), ');
      lQuery.sql.add('                    rtrim(''' + FieldByName('HOSPI').AsString + '''), ');
      lQuery.sql.add('                    rtrim(''' + FieldByName('COST_UNT').AsString + '''), ');
      lQuery.sql.add('                    rtrim(''' + FieldByName('LuACCT_BUD').AsString + '''), ');
      lQuery.sql.add('                    rtrim(''' + FieldByName('ACCT_CD').AsString + '''), ');
      lQuery.sql.add('                    ' + FieldByName('BUD_SEQNO').AsString + ',');
      lQuery.sql.add('                    rtrim(''' + st_Mon + '''),');
      lQuery.sql.add('                    ' + FloatToStr(st_base_bud * 1000) + ')');
    end;
    SQLWriter(lQuery);
    lQuery.ExecSQL;
  end;
end;

function TGC5100S.fc_ExecBudProc_pro(lQuery: TADOQuery; st_step: string; st_del: string): Integer; // 실행예산 저장루틴
begin
   with CDSet1 do
   begin
      // 입력완료일경우 기본예산을 0으로 바꿔준다.
      if st_step = '1' then
      begin
         // 실행예산 입력완료시 기본예산 0으로 수정한 건수
         lQuery.Sql.Clear;
         lQuery.sql.add('       UPDATE GCBGEXTT   ');
         lQuery.sql.add('          SET BASE_BUD   = 0      ');
         lQuery.sql.add('       	WHERE FIS_YR     = ''' + FieldByName('FIS_YR').AsString + '''');
         lQuery.sql.add('          AND HOSPI      = ''' + FieldByName('HOSPI').AsString + '''');
         lQuery.sql.add('          AND COST_UNT   = ''' + FieldByName('COST_UNT').AsString + '''');
         lQuery.sql.add('          AND BUD_CD     = ''' + FieldByName('BUD_CD').AsString + '''');
         lQuery.sql.add('          AND ACCT_CD    = ''' + FieldByName('ACCT_CD').AsString + '''');
         lQuery.sql.add('          AND BUD_SEQNO  = ' + FieldByName('BUD_SEQNO').AsString);

         SQLWriter(lQuery);

         lQuery.ExecSQL;

         // 실행예산 입력완료시 해당금액정보 없을경우 삭제
         lQuery.Sql.Clear;
         lQuery.sql.add('  DELETE FROM GCBGEXTT          ');
         lQuery.sql.add('       	WHERE FIS_YR     = ''' + FieldByName('FIS_YR').AsString + '''');
         lQuery.sql.add('          AND HOSPI      = ''' + FieldByName('HOSPI').AsString + '''');
         lQuery.sql.add('          AND COST_UNT   = ''' + FieldByName('COST_UNT').AsString + '''');
         lQuery.sql.add('          AND BUD_CD     = ''' + FieldByName('BUD_CD').AsString + '''');
         lQuery.sql.add('          AND ACCT_CD    = ''' + FieldByName('ACCT_CD').AsString + '''');
         lQuery.sql.add('          AND BUD_SEQNO  = ' + FieldByName('BUD_SEQNO').AsString);
         lQuery.sql.add('          AND ISNULL(BASE_BUD , 0) = 0                                 ');
         lQuery.sql.add('          AND ISNULL(ADD_BUD,   0) = 0                                 ');
         lQuery.sql.add('          AND ISNULL(TRANS_BUD, 0) = 0                                 ');
         lQuery.sql.add('          AND ISNULL(ESTI_MONY, 0) = 0                                 ');
         lQuery.sql.add('          AND ISNULL(USED_MONY, 0) = 0                                 ');

         SQLWriter(lQuery);

         lQuery.ExecSQL;
      end;

      if st_del <> 'D' then
      begin
         pc_ExecBud_pro(lQuery, FieldByName('ALLO_Q1').AsFloat, '01');
         pc_ExecBud_pro(lQuery, FieldByName('ALLO_Q2').AsFloat, '04');
         pc_ExecBud_pro(lQuery, FieldByName('ALLO_Q3').AsFloat, '07');
         pc_ExecBud_pro(lQuery, FieldByName('ALLO_Q4').AsFloat, '10');
         pc_ExecBud_pro(lQuery, FieldByName('ALLO_Q5').AsFloat, '99');
      end;
   end;
end;

function TGC5100S.fc_Cdset_ChangeCount: Integer;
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
         if FieldByName('RECORD_TYPE').AsString <> 'Q' then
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

procedure TGC5100S.pc_Cdset_pro(CDSet: TADOQuery; st_Yr, st_Budseq, st_CostUnit, st_Acctcd, st_Budcd, st_ActStep: string);
begin
   st_Budseq := Trim(st_Budseq) + '%';
   st_CostUnit := Trim(st_CostUnit) + '%';
   st_Acctcd := Trim(st_Acctcd) + '%';
   st_Budcd := Trim(st_Budcd) + '%';
   st_ActStep := Trim(st_ActStep) + '%';

   with CDSet do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT C.FIS_YR                         FIS_YR   ,        ');
      Sql.Add('        ISNULL(C.HOSPI,'''')             HOSPI    ,        ');
      Sql.Add('        ISNULL(C.COST_UNT,'''')          COST_UNT ,        ');
      Sql.Add('        ISNULL(C.ACCT_CD,'''')           ACCT_CD  ,        ');
      Sql.Add('        ISNULL(C.BUD_CD,'''')            BUD_CD   ,        ');
      Sql.Add('        CONVERT(VARCHAR(4), ISNULL(C.BUD_SEQNO,0)) BUD_SEQNO,        ');
      Sql.Add('        C.COMMENTS                       COMMENTS ,        ');
      Sql.Add('        A.PRE_COMMENTS                   PRE_COMMENTS,     ');
      Sql.Add('        ISNULL(C.ACT_STEP,'''')          ACT_STEP ,        ');
      Sql.Add('        C.CHG_RSN                        CHG_RSN  ,        ');
      Sql.Add('        C.CTRL_RSN                       CTRL_RSN ,        ');
      Sql.Add('        FLOOR(ISNULL(A.PRE_ALLO_MONY /1000,0)) PRE_ALLO_MONY,    ');
      Sql.Add('        FLOOR(ISNULL(C.REQ_MONY /1000, 0))      REQ_MONY ,        ');
      Sql.Add('        FLOOR(ISNULL(C.CTRL_MONY/1000, 0))      CTRL_MONY,        ');
      Sql.Add('        FLOOR(ISNULL(C.ALLO_MONY/1000, 0))      ALLO_MONY,        ');
      Sql.Add('        FLOOR(ISNULL(C.Q1/1000, 0))             REQ_Q1   ,        ');
      Sql.Add('        FLOOR(ISNULL(C.Q2/1000, 0))             REQ_Q2   ,        ');
      Sql.Add('        FLOOR(ISNULL(C.Q3/1000, 0))             REQ_Q3   ,        ');
      Sql.Add('        FLOOR(ISNULL(C.Q4/1000, 0))             REQ_Q4   ,        ');
      Sql.Add('        FLOOR(ISNULL(B.BASE_BUD/1000, 0))       BASE_BUD ,        ');
      Sql.Add('        FLOOR(ISNULL(B.Q1/1000, 0))             ALLO_Q1  ,        ');
      Sql.Add('        FLOOR(ISNULL(B.Q2/1000, 0))             ALLO_Q2  ,        ');
      Sql.Add('        FLOOR(ISNULL(B.Q3/1000, 0))             ALLO_Q3  ,        ');
      Sql.Add('        FLOOR(ISNULL(B.Q4/1000, 0))             ALLO_Q4  ,        ');
      Sql.Add('        FLOOR(ISNULL(B.Q5/1000, 0))             ALLO_Q5  ,        ');
      Sql.Add('        FLOOR(ISNULL(B.REL_MONY,0))             REL_MONY ,        ');
      Sql.Add('        ''Q''                                   RECORD_TYPE       ');
      Sql.Add('   FROM                                                    ');
      // 회계년도 1년전 기본예산 배정액
      Sql.Add('          (SELECT COST_UNT        COST_UNT,                ');
      Sql.Add('                  HOSPI           HOSPI   ,                ');
      Sql.Add('                  ACCT_CD         ACCT_CD ,                ');
      Sql.Add('                  BUD_CD          BUD_CD  ,                ');
      Sql.Add('                  BUD_SEQNO       BUD_SEQNO,               ');
      Sql.Add('                  COMMENTS        PRE_COMMENTS,            ');
      Sql.Add('                  CASE ACT_STEP WHEN ''1'' THEN 0 ELSE ISNULL(ALLO_MONY,0) END PRE_ALLO_MONY ');
      Sql.Add('             FROM GCBGBGTT ');
      Sql.Add('            WHERE FIS_YR      =  CONVERT(VARCHAR(4), CONVERT(NUMERIC(4), ''' + st_Yr + ''' ) - 1) ');
      Sql.Add('              AND CONVERT(VARCHAR(6),BUD_SEQNO) LIKE ''' + st_Budseq + '''    ');
      Sql.Add('              AND COST_UNT  LIKE  ''' + st_CostUnit + '''                       ');
      Sql.Add('              AND ACCT_CD   LIKE  ''' + st_Acctcd + '''                       ');
      Sql.Add('              AND BUD_CD    LIKE  ''' + st_Budcd + ''') A,                   ');
      // 회계년도 실행예산 배정액
      Sql.Add('          (SELECT FIS_YR            FIS_YR,                 ');
      Sql.Add('                  HOSPI             HOSPI   ,               ');
      Sql.Add('                  COST_UNT          COST_UNT,               ');
      Sql.Add('                  ACCT_CD           ACCT_CD ,               ');
      Sql.Add('                  BUD_CD            BUD_CD  ,               ');
      Sql.Add('                  BUD_SEQNO         BUD_SEQNO,              ');
      Sql.Add('                  SUM(ISNULL(BASE_BUD,0))     BASE_BUD,     ');
      Sql.Add('                  SUM(CASE FLOOR((CONVERT(NUMERIC(2), FIS_MONTH) -1) / 3)  * 3 + 1  WHEN 1  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q1, ');
      Sql.Add('                  SUM(CASE FLOOR((CONVERT(NUMERIC(2), FIS_MONTH) -1) / 3)  * 3 + 1  WHEN 4  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q2, ');
      Sql.Add('                  SUM(CASE FLOOR((CONVERT(NUMERIC(2), FIS_MONTH) -1) / 3)  * 3 + 1  WHEN 7  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q3, ');
      Sql.Add('                  SUM(CASE FLOOR((CONVERT(NUMERIC(2), FIS_MONTH) -1) / 3)  * 3 + 1  WHEN 10 THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q4, ');
      Sql.Add('                  SUM(CASE FIS_MONTH  WHEN ''99'' THEN ISNULL(BASE_BUD,0) ELSE 0 END)   Q5 , ');
      Sql.Add('                  SUM(ISNULL(ADD_BUD, 0) + ISNULL(TRANS_BUD,0) + ISNULL(ESTI_MONY,0) )  REL_MONY ');
      Sql.Add('             FROM GCBGEXTT                                 ');
      Sql.Add('            WHERE FIS_YR       =  ''' + st_Yr + '''                    ');
      Sql.Add('              AND CONVERT(VARCHAR(6),BUD_SEQNO) LIKE  ''' + st_Budseq + '''  ');
      Sql.Add('              AND COST_UNT  LIKE  ''' + st_CostUnit + '''                     ');
      Sql.Add('              AND ACCT_CD   LIKE  ''' + st_Acctcd + '''                      ');
      Sql.Add('              AND BUD_CD    LIKE  ''' + st_Budcd + '''                     ');
      Sql.Add('          GROUP BY FIS_YR, HOSPI, COST_UNT, ACCT_CD, BUD_CD, BUD_SEQNO  ) B, ');
      // 회계년도 기본예산
      Sql.Add('         (SELECT  FIS_YR          FIS_YR  ,         ');
      Sql.Add('                  HOSPI           HOSPI   ,         ');
      Sql.Add('                  COST_UNT        COST_UNT,         ');
      Sql.Add('                  ACCT_CD         ACCT_CD ,         ');
      Sql.Add('                  BUD_CD          BUD_CD  ,         ');
      Sql.Add('                  BUD_SEQNO       BUD_SEQNO,        ');
      Sql.Add('                  ACT_STEP        ACT_STEP,         ');
      Sql.Add('                  COMMENTS        COMMENTS,         ');
      Sql.Add('                  CHG_RSN         CHG_RSN ,         ');
      Sql.Add('                  CTRL_RSN        CTRL_RSN,         ');
      Sql.Add('                  ISNULL(REQ_MONY,0)        REQ_MONY,         ');
      Sql.Add('                  ISNULL(CTRL_MONY,0)       CTRL_MONY,        ');
      Sql.Add('                  CASE ACT_STEP WHEN ''1'' THEN 0 ELSE ISNULL(ALLO_MONY,0) END     ALLO_MONY,');
      Sql.Add('                  ISNULL(Q1,0)   Q1,                                             ');
      Sql.Add('                  ISNULL(Q2,0)   Q2,                                             ');
      Sql.Add('                  ISNULL(Q3,0)   Q3,                                             ');
      Sql.Add('                  ISNULL(Q4,0)   Q4                                              ');
      Sql.Add('            FROM  GCBGBGTT                                                       ');
      Sql.Add('            WHERE FIS_YR      =   ''' + st_Yr + '''                              ');
      Sql.Add('              AND CONVERT(VARCHAR(6), BUD_SEQNO) LIKE  ''' + st_Budseq + '''     ');
      Sql.Add('              AND COST_UNT  LIKE  ''' + st_CostUnit + '''                        ');
      Sql.Add('              AND ACCT_CD   LIKE  ''' + st_Acctcd + '''                          ');
      Sql.Add('              AND ACT_STEP  LIKE  ''' + st_ActStep + '''                         ');
      Sql.Add('              AND BUD_CD    LIKE  ''' + st_Budcd + ''') C                        ');
      Sql.Add(' WHERE C.FIS_YR    *= B.FIS_YR                                                   ');
      Sql.Add('   AND C.COST_UNT  *= B.COST_UNT                                                 ');
      Sql.Add('   AND C.ACCT_CD   *= B.ACCT_CD                                                  ');
      Sql.Add('   AND C.BUD_CD    *= B.BUD_CD                                                   ');
      Sql.Add('   AND C.BUD_SEQNO *= B.BUD_SEQNO                                                ');
      Sql.Add('   AND C.HOSPI     *= B.HOSPI                                                    ');
      Sql.Add('   AND C.COST_UNT  *= A.COST_UNT                                                 ');
      Sql.Add('   AND C.ACCT_CD   *= A.ACCT_CD                                                  ');
      Sql.Add('   AND C.BUD_CD    *= A.BUD_CD                                                   ');
      Sql.Add('   AND C.BUD_SEQNO *= A.BUD_SEQNO                                                ');
      Sql.Add('   AND C.HOSPI     *= A.HOSPI                                                    ');
      Sql.Add(' ORDER BY C.BUD_CD, C.ACCT_CD, C.COST_UNT                                        ');

      SQLWriter(CDset);
      LogWrite(TraceValue, 'TGC5100S', 'pc_Cdset_pro' + CRLF + SQLDebug(CDSet1));
      Open;
   end;
end;

(*---------------------------------------------------------------------
   함수명 : IsFieldNull(ACDField, ANMField: TField; ACaption: String) : Boolean;
   개요   : 기본정보의 필수입력항목 체크
   인수   : ACDField: TField (코드   필드)
            ANMField: TField (코드명 필드)
            ACaption: TString(코드오류시 Display 내용 )
-----------------------------------------------------------------------*)

function TGC5100S.IsFieldNull(ACDField, ANMField: TField; ACaption: string): Boolean;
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

(*******************************************************************)
(* 함수명  : CheckPriorBUDGET                                      *)
(* 개요    : 참조년도에 대한 예산내역을 현재 예산년도에 Copy해줌   *)
(* 인수값  : AKbn  : 1.참조, 2.대체                                *)
(* 사용RPC : gca_sel_GCBGBGTT01                                    *)
(*******************************************************************)

procedure TGC5100S.CheckPriorBUDGET(AKbn: string);
var
   BeforeRec: TBookMark;
begin
   Self.Enabled := False;
   try
      Screen.Cursor := crHourGlass;

      BeforeRec := nil;

      if CDSet2.IsEmpty then
      begin
         MessageDlgTimer('참조내역이 없습니다.');
         Screen.Cursor := crDefault;
         abort;
      end;

      if CDSet1.Active = False then
      begin
         MessageDlgTimer('참조내역이 없습니다.');
         Screen.Cursor := crDefault;
         abort;
      end;

      CDSet1.DisableControls;
      CDSet2.DisableControls;

      if not CDSet2.Active or (CDSet2.RecordCount = 0) then
      begin
         MessageDlg('참조년도에 대한 예산내역이 없습니다.', mtInformation, [mbOK], 0);
         ed_ViewYR.SetFocus;
         HideWait;
         Abort;
      end;

      Application.ProcessMessages;

      if AKbn = '2' then
      begin                                       //대체일경우
         CDSet1.DisableControls;
         if fc_CesetDelete_pro = False then
            exit;
      end;

      (* 현재 자료가 있으면 마지막행의 BookMark저장 *)
      if not (CDSet1.IsEmpty) then
      begin
         CDSet1.Last;
         BeforeRec := CDSet1.GetBookmark;
      end;

      with CDSet2 do
      begin
         First;
         while not EOF do
         begin
            if not (CDSet1.Active) then
               CDSet1.Active := True;

            sw_Auto := True;
            CDSet1.Append;
            //전년내역을 올해내역에 대입한다.
            CDSet1.FieldByName('HOSPI').AsString := FieldByName('HOSPI').AsString; // 사업장
            CDSet1.FieldByName('COST_UNT').AsString := FieldByName('COST_UNT').AsString; // 책임회계단위
            CDSet1.FieldByName('ACT_STEP').AsString := '1'; // 처리단계
            CDSet1.FieldByName('BUD_CD').AsString := FieldByName('BUD_CD').AsString; // 편성코드
            CDSet1.FieldByName('ACCT_CD').AsString := FieldByName('ACCT_CD').AsString; // 계정코드
            CDSet1.FieldByName('BUD_SEQNO').Value := FieldByName('BUD_SEQNO').AsString; // 항목번호
            CDSet1.FieldByName('REQ_MONY').AsFloat := FieldByName('REQ_MONY').AsFloat; // 총요구(=배정금액)
            CDSet1.FieldByName('REQ_Q1').AsFloat := FieldByName('REQ_Q1').AsFloat; // 1분기요구(1분기배정)
            CDSet1.FieldByName('REQ_Q2').AsFloat := FieldByName('REQ_Q2').AsFloat; // 2분기요구(2분기배정)
            CDSet1.FieldByName('REQ_Q3').AsFloat := FieldByName('REQ_Q3').AsFloat; // 3분기요구(3분기배정)
            CDSet1.FieldByName('REQ_Q4').AsFloat := FieldByName('REQ_Q4').AsFloat; // 4분기요구(4분기배정+수시배정)
            CDSet1.FieldByName('CTRL_MONY').AsFloat := FieldByName('CTRL_MONY').AsFloat; // 조정액 -default(배정금액)
            CDSet1.FieldByName('BASE_BUD').AsFloat := 0;
            CDSet1.FieldByName('ALLO_Q1').AsFloat := 0;
            CDSet1.FieldByName('ALLO_Q2').AsFloat := 0;
            CDSet1.FieldByName('ALLO_Q3').AsFloat := 0;
            CDSet1.FieldByName('ALLO_Q4').AsFloat := 0;
            CDSet1.FieldByName('ALLO_Q5').AsFloat := 0;

            CDSet2.Next;
            Application.ProcessMessages;
         end;

         Self.Enabled := True;
      end;

      (* 최초 참조한 행으로 이동한다. *)
      if BeforeRec <> nil then
      begin
         CDSet1.GotoBookmark(BeforeRec);          (* 이전  BookMark가 있으면 다음행으로 *)
         CDSet1.Next;
         CDSet1.FreeBookmark(BeforeRec);
      end
      else
         CDSet1.First;

      pn_view.Visible := False;
      pn_Cond.Enabled := True;
      pn_Master.Enabled := True;
      pn_Job.Enabled := True;
      DBGrid1.Enabled := True;
      dbed_req_mony.SetFocus;

   finally
      Self.Enabled := True;
      sw_Auto := False;
      HideWait;
      CDSet1.EnableControls;
      CDSet2.EnableControls;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC5100S.bbt_selectClick(Sender: TObject);
begin
     sw_append := True;

     try
        Screen.Cursor := crHourGlass;
        pc_Cdset_pro(CDSet1,
                     ed_YR.Text,
                     '1',
                     ed_Dept.Text,
                     ed_Acct.Text,
                     VarToStr(dblcombx_bud_cd.KeyValue),
                     VarToStr(dblcombx_act_step.KeyValue));
        if not (CDSet1.Eof) then begin
           (*계정과목+부서는 수정할수 없도록 비활성화 *)
           DetailEnabledChange(Self, pn_Key, False);
           pn_Master.Enabled := True;
           DBGrid1.Color := clWindow;
           DBGrid1.SetFocus;
           CDSet1.First;
        end
        else
            MessageDlg('조회자료가 존재하지 않습니다', mtInformation, [mbOK], 0);

     finally
            Screen.Cursor := crDefault;
            CDSet1.EnableControls;
     end;
end;

procedure TGC5100S.ed_AcctChange(Sender: TObject);
begin
   dblcombx_acct_cd.KeyValue := ed_acct.Text;
end;

procedure TGC5100S.dblcombx_Acct_cdClick(Sender: TObject);
begin
   ed_acct.Text := dblcombx_acct_cd.KeyValue;
end;

procedure TGC5100S.ed_DeptChange(Sender: TObject);
begin
   dblcombx_Dept.KeyValue := ed_Dept.Text;
end;

procedure TGC5100S.dblcombx_deptClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC5100S.FormShow(Sender: TObject);
///////////////// 2007-07-16 (*)
begin
{
var
   sSerDateTime: string;
begin

   sSerDateTime := GetSysDate;                    //서버의 현재일시을 변수에 Set

   // 의료기기 예산신청화면은 당해년도 8월 ~ 9월말이전만 사용부서에서 사용가능

   if (((StrToDate(Copy(sSerDateTime,1,10))) > (StrToDate(Copy(sSerDateTime, 1, 4) + '-09-30'))) or
      ((StrToDate(Copy(sSerDateTime,1,10))) < (StrToDate(Copy(sSerDateTime, 1, 4) + '-08-01')))) and (s_Dept_Nm <> '22CA') then
   begin
      pn_master.Enabled := False;
      dbed_req_mony.Enabled := False;
      dbed_req_Q1.Enabled := False;
      dbed_req_Q2.Enabled := False;
      dbed_req_Q3.Enabled := False;
      dbed_req_Q4.Enabled := False;
      dbed_ctrl_mony.Enabled := False;
      dbed_ctrl_rsn.Enabled := False;
      dbed_base_bud.Enabled := False;
      dbed_allo_Q1.Enabled := False;
      dbed_allo_Q2.Enabled := False;
      dbed_allo_Q3.Enabled := False;
      dbed_allo_Q4.Enabled := False;
      bbt_Detail.Enabled := False;
      bbt_view.Enabled := False;
      bbt_New.Enabled := False;
      bbt_undo.Enabled := False;
      bbt_save.Visible := False;
//      pn_job.Enabled := False;
//      GC5100.Enabled := False;
//      GC5300.Enabled := False;
//      sp_GC5300.Visible := False;
   end;
}
////////////////////////////////////////////////////


   sw_append := False;

   ed_Dept.Text := gUserDept;

   ed_RpcDept.Text := gUserDept;

   (* 회계년도 설정 *)
   ed_YR.Text := IntToStr(StrToInt(Copy(gSysDate_1, 1, 4)) + 1);

   if (gUserDept = gsPL) or (gUserID = '2017147') then
      Exit;

   (* 일반 사용부서 - 확인배정 권한 없음.    *)
   (*               - 자기부서만 볼수 있음.. *)
   (* 예산과가 아닐 경우 조건에 부서 수정불가능 *)
   (* 사용자 LogIn 부서 Default 보여줌. *)

   pl_dept.Enabled := False;

   ed_Dept.Text := gUserDept;
   dblcombx_Dept.ReadOnly := True;
   ed_Dept.ReadOnly := True;
   ed_Dept.TabStop := False;
   dblcombx_Dept.TabStop := False;
   ed_Dept.Color := $00DADADA;
   dblcombx_Dept.Color := $00DADADA;

   (*DetailEnabledChange-사용자 정의함수 -GCCommon.pas *)
   (* 사용부서는 조정액. 배정액 비활성화 *)
   DetailEnabledChange(Self, pn_ctrl, False);

   (* 예산과 아니면 조정내역 보이지 않음 *)
   lbl_ctrl_caption.Visible := False;
   dbed_Ctrl_mony.Visible := False;
   dbed_Ctrl_rsn.Visible := False;
   DBGrid1.Columns[11].Visible := False;

   (* 전체일괄처리 버튼 숨김 *)
   sp_Kbn.Visible := False;
end;

procedure TGC5100S.CDSet1CalcFields(DataSet: TDataSet);
var
   CDSet: TADOQuery;
begin
   CDSet1.FieldByName('caACT_STEP').AsString := CDSet1.FieldByName('LuACT_STEP').AsString;

   // 상세내역 건수 파악
   CDSet := TADOQuery.Create(Application);
   try
      CDSet.Connection := GC7DMS.ADOConnection1;

      with CDSet do
      begin
         Sql.Clear;
         Sql.Add(' SELECT ACCT_CD ');
         Sql.Add('   FROM GCBGBGDT        ');
         Sql.Add('  WHERE FIS_YR    = ''' + ed_YR.Text + '''');
         Sql.Add('    AND HOSPI     = ''' + GC5100S.CDSet1.FieldByName('HOSPI').AsString + '''');
         Sql.Add('    AND COST_UNT  = ''' + GC5100S.CDSet1.FieldByName('COST_UNT').AsString + '''');
         Sql.Add('    AND ACCT_CD   = ''' + GC5100S.CDSet1.FieldByName('ACCT_CD').AsString + '''');
         Sql.Add('    AND BUD_CD    LIKE ''' + GC5100S.CDSet1.FieldByName('BUD_CD').AsString + '''');
         Open;

         if isEmpty then
            CDSet1.FieldByName('caDetailExists').AsString := 'N'
         else
            CDSet1.FieldByName('caDetailExists').AsString := 'Y'
      end;

   finally
      CDSet.Close;
      CDSet.Free;
   end;

end;

procedure TGC5100S.CDSet1AfterScroll(DataSet: TDataSet);
begin
   try
      if CDSet1.FieldByName('RECORD_TYPE').AsString = 'I' then
         DetailEnabledChange(Self, pn_Key, True)
      else
         DetailEnabledChange(Self, pn_Key, False);

      bbt_Delete.Enabled := True;
      if (gUserDept = gsPL) or (gUserID = gsAdmin) then
         Exit;

      (* 일반 사용부서는 확인완료된 것에 대해서는 삭제,수정권한 없음 *)
      if CDSet1.FieldByName('ACT_STEP').AsString = '2' then
      begin
         bbt_Delete.Enabled := False;
         CDSet1.EnableControls;
      end;

      (*   신규등록한것이 아니면 계정,부서입력할수 없음. *)
      dbed_Dept.Enabled := (CDSet1.FieldByName('BUD_SEQNO').AsString = '0');
      dblcombx_cost_unt.Enabled := (CDSet1.FieldByName('BUD_SEQNO').AsString = '0');

   finally
      if Assigned(GC5100S3) or Assigned(GC5100S6) then
         bbt_Detail.Click;
   end;

end;

procedure TGC5100S.bbt_DetailClick(Sender: TObject);
var
   CDSet: TADOQuery;
begin
   // 현재 마스터 내용을 우선 저장한다.
   // detail 저장할때 에러나기때문에..
   if bbt_save.Enabled then
      bbt_save.Click;

   try
      if CDSet1.IsEmpty then
         Exit;

      if CDSet1.FieldByName('ACCT_CD').AsString <> '12350' then
      begin

         if not Assigned(GC5100S3) then
            GC5100S3 := TGC5100S3.Create(Self);

         with GC5100S3 do
         begin
            //회계년도를 가져오는 부분 추가 2002.05.06
            pn_YR.Caption := GC5100S.CDSet1.FieldByName('FIS_YR').AsString;
            sttxt_Dept.Caption := GC5100S.CDSet1.FieldByName('COST_UNT').AsString + ' - ' +
               GC5100S.CDSet1.FieldByName('LuCOST_UNT').AsString;
            sttxt_Acct.Caption := GC5100S.CDSet1.FieldByName('ACCT_CD').AsString + ' - ' +
               GC5100S.CDSet1.FieldByName('LuACCT_CD').AsString;
            sttxt_BudSum.Caption := FormatFloat('#,##0', GC5100S.CDSet1.FieldByName('REQ_MONY').AsFloat);
            sttxt_Bud.Caption := FormatFloat('#,##0', GC5100S.CDSet1.FieldByName('BASE_BUD').AsFloat);
            {
            // 상세내역 건수 파악
            CDSet := TADOQuery.Create(Application);
            CDSet.Connection := GC7DMS.ADOConnection1;

            with CDSet do
            begin
               Sql.Clear;
               Sql.Add('      SELECT  FIS_YR	,        ');
               Sql.Add('              HOSPI     ,     ');
               Sql.Add('              COST_UNT  ,     ');
               Sql.Add('              BUD_CD	,        ');
               Sql.Add('              ACCT_CD	,      ');
               Sql.Add('              CONVERT(VARCHAR(4), BUD_SEQNO)  BUD_SEQNO,  ');
               Sql.Add('              SEQNO        ,  ');
               Sql.Add('              COMMENTS     ,  ');
               Sql.Add('              ISNULL(REQ_MONY/1000, 0) REQ_MONY, ');
               Sql.Add('              CHG_RSN,         ');
               Sql.Add('              ''Q'' RECORD_TYPE ');
               Sql.Add('         FROM GCBGBGDT        ');
               Sql.Add('              WHERE FIS_YR     = ''' + ed_YR.Text + '''');
               Sql.Add('              AND HOSPI        = ''' + GC5100S.CDSet1.FieldByName('HOSPI').AsString + '''');
               Sql.Add('              AND COST_UNT     = ''' + GC5100S.CDSet1.FieldByName('COST_UNT').AsString + '''');
               Sql.Add('              AND ACCT_CD      = ''' + GC5100S.CDSet1.FieldByName('ACCT_CD').AsString + '''');
               Sql.Add('              AND BUD_CD    LIKE ''' + GC5100S.CDSet1.FieldByName('BUD_CD').AsString + '''');
               Open;
            end;

            if CDSet.RecordCount <= 0 then
            begin
               if MessageDlg('상세내역이 존재하지 않습니다.' + chr(13) +
                  '상세내역을 등록하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
                  Exit;
            end
            }
         end;
         GC5100S3.Show;                           // ShowModal;
         GC5100S3.FormShow(GC5100S3);
         //    GC5100S3.Free;
      end
      else
      begin

         if not Assigned(GC5100S6) then
            GC5100S6 := TGC5100S6.Create(Self);

         with GC5100S6 do
         begin
            //회계년도를 가져오는 부분 추가 2002.05.06
            pn_YR.Caption := GC5100S.CDSet1.FieldByName('FIS_YR').AsString;
            sttxt_Dept.Caption := GC5100S.CDSet1.FieldByName('COST_UNT').AsString + ' - ' +
               GC5100S.CDSet1.FieldByName('LuCOST_UNT').AsString;
            sttxt_Acct.Caption := GC5100S.CDSet1.FieldByName('ACCT_CD').AsString + ' - ' +
               GC5100S.CDSet1.FieldByName('LuACCT_CD').AsString;
            sttxt_BudSum.Caption := FormatFloat('#,##0', GC5100S.CDSet1.FieldByName('REQ_MONY').AsFloat);
            sttxt_Bud.Caption := FormatFloat('#,##0', GC5100S.CDSet1.FieldByName('BASE_BUD').AsFloat);
            {
            // 상세내역 건수 파악
            CDSet := TADOQuery.Create(Application);
            CDSet.Connection := GC7DMS.ADOConnection1;

            with CDSet do
            begin
               Sql.Clear;
               Sql.Add('SELECT  FIS_YR	, ');
               Sql.Add('        HOSPI     ,                                                             ');
               Sql.Add('        COST_UNT  ,                                                             ');
               Sql.Add('        BUD_CD	,                                                                ');
               Sql.Add('        ACCT_CD	,                                                              ');
               Sql.Add('        CONVERT(VARCHAR(4), BUD_SEQNO)  BUD_SEQNO,                              ');
               Sql.Add('        SEQNO        ,                                                          ');
               Sql.Add('        COMMENTS     ,                                                          ');
               Sql.Add('        ISNULL(REQ_MONY/1000, 0) REQ_MONY,                                      ');
               Sql.Add('        CHG_RSN,                                                                ');
               Sql.Add('        ''Q'' RECORD_TYPE                                                       ');
               Sql.Add('   FROM GCBGBGDT                                                                ');
               Sql.Add('  WHERE FIS_YR     = ''' + ed_YR.Text + '''                                     ');
               Sql.Add('  AND HOSPI        = ''' + GC5100S.CDSet1.FieldByName('HOSPI').AsString + '''');
               Sql.Add('  AND COST_UNT     = ''' + GC5100S.CDSet1.FieldByName('COST_UNT').AsString + '''');
               Sql.Add('  AND ACCT_CD      = ''' + GC5100S.CDSet1.FieldByName('ACCT_CD').AsString + '''');
               Sql.Add('  AND BUD_CD    LIKE ''' + GC5100S.CDSet1.FieldByName('BUD_CD').AsString + '''');
               Open;
            end;

            if CDSet.RecordCount <= 0 then
            begin
               if MessageDlg('상세내역이 존재하지 않습니다.' + chr(13) +
                  '상세내역을 등록하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
                  Exit;
            end
            }
         end;
         GC5100S6.Show;                           //Modal;
         GC5100S6.FormShow(GC5100S6);
         //    GC5100S6.Free;
      end;
   finally
      //Self.DBGrid1.SetFocus;
   end;
end;

procedure TGC5100S.sp_kbnClick(Sender: TObject);
var
   curRec: TBookMark;
begin
   if sp_Kbn.Tag = 1 then
   begin
      sp_kbn.Caption := '전체확인';
      sp_Kbn.Tag := 2;
   end
   else
      if sp_Kbn.Tag = 2 then
   begin
      sp_kbn.Caption := '전체취소';
      sp_Kbn.Tag := 1;
   end;

   curRec := CDSet1.GetBookmark;
   ShowWait(503, CDSet1);                         //기본 예산 요구단계일괄수정중입니다.
   Application.Processmessages;

   try
      //CDSet1.DisableControls;
      CDSet1.AfterScroll := nil;
      CDSet1.BeforePost := nil;
      CDSet1.First;

      while not (CDSet1.Eof) do
      begin
         (* 입력완료로 바뀔경우에 연관정보(추산/추가예산/전용예산)이 있으면 수정하지 않음 *)

         if not (CDSet1.FieldByName('REL_MONY').AsFloat <> 0) then
         begin
            if CDSet1.State = dsBrowse then
               CDSet1.Edit;

            if CDSet1.FieldByName('ACT_STEP').AsString <> IntToStr(sp_Kbn.Tag) then
            begin
               CDSet1.FieldByName('ACT_STEP').AsString := IntToStr(sp_Kbn.Tag);
            end;
         end;
         CDSet1.Next;
      end;

      if CDSet1.State in [dsEdit, dsInsert] then
         CDSet1.Post;

      CDSet1.GotoBookmark(curRec);
      //CDSet1.EnableControls;

   finally
      CDSet1.AfterScroll := CDSet1AfterScroll;
      CDSet1.AfterScroll := CDSet1BeforePost;

      HideWait;
   end;
end;

procedure TGC5100S.bbt_NewClick(Sender: TObject);
begin
   if sw_append = False then
   begin
      pc_Cdset_pro(CDSet1, '1900', 'a', 'a', 'a', 'a', 'a');
      sw_append := True;
   end;
   CDSet1.EnableControls;

   if not (CDSet1.Active) then
      CDSet1.Open;
   CDSet1.Append;
end;

procedure TGC5100S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('HOSPI').AsString := GetHospi(ed_Dept.Text);
   CDSet1.FieldByName('BUD_SEQNO').AsString := '1';
   CDSet1.FieldByName('RECORD_TYPE').AsString := 'I';
   (*신규생성시 Default정보는 상단 조회조건으로 설정 *)
   CDSet1.FieldByName('FIS_YR').AsString := ed_YR.Text;
   CDSet1.FieldByName('COST_UNT').AsString := ed_Dept.Text;
   CDSet1.FieldByName('ACT_STEP').AsString := '1';

   DetailEnabledChange(Self, pn_Key, True);
   pn_Master.Enabled := True;
   dblcombx_acct.Enabled := True;
   dbed_acct.SetFocus;
   dblcombx_cost_unt.Enabled := True;
   dbed_Dept.Enabled := True;
   dblcombx_cost_unt.Enabled := True;

   //기획예산과이거나 admin이 아니면 부서입력할수 없음.
   if (gUserDept = gsPL) or (gUserID = gsAdmin) then
      Exit;
   dbed_Dept.Enabled := False;
   dblcombx_cost_unt.Enabled := False;
end;

procedure TGC5100S.bbt_saveClick(Sender: TObject);
var
   bm: TBookMark;
begin
  try
    Screen.Cursor := crHourGlass;
    bm := CDSet1.GetBookmark;

    fc_Save_Pro;                                // 저장루틴

    if CDSet1.BookmarkValid(bm) then CDSet1.GotoBookmark(bm);
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGC5100S.bbt_deleteClick(Sender: TObject);
var
   lQuery: TADOQuery;
   llRc: Integer;
begin
   // 삭제여부 검사
   if cdset1.Active = False then
      exit;
   (* 사용부서는 확인완료된 사항에대해 삭제 불가능 *)
   if (CDSet1.FieldByName('ACT_STEP').AsString = '2') and (CDSet1.FieldByName('COST_UNT').AsString <> gsPL) and
      (gUserID <> gsAdmin) then
   begin
      MessageDlg('확인완료된 사항이므로 삭제가 불가능합니다.', mtInformation, [mbOK], 0);
      Exit;
   end;

   if CDSet1.FieldByName('REL_MONY').AsFloat <> 0 then
   begin
      if MessageDlg('전용or추산금액이 있거나 예산추산정보가 있는 항목입니다' + chr(13) +
         '기본예산정보를 삭제하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
         Exit;
   end
   else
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
         lQuery.sql.add('DELETE FROM GCBGBGTT                                             ');
         lQuery.sql.add(' WHERE FIS_YR     = ''' + FieldByName('FIS_YR').AsString + '''');
         lQuery.sql.add('   AND HOSPI      = ''' + FieldByName('HOSPI').AsString + '''');
         lQuery.sql.add('   AND COST_UNT   = ''' + FieldByName('COST_UNT').AsString + '''');
         lQuery.sql.add('   AND BUD_CD     = ''' + FieldByName('LuACCT_BUD').AsString + '''');
         lQuery.sql.add('   AND ACCT_CD    = ''' + FieldByName('ACCT_CD').AsString + '''');
         lQuery.sql.add('   AND BUD_SEQNO  = ' + FieldByName('BUD_SEQNO').AsString);
         lQuery.ExecSQL;
         // 기본예산 상세정보 삭제
         lQuery.Sql.Clear;
         lQuery.sql.add('DELETE FROM GCBGBGDT                                             ');
         lQuery.sql.add(' WHERE FIS_YR     = ''' + FieldByName('FIS_YR').AsString + '''');
         lQuery.sql.add('   AND HOSPI      = ''' + FieldByName('HOSPI').AsString + '''');
         lQuery.sql.add('   AND COST_UNT   = ''' + FieldByName('COST_UNT').AsString + '''');
         lQuery.sql.add('   AND BUD_CD     = ''' + FieldByName('LuACCT_BUD').AsString + '''');
         lQuery.sql.add('   AND ACCT_CD    = ''' + FieldByName('ACCT_CD').AsString + '''');
         lQuery.sql.add('   AND BUD_SEQNO  = ' + FieldByName('BUD_SEQNO').AsString);
         lQuery.ExecSQL;

         fc_ExecBudProc_pro(lQuery, '1', 'D');    // 실행예산 호출
      end;
   except
      on E: Exception do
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

procedure TGC5100S.CDSet1BeforePost(DataSet: TDataSet);
begin
   with CDSet1 do
   begin
      (* 입력데이터 필수입력사항 체크 *)
      if IsFieldNull(FieldByName('ACCT_CD'), FieldByName('LuACCT_CD'), '계정코드') then
      begin
         dbed_Acct.SetFocus;
         Abort;
      end;

      if IsFieldNull(FieldByName('COST_UNT'), FieldByName('LuCOST_UNT'), '부서') then
      begin
         dbed_Dept.SetFocus;
         Abort;
      end;

      if IsFieldNull(FieldByName('REQ_MONY'), nil, '요구금액') then
      begin
         dbed_Req_mony.SetFocus;
         Abort;
      end;
      (* 금액 오류 체크 *)
      if (FieldByName('REQ_Q1').AsFloat + FieldByName('REQ_Q2').AsFloat +
         FieldByName('REQ_Q3').AsFloat + FieldByName('REQ_Q4').AsFloat) <> 0 then
         if FieldByName('REQ_MONY').AsFloat
            <> (FieldByName('REQ_Q1').AsFloat + FieldByName('REQ_Q2').AsFloat +
            FieldByName('REQ_Q3').AsFloat + FieldByName('REQ_Q4').AsFloat) then
         begin
            MessageDlg('분기요구금액과 총요구금액이 일치하지 않습니다.', mtWarning, [mbOK], 0);
            dbed_req_mony.SetFocus;

            // 예산참조를 통한 자동입력중에는 에러발생후 계속진행하도록..
            if not sw_Auto then
               Abort;
         end;

      if FieldByName('BASE_BUD').AsFloat
         <> (FieldByName('ALLO_Q1').AsFloat + FieldByName('ALLO_Q2').AsFloat +
         FieldByName('ALLO_Q3').AsFloat + FieldByName('ALLO_Q4').AsFloat +
         FieldByName('ALLO_Q5').AsFloat) then
      begin
         MessageDlg('분기배정금액과 총배정금액이 일치하지 않습니다.', mtWarning, [mbOK], 0);
         dbed_base_bud.SetFocus;

         // 예산참조를 통한 자동입력중에는 에러발생후 계속진행하도록..
         if not sw_Auto then
            Abort;
      end;
      //입력완료일때 1차 조정액 Default 요구금액으로
      if ((FieldByName('CTRL_MONY').AsFloat = 0) and (FieldByName('ACT_STEP').AsString = '1')) then
         FieldByName('CTRL_MONY').AsFloat := FieldByName('REQ_MONY').AsFloat;
   end;
end;

procedure TGC5100S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   (* 4분기요구액란과 수시배정란이 아니면 enter시 tab키처럼 이동함 *)
   if (ActiveControl.Name = 'dbed_allo_Q5') or (ActiveControl.Name = 'dbed_req_Q4') then
      Exit;

   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5100S.CDSet1AfterClose(DataSet: TDataSet);
begin
   pn_Master.Enabled := False;
end;

procedure TGC5100S.DBGrid1DblClick(Sender: TObject);
begin
   if not (sp_kbn.Visible) then
      Exit;                                       // 확인단계 변경권한 없으면 Exit;
   if DBGrid1.SelectedIndex <> 0 then
      Exit;                                       // 확인여부란이 아니면 Exit;

   if CDSet1.State = dsBrowse then
      CDSet1.Edit;

   if CDSet1.FieldByName('ACT_STEP').AsString = '2' then
   begin                                          (* 확인완료 -> 입력완료 *)
      if CDSet1.FieldByName('REL_MONY').AsFloat <> 0 then
      begin
         if MessageDlg('전용or추산금액이 있거나 예산추산정보가 있는 항목입니다' + chr(13) +
            '기본예산정보를 확인완료를 취소하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
            Exit;
      end;
      CDSet1.FieldByName('ACT_STEP').AsString := '1'; (* 확인단계 변경 *)
   end
   else
      CDSet1.FieldByName('ACT_STEP').AsString := '2';
   dbed_base_bud.SetFocus;
end;

procedure TGC5100S.bbt_viewClick(Sender: TObject);
begin
   if ed_Dept.Text = EmptyStr then
   begin
      MessageDlg('상단에 부서를 입력해주십시오', mtWarning, [mbOK], 0);
      ed_Dept.SetFocus;
      Exit;
   end;

   ed_ViewYR.Text := IntToStr(StrToInt(Copy(ed_YR.Text, 1, 4)) - 1);
   //참조년도를 가져오기 위한 추가 사항. 2002.05.06
   //updown때문에 바로 가져 오지 못함.
   updown2.Position := StrToInt(Copy(ed_YR.Text, 1, 4)) - 1;
   ed_RpcAcct.Text := ed_Acct.Text;
   pn_Cond.Enabled := False;
   pn_Master.Enabled := False;
   pn_Job.Enabled := False;
   DBGrid1.Enabled := False;
   pn_view.Visible := True;
   pn_view.BringToFront;

   if CDSet1.Active then
      bbt_Replace.Enabled := (CDSet1.RecordCount > 0);

   ed_ViewYR.SetFocus;
end;

procedure TGC5100S.bbt_AddClick(Sender: TObject);
begin
   CheckPriorBUDGET('1');                         //참조자료를 추가한다.
end;

procedure TGC5100S.bbt_ReplaceClick(Sender: TObject);
begin
   CheckPriorBUDGET('2');                         //참조자료로 자료를 덮어쓴다.
end;

procedure TGC5100S.bbt_CancelClick(Sender: TObject);
begin
   pn_view.Visible := False;
   pn_Cond.Enabled := True;
   pn_Master.Enabled := True;
   pn_Job.Enabled := True;
   DBGrid1.Enabled := True;
end;

procedure TGC5100S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5100S.DS1DataChange(Sender: TObject; Field: TField);
begin
   bbt_Save.Enabled := True;
end;

procedure TGC5100S.dblcombx_Bud_CdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_BACK) or (Key = VK_DELETE) then
      TDBLookUpComboBox(Sender).KeyValue := '';
end;

procedure TGC5100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC5100S := nil;
end;

procedure TGC5100S.bbt_printClick(Sender: TObject);
begin
   if cb_rptkind.ItemIndex = 0 then
   begin
      try
         GC5100S5 := TGC5100S5.Create(Application);
         with GC5100S5 do
         begin
            if pc_Print_pro(ed_YR.Text, '1', ed_Dept.Text,
               ed_Acct.Text, VarToStr(dblcombx_bud_cd.KeyValue), VarToStr(dblcombx_act_step.KeyValue)) > 0 then
            begin
               qrlbl_YR.Caption := ed_YR.Text;
               qrlbl_Pre.Caption := IntToStr(StrToInt(qrlbl_YR.Caption) - 1);
               BringToFront;
               QuickRep1.Preview;
            end
            else
               MessageDlg('조회자료가 존재하지 않습니다', mtInformation, [mbOK], 0);
         end;
      finally
         CDSet1.EnableControls;
         Screen.Cursor := crDefault;
         GC5100S5.Free;
         GC5100S5 := nil;
      end;
   end
   else
   begin
      try
         GC5100S7 := TGC5100S7.Create(Application);
         with GC5100S7 do
         begin
            if pc_Print_pro(ed_YR.Text, '1', ed_Dept.Text,
               ed_Acct.Text, VarToStr(dblcombx_bud_cd.KeyValue), VarToStr(dblcombx_act_step.KeyValue), '3') > 0 then
            begin
               qrlbl_YR.Caption := ed_YR.Text;
               qrlbl_Pre.Caption := IntToStr(StrToInt(qrlbl_YR.Caption) - 1);
               BringToFront;
               QuickRep1.Preview;
            end
            else
               MessageDlg('조회자료가 존재하지 않습니다', mtInformation, [mbOK], 0);
         end;
      finally
         CDSet1.EnableControls;
         Screen.Cursor := crDefault;
         GC5100S7.Free;
         GC5100S7 := nil;
      end;
   end;
end;

procedure TGC5100S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if (not (CDSet1.State in [dsInsert, dsEdit])) or (fc_Cdset_ChangeCount < 1) then
      Exit;

   case MessageDlg('수정된 사항을 저장하시겠습니까?', mtConfirmation, [mbYes] + [mbNo] + [mbCancel], 0) of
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
            DBGrid1.SetFocus;
            CanClose := False;
            Exit;
         end;
   end;
end;

procedure TGC5100S.dbed_req_Q4KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key <> VK_RETURN then
      Exit;

   if pn_ctrl.Enabled then
      dbed_ctrl_mony.SetFocus
   else
      if CDSet1.Eof then
      CDSet1.Append
   else
   begin
      CDSet1.Next;
      dbed_chg_rsn.SetFocus;
   end;
end;

procedure TGC5100S.dbed_req_monyExit(Sender: TObject);
begin
  if not (CDSet1.State in [dsInsert, dsEdit]) then Exit;
  if CDSet1.FieldByName('ACT_STEP').AsString = '2' then Exit;

  (* 요구금액을 4분기로 나누어서 표시함 *)
  CDSet1.FieldByName('REQ_Q1').AsFloat := Trunc(CDSet1.FieldByName('REQ_MONY').AsFloat / 4);
  CDSet1.FieldByName('REQ_Q2').AsFloat := Trunc(CDSet1.FieldByName('REQ_MONY').AsFloat / 4);
  CDSet1.FieldByName('REQ_Q3').AsFloat := Trunc(CDSet1.FieldByName('REQ_MONY').AsFloat / 4);
  CDSet1.FieldByName('REQ_Q4').AsFloat := CDSet1.FieldByName('REQ_MONY').AsFloat
                                       - (CDSet1.FieldByName('REQ_Q1').AsFloat
                                        + CDSet1.FieldByName('REQ_Q2').AsFloat
                                        + CDSet1.FieldByName('REQ_Q3').AsFloat);
end;

procedure TGC5100S.CDSet1ACT_STEPChange(Sender: TField);
begin
   if CDSet1.FieldByName('ACT_STEP').AsString = '1' then
      Exit;                                       (* 입력완료로 변경시는 단계만 변경*)

   if CDSet1.State = dsBrowse then
      CDSet1.Edit;
   (* 확인완료로 변경할때 *)

   (* 확인단계 변경(1차조정액을 배정액으로) *)
   if (CDSet1.FieldByName('BASE_BUD').AsFloat = 0) or
      (CDSet1.FieldByName('BASE_BUD').IsNull) then
   begin
      if (CDSet1.FieldByName('CTRL_MONY').AsFloat <> 0) then
         CDSet1.FieldByName('BASE_BUD').AsFloat := CDSet1.FieldByName('CTRL_MONY').AsFloat
      else
         CDSet1.FieldByName('BASE_BUD').AsFloat := CDSet1.FieldByName('REQ_MONY').AsFloat;
   end;

   if (CDSet1.FieldByName('ALLO_Q1').AsFloat +
      CDSet1.FieldByName('ALLO_Q2').AsFloat +
      CDSet1.FieldByName('ALLO_Q3').AsFloat +
      CDSet1.FieldByName('ALLO_Q4').AsFloat +
      CDSet1.FieldByName('ALLO_Q5').AsFloat) = 0 then (* 분기배정금액이 없을때 *)
   begin
      if (CDSet1.FieldByName('REQ_MONY').AsFloat = CDSet1.FieldByName('BASE_BUD').AsFloat) and
         ((CDSet1.FieldByName('REQ_Q1').AsFloat + CDSet1.FieldByName('REQ_Q2').AsFloat +
         CDSet1.FieldByName('REQ_Q3').AsFloat + CDSet1.FieldByName('REQ_Q4').AsFloat) <> 0) then (* 분기요구금액이 있으면        *)
      begin                                       (* 분기요구금액 -> 분기배정금액 *)
         CDSet1.FieldByName('ALLO_Q1').AsFloat := CDSet1.FieldByName('REQ_Q1').AsFloat;
         CDSet1.FieldByName('ALLO_Q2').AsFloat := CDSet1.FieldByName('REQ_Q2').AsFloat;
         CDSet1.FieldByName('ALLO_Q3').AsFloat := CDSet1.FieldByName('REQ_Q3').AsFloat;
         CDSet1.FieldByName('ALLO_Q4').AsFloat := CDSet1.FieldByName('REQ_Q4').AsFloat;
         CDSet1.FieldByName('ALLO_Q5').AsFloat := CDSet1.FieldByName('BASE_BUD').AsFloat -
            (CDSet1.FieldByName('ALLO_Q1').AsFloat +
            CDSet1.FieldByName('ALLO_Q2').AsFloat +
            CDSet1.FieldByName('ALLO_Q3').AsFloat +
            CDSet1.FieldByName('ALLO_Q4').AsFloat);
      end
         (* 분기요구금액이 없으면 *)
      else
         if CDSet1.FieldByName('LuBUD_CALC').AsString = '1' then (* 월배정계정은 수시배정으로 *)
         CDSet1.FieldByName('ALLO_Q5').AsFloat := CDSet1.FieldByName('BASE_BUD').AsFloat
      else
      begin                                       (* 그외 계정은 4분기 균등분할, 차액은 수시배정으로 *)
         CDSet1.FieldByName('ALLO_Q1').AsFloat := Trunc(CDSet1.FieldByName('BASE_BUD').AsFloat / 4);
         CDSet1.FieldByName('ALLO_Q2').AsFloat := Trunc(CDSet1.FieldByName('BASE_BUD').AsFloat / 4);
         CDSet1.FieldByName('ALLO_Q3').AsFloat := Trunc(CDSet1.FieldByName('BASE_BUD').AsFloat / 4);
         CDSet1.FieldByName('ALLO_Q4').AsFloat := Trunc(CDSet1.FieldByName('BASE_BUD').AsFloat / 4);
         CDSet1.FieldByName('ALLO_Q5').AsFloat := CDSet1.FieldByName('BASE_BUD').AsFloat -
            (CDSet1.FieldByName('ALLO_Q1').AsFloat +
            CDSet1.FieldByName('ALLO_Q2').AsFloat +
            CDSet1.FieldByName('ALLO_Q3').AsFloat +
            CDSet1.FieldByName('ALLO_Q4').AsFloat);
      end;
   end;
end;

procedure TGC5100S.bbt_undoClick(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.CancelUpdates;
end;

procedure TGC5100S.ed_RpcAcctChange(Sender: TObject);
begin
   dblcombx_RpcAcct.KeyValue := ed_RpcAcct.Text;
end;

procedure TGC5100S.dblcombx_RpcAcctClick(Sender: TObject);
begin
   ed_RpcAcct.Text := dblcombx_RpcAcct.KeyValue;
end;

procedure TGC5100S.CDSet1BASE_BUDSetText(Sender: TField;
   const Text: string);
begin
   CDSet1BASE_BUD.OnSetText := nil;

   Sender.AsFloat := To_Number(Text);

   if (Sender.name = 'CDSet1BASE_BUD') or (Sender.Name = 'CDSet1ALLO_Q5') then
   begin
      if (CDSet1.FieldByName('ALLO_Q1').AsFloat +
         CDSet1.FieldByName('ALLO_Q2').AsFloat +
         CDSet1.FieldByName('ALLO_Q3').AsFloat +
         CDSet1.FieldByName('ALLO_Q4').AsFloat +
         CDSet1.FieldByName('ALLO_Q5').AsFloat) = 0 then
      begin                                       (* 분기배정금액이 없을때 *)
         CDSet1.FieldByName('ALLO_Q1').AsFloat := Trunc(CDSet1.FieldByName('BASE_BUD').AsFloat / 4);
         CDSet1.FieldByName('ALLO_Q2').AsFloat := Trunc(CDSet1.FieldByName('BASE_BUD').AsFloat / 4);
         CDSet1.FieldByName('ALLO_Q3').AsFloat := Trunc(CDSet1.FieldByName('BASE_BUD').AsFloat / 4);
         CDSet1.FieldByName('ALLO_Q4').AsFloat := Trunc(CDSet1.FieldByName('BASE_BUD').AsFloat / 4);
      end;
   end;

   CDSet1.FieldByName('ALLO_Q5').AsFloat := CDSet1.FieldByName('BASE_BUD').AsFloat -
      (CDSet1.FieldByName('ALLO_Q1').AsFloat +
      CDSet1.FieldByName('ALLO_Q2').AsFloat +
      CDSet1.FieldByName('ALLO_Q3').AsFloat +
      CDSet1.FieldByName('ALLO_Q4').AsFloat);

   CDSet1BASE_BUD.OnSetText := CDSet1BASE_BUDSetText;
end;

procedure TGC5100S.dbed_allo_Q5KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key <> VK_RETURN then
      Exit;

   if CDSet1.Eof then
      CDSet1.Append
   else
   begin
      CDSet1.Next;
      dbed_chg_rsn.SetFocus;
   end;
end;

procedure TGC5100S.ed_viewYRExit(Sender: TObject);
begin
   if ed_ViewYR.Text <= ed_YR.Text then
      Exit
   else
      if ed_ViewYR.Text > ed_YR.Text then
      MessageDlg('예산참조년가 회계년도 이후입니다. 참조오류입니다.', mtWarning, [mbOK], 0);
   ed_ViewYR.SetFocus;
end;

procedure TGC5100S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('RECORD_TYPE').AsString <> 'I' then
      CDSet1.FieldByName('RECORD_TYPE').AsString := 'E'
end;

procedure TGC5100S.BitBtn1Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   Ed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
end;

procedure TGC5100S.dblcombx_acctClick(Sender: TObject);
begin
   dbed_acct.Text := dblcombx_acct.KeyValue;
end;

procedure TGC5100S.dblcombx_cost_untClick(Sender: TObject);
begin
   dbed_Dept.Text := dblcombx_cost_unt.KeyValue;
end;

procedure TGC5100S.dbed_acctChange(Sender: TObject);
begin
   dblcombx_acct.KeyValue := dbed_acct.Text;
end;

procedure TGC5100S.BitBtn2Click(Sender: TObject);
begin
   GCCommon.st_Gb := '1';
   GC9002S1 := TGC9002S1.Create(Application);
   GC9002S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9002S1.sAcctCd) > 0 then
      ed_Acct.Text := GC9002S1.sAcctCd;
   GC9002S1.Free;
end;

procedure TGC5100S.BitBtn3Click(Sender: TObject);
begin
   GCCommon.st_Gb := '1';
   GC9002S1 := TGC9002S1.Create(Application);
   GC9002S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9002S1.sAcctCd) > 0 then
      dbed_acct.Text := GC9002S1.sAcctCd;

   GC9002S1.Free;
end;

procedure TGC5100S.BitBtn4Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9003S1.sDeptCd) > 0 then
      dbed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
end;

procedure TGC5100S.BitBtn5Click(Sender: TObject);
begin
   GCCommon.st_Gb := '1';
   GC9002S1 := TGC9002S1.Create(Application);
   GC9002S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9002S1.sAcctCd) > 0 then
      ed_RpcAcct.Text := GC9002S1.sAcctCd;
   GC9002S1.Free;
end;

procedure TGC5100S.dblcombx_cost_untKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
      Edit1.SetFocus;
end;

procedure TGC5100S.dblcombx_acctKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
   begin
      if dbed_Dept.Enabled = False then
         Edit1.SetFocus;
   end;
end;

procedure TGC5100S.dbed_DeptChange(Sender: TObject);
begin
   dblcombx_cost_unt.KeyValue := dbed_Dept.Text;
end;

procedure TGC5100S.FormCreate(Sender: TObject);
begin
   GC7DMS.pc_CDSet_pro('118', GC7DMS.CDSet05);
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 예산구분
   GC7DMS.pc_CDSet_pro('111', GC7DMS.CDSet03);
   GC7DMS.pc_CDSetAC_pro;                         // 계정코드 조회
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드 조회
   GC7DMS.pc_CDSET_ACBUD_pro;                     // 예산계정코드
end;

procedure TGC5100S.bbt_ExcelClick(Sender: TObject);
begin
   if not CDSet1.Active or (CDSet1.RecordCount <= 0) then
   begin
      MessageDlg('엑셀로 내보내기할 자료가 없습니다.' + #13 + #10 + '' + #13 + #10 + '자료조회를 먼저 실행하신 후 작업하십시오.', mtInformation, [mbOK], 0);
      exit;
   end;

   CDSToExcel(CDSet1);
end;

procedure TGC5100S.BitBtn6Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      CDSet2.DisableControls;

      ShowWait(501);                              //기본 예산 참조분을 Load중입니다.

      pc_Cdset_pro(CDSet2, ed_viewYR.Text,
         '1', ed_RpcDept.Text, ed_RpcAcct.Text,
         VarToStr(dblcombx_bud_cd.KeyValue), VarToStr(dblcombx_act_step.KeyValue));

   finally
      HideWait;
      CDSet2.EnableControls;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC5100S.ed_RpcDeptChange(Sender: TObject);
begin
   dblcombx_RpcDept.KeyValue := ed_RpcDept.Text;
end;

procedure TGC5100S.dblcombx_RpcDeptClick(Sender: TObject);
begin
   ed_RpcDept.Text := dblcombx_RpcDept.KeyValue;
end;

procedure TGC5100S.BitBtn7Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   ed_RpcDept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
end;

//////////////// 2007-07-16 (+)
procedure TGC5100S.InitControl;
var
//   sSerDateTime: string;
   IsVisible: Boolean;
begin
//   sSerDateTime := GetSysDate;                    //서버의 현재일시을 변수에 Set
//   IsVisible := (IsBetweenDate(sSerDateTime) and (IntToStr(StrToInt(Copy(gSysDate_1, 1, 4)) + 1) = ed_YR.Text)) or
//                 (AnsiCompareText(s_UserID, gsWON_AUTH[0]) = 0);

   //IsVisible := (IsBetweenDate(gSysDate_1) and (IntToStr(StrToInt(Copy(gSysDate_1, 1, 4)) + 1) = ed_YR.Text)) or
   //              (AnsiCompareText(s_UserID, gsWON_AUTH[0]) = 0);

   IsVisible := True;                        //TEST단계

   pn_master.Enabled := IsVisible;
   dbed_req_mony.Enabled := IsVisible;
   dbed_req_Q1.Enabled := IsVisible;
   dbed_req_Q2.Enabled := IsVisible;
   dbed_req_Q3.Enabled := IsVisible;
   dbed_req_Q4.Enabled := IsVisible;
   dbed_ctrl_mony.Enabled := IsVisible;
   dbed_ctrl_rsn.Enabled := IsVisible;
   dbed_base_bud.Enabled := IsVisible;
   dbed_allo_Q1.Enabled := IsVisible;
   dbed_allo_Q2.Enabled := IsVisible;
   dbed_allo_Q3.Enabled := IsVisible;
   dbed_allo_Q4.Enabled := IsVisible;
   bbt_Detail.Enabled := IsVisible;
   bbt_view.Enabled := IsVisible;
   bbt_New.Enabled := IsVisible;
   bbt_undo.Enabled := IsVisible;
   bbt_save.Visible := IsVisible;
end;

function TGC5100S.IsBetweenDate(dtNow: String): Boolean;
var
  dtYear, dtDate: String;
begin
   Result := False;
   if (Trim(dtNow) = '') or (Trim(s_UserID) = '') then exit;

   dtYear := Copy(dtNow, 1, 4);
   dtDate := Copy(dtNow, 1, 10);
   Result := (StrToDate(dtDate) <=  StrToDate(dtYear + '-09-30')) and
             (StrToDate(dtDate) >=  StrToDate(dtYear + '-08-01'));

   Result := True;
end;

procedure TGC5100S.ed_YRChange(Sender: TObject);
begin
   InitControl;
end;
////////////////////////////

end.
