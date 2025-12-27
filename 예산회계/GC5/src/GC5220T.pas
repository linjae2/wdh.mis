unit GC5220T;

interface

uses
   Windows  ,
   Messages ,
   SysUtils ,
   Classes  ,
   Graphics ,
   Controls ,
   Forms    ,
   Dialogs  ,
   myDialogs,
   StdCtrls ,
   ExtCtrls ,
   Buttons  ,
   DBCtrls  ,
   ComCtrls ,
   Mask     ,
   Db       ,
   Variants ,
   Grids    ,
   DBGrids  ,
   ADODB    ,
   ComObj ;

type
   TGC5220S = class(TForm)
      Panel1: TPanel;
      Label23: TLabel;
      Label24: TLabel;
      DS1: TDataSource;
      Panel2: TPanel;
      Panel3: TPanel;
      pn_data: TPanel;
      Label31: TLabel;
      Label33: TLabel;
      Label34: TLabel;
      bbt_New: TBitBtn;
      bbt_undo: TBitBtn;
      bbt_save: TBitBtn;
      bbt_delete: TBitBtn;
      bbt_Exit: TBitBtn;
      bbt_Print1: TBitBtn;
      dbed_vendor: TDBEdit;
      dblcombx_vendor: TDBLookupComboBox;
      dbed_title: TDBEdit;
      dbed_est1_mony: TDBEdit;
      Label12: TLabel;
      dbed_used_mony: TDBEdit;
      CDSet1: TADOQuery;
      CDSet1BUD_DTE: TStringField;
      CDSet1FIS_YR: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1LuCOST_UNT1: TStringField;
      CDSet1BUD_CD: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet1FIS_MONTH: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1ESTI_MONY: TFloatField;
      CDSet1AGRE_STEP: TStringField;
      CDSet1LuAGRE_STEP: TStringField;
      CDSet1USED_MONY: TFloatField;
      CDSet1TITLE: TStringField;
      CDSet1VENDOR: TStringField;
      CDSet1LuVENDOR_CD: TStringField;
      CDSet1CaBUD_DTE: TStringField;
      CDSet1BUD_SEQ: TStringField;
      CDSet1BUD_REQ_NO: TStringField;
      CDSet1ROWNO: TIntegerField;
      CDSet1AGRENO: TStringField;
      CDSet1OLD_BUD_DTE: TStringField;
      CDSet1OLD_COST_UNT: TStringField;
      CDSet1OLD_BUD_CD: TStringField;
      CDSet1OLD_ACCT_CD: TStringField;
      CDSet1OLD_USED: TFloatField;
      CDSet1OLD_EST1: TFloatField;
      CDSet1HOSPI: TStringField;
      CDSet1BUD_SEQNO: TStringField;
      CDSet1NEWUP: TStringField;
      Panel4: TPanel;
      Label1: TLabel;
      dtp_From: TDateTimePicker;
      Label7: TLabel;
      dtp_To: TDateTimePicker;
      Label2: TLabel;
      ed_Dept: TEdit;
      dblcombx_Dept: TDBLookupComboBox;
      BitBtn2: TBitBtn;
      Label3: TLabel;
      dblcombx_BudCd: TDBLookupComboBox;
      Label4: TLabel;
      ed_Acct: TEdit;
      dblcombx_Acct: TDBLookupComboBox;
      BitBtn1: TBitBtn;
      bbt_Select2: TBitBtn;
      pn_key: TPanel;
      Label29: TLabel;
      dtp_bud_dte: TDateTimePicker;
      Label30: TLabel;
      dbed_Dept: TDBEdit;
      DBLookupComboBox1: TDBLookupComboBox;
      BitBtn3: TBitBtn;
      BitBtn4: TBitBtn;
      dblcombx_acctnm: TDBLookupComboBox;
      dbed_acct: TDBEdit;
      Label32: TLabel;
      dbed_bud_dte: TDBEdit;
      BitBtn5: TBitBtn;
      DBGrid1: TDBGrid;
      Panel6: TPanel;
      Label36: TLabel;
      Panel7: TPanel;
      Label17: TLabel;
      Label28: TLabel;
      Label27: TLabel;
      Label11: TLabel;
      Label13: TLabel;
      Label21: TLabel;
      Label22: TLabel;
      Label25: TLabel;
      Label26: TLabel;
      Panel13: TPanel;
      Panel5: TPanel;
      Label5: TLabel;
      Label9: TLabel;
      Label16: TLabel;
      Panel10: TPanel;
      sttxt_YrBud: TStaticText;
      sttxt_QBud: TStaticText;
      sttxt_Acct_Q: TStaticText;
      sttxt_Acct_YR: TStaticText;
      Panel8: TPanel;
      Label14: TLabel;
      Label19: TLabel;
      Label35: TLabel;
      Panel11: TPanel;
      sttxt_YrEst1: TStaticText;
      sttxt_QEst1: TStaticText;
      sttxt_Acct_QEst1: TStaticText;
      sttxt_Acct_Est1: TStaticText;
      Panel9: TPanel;
      Label6: TLabel;
      Label10: TLabel;
      Label15: TLabel;
      Panel12: TPanel;
      sttxt_YrRslt: TStaticText;
      sttxt_QRslt: TStaticText;
      sttxt_Acct_QRslt: TStaticText;
      sttxt_Acct_YrRslt: TStaticText;
      bbtnDateSelector: TBitBtn;
    bbt_Excel: TBitBtn;
      procedure FormShow(Sender: TObject);
      procedure dblcombx_AcctClick(Sender: TObject);
      procedure ed_DeptChange(Sender: TObject);
      procedure ed_AcctChange(Sender: TObject);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure dtp_bud_dteChange(Sender: TObject);
      procedure bbt_NewClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure bbt_ExitClick(Sender: TObject);
      procedure CDSet1AfterDelete(DataSet: TDataSet);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure bbt_undoClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_Select2Click(Sender: TObject);
      procedure bbt_Print1Click(Sender: TObject);
      procedure dtp_bud_dteEnter(Sender: TObject);
      procedure dbed_est1_monyKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dblcombx_BudCdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure BitBtn2Click(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure BitBtn4Click(Sender: TObject);
      procedure BitBtn3Click(Sender: TObject);
      procedure dbed_acctChange(Sender: TObject);
      procedure dbed_DeptChange(Sender: TObject);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure dbed_used_monyKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbed_vendorChange(Sender: TObject);
      procedure dbed_bud_dteChange(Sender: TObject);
      procedure BitBtn5Click(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
    procedure bbt_ExcelClick(Sender: TObject);

   private
      { Private declarations }
      sw_append: boolean;
      fYR_BUD, fQ_BUD, fYR_ESTI, fQ_ESTI, fESTI_MONY: double;
      fAcct_YrBud, fAcct_QBud, fAcct_YrEst1, fAcct_QEst1: Double;
      fsOldValue: string;
      st_Close,st_execl: string;
      function fc_DataSaveProc: Boolean;
      procedure StaticTextSetting(sKBN: string);
      function IsFieldNull(ACDField, ANMField: TField; ACaption: string): Boolean;
      procedure pc_Cdset_pro(st_regdat1, st_regdat2, st_CosUnt,
         st_budcd, st_acctcd, st_step1, st_step2, st_budseq: string);
      function fc_Cdset_ChangeCount: Integer;

      procedure ActionLog(As_Action: string; Ao_DataSet: TADOQuery);
   public

      { Public declarations }
   end;

var
   GC5220S: TGC5220S;

implementation

uses
   GCCommon,
   mUtils,
   GC7DMT,
   GC5220T1,
   GC9003T1,
   GC9002T1,
   GC9004T1;

{$R *.DFM}
//------------------------------------------------------------------------------

procedure TGC5220S.StaticTextSetting(sKBN: string);
var
   lQuery: TADOQuery;
   sBud_Cd: string;
begin

   sBud_Cd := '';
   if st_Close = '1' then
   begin
      st_Close := '0';
      exit;
   end;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;

   //----------------------------------------------------------------------------
   // 부서에 해당하는 로직 구성
   //----------------------------------------------------------------------------
   pc_Budget_Display(lQuery, Copy(DateToStr2(dtp_From.Date), 1, 4),
      CDSet1.FieldByName('COST_UNT').AsString,
      '', '',
      Copy(DateToStr2(dtp_From.Date), 5, 2), Copy(DateToStr2(dtp_To.Date), 5, 2));

   with lQuery do
   begin
      Open;
      if RecordCount > 0 then
      begin
         fYR_BUD := FieldByName('ALLO_MONY').AsFloat; //연간예산배정액
         fQ_BUD := FieldByName('BASE_BUD').AsFloat; //분기예산배정액
         fYR_ESTI := FieldByName('ESTI_MONY').AsFloat; //연간예산추산액
         fQ_ESTI := FieldByName('Q_ESTI_MONY').AsFloat; //분기예산추산액
      end;
   end;
   lQuery.Close;

   sttxt_YrBud.Caption := FloatToStrF(fYR_BUD, ffCurrency, 15, 0);
   sttxt_QBud.Caption := FloatToStrF(fQ_BUD, ffCurrency, 15, 0);
   //추산액
   sttxt_YrEst1.Caption := FloatToStrF(fYR_ESTI, ffCurrency, 15, 0);
   sttxt_QEst1.Caption := FloatToStrF(fQ_ESTI, ffCurrency, 15, 0);
   //예산잔액
   sttxt_YrRslt.Caption := FloatToStrF(fYR_BUD - fYR_ESTI, ffCurrency, 15, 0);
   sttxt_QRslt.Caption := FloatToStrF(fQ_BUD - fQ_ESTI, ffCurrency, 15, 0);

   //----------------------------------------------------------------------------
   // 계정에 해당하는 로직
   //----------------------------------------------------------------------------
   pc_Budget_Display(lQuery, Copy(DateToStr2(dtp_From.Date), 1, 4),
      CDSet1.FieldByName('COST_UNT').AsString,
      CDSet1.FieldByName('ACCT_CD').AsString, '',
      Copy(DateToStr2(dtp_From.Date), 5, 2), Copy(DateToStr2(dtp_To.Date), 5, 2));

   with lQuery do
   begin
      Open;
      if RecordCount > 0 then
      begin
         fAcct_YrBud := FieldByName('ALLO_MONY').AsFloat; //연간예산배정액
         fAcct_QBud := FieldByName('BASE_BUD').AsFloat; //분기예산배정액
         fAcct_YrEst1 := FieldByName('ESTI_MONY').AsFloat; //연간예산추산액
         fAcct_QEst1 := FieldByName('Q_ESTI_MONY').AsFloat; //분기예산추산액
      end;
   end;
   //배정액
   sttxt_Acct_YR.Caption := FloatToStrF(fAcct_YrBud, ffCurrency, 15, 0);
   sttxt_Acct_Q.Caption := FloatToStrF(fAcct_QBud, ffCurrency, 15, 0);
   //추산액
   sttxt_Acct_Est1.Caption := FloatToStrF(fAcct_YrEst1, ffCurrency, 15, 0);
   sttxt_Acct_QEst1.Caption := FloatToStrF(fAcct_QEst1, ffCurrency, 15, 0);
   //예산잔액
   sttxt_Acct_YrRslt.Caption := FloatToStrF(fAcct_YrBud - fAcct_YrEst1, ffCurrency, 15, 0);
   sttxt_Acct_QRslt.Caption := FloatToStrF(fAcct_QBud - fAcct_QEst1, ffCurrency, 15, 0);
   lQuery.Close;
end;

function TGC5220S.fc_Cdset_ChangeCount: Integer;
begin
   if CDSet1.Active = False then
   begin
      Result := 0;
      exit;
   end;

   with CDSet1 do
   begin
      AfterScroll := nil;

      if State in [dsEdit, dsInsert] then
         Post;
      DisableControls;
      First;
      while not EOF do
      begin
         if FieldByName('NEWUP').AsString <> 'Q' then
         begin
            EnableControls;
            Result := 1;
            exit;
         end;
         Next;
      end;
   end;
   Result := 0;
   CDSet1.EnableControls;
   CDSet1.AfterScroll := CDSet1AfterScroll;
end;

//------------------------------------------------------------------------------

procedure TGC5220S.pc_Cdset_pro(st_regdat1, st_regdat2, st_CosUnt,
   st_budcd, st_acctcd, st_step1, st_step2, st_budseq: string);
var
   st_acctcd1: string;
begin
   st_CosUnt := Trim(st_CosUnt) + '%';
   st_budcd := Trim(st_budcd) + '%';
   st_acctcd1 := Trim(st_acctcd) + '%';

   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT   A.BUD_DTE                        BUD_DTE   ,    ');
      Sql.Add('          CONVERT(VARCHAR(10), A.BUD_SEQ)  BUD_SEQ   ,    ');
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
      Sql.Add('          A.VENDOR                         VENDOR    ,    ');
      Sql.Add('          ISNULL(SUM(A.ESTI_MONY),0)       ESTI_MONY,     ');
      Sql.Add('          ISNULL(SUM(A.USED_MONY),0)       USED_MONY,     ');
      Sql.Add('          CASE COUNT(A.ACCT_CD) WHEN 1 THEN MAX(A.TITLE)');
      Sql.Add('                                       ELSE MAX(A.TITLE) + ''외'' + CONVERT(VARCHAR(10), COUNT(A.ACCT_CD) -1) + ''건'' END TITLE, ');
      Sql.Add('          A.BUD_DTE                        OLD_BUD_DTE,    ');
      Sql.Add('          A.COST_UNT                       OLD_COST_UNT ,  ');
      Sql.Add('          A.BUD_CD                         OLD_BUD_CD   ,  ');
      Sql.Add('          A.ACCT_CD                        OLD_ACCT_CD  ,  ');
      Sql.Add('          ISNULL(SUM(A.ESTI_MONY),0)       OLD_EST1     ,  ');
      Sql.Add('          ISNULL(SUM(A.USED_MONY),0)       OLD_USED     ,  ');
      Sql.Add('          ''Q''                            NEWUP           ');
      Sql.Add('     FROM GCBGAGRT A                                       ');
      Sql.Add('    WHERE A.BUD_DTE BETWEEN ''' + st_regdat1 + ''' AND ''' + st_regdat2 + ''' ');
      Sql.Add('      AND A.COST_UNT  LIKE ''' + st_CosUnt + '''            ');
      Sql.Add('      AND A.BUD_CD    LIKE ''' + st_budcd + '''             ');
      Sql.Add('      AND A.ACCT_CD   IN (SELECT A.ACCT_CD                  ');
      Sql.Add('                            FROM GCCACCTT A,                ');
      Sql.Add('                                 (SELECT AA.ACCT_CD ACCT_CD  ');
      Sql.Add('                                    FROM GCCACCTT_CON AA,    ');
      Sql.Add('                                        (SELECT ACCT_CD, LEVL');
      Sql.Add('                                           FROM GCCACCTT     ');
      Sql.Add('                                          WHERE ACCT_CD = CASE ISNULL(''' + st_acctcd + ''', '' '') WHEN '' '' THEN ACCT_CD ELSE ''' + st_acctcd + ''' END    ');
      Sql.Add('                                         ) BB                ');
      Sql.Add('                                   WHERE BB.ACCT_CD = (CASE BB.LEVL WHEN 0 THEN AA.ACCT0 ');
      Sql.Add('                                                                    WHEN 1 THEN AA.ACCT1 ');
      Sql.Add('                                                                    WHEN 2 THEN AA.ACCT2 ');
      Sql.Add('                                                                    WHEN 3 THEN AA.ACCT3 ');
      Sql.Add('                                                                    WHEN 4 THEN AA.ACCT4 ');
      Sql.Add('                                                                    WHEN 5 THEN AA.ACCT5 ');
      Sql.Add('                                                       END)  ');
      Sql.Add('                                     AND AA.ACCT_CD != ''' + st_acctcd + ''' ');
      Sql.Add('                                  UNION   ');
      Sql.Add('                                 SELECT ACCT_CD  ACCT_CD ');
      Sql.Add('                                   FROM GCCACCTT         ');
      Sql.Add('                                  WHERE ACCT_CD = ''' + st_acctcd + ''' ');
      Sql.Add('                                  ) V1    ');
      Sql.Add('                           WHERE A.ACCT_CD = V1.ACCT_CD  ');
      Sql.Add('                             AND A.IN_ACCT_YN = ''Y'')     ');
      Sql.Add('      AND A.AGRE_STEP BETWEEN ''' + st_step1 + '''  AND ''' + st_step2 + '''');
      Sql.Add('      AND A.BUD_SEQ = ' + st_budseq);
      Sql.Add('      AND A.CANCEL_DTE IS NULL  ');
      Sql.Add('    GROUP BY A.BUD_DTE,    A.BUD_SEQ, A.FIS_YR ,    A.HOSPI  ,A.COST_UNT,  A.BUD_CD , A.ACCT_CD, A.BUD_SEQNO, ');
      Sql.Add('             A.FIS_MONTH, A.REGDTE ,  A.BUD_REQ_NO, A.ROWNO,  A.AGRE_STEP, A.AGRENO , A.VENDOR ');
      Sql.Add('    ORDER BY A.BUD_DTE, A.COST_UNT, A.ACCT_CD   ');

      SQLWriter(CDSet1);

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

function TGC5220S.IsFieldNull(ACDField, ANMField: TField;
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

(******************************************************************************)
(* 함수명  : DataSaveProc                                                     *)
(*  개요   : 저장처리                                                         *)
(*******************************************************************************)

function TGC5220S.fc_DataSaveProc: Boolean;
var
   lQuery: TADOQuery;
   llRc: Integer;
   st_ArgNo, st_Budcd: string;
begin
   Result := True;

   if fc_Cdset_ChangeCount = 0 then
      exit;

   Screen.Cursor := crHourGlass;

   if (CDSet1.FieldByName('ESTI_MONY').AsFloat = 0) and
      (CDSet1.FieldByName('USED_MONY').AsFloat = 0) then
   begin
      CDSet1.Delete;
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
               if (FieldByName('AGRE_STEP').AsString = '3') and (FieldByName('OLD_BUD_DTE').AsString <> FieldByName('BUD_DTE').AsString) then
               begin
                  lQuery.Sql.Clear;
                  lQuery.sql.add('SELECT CONVERT(VARCHAR, ISNULL(MAX(AGRENO), 0) + 1)  ARGNO');
                  lQuery.sql.add(' FROM GCBGAGRT ');
                  lQuery.sql.add('WHERE BUD_DTE = ''' + FieldByName('BUD_DTE').AsString + '''');
                  lQuery.Open;
                  st_ArgNo := lQuery.FieldByName('ARGNO').AsString;

                  lQuery.Close;
                  lQuery.Sql.Clear;
                  lQuery.sql.add('SELECT BUD_CD ');
                  lQuery.sql.add(' FROM GCCACCTT ');
                  lQuery.sql.add('WHERE ACCT_CD = ''' + FieldByName('ACCT_CD').AsString + '''');
                  lQuery.Open;
                  st_Budcd := lQuery.FieldByName('BUD_CD').AsString;

                  lQuery.Close;
                  lQuery.Sql.Clear;
                  lQuery.sql.add('INSERT INTO GCBGAGRT         ');
                  lQuery.sql.add('            ( BUD_DTE        ');
                  lQuery.sql.add('             ,BUD_SEQ        ');
                  lQuery.sql.add('             ,FIS_YR         ');
                  lQuery.sql.add('             ,HOSPI          ');
                  lQuery.sql.add('             ,COST_UNT       ');
                  lQuery.sql.add('             ,BUD_CD         ');
                  lQuery.sql.add('             ,ACCT_CD        ');
                  lQuery.sql.add('             ,BUD_SEQNO      ');
                  lQuery.sql.add('             ,FIS_MONTH      ');
                  lQuery.sql.add('             ,SLPNO          ');
                  lQuery.sql.add('             ,BUD_REQ_NO     ');
                  lQuery.sql.add('             ,ROWNO          ');
                  lQuery.sql.add('             ,REGDTE         ');
                  lQuery.sql.add('             ,REG_USR        ');
                  lQuery.sql.add('             ,AGRE_STEP      ');
                  lQuery.sql.add('             ,TITLE          ');
                  lQuery.sql.add('             ,VENDOR         ');
                  lQuery.sql.add('             ,AGRENO         ');
                  lQuery.sql.add('             ,ESTI_MONY      ');
                  lQuery.sql.add('             ,USED_MONY )    ');
                  lQuery.sql.add('      VALUES( rtrim(''' + FieldByName('BUD_DTE').AsString + '''),');
                  lQuery.sql.add('              ' + FieldByName('BUD_SEQ').AsString + ',');
                  lQuery.sql.add('              rtrim(''' + FieldByName('FIS_YR').AsString + '''),');
                  lQuery.sql.add('              rtrim(''' + FieldByName('HOSPI').AsString + '''),');
                  lQuery.sql.add('              rtrim(''' + FieldByName('COST_UNT').AsString + '''),');
                  lQuery.sql.add('              rtrim(''' + st_Budcd + '''),');
                  lQuery.sql.add('              rtrim(''' + FieldByName('ACCT_CD').AsString + '''),');
                  lQuery.sql.add('              ' + FieldByName('BUD_SEQNO').AsString + ',');
                  lQuery.sql.add('              rtrim(''' + FieldByName('FIS_MONTH').AsString + '''),');
                  lQuery.sql.add('              rtrim(''' + st_ArgNo + '''),');
                  lQuery.sql.add('              rtrim(''' + st_ArgNo + '''),');
                  lQuery.sql.add('              ' + FieldByName('ROWNO').AsString + ',');
                  lQuery.sql.add('              rtrim(''' + FieldByName('REGDTE').AsString + '''),');
                  lQuery.sql.add('              rtrim(''' + gUserID + '''), ');
                  lQuery.sql.add('              rtrim(''' + FieldByName('AGRE_STEP').AsString + '''),');
                  lQuery.sql.add('              rtrim(''' + FieldByName('TITLE').AsString + '''),');
                  lQuery.sql.add('              rtrim(''' + FieldByName('VENDOR').AsString + '''),');
                  lQuery.sql.add('              ' + st_ArgNo + ',');
                  lQuery.sql.add('              ' + FieldByName('ESTI_MONY').AsString + ',');
                  lQuery.sql.add('              ' + FieldByName('USED_MONY').AsString + ')');

                  SQLWriter(lQuery);

                  lQuery.ExecSQL;
               end;
            end
            else
               if FieldByName('NEWUP').AsString = 'E' then
            begin
               //--------------------------------------------------------------------
               // 1) (수정일때  합의번호 수정 (old<>new)) 거나 (합의단계('2')일경우
               //       1. old합의일자 합의추산정보 삭제
               //-------------------------------------------------------------------
               if (FieldByName('AGRE_STEP').AsString = '2') or (FieldByName('OLD_BUD_DTE').AsString <> FieldByName('BUD_DTE').AsString) then
               begin
                  lQuery.Sql.Clear;
                  lQuery.sql.add(' DELETE                                ');
                  lQuery.sql.add('   FROM GCBGAGRT                       ');
                  lQuery.sql.add('  WHERE BUD_DTE     = ''' + FieldByName('OLD_BUD_DTE').AsString + ''' ');
                  lQuery.sql.add('    AND BUD_SEQ     = 2');
                  lQuery.sql.add('    AND BUD_REQ_NO  = ''' + FieldByName('BUD_REQ_NO').AsString + '''');
                  lQuery.sql.add('    AND AGRENO      = ' + FieldByName('AGRENO').AsString + '');
                  lQuery.sql.add('    AND ROWNO       = ' + FieldByName('ROWNO').AsString + '');

                  SQLWriter(lQuery);

                  lQuery.ExecSQL;
               end;
               //----------------------------------------------------------------
               // 3) 합의단계('3')일경우 합의일자외 일반정보 수정시
               //       1. new합의일자로 합의추산정보 수정
               //       2. 금액수정시 - 실행예산 추산금액 update ( old금액 차감, new금액 가산 )
               //----------------------------------------------------------------
               if (FieldByName('AGRE_STEP').AsString = '3') or (FieldByName('OLD_BUD_DTE').AsString = FieldByName('BUD_DTE').AsString) then
               begin
                  lQuery.Sql.Clear;
                  lQuery.sql.add('UPDATE GCBGAGRT                       ');
                  lQuery.sql.add('   SET COST_UNT   = rtrim(''' + FieldByName('COST_UNT').AsString + '''),');
                  lQuery.sql.add('       BUD_CD     = rtrim(''' + FieldByName('BUD_CD').AsString + '''),');
                  lQuery.sql.add('       ACCT_CD    = rtrim(''' + FieldByName('ACCT_CD').AsString + '''),');
                  lQuery.sql.add('       FIS_YR     = rtrim(''' + FieldByName('FIS_YR').AsString + '''),');
                  lQuery.sql.add('       FIS_MONTH  = rtrim(''' + FieldByName('FIS_MONTH').AsString + '''),');
                  lQuery.sql.add('       UPDT_DTE   = CONVERT(VARCHAR(08), GETDATE(), 112), ');
                  lQuery.sql.add('       UPDTPS     = rtrim(''' + gUserID + '''), ');
                  lQuery.sql.add('       AGRE_STEP  = rtrim(''' + FieldByName('AGRE_STEP').AsString + '''),');
                  lQuery.sql.add('       TITLE      = rtrim(''' + FieldByName('TITLE').AsString + '''),');
                  lQuery.sql.add('       VENDOR     = rtrim(''' + FieldByName('VENDOR').AsString + '''),');
                  lQuery.sql.add('       ESTI_MONY  = ' + FieldByName('ESTI_MONY').AsString + ',');
                  lQuery.sql.add('       USED_MONY  = ' + FieldByName('USED_MONY').AsString + '');
                  lQuery.sql.add(' WHERE BUD_DTE    = rtrim(''' + FieldByName('BUD_DTE').AsString + ''') ');
                  lQuery.sql.add('   AND BUD_SEQ    = 2                           ');
                  lQuery.sql.add('   AND BUD_REQ_NO = ''' + FieldByName('BUD_REQ_NO').AsString + '''');
                  lQuery.sql.add('   AND AGRENO     = ' + FieldByName('AGRENO').AsString + '');
                  lQuery.sql.add('   AND ROWNO      = ' + FieldByName('ROWNO').AsString + '');

                  SQLWriter(lQuery);

                  lQuery.ExecSQL;
               end;
            end;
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
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
   Result := True;
end;

procedure TGC5220S.FormShow(Sender: TObject);
begin
   //예산과 관련있는 계정과목만 필터링한다.
   GC7DMS.pc_CDSet_pro('118', GC7DMS.CDSet05);
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);
   GC7DMS.pc_CDSet_pro('111', GC7DMS.CDSet03);
   GC7DMS.pc_CDSet_pro('103', GC7DMS.CDSet04);
   GC7DMS.pc_CDSetAC_pro;
   GC7DMS.pc_CDSetCU_pro;
   GC7DMS.pc_CDSET_ACBUD_pro;
   GC7DMS.pc_CDSetVC_pro;

   sw_append := False;

   ed_Dept.Text := '';
   dtp_From.Date := StrToDate(gSysDate_1);
   dtp_To.Date := dtp_From.Date;
   dtp_bud_dte.Date := StrToDate(gSysDate_1);
end;

procedure TGC5220S.dblcombx_AcctClick(Sender: TObject);
begin
   //부서코드
   if TDBLookupComboBox(Sender) = dblcombx_Dept then
      ed_Dept.Text := dblcombx_Dept.KeyValue;

   //계정과목
   if TDBLookupComboBox(Sender) = dblcombx_Acct then
      ed_Acct.Text := dblcombx_Acct.KeyValue;
end;

procedure TGC5220S.ed_DeptChange(Sender: TObject);
begin
   dblcombx_Dept.KeyValue := ed_Dept.Text;
end;

procedure TGC5220S.ed_AcctChange(Sender: TObject);
begin
   dblcombx_Acct.KeyValue := ed_Acct.Text;
end;

procedure TGC5220S.DBGrid1DblClick(Sender: TObject);
begin
   if CDSet1.FieldByName('USED_MONY').AsFloat <> 0 then
   begin
      //MessageDlg('예산이 집행된 계정입니다. 수정할수 없습니다.', mtInformation, [mbOK],0);
      Exit;
   end;

   if (CDSet1.FieldByName('AGRE_STEP').AsString = '3') and (* 예산합의일경우 *)
   (fAcct_YrEst1 = 0) then
      if MessageDlg(CDSet1.FieldByName('ACCT_CD').AsString + ' - ' +
         CDSet1.FieldByName('LuACCT_CD').AsString + char(13) +
         '연간 예산이 배정되지 않았습니다.' + chr(13) +
         '예산합의를 하시겠습니까?', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
         Exit;

   CDSet1.Edit;
   if (CDSet1.FieldByName('AGRE_STEP').AsString = '3') then
   begin
      CDSet1.FieldByName('AGRE_STEP').Value := '2'; (* 예산반려 *)
      //    CDSet1.FieldByName('CaBUD_DTE').AsString :=  '';
      CDSet1.FieldByName('BUD_DTE').AsString := '';
      if fAcct_YrEst1 <> 0 then
      begin
         //계정 연간예산추산액
         fAcct_YrEst1 := fAcct_YrEst1 - CDSet1.FieldByName('ESTI_MONY').AsFloat;
         fAcct_QEst1 := fAcct_QEst1 - CDSet1.FieldByName('ESTI_MONY').AsFloat;
         //전체 연간예산추산액
         fYR_Esti := fYR_Esti - CDSet1.FieldByName('ESTI_MONY').AsFloat;
         fQ_ESTI := fQ_ESTI - CDSet1.FieldByName('ESTI_MONY').AsFloat;
      end;
   end
   else
   begin
      CDSet1.FieldByName('AGRE_STEP').Value := '3'; (* 예산합의 *)
      CDSet1.FieldByName('BUD_DTE').Value := Replace(gSysDate, '-', '');
      //계정 연간예산추산액
      fAcct_YrEst1 := fAcct_YrEst1 + CDSet1.FieldByName('ESTI_MONY').AsFloat;
      fAcct_QEst1 := fAcct_QEst1 + CDSet1.FieldByName('ESTI_MONY').AsFloat;
      //전체 연간예산추산액
      fYR_Esti := fYR_Esti + CDSet1.FieldByName('ESTI_MONY').AsFloat;
      fQ_ESTI := fQ_ESTI + CDSet1.FieldByName('ESTI_MONY').AsFloat;
      //합의번호를 따는 데는 로직을 수정해야 한다.
      //CDSet1.FieldByName('BUD_SEQ').Value := CDSet1.RecNo;
   end;

   (*전체*)
   //추산액
   sttxt_YrEst1.Caption := FloatToStrF(fYR_ESTI, ffCurrency, 15, 0);
   sttxt_QEst1.Caption := FloatToStrF(fQ_ESTI, ffCurrency, 15, 0);
   //예산잔액
   sttxt_YrRslt.Caption := FloatToStrF(fYR_BUD - fYR_ESTI, ffCurrency, 15, 0);
   sttxt_QRslt.Caption := FloatToStrF(fQ_BUD - fQ_ESTI, ffCurrency, 15, 0);

   (*계정*)
   //추산액
   sttxt_Acct_Est1.Caption := FloatToStrF(fAcct_YrEst1, ffCurrency, 15, 0);
   sttxt_Acct_QEst1.Caption := FloatToStrF(fAcct_QEst1, ffCurrency, 15, 0);
   //예산잔액
   sttxt_Acct_YrRslt.Caption := FloatToStrF(fAcct_YrBud - fAcct_YrEst1, ffCurrency, 15, 0);
   sttxt_Acct_QRslt.Caption := FloatToStrF(fAcct_QBud - fAcct_QEst1, ffCurrency, 15, 0);
   CDSet1.Post;
end;

procedure TGC5220S.CDSet1AfterScroll(DataSet: TDataSet);
begin
   if (CDSet1.State <> dsBrowse) or (CDSet1.IsEmpty) then
      Exit;

  if st_execl <> 'Y' then
    StaticTextSetting('0');
end;

procedure TGC5220S.dtp_bud_dteChange(Sender: TObject);
begin
   CDSet1.Edit;
   CDSet1.FieldByName('BUD_DTE').AsString := DateToStr2(dtp_bud_dte.Date);
   dbed_Dept.SetFocus;
end;

procedure TGC5220S.bbt_NewClick(Sender: TObject);
var
   sBUD_DTE, sCOST_UNT, sACCT_CD: string;
begin
   if sw_append = False then
   begin
      pc_Cdset_pro('1', '1', '1', '1', '1', '1', '1', '1');
      sw_append := True;
   end;

   if CDSet1.State = dsInActive then
      CDSet1.Open;
   if not (CDSet1.IsEmpty) then
   begin
      //입력시는 Default로 예산합의.
      fESTI_MONY := 0;
      //    sBUD_DTE   := CDSet1.FieldByName('BUD_DTE').AsString;    //합의일자:오늘.
      sCOST_UNT := CDSet1.FieldByName('COST_UNT').AsString; //부서코드:상단의 부서코드를 물고옴.
      sACCT_CD := CDSet1.FieldByName('ACCT_CD').AsString; //부서코드:상단의 부서코드를 물고옴.
   end
   else
   begin
      sBUD_DTE := Replace(gSysDate, '-', '');
      sCOST_UNT := ed_Dept.Text;
      sACCT_CD := ed_Acct.Text;
   end;

   // 협의일자를 현재일자로 Default 설정 (04-10-19)
   sBUD_DTE := Replace(gSysDate, '-', '');

   CDSet1.Append;
   //입력시는 Default로 예산합의.
   fESTI_MONY := 0;
   with CDSet1 do
   begin
      FieldByName('OLD_EST1').AsFloat := 0;
      FieldByName('OLD_USED').AsFloat := 0;
      FieldByName('AGRE_STEP').AsString := '3';   //합의단계:예산합의
      FieldByName('BUD_SEQ').Value := 2;          //일련번호(구분으로씀) -2:기획예산직접입력
      FieldByName('ROWNO').Value := 1;            //직접입력일경우 Rowno = 1
      FieldByName('REGDTE').AsString := Replace(gSysDate, '-', ''); //등록일자:오늘.
      FieldByName('BUD_DTE').AsString := sBUD_DTE; //합의일자
      FieldByName('COST_UNT').AsString := sCOST_UNT; //부서코드
      //    FieldByName('ACCT_CD').AsString   := sACCT_CD ;                  //계정코드
          //20020611 추가 사업장, 예산항목번호
      FieldByName('HOSPI').AsString := GetHospi(sCOST_UNT); //사업장
      FieldByName('BUD_SEQNO').AsString := '1';   //예산항목
      FieldByName('NEWUP').AsString := 'I';
   end;

   //  DetailEnabledChange(Self, pn_data, True);
   DetailEnabledChange(Self, pn_key, True);

   dbed_bud_dte.Color := clWindow;
   dbed_Dept.Color := clWindow;
   dbed_acct.Color := clWindow;
   //  dtp_bud_dte.Enabled   := False;
   dbed_bud_dte.ReadOnly := False;
   dbed_Dept.ReadOnly := False;
   dbed_Acct.ReadOnly := False;
   BitBtn3.Enabled := True;
   BitBtn4.Enabled := True;

   dbed_Dept.SetFocus;
end;

procedure TGC5220S.ActionLog(As_Action: string; Ao_DataSet: TADOQuery);
var
   Row, Col: integer;
   ls_Record: string;
   F_GCBGAGRT: TextFile;
begin
   try
      AssignFile(F_GCBGAGRT, ExtractFilePath(ParamStr(0)) + 'Gcbgagrt.txt');

      try
         Reset(F_GCBGAGRT);
      except
         on e: exception do
         begin
            if pos('File not found', e.Message) > 0 then
               ReWrite(F_GCBGAGRT);
         end;
      end;

      ls_Record := 'Write is ' + DateTimeToStr(Now) + #13
         + 'Action is ' + As_Action;

      WriteLn(F_GCBGAGRT, ls_Record);

      with Ao_DataSet do
      begin
         First;
         for Row := 0 to RecordCount - 1 do
         begin
            ls_Record := EmptyStr;
            for Col := 0 to FieldCount - 1 do
            begin
               ls_Record := ls_Record + Fields.Fields[Col].AsString + ';';
            end;

            WriteLn(F_GCBGAGRT, ls_Record);
            Next;
         end;
      end;
      CloseFile(F_GCBGAGRT);
   except
      CloseFile(F_GCBGAGRT);
   end;
end;

procedure TGC5220S.bbt_saveClick(Sender: TObject);
begin
   try
      ShowWait(003);
      if fc_Cdset_ChangeCount > 0 then
      begin
         if fc_DataSaveProc = True then
            bbt_Select2Click(nil);
      end;
      //ActionLog('저장', Self.CDSet1);
   finally
      HideWait;
   end;
end;

procedure TGC5220S.bbt_deleteClick(Sender: TObject);
var
   lQuery: TADOQuery;
   llRc: Integer;
   wMsg: string;
begin
   try
      if (not CDSet1.ACtive) or (CDSet1.RecordCount = 0) then
         Exit;

      wMsg := '';

      if CDSet1.FieldByName('USED_MONY').AsFloat <> 0 then
         wMsg := '예산이 집행된 계정입니다.';

      if wMsg <> '' then
         wMsg := wMsg + #13 + '정말로 삭제하시겠습니까?'
      else
         wMsg := '정말로 삭제하시겠습니까?';

      if MessageDlg(wMsg, mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
         Exit;

      Screen.Cursor := crHourGlass;

      if CDSet1.FieldByName('NEWUP').AsString = 'I' then
      begin
         CDSet1.Delete;
         exit;
      end;

      ShowWait(003);
      lQuery := TADOQuery.Create(Application);
      lQuery.Connection := GC7DMS.ADOConnection1;
      llRc := begin_work(lQuery);

      try
         with CDSet1 do
         begin
            lQuery.Sql.Clear;
            // 추가일경우
            if FieldByName('NEWUP').AsString <> 'I' then
            begin
               lQuery.sql.add(' DELETE GCBGAGRT   ');
               lQuery.sql.add('  WHERE BUD_DTE    = ''' + FieldByName('BUD_DTE').AsString + '''');
               lQuery.sql.add('    AND BUD_SEQ    = 2     '); // 직접입력구분
               lQuery.sql.add('    AND ACCT_CD    = ''' + FieldByName('ACCT_CD').AsString + '''');
               lQuery.sql.add('    AND BUD_REQ_NO = ''' + FieldByName('BUD_REQ_NO').AsString + '''');
               lQuery.sql.add('    AND AGRENO     = ' + FieldByName('AGRENO').AsString);
               lQuery.sql.add('    AND ROWNO      = ' + FieldByName('ROWNO').AsString);
               lQuery.ExecSQL;
            end;
         end;

      except
         on E: Exception do
         begin
            llRc := rollback_work(lQuery);
            MessageDlgTimer('삭제중 에러가 발생했습니다.!!' + #13#10 + E.Message);
            lQuery.Destroy;
            Screen.Cursor := crDefault;
            Exit;
         end;
      end;

      llRc := commit_work(lQuery);
      lQuery.Destroy;

      CDSet1.Delete;
      bbt_Select2Click(Sender);
      Screen.Cursor := crDefault;
      MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);

      //ActionLog('삭제', Self.CDSet1);

      DBGrid1.SetFocus;
   finally
      HideWait;
   end;
end;

procedure TGC5220S.bbt_ExitClick(Sender: TObject);
begin
   st_Close := '1';
   Close;
end;

procedure TGC5220S.CDSet1AfterDelete(DataSet: TDataSet);
begin
   StaticTextSetting('0');
end;

procedure TGC5220S.CDSet1BeforePost(DataSet: TDataSet);
begin
   with CDSet1 do
   begin
      if IsFieldNull(FieldByName('COST_UNT'), FieldByName('LuCOST_UNT'), '부서') then
      begin
         dbed_Dept.SetFocus;
         Abort;
      end;

      if IsFieldNull(FieldByName('ACCT_CD'), FieldByName('LuACCT_CD'), '계정과목') then
      begin
         dbed_Acct.SetFocus;
         Abort;
      end;

      if (FieldByName('ESTI_MONY').AsFloat = 0) and
         (FieldByName('USED_MONY').AsFloat = 0) then
      begin
         MessageDlg('추산액과 집행액 중 하나는 입력하십시오', mtWarning, [mbOK], 0);
         dbed_Est1_mony.SetFocus;
         Abort;
      end;

      {  집행액에 0원 입력가능하도록..
      //직접입력항목은 추산액=집행액
      if (CDSet1.FieldByName('USED_MONY').Value = null) or (CDSet1.FieldByName('USED_MONY').Value = 0) and
        (CDSet1.State = dsInsert) then
        CDSet1.FieldByName('USED_MONY').AsFloat := CDSet1.FieldByName('ESTI_MONY').AsFloat;
      }
      // 집행액이 입력되지 않은경우 0원으로 처리한다.
      if (CDSet1.FieldByName('USED_MONY').Value = null) and (CDSet1.State = dsInsert) then
         CDSet1.FieldByName('USED_MONY').AsFloat := 0;

      FieldByName('FIS_YR').AsString := Copy(FieldByName('BUD_DTE').AsString, 1, 4); //예산년도
   end;
end;

procedure TGC5220S.bbt_undoClick(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.CancelUpdates;
end;

procedure TGC5220S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC5220S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if (not (CDSet1.State in [dsInsert, dsEdit])) or (fc_Cdset_ChangeCount < 1) then
      Exit;

   case MessageDlg('수정한 내용을 저장하시겠습니까 ?',
      mtConfirmation, [mbYes] + [mbNo] + [mbCancel], 0) of
      mrYes:
         begin
            if fc_DataSaveProc = False then
            begin
               CanClose := False;
               dbed_bud_dte.SetFocus;
               Exit;
            end;
         end;
      mrCancel:
         begin
            CanClose := False;
            dbed_bud_dte.SetFocus;
         end;

   end;
end;

procedure TGC5220S.DBGrid1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if CDSet1.State = dsInActive then
      Exit;

   if (Key = VK_DOWN) and (CDSet1.Eof) then
      CDSet1.Append;
end;

procedure TGC5220S.CDSet1AfterClose(DataSet: TDataSet);
begin
   fYR_BUD := 0;
   fQ_BUD := 0;
   fYR_ESTI := 0;
   fQ_ESTI := 0;                                  (*기간별년간/분기*)
   fAcct_YrBud := 0;
   fAcct_QBud := 0;
   fAcct_YrEst1 := 0;
   fAcct_QEst1 := 0;                              (*계정별년간/분기*)
   fsOldValue := '';

   bbt_Save.Enabled := False;
   bbt_Delete.Enabled := False;
   bbt_Print1.Enabled := False;

   (* 예산현황 Display 초기화*)
   (* 전체 *)
   //배정액
   sttxt_YrBud.Caption := '';
   sttxt_QBud.Caption := '';
   //추산액
   sttxt_YrEst1.Caption := '';
   sttxt_QEst1.Caption := '';
   //예산잔액
   sttxt_YrRslt.Caption := '';
   sttxt_QRslt.Caption := '';

   (*계정*)
   //배정액
   sttxt_Acct_YR.Caption := '';
   sttxt_Acct_Q.Caption := '';
   //추산액
   sttxt_Acct_Est1.Caption := '';
   sttxt_Acct_QEst1.Caption := '';
   //예산잔액
   sttxt_Acct_YrRslt.Caption := '';
   sttxt_Acct_QRslt.Caption := '';
end;

procedure TGC5220S.DS1DataChange(Sender: TObject; Field: TField);
begin
   bbt_Save.Enabled := True;
end;

procedure TGC5220S.CDSet1CalcFields(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('AGRE_STEP').AsString = '3' then
      CDSet1.FieldByName('CaBUD_DTE').AsString := CDSet1.FieldByName('BUD_DTE').AsString
   else
      CDSet1.FieldByName('CaBUD_DTE').AsString := '';
end;

procedure TGC5220S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5220S.bbt_Select2Click(Sender: TObject);
begin
   try
      //추산합의내역에서 직접입력 내역을 불러온다.
      ShowWait(001);                              //자료를 조회중입니다.
      Application.ProcessMessages;
      {
          if (dblcombx_BudCd.Visible) and
             (dblcombx_BudCd.Enabled) and
             (dblcombx_BudCd.KeyValue = null) or (dblcombx_BudCd.KeyValue = '') then
          begin
            MessageDlgTimer('편성구분을 선택 입력하십시오.');
            dblcombx_BudCd.SetFocus;
            Exit;
          end;
      }

      sw_append := True;

      CDSet1.DisableControls;
      CDSet1.Active := False;
      pc_Cdset_pro(DateToStr2(dtp_From.Date), DateToStr2(dtp_To.Date), ed_Dept.Text,
         VarToStr(dblcombx_BudCd.KeyValue), ed_Acct.Text, '3', '3', '2');

      if CDSet1.RecordCount <= 0 then
      begin
         MessageDlg('조회자료가 존재하지 않습니다', mtInformation, [mbOK], 0);
         bbt_Delete.Enabled := False;
         bbt_Print1.Enabled := False;
         bbt_save.Enabled := False;
         dtp_bud_dte.Date := strtodate(gSysDate_1);
         CDSet1.EnableControls;
         HideWait;
         exit;
      end;

      CDSet1.First;
      (*계정과목+부서 + 합의일자는 수정할수 없도록 비활성화 *)
      DetailEnabledChange(Self, pn_Key, False);
      bbt_Delete.Enabled := True;
      bbt_Print1.Enabled := True;
      bbt_save.Enabled := True;
      CDSet1.EnableControls;

   finally
      HideWait;
   end;
end;

procedure TGC5220S.bbt_Print1Click(Sender: TObject);
//var temp1 :String;
begin
   ShowWait(005);                                 //출력할 자료를 조회중입니다.
   Application.ProcessMessages;

   if (dblcombx_BudCd.Visible) and
      (dblcombx_BudCd.Enabled) and
      (dblcombx_BudCd.KeyValue = null) or (dblcombx_BudCd.KeyValue = '') then
   begin
      MessageDlgTimer('편성구분을 선택 입력하십시오.');
      dblcombx_BudCd.SetFocus;
      HideWait;
      Exit;
   end;

   GC5220S1 := TGC5220S1.Create(Application);
   with GC5220S1 do
   begin
      st_Budseqno := '1';
      qrme_term.Lines.Clear;
      qrme_term.Lines.Text := DateToStr(dtp_From.Date) + '~' + DateToStr(dtp_To.Date);
      // 관리부출력
      pc_gca_sel_GCBGAGRT2_Select(GC5220S1.CDSet1, DateToStr2(dtp_From.Date), DateToStr2(dtp_To.Date),
         ed_Acct.Text, ed_Dept.Text, VarToStr(dblcombx_BudCd.KeyValue), '3', '3', '', '');

      SQLWriter(CDSet1);

      CDSet1.Open;

      // 조건추가 (04-12-15)
      CDSet1.Filtered := False;
      CDSet1.Filter := ' BUD_DTE > ''''';
      CDSet1.Filtered := True;
      HideWait;

      if not (GC5220S1.CDSet1.Eof) then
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

end;

procedure TGC5220S.dtp_bud_dteEnter(Sender: TObject);
begin
   if dbed_bud_dte.Text = EmptyStr then
      dtp_bud_dte.Date := dtp_From.Date
   else
      dtp_bud_dte.Date := StrToDate2(CDSet1.FieldByName('BUD_DTE').AsString);
end;

procedure TGC5220S.dbed_est1_monyKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key <> VK_RETURN then
      Exit;
   // dbed_used_mony.SetFocus;
end;

procedure TGC5220S.dblcombx_BudCdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_DELETE) or (Key = VK_BACK) then
      dblcombx_BudCd.KeyValue := '';
end;

procedure TGC5220S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   with CDSet1 do
   begin
      if FieldByName('NEWUP').AsString <> 'I' then
         FieldByName('NEWUP').AsString := 'E'
   end;
end;

procedure TGC5220S.BitBtn2Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9003S1.sDeptCd) > 0 then
      ed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
end;

procedure TGC5220S.BitBtn1Click(Sender: TObject);
begin
   GCCommon.st_Gb := '1';
   GC9002S1 := TGC9002S1.Create(Application);
   GC9002S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9002S1.sAcctCd) > 0 then
      ed_Acct.Text := GC9002S1.sAcctCd;

   GC9002S1.Free;

