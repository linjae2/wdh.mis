unit GC5350T;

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
   DBCGrids,
   StdCtrls,
   DBCtrls,
   Mask,
   ComCtrls,
   Buttons,
   ExtCtrls,
   DBGrids,
   Grids,
   DBGridEH,
   ADODB,
   ActnList,
   Menus;

type
   TGC5350S = class(TForm)
      pn_cond: TPanel;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      UpDown1: TUpDown;
      pn_job: TPanel;
      bbt_Exit: TBitBtn;
      pn_Data2: TPanel;
      Label16: TLabel;
      Label14: TLabel;
      dbme_Reason: TDBMemo;
      dbme_Purpose: TDBMemo;
      pn_caption: TPanel;
      Panel4: TPanel;
      dbctrl_Data1: TDBCtrlGrid;
      DS1: TDataSource;
      Panel11: TPanel;
      Label1: TLabel;
      Label5: TLabel;
      Panel12: TPanel;
      Label17: TLabel;
      Label18: TLabel;
      Panel3: TPanel;
      Label6: TLabel;
      Label7: TLabel;
      Panel5: TPanel;
      Label8: TLabel;
      Label9: TLabel;
      Panel6: TPanel;
      Label10: TLabel;
      Label11: TLabel;
      Panel8: TPanel;
      Label12: TLabel;
      Label13: TLabel;
      Panel9: TPanel;
      Label19: TLabel;
      Label20: TLabel;
      Panel7: TPanel;
      Label22: TLabel;
      Label23: TLabel;
      DS2: TDataSource;
      DS3: TDataSource;
      bbt_save: TBitBtn;
      Panel1: TPanel;
      Label25: TLabel;
      Label26: TLabel;
      Label15: TLabel;
      dbed_Comments: TDBEdit;
      ed_YR: TEdit;
      ed_Dept: TEdit;
      dblcombx_dept: TDBLookupComboBox;
      combx_kbn: TComboBox;
      bbt_select: TBitBtn;
      Panel2: TPanel;
      DBEdit7: TDBEdit;
      DBEdit8: TDBEdit;
      DBMemo1: TDBMemo;
      DBEdit1: TDBEdit;
      DBEdit3: TDBEdit;
      DBEdit2: TDBEdit;
      DBEdit4: TDBEdit;
      DBEdit5: TDBEdit;
      DBEdit13: TDBEdit;
      DBEdit6: TDBEdit;
      dbed_BudDte: TDBEdit;
      dbed_AgreQty: TDBEdit;
      dbed_AgreMony: TDBEdit;
      dbed_BuyCls: TDBEdit;
      dbed_DeptCd: TDBEdit;
      dbed_YR: TDBEdit;
      dbed_Seq: TDBEdit;
      ActionList1: TActionList;
      CDSet1: TADOQuery;
      CDSet3: TADOQuery;
      CDSet2: TADOQuery;
      CDSet2LuCOST_UNT: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1SEQNO: TIntegerField;
      CDSet1PRIOR_SEQ: TStringField;
      CDSet1MED_EQUIP_NM: TStringField;
      CDSet1QTY: TBCDField;
      CDSet1CUR_CD: TStringField;
      CDSet1REQ_MONY: TBCDField;
      CDSet1ALLO_MONY: TBCDField;
      CDSet1REQ_CD: TStringField;
      CDSet1RPLC_FXASSET_NO: TStringField;
      CDSet1SINGLE_YN: TStringField;
      CDSet1BUD_DTE: TStringField;
      CDSet1AGRE_QTY: TIntegerField;
      CDSet1AGRE_MONY: TBCDField;
      CDSet1BUD_AGRE_NO: TStringField;
      CDSet1REASON: TStringField;
      CDSet1PURPOSE: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1BUY_CLS: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1YR: TStringField;
      CDSet1SEQ: TStringField;
      CDSet1OLD_BUD_DTE: TStringField;
      CDSet1OLD_BUY_CLS: TStringField;
      CDSet1OLD_DEPT_CD: TStringField;
      CDSet1OLD_YR: TStringField;
      CDSet1OLD_SEQ: TStringField;
      CDSet1OLD_AGRE_MONY: TBCDField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1LuCUR_CD: TStringField;
      CDSet1LuREQ_CD: TStringField;
      CDSet1LuCUR_EXCRAT: TStringField;
      CDSet1CaALLO_MONY: TFloatField;
      CDSet3BUY_CLS: TStringField;
      CDSet3DEPT_CD: TStringField;
      CDSet3YR: TStringField;
      CDSet3SEQ: TIntegerField;
      CDSet3FIS_DTE: TStringField;
      CDSet3TOT_MONY: TBCDField;
      CDSet3MTR_CNT: TIntegerField;
      CDSet3BUY_REQ_RSN: TStringField;
      CDSet3BUD_AGRE_NO: TStringField;
      CDSet3ACCT_CD: TStringField;
      CDSet3MAYB_PRC: TBCDField;
      CDSet3MONY: TBCDField;
      CDSet3REQ_DTE: TStringField;
      CDSet3CASE_UNT: TStringField;
      CDSet3REQ_QTY: TBCDField;
      CDSet3CONV_QTY: TBCDField;
      CDSet3ASSET_CLS: TStringField;
      CDSet3MTR_CD: TStringField;
      CDSet3MTR_SUBCD: TStringField;
      CDSet3MTR_NM_KOR: TStringField;
      CDSet3SZ: TStringField;
      CDSet3UNT: TStringField;
      CDSet3CMT: TStringField;
      CDSet3LuACCT_CD: TStringField;
      CDSet3CaRecNo: TIntegerField;
      CDSet1FLAG: TStringField;
      CDSet1ACPTNO: TStringField;
      PopupMenu1: TPopupMenu;
      N1: TMenuItem;
      pn_Gebrdeot: TPanel;
      DBGridEH1: TDBGridEH;
      DBGrid1: TDBGrid;
      Splitter1: TSplitter;
      Panel10: TPanel;
      sp_copy: TSpeedButton;
      sp_cancel: TSpeedButton;
      ed_keyword: TEdit;
      rg_FilterKind: TRadioGroup;
      sbtn_filter: TSpeedButton;
      sp_search: TSpeedButton;
      GroupBox1: TGroupBox;
      Label27: TLabel;
      Label29: TLabel;
      Label35: TLabel;
      Label28: TLabel;
      sttxt_CondRslt: TStaticText;
      sttxt_totCondReq: TStaticText;
      sttxt_totCondEsti: TStaticText;
      StaticText6: TStaticText;
      StaticText7: TStaticText;
      StaticText8: TStaticText;
      sttxt_TotReq: TStaticText;
      sttxt_totEsti: TStaticText;
      sttxt_Rslt: TStaticText;
      BitBtn4: TBitBtn;
      CDSet2BUY_CLS: TStringField;
      CDSet2DEPT_CD: TStringField;
      CDSet2YR: TStringField;
      CDSet2SEQ: TStringField;
      CDSet2BUD_DTE: TStringField;
      CDSet2FIS_DTE: TStringField;
      CDSet2BUD_REQ_NO: TStringField;
      CDSet2BUY_REQ_RSN: TStringField;
      CDSet2ACCT_NM: TStringField;
      CDSet2TOT_MONY: TBCDField;
      CDSet2BUD_AGRE_NO: TStringField;
      CDSet2MTR_NM_KOR: TStringField;
      Label21: TLabel;
      procedure bbt_selectClick(Sender: TObject);
      procedure dbctrl_Data1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure sp_cancelClick(Sender: TObject);
      procedure CDSet2AfterScroll(DataSet: TDataSet);
      procedure sp_copyClick(Sender: TObject);
      procedure sp_searchClick(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure bbt_saveClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure bbt_ExitClick(Sender: TObject);
      procedure ed_DeptChange(Sender: TObject);
      procedure dblcombx_deptClick(Sender: TObject);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure ed_YRKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure CDSet1AGRE_MONYSetText(Sender: TField; const Text: string);
      procedure dbed_BudDteEnter(Sender: TObject);
      procedure CDSet1BeforeCancel(DataSet: TDataSet);
      procedure CDSet1AfterCancel(DataSet: TDataSet);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure N1Click(Sender: TObject);
      procedure DBGridEH1DblClick(Sender: TObject);
      procedure FormMouseWheelUp(Sender: TObject; Shift: TShiftState;
         MousePos: TPoint; var Handled: Boolean);
      procedure FormMouseWheelDown(Sender: TObject; Shift: TShiftState;
         MousePos: TPoint; var Handled: Boolean);
      procedure sbtn_filterClick(Sender: TObject);
      procedure rg_FilterKindClick(Sender: TObject);
      procedure ed_keywordKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBImage1Click(Sender: TObject);
      procedure BitBtn4Click(Sender: TObject);
      procedure DBGridEH1TitleClick(Column: TColumnEH);
      procedure DBGrid1TitleClick(Column: TColumn);
   private
      { Private declarations }
      function pc_DataSave: Boolean;
      procedure pc_ArgeNo_Select;
      procedure pc_Cdset2_Select(st_Budcls, st_Deptcd, st_Yr, st_Seq, st_Argyn: string);
   public
      { Public declarations }
   end;

var
   GC5350S: TGC5350S;

implementation

uses GCCommon,
   mUtils,
   GC7DMT,
   GC9003T1;

{$R *.DFM}

procedure TGC5350S.pc_Cdset2_Select(st_Budcls, st_Deptcd, st_Yr, st_Seq, st_Argyn: string);
begin
   st_Budcls := Trim(st_Budcls) + '%';
   st_Deptcd := Trim(st_Deptcd) + '%';
   st_Seq := Trim(st_Seq) + '%';
   // 해당자료가 없을 경우엔 조회년도의 자료만 가져온다. (2005-02-15)
   if st_Yr = EmptyStr then
      st_Yr := ed_YR.Text + '%'
   else
      st_Yr := Trim(st_Yr) + '%';

   with CDSet2 do
   begin
      Close;
      sql.clear;
      sql.Add(' SELECT A.BUY_CLS                                                            BUY_CLS    ,  ');
      sql.Add('        A.DEPT_CD                                                            DEPT_CD    ,  ');
      sql.Add('        A.YR                                                                 YR         ,  ');
      sql.Add('        CONVERT(VARCHAR(10), A.SEQ)                                          SEQ        ,  ');
      sql.Add('        SUBSTRING(A.BUD_AGRE_NO, 1,8)                                        BUD_DTE    ,  ');
      sql.Add('        A.DTE                                                                FIS_DTE    ,  ');
      sql.Add('        A.BUY_CLS+''-''+A.DEPT_CD+''-''+A.YR+''-''+CONVERT(VARCHAR(5),A.SEQ) BUD_REQ_NO ,  ');
      sql.Add('        A.BUY_REQ_RSN                                                        BUY_REQ_RSN,  ');
      sql.Add('        CASE A.MTR_CNT WHEN 1 THEN B.ACCT_NM ELSE B.ACCT_NM+''외''+CONVERT(VARCHAR(10), A.MTR_CNT-1)+''건'' END ACCT_NM, ');
      sql.Add('        ISNULL(A.TOT_MONY,0)                                                 TOT_MONY ,    ');
      sql.Add('        CASE A.BUD_AGRE_NO WHEN NULL THEN '''' ELSE SUBSTRING(A.BUD_AGRE_NO, 1,8) + ''-'' + SUBSTRING(A.BUD_AGRE_NO,9,5) END BUD_AGRE_NO, ');
      sql.Add('        B.MTR_NM_KOR                                                                       ');
      sql.Add('   FROM GEBRCMST A,                                                                        ');
      sql.Add('       ( SELECT C.BUY_CLS,                                                                 ');
      sql.Add('                C.DEPT_CD,                                                                 ');
      sql.Add('                C.YR,                                                                      ');
      sql.Add('                C.SEQ,                                                                     ');
      sql.Add('                MAX(D.MTR_NM_KOR) MTR_NM_KOR,                                              ');
      sql.Add('                MAX(B.ACCT_NM )     ACCT_NM                                                ');
      sql.Add('           FROM GEBRDEST A, GCCACCTT B, GEBRCMST C , GEMTCDIT D                            ');
      sql.Add('          WHERE C.BUY_CLS   LIKE rtrim(''' + st_Budcls + ''')                              ');
      sql.Add('            AND C.DEPT_CD   LIKE rtrim(''' + st_Deptcd + ''')                              ');
      sql.Add('            AND C.YR        LIKE rtrim(''' + st_Yr + ''')                                  ');
      sql.Add('            AND CONVERT(VARCHAR(10), C.SEQ) LIKE ''' + st_Seq + '''                        ');
      sql.Add('            AND ISNULL(C.BUD_AGRE_NO,'''') LIKE CASE ''' + st_Argyn + ''' WHEN ''0'' THEN ''%''');
      sql.Add('                                                           WHEN ''1'' THEN ''' + st_Yr + '''   ');
      sql.Add('                                                           ELSE null  END + ''%''          ');
      sql.Add('            AND A.BUY_CLS = C.BUY_CLS                                                      ');
      sql.Add('            AND A.DEPT_CD = C.DEPT_CD                                                      ');
      sql.Add('            AND A.YR      = C.YR                                                           ');
      sql.Add('            AND A.SEQ     = C.SEQ                                                          ');
      sql.Add('            AND A.ACCT_CD = ''12350''                                                      ');
      sql.Add('            AND A.ACCT_CD = B.ACCT_CD                                                      ');
      sql.Add('            AND D.ASSET_CLS = A.ASSET_CLS                                                  ');
      sql.Add('            AND D.MTR_CD = A.MTR_CD                                                        ');
      sql.Add('            AND D.MTR_SUBCD = A.MTR_SUBCD                                                  ');
      sql.Add('          GROUP BY C.BUY_CLS, C.DEPT_CD, C.YR, C.SEQ ) B                     ');
      sql.Add('   WHERE A.BUY_CLS   LIKE ''' + st_Budcls + '''                                            ');
      sql.Add('     AND A.DEPT_CD   LIKE ''' + st_Deptcd + '''                                            ');
      sql.Add('     AND A.YR        LIKE ''' + st_Yr + '''                                                ');
      sql.Add('     AND CONVERT(VARCHAR(10), A.SEQ) LIKE ''' + st_Seq + '''                               ');
      sql.Add('     AND ISNULL(A.BUD_AGRE_NO, ''0'') LIKE CASE ''0'' WHEN ''0'' THEN ''%''                ');
      sql.Add('                                                      WHEN ''1'' THEN ''' + st_Yr + '''    ');
      sql.Add('                                                      ELSE ''0'' END + ''%''               ');
      sql.Add('     AND A.BUY_CLS   = B.BUY_CLS                                                           ');
      sql.Add('     AND A.DEPT_CD   = B.DEPT_CD                                                           ');
      sql.Add('     AND A.YR        = B.YR                                                                ');
      sql.Add('     AND A.SEQ       = B.SEQ                                                               ');
      sql.Add(' ORDER BY A.DTE                                                                            ');

      SQLWriter(CDset2);

      open;
   end;
end;

procedure TGC5350S.pc_ArgeNo_Select;
var
   lQuery: TADOQuery;
begin
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   with lQuery do
   begin
      Close;
      Sql.Clear;
      sql.Add(' SELECT ROUND(SUM(A.ALLO_MONY)/1000,0)   ALLO_MONY ,             ');
      sql.Add('        ROUND(SUM(A.AGRE_MONY)/1000,0)   AGRE_MONY,              ');
      sql.Add('        ROUND(SUM(D.ALLO_MONY)/1000,0)   CALLO_MONY,             ');
      sql.Add('        ROUND(SUM(D.AGRE_MONY)/1000,0)   CAGRE_MONY              ');
      sql.Add('   FROM GCBMBADT  A,                                    ');
      sql.Add('        GEBRCMST  C,                                    ');
      sql.Add('        (SELECT                                         ');
      sql.Add('              SUM(A.ALLO_MONY)  ALLO_MONY ,             ');
      sql.Add('              SUM(A.AGRE_MONY)  AGRE_MONY               ');
      sql.Add('         FROM GCBMBADT  A,                              ');
      sql.Add('              GEBRCMST  C                               ');
      sql.Add('        WHERE A.FIS_YR   =    ''' + ed_YR.Text + '''  ');
      sql.Add('          AND A.COST_UNT LIKE ''' + ed_Dept.Text + '''  ');
      sql.Add('          AND C.BUD_AGRE_NO =* A.BUD_AGRE_NO) D         ');
      sql.Add('  WHERE A.FIS_YR   = ''' + ed_YR.Text + '''             ');
      sql.Add('    AND C.BUD_AGRE_NO =* A.BUD_AGRE_NO                  ');
      open;
   end;

   if lQuery.Recordcount > 0 then
   begin
      sttxt_totReq.Caption := FormatFloat('#,##0', (lQuery.FieldByName('ALLO_MONY').AsFloat));
      sttxt_totEsti.Caption := FormatFloat('#,##0', (lQuery.FieldByName('AGRE_MONY').AsFloat));
      sttxt_Rslt.Caption := FormatFloat('#,##0', (lQuery.FieldByName('ALLO_MONY').AsFloat - lQuery.FieldByName('AGRE_MONY').AsFloat));

      if Trim(ed_Dept.Text) <> '' then
      begin
         sttxt_totCondReq.Caption := FormatFloat('#,##0', (lQuery.FieldByName('CALLO_MONY').AsFloat));
         sttxt_totCondEsti.Caption := FormatFloat('#,##0', (lQuery.FieldByName('CAGRE_MONY').AsFloat));
         sttxt_CondRslt.Caption := FormatFloat('#,##0', (lQuery.FieldByName('CALLO_MONY').AsFloat - lQuery.FieldByName('CAGRE_MONY').AsFloat));
      end
      else
      begin
         sttxt_totCondReq.Caption := sttxt_totReq.Caption;
         sttxt_totCondEsti.Caption := sttxt_totEsti.Caption;
         sttxt_CondRslt.Caption := sttxt_Rslt.Caption;
      end;
   end;
   lQuery.close;
end;

(*******************************************************************)
(* 함수명  : DataSave                                              *)
(* 개요    : 수정한 내용을 저장처리함                              *)
(* 사용RPC : gca_p_updGCBMBADT                                    *)
(*******************************************************************)

function TGC5350S.pc_DataSave: Boolean;
var
   lQuery: TADOQuery;
   llRc: Integer;
   st_Bud_AgrNo: string;
   wStep: string;
   wBud_Req_no: string;
begin
   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);

   try
      with CDSet1 do
      begin
         // 2005-02-14 추가
         wStep := '예산합의내역 저장';
         if State in [dsEdit, dsInsert] then
            Post;

         DisableControls;
         First;
         while not EOF do
         begin
            if FieldByName('FLAG').AsString = ' ' then
               Next;

            if (Length(Trim(FieldByName('BUD_DTE').AsString)) = 0) and
               (Length(Trim(FieldByName('OLD_BUD_DTE').AsString)) <> 0) then
            begin

               { *************** 구매쪽 트리거 반영이므로 필요없는 소스임*****************************************
                            // 추산지출 정보 삭제
                            lQuery.Sql.Clear;
                            lQuery.sql.add(' DELETE FROM GCBGAGRT ');
                            lQuery.sql.add(' WHERE BUD_DTE    = rtrim(''' + FieldByName('OLD_BUD_DTE').AsString + ''') ');
                            lQuery.sql.add('   AND BUD_SEQ    = 1         ');
                            lQuery.sql.add('   AND COST_UNT   = '''+gsBE+'''    ');
                            lQuery.sql.add('   AND ACCT_CD    = ''12350'' ');
                            lQuery.sql.add('   AND AGRENO     = ' + Copy(FieldByName('BUD_AGRE_NO').AsString, 9, 5) );
                            wStep := '추산지출정보 삭제 ';
                            if Memo1.Visible then Memo1.Text := lQuery.SQL.Text;
                            lQuery.ExecSQL;
               }
                            // 구매요구공통운영 에 합의정보 수정
               lQuery.Sql.Clear;
               lQuery.sql.add(' UPDATE GEBRCMST                                                            ');
               lQuery.sql.add('    SET BUD_AGRE_NO = NULL,                                                 ');
               lQuery.sql.add('        ID          = ''' + gUserId + ''',                                   ');
               lQuery.sql.add('        USER_DATE   = CONVERT(VARCHAR(08), GETDATE(), 112)                  ');
               lQuery.sql.add('  WHERE BUY_CLS     = rtrim(''' + FieldByName('OLD_BUY_CLS').AsString + ''')');
               lQuery.sql.add('    AND DEPT_CD     = rtrim(''' + FieldByName('OLD_DEPT_CD').AsString + ''')');
               lQuery.sql.add('    AND YR          = rtrim(''' + FieldByName('OLD_YR').AsString + ''')');
               lQuery.sql.add('    AND SEQ         = ' + FieldByName('OLD_SEQ').AsString);
               lQuery.sql.add('    AND BUD_AGRE_NO = rtrim(''' + FieldByName('BUD_AGRE_NO').AsString + ''')');
               wStep := '구매요구공통운영 에 합의정보 수정 ';

               SQLWriter(lQuery);

               lQuery.ExecSQL;

               // 의료기기 예산 신청에 합의정보 수정
               lQuery.Sql.Clear;
               lQuery.sql.add(' UPDATE GCBMBADT             ');
               lQuery.sql.add('    SET BUD_AGRE_NO = NULL,  ');
               lQuery.sql.add('        AGRE_MONY   = NULL,  ');
               lQuery.sql.add('        AGRE_QTY    = NULL,  ');
               lQuery.sql.add('        BUY_REQ_NO  = NULL   ');
               lQuery.sql.add('  WHERE FIS_YR      = rtrim(''' + FieldByName('YR').AsString + ''')');
               lQuery.sql.add('    AND COST_UNT    = rtrim(''' + FieldByName('COST_UNT').AsString + ''')');
               lQuery.sql.add('    AND SEQNO       = ' + FieldByName('SEQNO').AsString);
               wStep := '의료기기 예산 신청에 합의정보 수정 ';

               SQLWriter(lQuery);

               lQuery.ExecSQL;
            end
            else
               if (Length(Trim(FieldByName('BUD_DTE').AsString)) <> 0) and
               (Length(Trim(FieldByName('OLD_BUD_DTE').AsString)) = 0) then
            begin
               // 예산합의번호 채번
               lQuery.Sql.Clear;
               lQuery.sql.add('SELECT ISNULL(MAX(AGRENO),0) + 1  AGRENO');
               lQuery.sql.add('  FROM GCBGAGRT ');
               lQuery.sql.add(' WHERE BUD_DTE = ''' + FieldByName('BUD_DTE').AsString + '''');
               lQuery.open;
               if lQuery.RecordCount > 0 then
                  st_Bud_AgrNo := FieldByName('BUD_DTE').AsString + Format('%4.4d', [lQuery.FieldByName('AGRENO').AsInteger]);
               lQuery.Close;

               // 추산지출에 합의정보 신규등록
               wBud_Req_no := FieldByName('BUY_CLS').AsString + Format('%-5.5s', [FieldByName('DEPT_CD').AsString]) +
               FieldByName('YR').AsString + Format('%5.5d', [FieldByName('SEQ').AsInteger]);
               {
                            lQuery.Sql.Clear;
                            lQuery.sql.add(' INSERT INTO GCBGAGRT        ');
                            lQuery.sql.add('          (BUD_DTE,          ');
                            lQuery.sql.add('           BUD_SEQ,          ');
                            lQuery.sql.add('           FIS_YR,           ');
                            lQuery.sql.add('           COST_UNT,         ');
                            lQuery.sql.add('           BUD_CD,           ');
                            lQuery.sql.add('           ACCT_CD,          ');
                            lQuery.sql.add('           BUD_SEQNO,        ');
                            lQuery.sql.add('           FIS_MONTH,        ');
                            lQuery.sql.add('           BUD_REQ_NO,       ');
                            lQuery.sql.add('           ROWNO,            ');
                            lQuery.sql.add('           REGDTE,           ');
                            lQuery.sql.add('           REG_USR,          ');
                            lQuery.sql.add('           AGRE_STEP,        ');
                            lQuery.sql.add('           TITLE,            ');
                            lQuery.sql.add('           VENDOR,           ');
                            lQuery.sql.add('           AGRENO,           ');
                            lQuery.sql.add('           ESTI_MONY )       ');
                            lQuery.sql.add('   SELECT  ''' + FieldByName('BUD_DTE').AsString  + ''', ');
                            lQuery.sql.add('           1,                                            ');
                            lQuery.sql.add('           ''' + ed_YR.Text + ''',                       ');
                            lQuery.sql.add('           '''+gsBE+''',                                 ');
                            lQuery.sql.add('           ''4'',                                        ');
                            lQuery.sql.add('           ''12350'',                                    ');
                            lQuery.sql.add('           1,                                            ');
                            lQuery.sql.add('           SUBSTRING(''' + FieldByName('BUD_DTE').AsString  + ''', 5,2),');
                            lQuery.sql.add('           ''' + wBud_Req_no + ''',                      ');
                            lQuery.sql.add('           1,                                            ');
                            lQuery.sql.add('           CONVERT(VARCHAR(08), GETDATE(), 112),         ');
                            lQuery.sql.add('           ''' + gUserId + ''',                          ');
                            lQuery.sql.add('           ''3'',                                        ');
                            lQuery.sql.add('           SUBSTRING(''' + FieldByName('MED_EQUIP_NM').AsString + ''',1,50),');
                            lQuery.sql.add('           SUBSTRING(DEPT_NM,1,30),                      ');
                            lQuery.sql.add('           ' + Copy(st_Bud_AgrNo, 9, 5) + ','             );
                            lQuery.sql.add('           ' + FieldByName('AGRE_MONY').AsString          );
                            lQuery.sql.add('       FROM CCDEPART                                     ');
                            lQuery.sql.add('      WHERE DEPT_CD = ''' + FieldByName('DEPT_CD').AsString  + '''  ');
                            if Memo1.Visible then Memo1.Text := lQuery.SQL.Text;
                            wStep := '추산지출에 합의정보 신규등록 ';
                            lQuery.ExecSQL;
               }
                            // 구매요구공통 운영 합의번호 설정
               lQuery.Sql.Clear;
               lQuery.sql.add(' UPDATE GEBRCMST                                                  ');
               lQuery.sql.add('    SET BUD_AGRE_NO = ''' + st_Bud_AgrNo + ''',                   ');
               // SQL문 추가 (2005-02-14)
               lQuery.sql.add('        BUD_AGRE_YN = ''Y''                                       ');
               lQuery.sql.add('  WHERE BUY_CLS     = ''' + FieldByName('BUY_CLS').AsString + ''' ');
               lQuery.sql.add('    AND DEPT_CD     = ''' + FieldByName('DEPT_CD').AsString + ''' ');
               lQuery.sql.add('    AND YR          = ''' + FieldByName('YR').AsString + '''      ');
               lQuery.sql.add('    AND SEQ         = ' + FieldByName('SEQ').AsString);

               SQLWriter(lQuery);

               wStep := '구매요구공통 운영 합의번호 설정 ';
               lQuery.ExecSQL;

               // 의료기기 예산 배정신청테이블에 합의내역 설정
               lQuery.Sql.Clear;
               lQuery.sql.add(' UPDATE GCBMBADT                                                   ');
               lQuery.sql.add('    SET BUD_AGRE_NO = ''' + st_Bud_AgrNo + ''',                    ');
               lQuery.sql.add('        AGRE_MONY   = ' + FieldByName('AGRE_MONY').AsString + ', ');
               lQuery.sql.add('        AGRE_QTY    = ' + FieldByName('AGRE_QTY').AsString + ', ');
               lQuery.sql.add('        BUY_REQ_NO  = ''' + wBud_Req_no + '''                      ');
               lQuery.sql.add('  WHERE FIS_YR      = ''' + FieldByName('YR').AsString + '''       ');
               lQuery.sql.add('    AND COST_UNT    = ''' + FieldByName('COST_UNT').AsString + '''  ');
               lQuery.sql.add('    AND SEQNO       = ' + FieldByName('SEQNO').AsString);
               wStep := '의료기기 예산 배정신청테이블에 합의내역 설정 ';
               lQuery.ExecSQL;
            end
            else
            begin
               {
                           if FieldByName('AGRE_MONY').AsString <> FieldByName('OLD_AGRE_MONY').AsString then begin
                              //* 새로운 금액으로 추산지출 정보 수정 */
                              lQuery.Sql.Clear;
                              lQuery.sql.add(' UPDATE GCBGAGRT    ');
                              lQuery.sql.add('    SET ESTI_MONY  = '   + FieldByName('AGRE_MONY').AsString );
                              lQuery.sql.add('  WHERE BUD_DTE    = ''' + FieldByName('BUD_DTE').AsString + '''');
                              lQuery.sql.add('    AND BUD_SEQ    = 1            ');               //*interface*/
                              lQuery.sql.add('    AND COST_UNT   = '''+gsBE+''' ');              //*의공학과 */
                              lQuery.sql.add('    AND ACCT_CD    = ''12350''    ');              //*의료기기 */
                              lQuery.sql.add('    AND AGRENO     = ' + Copy(FieldByName('BUD_AGRE_NO').AsString, 9, 5) );
                              wStep := '새로운 금액으로 추산지출 정보 수정 ';
                              lQuery.ExecSQL;
                           end;
               }
               if (FieldByName('BUY_CLS').AsString <> FieldByName('OLD_BUY_CLS').AsString) or
                  (FieldByName('DEPT_CD').AsString <> FieldByName('OLD_DEPT_CD').AsString) or
                  (FieldByName('YR').AsString <> FieldByName('OLD_YR').AsString) or
                  (FieldByName('SEQ').AsString <> FieldByName('OLD_SEQ').AsString) then
               begin
                  //* 구 구매요구번호 합의정보 취소 */
                  lQuery.Sql.Clear;
                  lQuery.sql.add(' UPDATE GEBRCMST                                                      ');
                  lQuery.sql.add('    SET BUD_AGRE_NO = NULL  ,                                         ');
                  // SQL문 추가 (2005-02-14)
                  lQuery.sql.add('        BUD_AGRE_YN = ''N'' ,                                         ');
                  lQuery.sql.add('        ID          = ''' + gUserId + ''',                             ');
                  lQuery.sql.add('        USER_DATE   = CONVERT(VARCHAR(08), GETDATE(), 112)            ');
                  lQuery.sql.add('  WHERE BUY_CLS     = ''' + FieldByName('OLD_BUY_CLS').AsString + ''' ');
                  lQuery.sql.add('    AND DEPT_CD     = ''' + FieldByName('OLD_DEPT_CD').AsString + ''' ');
                  lQuery.sql.add('    AND YR          = ''' + FieldByName('OLD_YR').AsString + ''' ');
                  lQuery.sql.add('    AND SEQ         = ' + FieldByName('OLD_SEQ').AsString);
                  lQuery.sql.add('    AND BUD_AGRE_NO = ''' + FieldByName('BUD_AGRE_NO').AsString + ''' ');
                  wStep := '구 구매요구번호 합의정보 취소 ';
                  lQuery.ExecSQL;

                  //*신 구매요구번호 합의정보 설정 */
                  lQuery.Sql.Clear;
                  lQuery.sql.add(' UPDATE GEBRCMST ');
                  lQuery.sql.add('    SET BUD_AGRE_NO = ''' + FieldByName('BUD_AGRE_NO').AsString + ''', ');
                  // SQL문 추가 (2005-02-14)
                  lQuery.sql.add('        BUD_AGRE_YN = ''Y''                                            ');
                  lQuery.sql.add('  WHERE BUY_CLS = ''' + FieldByName('BUY_CLS').AsString + '''          ');
                  lQuery.sql.add('    AND DEPT_CD = ''' + FieldByName('DEPT_CD').AsString + '''          ');
                  lQuery.sql.add('    AND YR      = ''' + FieldByName('YR').AsString + '''               ');
                  lQuery.sql.add('    AND SEQ     = ' + FieldByName('SEQ').AsString);
                  wStep := '신 구매요구번호 합의정보 설정 ';
                  lQuery.ExecSQL;
               end;
               //* 의료기기 예산 배정신청테이블에 합의내역 설정 */
               lQuery.Sql.Clear;
               lQuery.sql.add(' UPDATE GCBMBADT                                                       ');
               lQuery.sql.add('    SET BUD_AGRE_NO = ''' + FieldByName('BUD_AGRE_NO').AsString + ''', ');
               lQuery.sql.add('        AGRE_MONY   = ' + FloatToStr(StrToFloatDef(FieldByName('AGRE_MONY').AsString, 0)) + ', ');
               lQuery.sql.add('        AGRE_QTY    = ' + IntToStr(StrToIntDef(FieldByName('AGRE_QTY').AsString, 0)));
               lQuery.sql.add('  WHERE FIS_YR      = ''' + FieldByName('YR').AsString + '''           ');
               lQuery.sql.add('    AND COST_UNT    = ''' + FieldByName('COST_UNT').AsString + '''     ');
               lQuery.sql.add('    AND SEQNO       = ' + FieldByName('SEQNO').AsString);
               wStep := '의료기기 예산 배정신청테이블에 합의내역 설정 ';
               lQuery.ExecSQL;
            end;

            Next;
         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer(wStep + '중 오류가 발생했습니다.');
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
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
end;

procedure TGC5350S.bbt_selectClick(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;
      CDSet1.Filter := '';
      CDSet1.Close;
      CDSet1.DisableControls;
      with CDSet1 do
      begin
         sql.Clear;
         sql.Add(' SELECT A.COST_UNT                   COST_UNT,                           ');
         sql.Add('        A.SEQNO                      SEQNO   ,                           ');
         sql.Add('        CONVERT(VARCHAR(10), A.PRIOR_SEQ) PRIOR_SEQ,                     ');
         sql.Add('        A.MED_EQUIP_NM               MED_EQUIP_NM,                       ');
         sql.Add('        ISNULL(A.QTY ,0)             QTY ,                               ');
         sql.Add('        A.CUR_CD                     CUR_CD,                             ');
         sql.Add('        ISNULL(A.REQ_MONY,0)         REQ_MONY,                           ');
         sql.Add('        ISNULL(A.ALLO_MONY,0)        ALLO_MONY,                          ');
         sql.Add('        A.REQ_CD                     REQ_CD  ,                           ');
         sql.Add('        A.RPLC_FXASSET_NO            RPLC_FXASSET_NO,                    ');
         sql.Add('        CASE A.SINGLE_YN WHEN ''Y'' THEN ''단수'' ELSE ''복수'' END SINGLE_YN, ');
         sql.Add('        SUBSTRING(A.BUD_AGRE_NO,1,8) BUD_DTE  ,                          ');
         sql.Add('        ISNULL(A.AGRE_QTY, 0)        AGRE_QTY ,                          ');
         sql.Add('        ISNULL(A.AGRE_MONY,0)        AGRE_MONY,                          ');
         sql.Add('        A.BUD_AGRE_NO             BUD_AGRE_NO,                           ');
         sql.Add('        A.REASON                  REASON   ,                             ');
         sql.Add('        A.PURPOSE                 PURPOSE  ,                             ');
         sql.Add('        A.COMMENTS                COMMENTS ,                             ');
         sql.Add('        SUBSTRING(A.BUY_REQ_NO,  1,1)                    BUY_CLS  ,      ');
         sql.Add('        STR_REPLACE(SUBSTRING(A.BUY_REQ_NO, 2,5), ''-'','''')    DEPT_CD  ,  ');
         sql.Add('        SUBSTRING(A.BUY_REQ_NO,  7,4)                    YR       ,      ');
         sql.Add('        SUBSTRING(A.BUY_REQ_NO, 11,5)                    SEQ      ,      ');
         sql.Add('        SUBSTRING(A.BUD_AGRE_NO,1,8)                  OLD_BUD_DTE  ,     ');
         sql.Add('        SUBSTRING(A.BUY_REQ_NO,  1,1)                 OLD_BUY_CLS  ,     ');
         sql.Add('        STR_REPLACE(SUBSTRING(A.BUY_REQ_NO, 2,5), ''-'','''') OLD_DEPT_CD  , ');
         sql.Add('        SUBSTRING(A.BUY_REQ_NO,  7,4)                 OLD_YR       ,     ');
         sql.Add('        SUBSTRING(A.BUY_REQ_NO, 11,5)                 OLD_SEQ      ,     ');
         sql.Add('        ISNULL(A.AGRE_MONY, 0)                        OLD_AGRE_MONY ,    ');
         sql.Add('        C.ACPTNO                                      ACPTNO,            ');
         sql.Add('        '' ''                                         FLAG               ');
         sql.Add('   FROM GCBMBADT A,                                                      ');
         sql.Add('        GEBRCMST C                                                       ');
         sql.Add('  WHERE A.FIS_YR = ''' + ed_YR.Text + ''' ');
         sql.Add('    AND C.BUD_AGRE_NO =* A.BUD_AGRE_NO                                   ');
         sql.Add('    AND A.CHK_YN  = ''Y''                                                ');
         if Trim(ed_Dept.Text) <> '' then
            sql.Add(' AND A.COST_UNT LIKE ''' + ed_Dept.Text + ''' ');

         case combx_kbn.ItemIndex of
            1:                                    (*합의내역  *)
               begin
                  sql.Add('    AND RTRIM(A.BUD_AGRE_NO) > ''0''     ');
               end;
            2:                                    (*미합의내역*)
               begin
                  sql.Add('    AND RTRIM(A.BUD_AGRE_NO) IS NULL ');
               end;
         end;

         SQLWriter(CDset1);

         open;

      end;

      sp_search.Enabled := not (CDSet1.Eof);

      if CDSet1.Eof then
      begin
         Screen.Cursor := crDefault;
         CDSet1.EnableControls;
         MessageDlg('조회자료가 없습니다.', mtInformation, [mbOK], 0);
         exit;
      end
      else
      begin
         pc_ArgeNo_Select;                        //총계 display
      end;

   finally
      Screen.Cursor := crDefault;
      CDSet1.EnableControls;
      if not (CDSet1.Eof) then
         dbed_BudDte.SetFocus;
   end;
end;

procedure TGC5350S.dbctrl_Data1KeyDown(Sender: TObject; var Key: Word;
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
      dbctrl_Data1.DoKey(gkNull);
      Key := VK_TAB;
   end;
end;

procedure TGC5350S.sp_cancelClick(Sender: TObject);
begin
   (* 구매요구서 내역 숨김 *)
   pn_Gebrdeot.Visible := False;
   pn_Gebrdeot.SendToBack;
   (* 작업화면 활성화      *)
   pn_cond.Enabled := True;
   pn_Caption.Enabled := True;
   dbctrl_Data1.Enabled := True;
   pn_Data2.Enabled := True;
   pn_job.Enabled := True;
   dbed_BuyCls.SetFocus;

   CDSet2.Close;
   CDSet3.Close;
end;

procedure TGC5350S.CDSet2AfterScroll(DataSet: TDataSet);
begin

   with CDSet3 do
   begin
      Close;

      // filter에 의해서 레코드가 없을때는 그냥 빠져나간다.
      if Self.CDSet2.RecordCount <= 0 then
         Exit;

      sql.clear;
      sql.Add(' SELECT  A.BUY_CLS            BUY_CLS    , ');
      sql.Add(' 	      A.DEPT_CD            DEPT_CD    , ');
      sql.Add(' 	      A.YR                 YR    , ');
      sql.Add('         A.SEQ                SEQ        , ');
      sql.Add('         A.DTE                FIS_DTE    , ');
      sql.Add('         ISNULL(A.TOT_MONY,0) TOT_MONY   , ');
      sql.Add('         A.MTR_CNT            MTR_CNT    , ');
      sql.Add('         A.BUY_REQ_RSN        BUY_REQ_RSN, ');
      sql.Add('         CASE ISNULL(A.BUD_AGRE_NO, '' '') WHEN '' '' THEN '' '' ');
      sql.Add(' 	                         ELSE SUBSTRING(A.BUD_AGRE_NO, 1,8) || ''-'' || ');
      sql.Add(' 	                              SUBSTRING(A.BUD_AGRE_NO, 9, 5 ) END   BUD_AGRE_NO, ');
      sql.Add('         C.ACCT_CD                ACCT_CD    , ');
      sql.Add('         ISNULL(B.MAYB_PRC,0)     MAYB_PRC   , ');
      sql.Add('         ISNULL(B.MONY,0)         MONY       , ');
      sql.Add('         B.REQ_DTE                REQ_DTE    , ');
      sql.Add('         B.CASE_UNT               CASE_UNT   , ');
      sql.Add('   	    ISNULL(B.REQ_QTY,0)      REQ_QTY    , ');
      sql.Add('         ISNULL(B.CONV_QTY,0)     CONV_QTY   , ');
      sql.Add('         C.ASSET_CLS              ASSET_CLS  , ');
      sql.Add('         C.MTR_CD                 MTR_CD     , ');
      sql.Add('         C.MTR_SUBCD              MTR_SUBCD  , ');
      sql.Add('         C.MTR_NM_KOR             MTR_NM_KOR , ');
      sql.Add('         C.SZ                     SZ         , ');
      sql.Add('         C.UNT                    UNT        , ');
      sql.Add('         C.CMT                    CMT          ');
      sql.Add('    FROM GEBRCMST A, GEBRDEST B, GEMTCDIT C    ');
      sql.Add('   WHERE A.BUY_CLS    = B.BUY_CLS              ');
      sql.Add('    AND  A.DEPT_CD    = B.DEPT_CD              ');
      sql.Add('    AND  A.YR         = B.YR                   ');
      sql.Add('    AND  A.SEQ        = B.SEQ                  ');
      sql.Add('    AND  C.ASSET_CLS  =* B.ASSET_CLS           ');
      sql.Add('    AND  C.MTR_CD     =* B.MTR_CD              ');
      sql.Add('    AND  C.MTR_SUBCD  =* B.MTR_SUBCD           ');
      sql.Add('    AND  C.BUY_REQ_YN = ''Y''                  ');
      sql.Add('    AND  A.BUY_CLS    = ''' + CDSet2.FieldByName('BUY_CLS').AsString + '''');
      sql.Add('    AND  A.DEPT_CD    = ''' + CDSet2.FieldByName('DEPT_CD').AsString + '''');
      sql.Add('    AND  A.YR         = ''' + ed_YR.Text + '''                 ');
      sql.Add('    AND  A.SEQ        = ' + CDSet2.FieldByName('SEQ').AsString + '');

      SQLWriter(CDset3);

      open;
   end;
end;

procedure TGC5350S.sp_copyClick(Sender: TObject);
begin
   (* 구매요구서 내역 숨김 *)
   pn_Gebrdeot.Visible := False;
   pn_Gebrdeot.SendToBack;
   (* 작업화면 활성화      *)
   pn_cond.Enabled := True;
   pn_Caption.Enabled := True;
   dbctrl_Data1.Enabled := True;
   pn_Data2.Enabled := True;
   pn_job.Enabled := True;

   if CDSet1.State = dsBrowse then
      CDSet1.Edit;

   CDSet1.FieldByName('BUY_CLS').AsString := CDSet2.FieldByName('BUY_CLS').AsString;
   CDSet1.FieldByName('DEPT_CD').AsString := CDSet2.FieldByName('DEPT_CD').AsString;
   CDSet1.FieldByName('YR').AsString := CDSet2.FieldByName('YR').AsString;
   CDSet1.FieldByName('SEQ').AsFloat := CDSet2.FieldByName('SEQ').AsFloat;
   // 수량,금액도 Copy 2004-08-19
   CDSet1.FieldByName('AGRE_QTY').AsInteger := CDSet3.FieldByName('REQ_QTY').AsInteger;
   CDSet1.FieldByName('AGRE_MONY').AsFloat := CDSet2.FieldByName('TOT_MONY').AsFloat;

   dbed_BuyCls.SetFocus;
   CDSet2.Close;
   CDSet3.Close;
end;

procedure TGC5350S.sp_searchClick(Sender: TObject);
begin
   CDSet3.Close;
   CDSet2.Close;
   try
      {
        pc_Cdset2_Select(CDSet1.FieldByName('BUY_CLS').AsString, CDSet1.FieldByName('DEPT_CD').AsString,
          CDSet1.FieldByName('YR').AsString, CDSet1.FieldByName('SEQ').AsString,
          '0');
      }
      pc_Cdset2_Select(EmptyStr, EmptyStr, EmptyStr, EmptyStr, '0');
   except
      on e: exception do
      begin
         MessageDlgTimer(e.Message);
      end;
   end;

   if CDSet2.RecordCount = 0 then
   begin
      MessageDlg('구매요구 자료가 없습니다.', mtInformation, [mbOK], 0);
      CDSet2.Close;
      dbed_BuyCls.SetFocus;
      //    Exit;
   end;

   (* Copy버튼은 접수번호가 없는경우만 보임(CDSet1.ReadOnly False일때 ) *)
   if Length(Trim(CDSet1.FieldByName('BUD_AGRE_NO').AsString)) = 0 then
      sp_Copy.Visible := True
   else
      sp_Copy.Visible := False;

   (* 작업화면 비활성화 *)
   pn_cond.Enabled := False;
   pn_Caption.Enabled := False;
   dbctrl_Data1.Enabled := False;
   pn_Data2.Enabled := False;
   pn_job.Enabled := False;
   (* 구매요구서 내역 panel Visible *)
   pn_Gebrdeot.Visible := True;
   DBGridEH1.SetFocus;
   pn_Gebrdeot.BringToFront;
end;

procedure TGC5350S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if SameText(Trim(CDSet1.FieldByName('OLD_BUD_DTE').AsSTring), EmptyStr) and
      SameText(Trim(CDSet1.FieldByName('BUD_DTE').AsSTring), EmptyStr) then
   begin
      MessageDlg('합의일자를 입력하십시오', mtInformation, [mbOK], 0);
      dbed_BudDte.SetFocus;
      Abort;
   end;

   if not SameText(dbed_BudDte.Field.AsString, EmptyStr) and
      DateFail(CDSet1.FieldByName('BUD_DTE').AsString) then
   begin
      MessageDlg('합의일자를 정확히 입력하십시오', mtInformation, [mbOK], 0);
      dbed_BudDte.SetFocus;
      Abort;
   end;

   if (CDSet1.FieldByName('BUY_CLS').AsString = '') or
      (CDSet1.FieldByName('DEPT_CD').AsString = '') or
      (CDSet1.FieldByName('YR').AsString = '') or
      (CDSet1.FieldByName('SEQ').AsString = '') then
   begin
      MessageDlg('구매요구번호를 입력하십시오', mtInformation, [mbOK], 0);
      dbed_BuyCls.SetFocus;
      Abort;
   end;

   if (CDSet1.FieldByName('BUY_CLS').AsString = CDSet1.FieldByName('OLD_BUY_CLS').AsString) and
      (CDSet1.FieldByName('DEPT_CD').AsString = CDSet1.FieldByName('OLD_DEPT_CD').AsString) and
      (CDSet1.FieldByName('YR').AsString = CDSet1.FieldByName('OLD_YR').AsString) and
      (CDSet1.FieldByName('SEQ').AsString = CDSet1.FieldByName('OLD_SEQ').AsString) then
      Exit;

   CDSet2.Close;
   with CDSet1 do
   begin
      pc_Cdset2_Select(FieldByName('BUY_CLS').AsString, FieldByName('DEPT_CD').AsString, FieldByName('YR').AsString, FieldByName('SEQ').AsString, '');
   end;

   if CDSet2.RecordCount = 0 then
   begin
      MessageDlg('구매요구번호를 정확히 입력하십시오', mtInformation, [mbOK], 0);
      CDSet2.Close;
      dbed_BuyCls.SetFocus;
      Abort;
   end;

   if CDSet1.FieldByName('AGRE_QTY').AsInteger = 0 then
   begin
      MessageDlg('합의수량을 입력하십시오', mtInformation, [mbOK], 0);
      dbed_AgreQty.SetFocus;
      Abort;
   end;

   if CDSet1.FieldByName('AGRE_MONY').AsFloat = 0 then
   begin
      MessageDlg('합의금액을 입력하십시오', mtInformation, [mbOK], 0);
      dbed_AgreMony.SetFocus;
      Abort;
   end;
end;

procedure TGC5350S.DS1DataChange(Sender: TObject; Field: TField);
begin
   bbt_Save.Enabled := True;
end;

procedure TGC5350S.bbt_saveClick(Sender: TObject);
begin
   if pc_DataSave > True then
      bbt_SelectClick(Sender);
end;

procedure TGC5350S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC5350S.FormShow(Sender: TObject);
begin
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드 조회
   GC7DMS.pc_CDSet_pro('157', GC7DMS.CDSet02);    // 자금구분
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 자금구분
   GC7DMS.pc_CDSet_pro('121', GC7DMS.CDSet21);    // 자금구분
   GC7DMS.pc_CDSET_ACBUD_pro;                     // 예산계정코드
   pn_Gebrdeot.Visible := False;
   ed_Dept.Text := gUserDept;
   ed_YR.Text := Copy(gSysDate, 1, 4);
   combx_kbn.ItemIndex := 0;
   sp_search.Enabled := False;
end;

procedure TGC5350S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5350S.ed_DeptChange(Sender: TObject);
begin
   dblcombx_Dept.KeyValue := ed_Dept.Text;
end;

procedure TGC5350S.dblcombx_deptClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC5350S.CDSet1AfterScroll(DataSet: TDataSet);
begin
   //접수번호가 있으면 ReadOnly
   if CDSet1.Active = False then
      exit;
end;

procedure TGC5350S.CDSet1AfterClose(DataSet: TDataSet);
begin
   sttxt_totReq.Caption := '';
   sttxt_totEsti.Caption := '';
   sttxt_Rslt.Caption := '';
   sttxt_totCondReq.Caption := '';
   sttxt_totCondEsti.Caption := '';
   sttxt_CondRslt.Caption := '';
   sp_search.Enabled := False;
end;

procedure TGC5350S.ed_YRKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5350S.CDSet1CalcFields(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('CUR_CD').AsString = '0' then
      CDSet1.FieldByName('CaALLO_MONY').AsFloat := CDSet1.FieldByName('REQ_MONY').AsFloat
   else
      (* 1.2금액은 부대비용 *)
      CDSet1.FieldByName('CaALLO_MONY').AsFloat :=
         CDSet1.FieldByName('REQ_MONY').AsFloat * (1.2) * To_Number(CDSet1.FieldByName('LuCUR_EXCRAT').AsString);

   CDSet1.FieldByName('CaALLO_MONY').AsFloat := Round(CDSet1.FieldByName('CaALLO_MONY').AsFloat / 1000);
end;

procedure TGC5350S.CDSet1AGRE_MONYSetText(Sender: TField;
   const Text: string);
var
   CalcAgre: Double;
begin
   (* 예싼현황에 반영하기 위하여 *)
   CalcAgre := Round((To_Number(Text) - CDSet1.FieldByName('AGRE_MONY').AsFloat) / 1000);
   sttxt_totEsti.Caption := FormatFloat('#,##0', To_Number(sttxt_totEsti.Caption) + CalcAgre);
   sttxt_totCondEsti.Caption := FormatFloat('#,##0', To_Number(sttxt_totCondEsti.Caption) + CalcAgre);
   sttxt_Rslt.Caption := FormatFloat('#,##0', To_Number(sttxt_totReq.Caption) + To_Number(sttxt_totEsti.Caption));
   sttxt_CondRslt.Caption := FormatFloat('#,##0', To_Number(sttxt_totCondReq.Caption) + To_Number(sttxt_totCondEsti.Caption));

   CDSet1.FieldByName('AGRE_MONY').AsFloat := To_Number(Text);
end;

procedure TGC5350S.dbed_BudDteEnter(Sender: TObject);
begin
   TDBEdit(Sender).SelectAll;
end;

procedure TGC5350S.CDSet1BeforeCancel(DataSet: TDataSet);
var
   CalcAgre: Double;
begin
   (* 예싼현황에 반영하기 위하여 *)
   CalcAgre := Round((CDSet1.FieldByName('AGRE_MONY').AsFloat) / 1000);
   sttxt_totEsti.Caption := FormatFloat('#,##0', To_Number(sttxt_totEsti.Caption) - CalcAgre);
   sttxt_totCondEsti.Caption := FormatFloat('#,##0', To_Number(sttxt_totCondEsti.Caption) - CalcAgre);
   sttxt_Rslt.Caption := FormatFloat('#,##0', To_Number(sttxt_totReq.Caption) - To_Number(sttxt_totEsti.Caption));
   sttxt_CondRslt.Caption := FormatFloat('#,##0', To_Number(sttxt_totCondReq.Caption) - To_Number(sttxt_totCondEsti.Caption));
end;

procedure TGC5350S.CDSet1AfterCancel(DataSet: TDataSet);
var
   CalcAgre: Double;
begin
   (* 예싼현황에 반영하기 위하여 *)
   CalcAgre := Round((CDSet1.FieldByName('AGRE_MONY').AsFloat) / 1000);
   sttxt_totEsti.Caption := FormatFloat('#,##0', To_Number(sttxt_totEsti.Caption) + CalcAgre);
   sttxt_totCondEsti.Caption := FormatFloat('#,##0', To_Number(sttxt_totCondEsti.Caption) + CalcAgre);
   sttxt_Rslt.Caption := FormatFloat('#,##0', To_Number(sttxt_totReq.Caption) - To_Number(sttxt_totEsti.Caption));
   sttxt_CondRslt.Caption := FormatFloat('#,##0', To_Number(sttxt_totCondReq.Caption) - To_Number(sttxt_totCondEsti.Caption));

   dbed_BudDte.SetFocus;
end;

procedure TGC5350S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if (not (CDSet1.State in [dsInsert, dsEdit])) then
      Exit;

   case MessageDlg('수정한 내용을 저장하시겠습니까 ?',
      mtConfirmation, [mbYes] + [mbNo] + [mbCancel], 0) of
      mrYes:
         begin
            if pc_DataSave > True then
               Exit;                              //저장함수 호출
            CanClose := False;
            dbed_BudDte.SetFocus;
         end;
      mrCancel:
         begin
            CanClose := False;
            dbed_BudDte.SetFocus;
         end;
   end;
end;

procedure TGC5350S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByname('FLAG').AsString := 'U';
end;

procedure TGC5350S.N1Click(Sender: TObject);
begin
   Self.CDSet1.FieldByName('BUD_DTE').AsString := EmptyStr;
end;

procedure TGC5350S.DBGridEH1DblClick(Sender: TObject);
begin
   sp_copyClick(sp_copy);
end;

procedure TGC5350S.FormMouseWheelUp(Sender: TObject; Shift: TShiftState;
   MousePos: TPoint; var Handled: Boolean);
begin
   if ptinRect(dbctrl_Data1.BoundsRect, MousePos) then
      dbctrl_Data1.DataSource.DataSet.Prior;
   //    dbctrl_Data1.Perform(WM_VSCROLL, SB_LINEUP, 0)

end;

procedure TGC5350S.FormMouseWheelDown(Sender: TObject; Shift: TShiftState;
   MousePos: TPoint; var Handled: Boolean);
begin
   if ptinRect(dbctrl_Data1.BoundsRect, MousePos) then
      dbctrl_Data1.DataSource.DataSet.Next;
   //    dbctrl_Data1.Perform(WM_VSCROLL, SB_LINEDOWN, 0)
end;

procedure TGC5350S.sbtn_filterClick(Sender: TObject);
var
   SearchValue: string;
begin
   with CDSet2 do
   begin
      try
         Filtered := False;
         SearchValue := Trim(ed_keyword.Text);
         if not SameText(SearchValue, EmptyStr) then
         begin
            SearchValue := QuotedStr('%' + SearchValue + '%');

            case rg_FilterKind.ItemIndex of
               0: Filter := ' MTR_NM_KOR LIKE ' + SearchValue;
               1: Filter := ' BUD_REQ_NO LIKE ' + SearchValue;
            else
               Filter := EmptyStr;
            end;

            Filtered := True;
         end;
      finally
      end;
   end;
end;

procedure TGC5350S.rg_FilterKindClick(Sender: TObject);
begin
   ed_keyword.SelectAll;
   ed_keyword.SetFocus;
end;

procedure TGC5350S.ed_keywordKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
      self.sbtn_filter.Click;
end;

procedure TGC5350S.DBImage1Click(Sender: TObject);
begin
   self.sp_search.Click;
end;

procedure TGC5350S.BitBtn4Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   Ed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
end;

procedure TGC5350S.DBGridEH1TitleClick(Column: TColumnEH);
begin
   DBGridSort(Column);
end;

procedure TGC5350S.DBGrid1TitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

end.
