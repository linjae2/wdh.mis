unit GC5300T;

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
   DBCtrls,
   ExtCtrls,
   Mask,
   Db,
   Grids,
   DBGrids,
   Variants,
   ComCtrls,
   dbtables,
   ADODB;

type
   TGC5300S = class(TForm)
      DS1: TDataSource;
      pn_cond: TPanel;
      Label2: TLabel;
      Label3: TLabel;
      pn_job: TPanel;
      pn_master: TPanel;
      lbl_dept: TLabel;
      lbl_seq: TLabel;
      Label5: TLabel;
      Label6: TLabel;
      Label8: TLabel;
      Label11: TLabel;
      Label14: TLabel;
      Label16: TLabel;
      Label1: TLabel;
      dbed_Dept: TDBEdit;
      dblcombx_Dept_cd: TDBLookupComboBox;
      dbed_Prior_seq: TDBEdit;
      dbed_equip_nm: TDBEdit;
      dbed_Qty: TDBEdit;
      dbed_Req_mony: TDBEdit;
      dblcombx_Req_cd: TDBLookupComboBox;
      dbed_Rplc_Fxasset: TDBEdit;
      DBLookupComboBox1: TDBLookupComboBox;
      dbme_Reason: TDBMemo;
      dbme_Purpose: TDBMemo;
      StaticText1: TStaticText;
      dbed_Comments: TDBEdit;
      Label15: TLabel;
      sttxt_TotReq: TStaticText;
      Label27: TLabel;
      Label28: TLabel;
      ed_Dept: TEdit;
      dblcombx_dept: TDBLookupComboBox;
      bbt_select: TBitBtn;
      bbt_New: TBitBtn;
      bbt_undo: TBitBtn;
      bbt_save: TBitBtn;
      bbt_delete: TBitBtn;
      bbt_Exit: TBitBtn;
      bbt_print: TBitBtn;
      bbt_Excel: TBitBtn;
      DSCU: TDataSource;
      CDSet1: TADOQuery;
      CDSetCU: TADOQuery;
      CDSetCUDEPT_CD: TStringField;
      CDSetCUDEPT_NM: TStringField;
      CDSet2: TADOQuery;
      CDSet1FIS_YR: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1SEQNO: TIntegerField;
      CDSet1PRIOR_SEQ: TIntegerField;
      CDSet1RQDTE: TStringField;
      CDSet1VALID: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1REG_USR: TStringField;
      CDSet1BUD_IN_YN: TStringField;
      CDSet1CHK_YN: TStringField;
      CDSet1EQUIP_FRCT_CD: TStringField;
      CDSet1MED_EQUIP_NM: TStringField;
      CDSet1QTY: TBCDField;
      CDSet1ALLO_MONY: TBCDField;
      CDSet1CUR_CD: TStringField;
      CDSet1REQ_MONY: TBCDField;
      CDSet1REQ_CD: TStringField;
      CDSet1FUNDS_KND_CD: TStringField;
      CDSet1CONT_CD: TStringField;
      CDSet1PURPOSE: TStringField;
      CDSet1BUD_AGRE_NO: TStringField;
      CDSet1CONT_NO: TStringField;
      CDSet1FXASSET_MGTNO: TStringField;
      CDSet1CONT_KND_CD: TIntegerField;
      CDSet1RNK: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1REASON: TStringField;
      CDSet1SINGLE_YN: TStringField;
      CDSet1RPLC_FXASSET_NO: TStringField;
      CDSet1COST_NM: TStringField;
      CDSet1HOSPI_NM: TStringField;
      CDSet1BUY_REQ_NO: TStringField;
      CDSet1NEWUP: TStringField;
      CDSet1StringField: TStringField;
      CDSet1StringField2: TStringField;
      CDSet1StringField3: TStringField;
      CDSet1StringField4: TStringField;
      CDSet1StringField5: TStringField;
      CDSet1StringField6: TStringField;
      CDSet1FloatField: TFloatField;
      Label7: TLabel;
      dbed_forin_amt: TDBEdit;
      dblcombx_Cur_cd: TDBLookupComboBox;
      CDSet1FORIN_AMT: TBCDField;
      Label9: TLabel;
      DBEdit1: TDBEdit;
      CDSet1BASE_BUD: TBCDField;
      BitBtn4: TBitBtn;
      BitBtn1: TBitBtn;
      ed_YR: TEdit;
      UpDown1: TUpDown;
      DBCheckBox1: TDBCheckBox;
      Panel1: TPanel;
      DBGrid1: TDBGrid;
      procedure bbt_selectClick(Sender: TObject);
      procedure ed_DeptChange(Sender: TObject);
      procedure dblcombx_deptClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbt_NewClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_printClick(Sender: TObject);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure dbme_commentsKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure bbt_undoClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dblcombx_Cur_cdClick(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure CDSet1REQ_CDChange(Sender: TField);
      procedure CDSet1CUR_CDChange(Sender: TField);
      procedure BitBtn4Click(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure dbed_DeptChange(Sender: TObject);
      procedure dblcombx_Dept_cdClick(Sender: TObject);
      procedure DBGrid1TitleClick(Column: TColumn);
   private
      { Private declarations }
      sw_append: boolean;
      procedure DisplayTotReq;
      function IsFieldNull(ACDField, ANMField: TField; ACaption: string): Boolean;
      procedure pc_Cdsetcu_pro(st_DeptNm: string);
      function fc_Cdset_ChangeCount: Integer;
      procedure pc_Cdset2_pro(st_Year, st_CostUnt: string);
      function fc_Save_proc: Boolean;
   public
      { Public declarations }

   end;

var
   GC5300S: TGC5300S;

implementation

uses GCCommon,
   mUtils,
   GC5300T1,
   GC7DMT,
   GC9003T1;

{$R *.DFM}

function TGC5300S.fc_Save_proc: Boolean;
var
   lQuery: TADOQuery;
   llRc: Integer;
begin
   if fc_Cdset_ChangeCount = 0 then
   begin
      Result := False;
      Exit;
   end;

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
            // 추가일경우
            if FieldByName('NEWUP').AsString = 'I' then
            begin
               lQuery.sql.add(' INSERT INTO GCBMBADT         ');
               lQuery.sql.add(' (                            ');
               lQuery.sql.add('   FIS_YR,                    ');
               lQuery.sql.add('   HOSPI,                     ');
               lQuery.sql.add('   COST_UNT,                  ');
               lQuery.sql.add('   SEQNO   ,                  ');
               lQuery.sql.add('   PRIOR_SEQ,                 ');
               lQuery.sql.add('   RQDTE,                     ');
               lQuery.sql.add('   VALID,                     ');
               lQuery.sql.add('   REGDTE,                    ');
               lQuery.sql.add('   REG_USR,                   ');
               lQuery.sql.add('   BUD_IN_YN,                 ');
               lQuery.sql.add('   CHK_YN,                    ');
               lQuery.sql.add('   EQUIP_FRCT_CD,             ');
               lQuery.sql.add('   MED_EQUIP_NM,              ');
               lQuery.sql.add('   QTY,                       ');
               lQuery.sql.add('   ALLO_MONY,                 ');
               lQuery.sql.add('   CUR_CD,                    ');
               lQuery.sql.add('   EXC_RAT,                   ');
               lQuery.sql.add('   REQ_CD,                    ');
               lQuery.sql.add('   REQ_MONY,                  ');
               lQuery.sql.add('   FORIN_AMT,                 ');
               lQuery.sql.add('   FUNDS_KND_CD,              ');
               lQuery.sql.add('   CONT_CD,                   ');
               lQuery.sql.add('   PURPOSE,                   ');
               lQuery.sql.add('   BUD_AGRE_NO,               ');
               lQuery.sql.add('   CONT_NO,                   ');
               lQuery.sql.add('   FXASSET_MGTNO,             ');
               lQuery.sql.add('   CONT_KND_CD,               ');
               lQuery.sql.add('   RNK,                       ');
               lQuery.sql.add('   COMMENTS,                  ');
               lQuery.sql.add('   REASON  ,                  ');
               lQuery.sql.add('   SINGLE_YN,                 ');
               lQuery.sql.add('   RPLC_FXASSET_NO,           ');
               lQuery.sql.add('   BASE_BUD                   ');
               lQuery.sql.add(' )                            ');
               lQuery.sql.add(' SELECT                       ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('FIS_YR').asString) + ', ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('HOSPI').asString) + ', ');
               ;
               lQuery.sql.add('   ' + QuotedStr(FieldByName('COST_UNT').asString) + ', ');
               lQuery.sql.add('   ISNULL(MAX(SEQNO),0) + 1,  ');
               lQuery.sql.add('   ' + IntToStr(FieldByName('PRIOR_SEQ').AsInteger) + ', ');
               lQuery.sql.add('   CONVERT(VARCHAR(08), GETDATE(), 112),      ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('VALID').asString) + ', ');
               lQuery.sql.add('   CONVERT(VARCHAR(08), GETDATE(), 112),      ');
               lQuery.sql.add('   ''' + gUserId + ''',');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('BUD_IN_YN').asString) + ', ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('CHK_YN').asString) + ', ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('EQUIP_FRCT_CD').asString) + ', ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('MED_EQUIP_NM').AsString) + ', ');
               lQuery.sql.add('   ' + IntToStr(FieldByName('QTY').AsInteger) + ', ');
               lQuery.sql.add('   ' + FloatToStr(FieldByName('REQ_MONY').AsFloat) + '  * 1000.0, ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('CUR_CD').asString) + ', ');
               lQuery.sql.add('   0 ,  ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('REQ_CD').asString) + ', ');
               lQuery.sql.add('   ' + FloatToStr(FieldByName('REQ_MONY').AsFloat) + '  * 1000.0, ');
               lQuery.sql.add('   ' + FloatToStr(FieldByName('FORIN_AMT').AsFloat) + ', ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('FUNDS_KND_CD').asString) + ', ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('CONT_CD').asString) + ', ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('PURPOSE').asString) + ', ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('BUD_AGRE_NO').asString) + ', ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('CONT_NO').asString) + ', ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('FXASSET_MGTNO').asString) + ', ');
               lQuery.sql.add('   CONVERT(NUMERIC(10), ISNULL(''' + FieldByName('CONT_KND_CD').AsString + ''', ''0'')), ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('RNK').asString) + ', ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('COMMENTS').asString) + ', ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('REASON').asString) + ', ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('SINGLE_YN').asString) + ', ');
               lQuery.sql.add('   ' + QuotedStr(FieldByName('RPLC_FXASSET_NO').asString) + ', ');
               lQuery.sql.add('   ' + FloatToStr(FieldByName('BASE_BUD').AsFloat) + '  * 1000.0 ');
               lQuery.sql.add(' FROM GCBMBADT  ');
               lQuery.sql.add('WHERE FIS_YR   = ''' + FieldByName('FIS_YR').AsString + ''' ');
               lQuery.sql.add('  AND HOSPI    = ''' + FieldByName('HOSPI').AsString + ''' ');
               lQuery.sql.add('  AND COST_UNT = ''' + FieldByName('COST_UNT').AsString + ''' ');

               SQLWriter(lQuery);

               lQuery.ExecSQL;
            end
            else
               if FieldByName('NEWUP').AsString = 'E' then
            begin
               lQuery.sql.add(' UPDATE GCBMBADT ');
               lQuery.sql.add('    SET HOSPI            = ' + QuotedStr(FieldByName('HOSPI').asString) + ',');
               lQuery.sql.add('        VALID        	  = ' + QuotedStr(FieldByName('VALID').asString) + ', ');
               lQuery.sql.add('        REGDTE       	  = CONVERT(VARCHAR(08), GETDATE(), 112),   ');
               lQuery.sql.add('        SEQNO            = ' + IntToStr(FieldByName('SEQNO').AsInteger) + ',');
               lQuery.sql.add('        REG_USR      	  = ' + QuotedStr(gUserId) + ',');
               lQuery.sql.add('        BUD_IN_YN    	  = ' + QuotedStr(FieldByName('BUD_IN_YN').asString) + ', ');
               lQuery.sql.add('        CHK_YN       	  = ' + QuotedStr(FieldByName('CHK_YN').asString) + ', ');
               lQuery.sql.add('        EQUIP_FRCT_CD	  = ' + QuotedStr(FieldByName('EQUIP_FRCT_CD').asString) + ', ');
               lQuery.sql.add('        MED_EQUIP_NM 	  = ' + QuotedStr(FieldByName('MED_EQUIP_NM').asString) + ', ');
               lQuery.sql.add('        QTY          	  = ' + IntToStr(FieldByName('QTY').AsInteger) + ', ');
               lQuery.sql.add('        CUR_CD       	  = ' + QuotedStr(FieldByName('CUR_CD').asString) + ', ');
               lQuery.sql.add('        EXC_RAT         = 0, ');
               lQuery.sql.add('        ALLO_MONY       = ' + FloatToStr(FieldByName('REQ_MONY').AsFloat) + ' * 1000.0, ');
               lQuery.sql.add('        REQ_MONY     	  = ' + FloatToStr(FieldByName('REQ_MONY').AsFloat) + ' * 1000.0, ');
               lQuery.sql.add('        FORIN_AMT   	  = ' + FloatToStr(FieldByName('FORIN_AMT').AsFloat) + ', ');
               lQuery.sql.add('        REQ_CD       	  = ' + QuotedStr(FieldByName('REQ_CD').asString) + ',');
               lQuery.sql.add('        FUNDS_KND_CD 	  = ' + QuotedStr(FieldByName('FUNDS_KND_CD').asString) + ',');
               lQuery.sql.add('        CONT_CD      	  = ' + QuotedStr(FieldByName('CONT_CD').asString) + ',');
               lQuery.sql.add('        PURPOSE      	  = ' + QuotedStr(FieldByName('PURPOSE').asString) + ',');
               lQuery.sql.add('        BUD_AGRE_NO  	  = ' + QuotedStr(FieldByName('BUD_AGRE_NO').asString) + ',');
               lQuery.sql.add('        CONT_NO      	  = ' + QuotedStr(FieldByName('CONT_NO').asString) + ',');
               lQuery.sql.add('        FXASSET_MGTNO	  = ' + QuotedStr(FieldByName('FXASSET_MGTNO').asString) + ',');
               lQuery.sql.add('        CONT_KND_CD  	  = CONVERT(NUMERIC(10), ISNULL(''' + FieldByName('CONT_KND_CD').AsString + ''', ''0'')),');
               lQuery.sql.add('        RNK	        	  = ' + QuotedStr(FieldByName('RNK').asString) + ',');
               lQuery.sql.add('        COMMENTS	      = ' + QuotedStr(FieldByName('COMMENTS').asString) + ',');
               lQuery.sql.add('        REASON		      = ' + QuotedStr(FieldByName('REASON').asString) + ',');
               lQuery.sql.add('        SINGLE_YN       = ' + QuotedStr(FieldByName('SINGLE_YN').asString) + ',');
               lQuery.sql.add('        RPLC_FXASSET_NO = ' + QuotedStr(FieldByName('RPLC_FXASSET_NO').asString) + ', ');
               lQuery.sql.add('        BASE_BUD     	  = ' + FloatToStr(FieldByName('BASE_BUD').AsFloat) + ' * 1000.0 ');
               lQuery.sql.add('  WHERE FIS_YR          = ''' + FieldByName('FIS_YR').AsString + '''');
               lQuery.sql.add('    AND PRIOR_SEQ       = ' + IntToStr(FieldByName('PRIOR_SEQ').AsInteger) + ' ');
               lQuery.sql.add('    AND COST_UNT        = ''' + FieldByName('COST_UNT').AsString + '''');

               SQLWriter(lQuery);

               lQuery.ExecSQL;
            end;
            Next;
         end;
         EnableControls;
      end;

   except
      on E: Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet1.EnableControls;
         Result := False;
         Exit;
      end;
   end;

   llRc := commit_work(lQuery);
   lQuery.Destroy;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
   Result := True;
end;

procedure TGC5300S.pc_Cdset2_pro(st_Year, st_CostUnt: string);
begin
   with CDSet2 do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT ISNULL(MAX(PRIOR_SEQ), 0) + 1 MAX_PRIOR ');
      Sql.Add('  FROM GCBMBADT                                ');
      Sql.Add(' WHERE FIS_YR   = ''' + st_Year + '''          ');
      Sql.Add('   AND COST_UNT = ''' + st_CostUnt + '''       ');
      Open;
   end;
end;

function TGC5300S.fc_Cdset_ChangeCount: Integer;
begin
   try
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

   finally
      CDSet1.EnableControls;
   end;
end;

procedure TGC5300S.pc_Cdsetcu_pro(st_DeptNm: string);
begin
   with CDSetCU do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT A.DEPT_CD, A.DEPT_NM        ');
      Sql.Add('  FROM	CCDEPART A, CCDEPART_CON B  ');
      Sql.Add(' WHERE A.DEPT_CD = B.DEPT_CD       ');
      if Length(Trim(st_DeptNm)) <> 0 then
         Sql.Add('   AND  ''' + st_DeptNm + ''' IN (B.DEPT1, B.DEPT2, B.DEPT3, B.DEPT4, B.DEPT5, B.DEPT6) ');
      Sql.Add(' ORDER BY A.SERIALNO               ');
      Open;
   end;
end;

(*------------------------------------------------------------------------------
   함수명 : DisplayTotReq
   개요   : 총 요구금액을 display 해준다.
------------------------------------------------------------------------------*)

procedure TGC5300S.DisplayTotReq;
var
   totReq: Double;
   currRec: TBookMark;
begin
   totReq := 0;

   if CDSet1.Eof then
      Exit;

   currRec := CDSet1.GetBookMark;
   CDSet1.DisableControls;

   CDSet1.AfterScroll := nil;
   CDset1.BeforePost := nil;
   CDSet1.First;

   while not (CDSet1.Eof) do
   begin
      totReq := totReq + CDSet1.FieldByName('REQ_MONY').AsFloat;
      CDSet1.Next;
   end;
   sttxt_TotReq.Caption := FormatFloat('#,##0', totReq);
   CDSet1.GotoBookmark(currRec);
   CDSet1.AfterScroll := CDSet1AfterScroll;
   CDset1.BeforePost := CDSet1BeforePost;
   CDSet1.EnableControls;
   CDSet1.FreeBookmark(currRec);
end;

(*---------------------------------------------------------------------
   함수명 : IsFieldNull(ACDField, ANMField: TField; ACaption: String) : Boolean;
   개요   : 기본정보의 필수입력항목 체크
   인수   : ACDField: TField (코드   필드)
            ANMField: TField (코드명 필드)
            ACaption: TString(코드오류시 Display 내용 )
-----------------------------------------------------------------------*)

function TGC5300S.IsFieldNull(ACDField, ANMField: TField; ACaption: string): Boolean;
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

procedure TGC5300S.bbt_selectClick(Sender: TObject);
begin
   sw_append := True;

   try
      ShowWait(001);
      Application.ProcessMessages;

      with CDSet1 do
      begin
         DisableControls;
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
         Sql.Add('         A.REQ_MONY/1000                                     REQ_MONY,         ');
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
         // 배정액 추가 (2004-08-23)
         Sql.Add('         FLOOR(ISNULL(A.BASE_BUD,0)/1000)                    BASE_BUD,         ');
         Sql.Add(' 	      ''Q''                                               NEWUP             ');
         Sql.Add('    FROM GCBMBADT A, CCDEPART B, CCCODEST C,  CCDEPART_CON D                   ');
         Sql.Add('   WHERE A.FIS_YR = ''' + ed_YR.Text + '''                                     ');
         Sql.Add('     AND A.COST_UNT = D.DEPT_CD                                                ');
         Sql.Add('     AND A.COST_UNT LIKE ' + QuotedStr(Trim(ed_Dept.Text) + '%') + '                 ');
         Sql.Add('     AND B.DEPT_CD  = A.COST_UNT                                               ');
         Sql.Add('     AND C.CODEGUBN = ''101''                                                  ');
         Sql.Add('     AND C.CCD      = A.HOSPI                                                  ');
         Sql.Add('     ORDER BY A.COST_UNT, A.PRIOR_SEQ                                        	');

         SQLWriter(CDSet1);

         Open;
         EnableControls;

         if RecordCount = 0 then
         begin
            MessageDlg('조회자료가 존재하지 않습니다', mtInformation, [mbOK], 0);
            if ed_Dept.Enabled then
               ed_Dept.SetFocus;
         end
         else
            DisplayTotReq;                        //총신청금액 보여주기
      end;

      bbt_New.Enabled := True;

   finally
      HideWait;
   end;
end;

procedure TGC5300S.ed_DeptChange(Sender: TObject);
begin
   dblcombx_Dept.KeyValue := ed_Dept.Text;

   pc_Cdsetcu_pro(Trim(ed_Dept.Text));
end;

procedure TGC5300S.dblcombx_deptClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC5300S.CDSet1AfterScroll(DataSet: TDataSet);
begin
   with CDSet1 do
   begin
      if FieldByName('CUR_CD').AsString = '0' then
         dbed_forin_amt.ReadOnly := True
      else
         dbed_forin_amt.ReadOnly := False;
   end;

   //  cbx_Single.Checked := (CDSet1.FieldByName('SINGLE_YN').AsString = 'Y');
     (* 대체자산관리번호는 도입구분이 노후대체/기타일때만 보여줌 *)
   dbed_Rplc_Fxasset.Visible := ((CDSet1.FieldByName('REQ_CD').AsString = '2') or
      (CDSet1.FieldByName('REQ_CD').AsString = '4'));

   if CDSet1.FieldByName('REGDTE').AsString = EmptyStr then
      Exit;
   (* 신규등록이 아닐경우는 키값 수정불가능 *)
   dblcombx_Dept_cd.Enabled := False;
   dbed_Dept.Enabled := False;
   // dbed_Prior_seq.Enabled   := False;

   bbt_Save.Enabled := True;
   bbt_Delete.Enabled := True;

   if (gUserDept = gsPL) or (gUserID = gsAdmin) then
      Exit;

   (* 의공등급이 있는 것은 사용부서에서 Detail사항 수정불가능 *)
   DetailEnabledChange(Self, pn_Master, (CDSet1.FieldByName('RNK').AsString = ''));
   bbt_Save.Enabled := (CDSet1.FieldByName('RNK').AsString = '');
   bbt_Delete.Enabled := (CDSet1.FieldByName('RNK').AsString = '');
end;

procedure TGC5300S.FormShow(Sender: TObject);
begin
   ed_YR.Text := IntToStr(StrToInt(Copy(gSysDate_1, 1, 4)) + 1);
   GC7DMS.pc_CDSet_pro('106', GC7DMS.CDSet01);
   GC7DMS.pc_CDSet_pro('157', GC7DMS.CDSet02);    // 예산구분
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 예산구분
   GC7DMS.pc_CDSet_pro('117', GC7DMS.CDSet12);
   GC7DMS.pc_CDSet_pro('121', GC7DMS.CDSet21);
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드 조회

   pc_Cdsetcu_pro(gUserDept);

   (* 사용자 LogIn 부서 Default 보여줌. *)
   ed_Dept.Text := gUserDept;
   sw_append := False;

   if (gUserDept = gsPL) or (gUserID = gsAdmin) then
   begin                                          //or (gUserDept = 'NU') '20000907' 수정
      try
         dblcombx_dept.ListSource := GC7DMS.DSCU;
      finally
         HideWait;
      end;
   end
   else
   begin
      try
         dblcombx_dept.ListSource := GC7DMS.DSCU;
         CDSetCU.Active := False;
         pc_Cdsetcu_pro(gUserDept);
         CDSetCu.Active := True;
      finally
         CDSetCu.EnableControls;
         HideWait;
         //       ed_YR.Enabled          := False;
         //       up_YR.Enabled          := False;
         ed_Dept.Enabled := False;
         dblcombx_Dept.Enabled := False;

         dbed_Dept.Visible := False;
         dblcombx_Dept_cd.Visible := False;
         BitBtn1.Visible := False;
         lbl_Dept.Visible := False;

         DBGrid1.Columns.Items[0].Visible := False;
         DBGrid1.Columns.Items[1].Visible := False;
      end;
   end;
end;

procedure TGC5300S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('NEWUP').AsString := 'I';
   CDSet1.FieldByName('FIS_YR').AsString := ed_YR.Text;
   if ed_Dept.Text <> '' then
      CDSet1.FieldByName('COST_UNT').AsString := ed_Dept.Text
   else
      CDSet1.FieldByName('COST_UNT').AsString := gUserDept;
   CDSet1.FieldByName('HOSPI').AsString := GetHospi(CDSet1.FieldByName('COST_UNT').AsString);

   DetailEnabledChange(Self, pn_Master, True);
   //  cbx_single.Checked := False;
   dbed_Dept.Enabled := True;
   dbed_Prior_seq.Enabled := True;
   dblcombx_Dept_Cd.Enabled := True;

   pc_Cdset2_pro(ed_YR.Text, CDSet1.FieldByName('COST_UNT').AsString);

   CDSet1.FieldByName('PRIOR_SEQ').AsInteger := CDSet2.FieldbyName('MAX_PRIOR').AsInteger;

   if dbed_Dept.Visible then
      dbed_Dept.SetFocus
   else
      dbed_Prior_seq.SetFocus;
end;

procedure TGC5300S.bbt_NewClick(Sender: TObject);
begin

   if sw_append = False then
   begin
      with CDSet1 do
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
         Sql.Add('         A.REQ_MONY/1000                                     REQ_MONY,         ');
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
         // 배정액 추가 (2004-08-23)
         Sql.Add('         ISNULL(A.BASE_BUD,0)/1000                           BASE_BUD,         ');
         Sql.Add(' 	      ''Q''                                               NEWUP             ');
         Sql.Add('    FROM GCBMBADT A, CCDEPART B, CCCODEST C, CCDEPART_CON D                    ');
         Sql.Add('   WHERE A.FIS_YR = ''' + ed_YR.Text + '''                                     ');
         Sql.Add('     AND A.COST_UNT = D.DEPT_CD                                                ');
         Sql.Add('     AND A.COST_UNT LIKE ''9999%''                                             ');
         Sql.Add('     AND B.DEPT_CD  = A.COST_UNT                                               ');
         Sql.Add('     AND C.CODEGUBN = ''101''                                                  ');
         Sql.Add('     AND C.CCD      = A.HOSPI                                                  ');
         Sql.Add('     ORDER BY A.COST_UNT, A.PRIOR_SEQ                                        	');

         SQLWriter(CDSet1);

         Open;
      end;

      sw_append := True;
   end;

   if not (CDSet1.Active) then
      CDSet1.Open;

   CDSet1.Append;
   CDSet1.FieldByName('NEWUP').AsString := 'I';
   pc_Cdsetcu_pro(ed_Dept.Text);
   DBCheckBox1.Checked := False;
end;

procedure TGC5300S.bbt_saveClick(Sender: TObject);
begin
   if fc_Save_proc = True then
      bbt_selectClick(Sender);
end;

procedure TGC5300S.bbt_deleteClick(Sender: TObject);
var
   lQuery: TADOQuery;
   llRc: Integer;
begin
   if MessageDlg('삭제하시겠습니까 ?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);

   try
      with CDSet1 do
      begin
         lQuery.Sql.Clear;
         lQuery.sql.add(' DELETE FROM GCBMBADT  ');
         lQuery.sql.add('  WHERE FIS_YR   = ''' + FieldByName('FIS_YR').AsString + '''');
         lQuery.sql.add('    AND HOSPI    = ''' + FieldByName('HOSPI').AsString + '''');
         lQuery.sql.add('    AND COST_UNT = ''' + FieldByName('COST_UNT').AsString + '''');
         lQuery.sql.add('    AND SEQNO    = ' + IntToStr(FieldByName('SEQNO').AsInteger));
         lQuery.sql.add('    AND RQDTE    = ''' + FieldByName('RQDTE').AsString + '''');
         lQuery.ExecSQL;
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
   MessageDlg('삭제가 성공적으로 이뤄졌습니다.', mtInformation, [mbOK], 0);
end;

procedure TGC5300S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC5300S := nil;
end;

procedure TGC5300S.bbt_printClick(Sender: TObject);
begin
   GC5300S1 := TGC5300S1.Create(Application);
   GC5300S1.Qrl_Title.Caption := ed_YR.Text + '년도 의료장비 예산요구서';
   if ed_Dept.Text = EmptyStr then
      GC5300S1.qrlbl_Dept.Caption := '전체'
   else
      GC5300S1.qrlbl_Dept.Caption := ed_Dept.Text + '-' + dblcombx_Dept.Text;

   GC5300S1.CDSet1.Clone(CDSet1);
   GC5300S1.QuickRep1.Preview;
   Application.ProcessMessages;
   GC5300S1.Free;
   GC5300S1 := nil;
end;

procedure TGC5300S.CDSet1BeforePost(DataSet: TDataSet);
begin
   with CDset1 do
   begin
      if IsFieldNull(FieldByName('COST_UNT'), FieldByName('LuCOST_UNT'), '부서') then
      begin
         dbed_Dept.SetFocus;
         Abort;
      end;

      if IsFieldNull(FieldByName('PRIOR_SEQ'), nil, '우선순위') then
      begin
         dbed_Prior_seq.SetFocus;
         Abort;
      end;

      if IsFieldNull(FieldByName('MED_EQUIP_NM'), nil, '의료장비명') then
      begin
         dbed_equip_nm.SetFocus;
         Abort;
      end;

      if IsFieldNull(FieldByName('REQ_MONY'), nil, '요구금액') then
      begin
         dbed_Req_mony.SetFocus;
         Abort;
      end;

      //    if cbx_Single.Checked then
      //      CDSet1.FieldByName('SINGLE_YN').AsString := 'Y'
      //    else
      //      CDSet1.FieldByName('SINGLE_YN').AsString := 'N';

      if ((FieldByName('REQ_CD').AsString = '2') or (FieldByName('REQ_CD').AsString = '4')) and
         (FieldByName('RPLC_FXASSET_NO').AsString = '') then
      begin
         MessageDlg('도입구분에 대한 상세내역을 입력하십시오', mtWarning, [mbOK], 0);
         dbed_Rplc_Fxasset.SetFocus;
         Abort;
      end;
   end;
end;

procedure TGC5300S.DS1DataChange(Sender: TObject; Field: TField);
begin
   if CDSet1.State = dsBrowse then
      Exit;
   bbt_Save.Enabled := True;
end;

procedure TGC5300S.dbme_commentsKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key <> VK_RETURN then
      Exit;

   if CDSet1.Eof then
      CDSet1.Append
   else
      CDSet1.Next;
end;

procedure TGC5300S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5300S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if (not (CDSet1.State in [dsInsert, dsEdit])) or (fc_Cdset_ChangeCount < 1) then
      Exit;

   case MessageDlg('수정된 사항을 저장하시겠습니까?', mtConfirmation, [mbYes] + [mbNo] + [mbCancel], 0) of
      mrYes:
         begin
            if fc_Save_proc = False then
            begin
               DBGrid1.SetFocus;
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

procedure TGC5300S.bbt_undoClick(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.CancelUpdates;
end;

procedure TGC5300S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key <> VK_RETURN then
      Exit;
   if ActiveControl.ClassType = TDBMemo then
      Exit;

   PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5300S.CDSet1CalcFields(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('CUR_CD').AsString = '0' then
      CDSet1.FieldByName('CaALLO_MONY').AsFloat := CDSet1.FieldByName('REQ_MONY').AsFloat
   else
      (* 1.2금액은 부대비용 *)
      CDSet1.FieldByName('CaALLO_MONY').AsFloat :=
         Round((CDSet1.FieldByName('REQ_MONY').AsFloat * (1.2) * To_Number(CDSet1.FieldByName('LuCUR_EXCRAT').AsString)) / 1000);
end;

procedure TGC5300S.dblcombx_Cur_cdClick(Sender: TObject);
begin
   DisplayTotReq;                                 //총신청금액 보여주기
end;

procedure TGC5300S.bbt_ExcelClick(Sender: TObject);
begin
   CDSToExcel(CDSet1);
end;

procedure TGC5300S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('NEWUP').AsString <> 'I' then
      CDSet1.FieldByName('NEWUP').AsString := 'E'
end;

procedure TGC5300S.CDSet1REQ_CDChange(Sender: TField);
begin
   //노후대체, 기타일경우만 대체자산관리번호나 사유등록..
   dbed_Rplc_Fxasset.Visible := ((CDSet1.FieldByName('REQ_CD').AsString = '2') or (CDSet1.FieldByName('REQ_CD').AsString = '4'));
end;

procedure TGC5300S.CDSet1CUR_CDChange(Sender: TField);
begin
   with CDSet1 do
   begin
      if FieldByName('CUR_CD').AsString = '0' then
         dbed_forin_amt.ReadOnly := True
      else
      begin
         dbed_forin_amt.ReadOnly := False;
         // 신청금액 = 환율 * 외화금액 (외화금액이 있을 경우)
         CDSet1.FieldByName('REQ_MONY').AsFloat := (StrToFloatDef(CDSet1.FieldByName('LuCUR_EXCRAT').AsString, 0) *
            StrToFloatDef(CDSet1.FieldByName('FORIN_AMT').AsString, 0)) / 1000;
      end;
   end;
end;

procedure TGC5300S.BitBtn4Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   Ed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
end;

procedure TGC5300S.BitBtn1Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9003S1.sDeptCd) > 0 then
      dbed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
end;

procedure TGC5300S.dbed_DeptChange(Sender: TObject);
begin
   dblcombx_Dept_cd.KeyValue := dbed_Dept.Text;
end;

procedure TGC5300S.dblcombx_Dept_cdClick(Sender: TObject);
begin
   dbed_Dept.Text := dblcombx_Dept_cd.KeyValue;
end;

procedure TGC5300S.DBGrid1TitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

end.