end;

procedure TGC5220S.BitBtn4Click(Sender: TObject);
begin
   GCCommon.st_Gb := '1';
   GC9002S1 := TGC9002S1.Create(Application);
   GC9002S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9002S1.sAcctCd) > 0 then
      dbed_acct.Text := GC9002S1.sAcctCd;
   GC9002S1.Free;
   dbed_Vendor.SetFocus;
end;

procedure TGC5220S.BitBtn3Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9003S1.sDeptCd) > 0 then
      dbed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
   dbed_acct.SetFocus;
end;

procedure TGC5220S.dbed_acctChange(Sender: TObject);
begin
   dblcombx_acctnm.KeyValue := dbed_acct.Text;

end;

procedure TGC5220S.dbed_DeptChange(Sender: TObject);
begin
   DBLookupComboBox1.KeyValue := dbed_Dept.Text;

end;

procedure TGC5220S.CDSet1NewRecord(DataSet: TDataSet);
begin
   with CDSet1 do
   begin
      FieldByName('NEWUP').AsString := 'I';
   end;
end;

procedure TGC5220S.dbed_used_monyKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key <> VK_RETURN then
      Exit;

   if CDSet1.Eof then
      bbt_NewClick(Sender);
end;

procedure TGC5220S.dbed_vendorChange(Sender: TObject);
begin
   if Length(dbed_vendor.Text) > 9 then
      dblcombx_vendor.KeyValue := dbed_vendor.Text;

end;

procedure TGC5220S.dbed_bud_dteChange(Sender: TObject);
begin
   if Length(trim(Replace(dbed_bud_dte.Text, '-', ''))) > 0 then
      dtp_bud_dte.Date := StrTodate(Copy(dbed_bud_dte.Text, 1, 4) + '-' + Copy(dbed_bud_dte.Text, 5, 2) + '-' + Copy(dbed_bud_dte.Text, 7, 2));
   //
end;

procedure TGC5220S.BitBtn5Click(Sender: TObject);
begin
   GC9004S1 := TGC9004S1.Create(Application);
   GC9004S1.ShowModal;

   // 인수를 받는다.
   if Length(GC9004S1.sVendorCd) > 0 then
      dbed_vendor.Text := GC9004S1.sVendorCd;
   GC9004S1.Free;
   dbed_title.SetFocus;
end;

procedure TGC5220S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_From, dtp_To);
end;

procedure TGC5220S.FormDestroy(Sender: TObject);
begin
   GC5220S := nil;
end;


function Hangul_Check_Return(sValue: string): Boolean;
var
    i: Integer;
begin
    if sValue[1] in ['a'..'z', 'A'..'Z'] then
        Result := False
    else
        Result := True;
end;

procedure TGC5220S.bbt_ExcelClick(Sender: TObject);
 var
    XL, XArr, XTitle: Variant;
    i, j, k: Integer;
    ii, jj: Integer;
    oldExist: Boolean;
    ACDS: TADOQuery;
begin
    oldExist := True;
    ACDS := GC5220S.CDSet1;
    st_execl :='Y';

   //엑셀을 실행
    try
      XL := CreateOLEObject('Excel.Application');
    except
    end;
    if VarIsEmpty(XL) then //현재 Excel이 실행되어 있지 않을경우 생성
    begin
        try
            XL := GetActiveOLEObject('Excel.Application'); //기존의 Excel instance 인터페이스를 받는다

            oldExist := False;
        except
            MessageDlg('Excel이 설치되어 있지 않습니다.', MtWarning, [mbok], 0);
            Exit;
        end;
    end;

    try
        with ACDS do
        begin
            DisableControls;

            i := 1;
            ii := 1;
            while i <= FieldCount do
            begin
                if Hangul_Check_Return(Fields[i - 1].DisplayLabel) then
                    inc(ii)
                else if Fields[i - 1].Visible then
                    Fields[i - 1].Visible := False;

                inc(i);
            end;

         //타이틀 처리변수
            XTitle := VarArrayCreate([1, ii], varOleStr);
         //데이타 처리변수
            XArr := VarArrayCreate([1, ii], VarVariant);

            Application.ProcessMessages;

            XL.Visible := False;
            XL.WorkBooks.Add;
            i := 1;
            ii := 1;
            k := 1;

            while i <= FieldCount do
            begin
            // 그리드에 보이는 컬럼만 추출
                if Fields[i - 1].Visible then
                begin
                    XTitle[ii] := Fields[i - 1].DisplayLabel;
                    Inc(ii);
                end;
                Inc(i);
            end;


         //타이틀처리
             try
              case trunc(ii / 26) of
                0: XL.Range['A1', CHR(64 + ii) + '1'].Value := XTitle;
                1: XL.Range['A1', 'A' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                2: XL.Range['A1', 'B' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                3: XL.Range['A1', 'C' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                4: XL.Range['A1', 'D' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                else raise Exception.Create('Error 참조');
              end;
            except
            end;

            First;
            while not EOF do
            begin
                j := 1;
                jj := 1;
                while j <= FieldCount do
                begin
               // 그리드에 보이는 컬럼만 추출
                    try
                        if Fields[j - 1].Visible then begin
                           if   (jj = 2)  then
                                    begin
                                   if not VarIsNull(Fields[j - 1].Value) then
                                         XArr[jj] := copy(Fields[j - 1].Value,1,4)+'-'+copy(Fields[j - 1].Value,5,2)  +'-'+copy(Fields[j - 1].Value,7,2)
                                    else
                                        XArr[jj] := Fields[j - 1].AsString;
                                    end
                           else if  (jj = 9) or  (jj = 10)  then     XArr[jj] :=  FormatFloat('#,#0',Fields[j - 1].Value)
                           else
                                XArr[jj] := Fields[j - 1].AsString;

                            inc(jj);
                        end;
                    except
                  // 행단위 처리시 오류가 발생했을때의 예외사황처리로직...
                    end;
                    Inc(j);
                end;

            try
              case trunc(ii / 26) of
                0: XL.Range['A' + IntToStr(k + 1), CHR(64 + ii) + IntToStr(k + 1)].Value := XArr;
                1: XL.Range['A' + IntToStr(k + 1), 'A' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;
                2: XL.Range['A' + IntToStr(k + 1), 'B' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;
                3: XL.Range['A' + IntToStr(k + 1), 'C' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;
                4: XL.Range['A' + IntToStr(k + 1), 'D' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;
                else raise Exception.Create('Error 참조');
              end;
            except
            end;

                Next;
                Inc(k);
            end;
        end;

    finally
        try
         //셀 크기 조정
            if (64 + ii) <= 89 then
                XL.Range['A1', CHR(64 + ii) + IntToStr(k)].Select
            else
                XL.Range['A1', CHR(64 + ii div 27) + CHR(64 + ii mod 26 + 1) + IntToStr(k)].Select;

            XL.Selection.Columns.AutoFit;
            XL.Range['A1', 'A1'].Select;
        except
        end;

        ACDS.EnableControls;
        ACDS.First;

        XL.Visible := True;
    end;
     st_execl :='';
end;

end.
