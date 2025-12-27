unit GC7110TO;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics,
   Controls, Forms   , Dialogs , myDialogs, Grids   ,
   DBGrids , StdCtrls, Buttons , ExtCtrls , ComCtrls,
   DBGridEH, Mask    , Variants, DBCtrls  , Db      ,
   Menus   , Clipbrd , ADODB;

type
   TGC7110SO = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      DS1 : TDataSource;
      DS9 : TDataSource;
      BitBtnSel1 : TBitBtn;
      BitBtnPri : TBitBtn;
      PageControl1 : TPageControl;
      TabSheet1 : TTabSheet;
      DS_D : TDataSource;
      DS2 : TDataSource;
      BitBtnEnd : TBitBtn;
      PopupMenu1 : TPopupMenu;
      N1 : TMenuItem;
      CDSet1 : TADOQuery;
      CDSET_D : TADOQuery;
      CDSET_DASSET_USE_DEPT : TStringField;
      CDSET_DDEPT_NM : TStringField;
      CDSET2 : TADOQuery;
      CDSET2MGTNO : TStringField;
      CDSET2SEQNO : TIntegerField;
      CDSET2ACCT_CD : TStringField;
      CDSET2MODEL_NM : TStringField;
      CDSET2SZ : TStringField;
      CDSET2ACQ_DTE : TStringField;
      CDSET2ACQ_PRC : TFloatField;
      CDSET2ASSET_OPER_DEPT : TStringField;
      CDSET2DEAL_YN1 : TStringField;
      CDSET2DEAL_YN2 : TStringField;
      CDSET2PRE_DPRC_SUM : TFloatField;
      CDSET2DPRC01 : TFloatField;
      CDSET2DPRC02 : TFloatField;
      CDSET2DPRC03 : TFloatField;
      CDSET2DPRC04 : TFloatField;
      CDSET2DPRC05 : TFloatField;
      CDSET2DPRC06 : TFloatField;
      CDSET2DPRC07 : TFloatField;
      CDSET2DPRC08 : TFloatField;
      CDSET2DPRC09 : TFloatField;
      CDSET2DPRC10 : TFloatField;
      CDSET2DPRC11 : TFloatField;
      CDSET2DPRC12 : TFloatField;
      CDSET2ca_remain : TFloatField;
      CDSet9 : TADOQuery;
      CDSet1MGTNO : TStringField;
      CDSet1SEQNO : TIntegerField;
      CDSet1ACCT_CD : TStringField;
      CDSet1MODEL_NM : TStringField;
      CDSet1SZ : TStringField;
      CDSet1UNT : TStringField;
      CDSet1QTY : TStringField;
      CDSet1ACQ_DTE : TStringField;
      CDSet1ACQ_PRC : TBCDField;
      CDSet1ASSET_OPER_DEPT : TStringField;
      CDSet1DEPT_NM : TStringField;
      CDSet1DEAL_YN1 : TStringField;
      CDSet1DEAL_YN2 : TStringField;
      CDSet1DEAL_MONY : TBCDField;
      CDSet1PRE_DPRC_SUM : TBCDField;
      CDSet1DPRC01 : TBCDField;
      CDSet1DPRC02 : TBCDField;
      CDSet1DPRC03 : TBCDField;
      CDSet1DPRC04 : TBCDField;
      CDSet1DPRC05 : TBCDField;
      CDSet1DPRC06 : TBCDField;
      CDSet1DPRC07 : TBCDField;
      CDSet1DPRC08 : TBCDField;
      CDSet1DPRC09 : TBCDField;
      CDSet1DPRC10 : TBCDField;
      CDSet1DPRC11 : TBCDField;
      CDSet1DPRC12 : TBCDField;
      CDSet1REMAIN : TIntegerField;
      CDSet1SSUM : TIntegerField;
      CDSet1BENEFIT : TIntegerField;
      CDSet1ca_remain : TFloatField;
      CDSet9MGTNO : TStringField;
      CDSet9SEQNO : TIntegerField;
      CDSet9MODEL_NM : TStringField;
      CDSet9SZ : TStringField;
      CDSet9ACQ_DTE : TStringField;
      CDSet9ACQ_PRC : TBCDField;
      CDSet9ACCT_CD : TStringField;
      CDSet9ASSET_OPER_DEPT : TStringField;
      CDSet9DEPT_NM : TStringField;
      CDSet9ENDUYR : TIntegerField;
      CDSet9DEAL_YN1 : TStringField;
      CDSet9DEAL_YN2 : TStringField;
      CDSet9DEAL_DTE : TStringField;
      CDSet9PRE_DPRC_SUM : TBCDField;
      CDSet9DPRC01 : TBCDField;
      CDSet9DPRC02 : TBCDField;
      CDSet9DPRC03 : TBCDField;
      CDSet9DPRC04 : TBCDField;
      CDSet9DPRC05 : TBCDField;
      CDSet9DPRC06 : TBCDField;
      CDSet9DPRC07 : TBCDField;
      CDSet9DPRC08 : TBCDField;
      CDSet9DPRC09 : TBCDField;
      CDSet9DPRC10 : TBCDField;
      CDSet9DPRC11 : TBCDField;
      CDSet9DPRC12 : TBCDField;
      CDSet9ca_remain : TFloatField;
      Label7 : TLabel;
      st_fisyr : TEdit;
      UpDown2 : TUpDown;
      st_fismn : TEdit;
      UpDown1 : TUpDown;
      CDSet1ASSET_SENTA_DEPT : TStringField;
      CDSet9ASSET_SENTA_DEPT : TStringField;
      CDSet1JUNK_NO : TStringField;
      Label2 : TLabel;
      ed_dept : TEdit;
      DBLCBoxCU : TDBLookupComboBox;
      TabSheet2 : TTabSheet;
      Panel6 : TPanel;
      Panel7 : TPanel;
      Panel8 : TPanel;
      DBGrid2 : TDBGrid;
      lb_CompleteJunkNo : TListBox;
      ADOQuery1 : TADOQuery;
      StringField1 : TStringField;
      IntegerField1 : TIntegerField;
      StringField2 : TStringField;
      StringField3 : TStringField;
      StringField4 : TStringField;
      StringField5 : TStringField;
      StringField6 : TStringField;
      StringField7 : TStringField;
      BCDField1 : TBCDField;
      StringField8 : TStringField;
      StringField9 : TStringField;
      StringField10 : TStringField;
      StringField11 : TStringField;
      BCDField2 : TBCDField;
      BCDField3 : TBCDField;
      BCDField4 : TBCDField;
      BCDField5 : TBCDField;
      BCDField6 : TBCDField;
      BCDField7 : TBCDField;
      BCDField8 : TBCDField;
      BCDField9 : TBCDField;
      BCDField10 : TBCDField;
      BCDField11 : TBCDField;
      BCDField12 : TBCDField;
      BCDField13 : TBCDField;
      BCDField14 : TBCDField;
      BCDField15 : TBCDField;
      IntegerField2 : TIntegerField;
      IntegerField3 : TIntegerField;
      FloatField1 : TFloatField;
      IntegerField4 : TIntegerField;
      StringField12 : TStringField;
      StringField13 : TStringField;
      DataSource1 : TDataSource;
      CDSetJunkNo : TADOQuery;
      CDSetJunkNoJUNK_NO : TStringField;
      ADOQuery1REASON : TStringField;
      Panel9 : TPanel;
      Panel10 : TPanel;
      DBMemo1 : TDBMemo;
      Panel11 : TPanel;
      Panel12 : TPanel;
      Panel13 : TPanel;
      Memo1 : TMemo;
      Panel15 : TPanel;
      lb_JunkNo : TListBox;
      Panel16 : TPanel;
      DBGrid1 : TDBGrid;
      Panel4 : TPanel;
      Panel5 : TPanel;
      memReason : TMemo;
      Panel3 : TPanel;
      DBNavigator2 : TDBNavigator;
      BitBtnNew1 : TBitBtn;
      BitBtnSav1 : TBitBtn;
      BitBtn1 : TBitBtn;
      procedure BitBtnEndClick(Sender : TObject);
      procedure BitBtnSav1Click(Sender : TObject);
      procedure BitBtnPriClick(Sender : TObject);
      procedure CDSet1CalcFields(DataSet : TDataSet);
      procedure DBLCBoxCUClick(Sender : TObject);
      procedure BitBtnSel1Click(Sender : TObject);
      procedure EnterKeyPress(Sender : TObject; var Key : Char);
      procedure BackKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure DBLCBoxCUKeyPress(Sender : TObject; var Key : Char);
      procedure DBGrid1ColExit(Sender : TObject);
      procedure BitBtnNew1Click(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
      procedure DS_DDataChange(Sender : TObject; Field : TField);
      procedure CDSET2CalcFields(DataSet : TDataSet);
      procedure BitBtnSve2Click(Sender : TObject);
      procedure BitBtnCal2Click(Sender : TObject);
      procedure CDSet9CalcFields(DataSet : TDataSet);
      procedure CDSET2BeforeDelete(DataSet : TDataSet);
      procedure CDSet1BeforeDelete(DataSet : TDataSet);
      procedure FormShow(Sender : TObject);
      procedure DBGrid1KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure N1Click(Sender : TObject);
      procedure DBGrid1EditButtonClick(Sender : TObject);
      procedure ed_deptExit(Sender : TObject);
      procedure FormDestroy(Sender : TObject);

      procedure Get_JunkNo(DeptCd : string);
      function Get_NextSeq(I_SLP_CLS : string; I_DEPT_CD : string; I_YR : string;
         I_SEQ : integer) : string;
      procedure Search_JunkNo(JunkNo : string);
      procedure PageControl1Change(Sender : TObject);
      procedure lb_CompleteJunkNoClick(Sender : TObject);
      procedure lb_JunkNoClick(Sender : TObject);
      procedure FormActivate(Sender : TObject);
      procedure CDSet1NewRecord(DataSet : TDataSet);

   private
      { Private declarations }
      procedure pc_Cdset9_select(st_MgtNo, st_FisYr : string);
      procedure DealDataSearch(Sender : TObject);
      procedure DealCompleteDataSearch;
   public
      { Public declarations }
   end;

var
   GC7110SO : TGC7110SO;
   blnSearch : Boolean;

implementation

uses GC7DMT , GCCommon, mUtils  , GWFuncs ,
    GC7110TR, GC7111TR, GC9004T1 ;

{$R *.DFM}

procedure TGC7110SO.pc_Cdset9_select(st_MgtNo, st_FisYr : string);
begin
   with CDSet9 do
   begin
      SQL.Clear;
      SQL.Add(' SELECT                                                                    ');
      SQL.Add('        A.MGTNO            MGTNO,                                          ');
      SQL.Add('        1                  SEQNO,                                          ');
      SQL.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.MODEL_NM ELSE '' '' END)  MODEL_NM, ');
      SQL.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.SZ       ELSE '' '' END)  SZ,       ');
      SQL.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.ACQ_DTE  ELSE '' '' END)  ACQ_DTE,  ');
      SQL.Add('        SUM(A.ACQ_PRC)          ACQ_PRC,                                   ');
      SQL.Add('        MAX(B.ACCT_CD)          ACCT_CD,                                   ');
      SQL.Add('        MAX(B.ASSET_OPER_DEPT)  ASSET_OPER_DEPT,                           ');
      SQL.Add('        MAX(B.ASSET_SENTA_DEPT) ASSET_SENTA_DEPT,                          ');
      SQL.Add('        MAX(D.DEPT_NM)          DEPT_NM,                                   ');
      SQL.Add('        MAX(B.ENDUYR)           ENDUYR,                                    ');
      SQL.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.DEAL_YN1 ELSE '' '' END)  DEAL_YN1, ');
      SQL.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.DEAL_YN2 ELSE '' '' END)  DEAL_YN2, ');
      SQL.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.DEAL_DTE ELSE '' '' END)  DEAL_DTE, ');
      SQL.Add('        SUM(C.PRE_DPRC_SUM)     PRE_DPRC_SUM,                              ');
      SQL.Add('        SUM(C.DPRC01)           DPRC01,                                    ');
      SQL.Add('        SUM(C.DPRC02)           DPRC02,                                    ');
      SQL.Add('        SUM(C.DPRC03)           DPRC03,                                    ');
      SQL.Add('        SUM(C.DPRC04)           DPRC04,                                    ');
      SQL.Add('        SUM(C.DPRC05)           DPRC05,                                    ');
      SQL.Add('        SUM(C.DPRC06)           DPRC06,                                    ');
      SQL.Add('        SUM(C.DPRC07)           DPRC07,                                    ');
      SQL.Add('        SUM(C.DPRC08)           DPRC08,                                    ');
      SQL.Add('        SUM(C.DPRC09)           DPRC09,                                    ');
      SQL.Add('        SUM(C.DPRC10)           DPRC10,                                    ');
      SQL.Add('        SUM(C.DPRC11)           DPRC11,                                    ');
      SQL.Add('        SUM(C.DPRC12)           DPRC12                                     ');
      SQL.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C, CCDEPART D                     ');
      SQL.Add('  WHERE A.MGTNO = B.MGTNO                                                  ');
      SQL.Add('    AND A.MGTNO *= C.MGTNO                                                 ');
      SQL.Add('    AND A.SEQNO *= C.SEQNO                                                 ');
      SQL.Add('    AND B.ASSET_SENTA_DEPT *= D.DEPT_CD                                    ');
      SQL.Add('    AND A.MGTNO = ''' + st_MgtNo + '''                                     ');
      SQL.Add('    AND C.FIS_YR = ''' + st_FisYr + '''                                    ');
      SQL.Add(' GROUP BY A.MGTNO                                                          ');

      Memo1.Text := SQL.Text;
      Open;
   end;

end;

procedure TGC7110SO.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7110SO.BitBtnSav1Click(Sender : TObject);
var
   lQuery, lQuery1, lQuery2 : TADOQuery;
   llRc       : Integer;
   lsNextSeq  : string;
   TmpReason  : string;
   Seq        : Integer;
   JunkNoList : TStrings;
begin
   if not (CDSET1.Active) then
      Exit;

   if CDSet1.State in [dsEdit, dsInsert] then
      CDSet1.Post;

   if CDSET1.RecordCount = 0 then
      Exit;

   if isGWProcessing(CDSET1, 'GCFXASDT') then
   begin
      MessageDlgTimer('그룹웨어 결재 자료입니다.');
   end;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   CDSet1.DisableControls;
   lsNextSeq := '';
   TmpReason := '';

   if lb_JunkNo.itemIndex < 0 then
      Seq := 0
   else
   try
      JunkNoList := TStringList.Create;
      JunkNoList.Clear;
      ExtractStrings(['-'], [], PAnsiChar(lb_JunkNo.Items[lb_JunkNo.itemIndex]), JunkNoList);
      Seq := StrToInt(JunkNoList.Strings[JunkNoList.Count - 1]);
   finally
      JunkNoList.Free;
   end;

   try
      (*신규전표번호 생성 및 전표번호테이블 수정/생성*)
      if Seq = 0 then
         lsNextSeq := Get_NextSeq('Z', Trim(ed_dept.Text), Trim(st_fisyr.Text), Seq)
      else
         lsNextSeq := IntToStr(Seq);

      lsNextSeq := 'Z' + '-' + Trim(ed_dept.Text) + '-' + Trim(st_fisyr.Text) + '-' + lsNextSeq;

      if lsNextSeq = '0' then
      begin
         llRc := rollback_work(lQuery);
         lQuery.Destroy;
         CDSet1.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;

      with CDSet1 do
      begin
         First;
         lQuery.SQL.Clear;
         lQuery.SQL.Add('IF EXISTS (SELECT * FROM GCJUNKRT                                   ');
         lQuery.SQL.Add('            WHERE JUNK_NO = ''' + lsNextSeq + ''' )                 ');
         lQuery.SQL.Add('BEGIN                                                               ');
         lQuery.SQL.Add('  UPDATE GCJUNKRT                                                   ');
         lQuery.SQL.Add('     SET REASON  = ISNULL(RTRIM(''' + memReason.Text + '''), '' '') ');
         lQuery.SQL.Add('   WHERE JUNK_NO = RTRIM(''' + lsNextSeq + ''')                     ');
         lQuery.SQL.Add('END                                                                 ');
         lQuery.SQL.Add('ELSE                                                                ');
         lQuery.SQL.Add('BEGIN                                                               ');
         lQuery.SQL.Add('  INSERT INTO GCJUNKRT (JUNK_NO, REASON)                            ');
         lQuery.SQL.Add('  VALUES (RTRIM(''' + lsNextSeq + '''),                             ');
         lQuery.SQL.Add('          ISNULL(RTRIM(''' + memReason.Text + '''), '' '') )        ');
         lQuery.SQL.Add('END                                                                 ');
         lQuery.ExecSQL;

         while not Eof do
         begin
            lQuery.SQL.Clear;
            lQuery.SQL.Add(' UPDATE GCFXASDT SET                                             ');
            lQuery.SQL.Add('   DEAL_YN1    = ''Y'',                                           ');
            lQuery.SQL.Add('   DEAL_YN2    = ''N'',                                           ');
            lQuery.SQL.Add('   DEAL_YN3    = ''N'',                                           ');
            lQuery.SQL.Add('   DEAL_RQ_DTE = CONVERT(VARCHAR(8),GETDATE(),112),               ');
            lQuery.SQL.Add('   JUNK_NO     = ''' + lsNextSeq + '''                            ');
            lQuery.SQL.Add(' WHERE MGTNO   = ''' + FieldByName('MGTNO').AsString + '''        ');
            lQuery.SQL.Add('   AND SEQNO   =   ' + FieldByName('SEQNO').AsString + '          ');
            lQuery.SQL.Add('   AND (DEAL_YN1 = ''N'' OR DEAL_YN1 IS NULL)                     ');
            lQuery.ExecSQL;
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
         Exit;
      end;
   end;
   CDSet1.EnableControls;
   llRc := commit_work(lQuery);
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('자료가 저장되었습니다.!!', mtInformation, [mbOK], 0);
   Get_JunkNo(ed_dept.Text);
   Search_JunkNo(lsNextSeq);
   BitBtnSel1Click(Sender);
   BitBtnPri.SetFocus;

end;

procedure TGC7110SO.BitBtnPriClick(Sender : TObject);
var
   ls_JunkNo : string;
begin
   if varIsNull(DBLCBoxCU.KeyValue) then
   begin
      MessageDlgTimer('부서 선택이 잘못되었습니다.');
      exit;
   end;

   case PageControl1.ActivePageIndex of
      0 :
         begin
            if lb_JunkNo.itemIndex < 0 then
            begin
               MessageDlg('등록번호를 선택하세요.!!', mtInformation, [mbOK], 0);
               lb_JunkNo.itemIndex := 0;
               lb_JunkNo.SetFocus;
               Exit;
            end;

            ls_JunkNo := lb_JunkNo.Items[lb_JunkNo.itemIndex];
         end;
      1 :
         begin
            if self.lb_CompleteJunkNo.itemIndex < 0 then
            begin
               MessageDlg('등록번호를 선택하세요.!!', mtInformation, [mbOK], 0);
               lb_CompleteJunkNo.itemIndex := 0;
               lb_CompleteJunkNo.SetFocus;
               Exit;
            end;

            ls_JunkNo := lb_CompleteJunkNo.Items[lb_CompleteJunkNo.itemIndex];
         end;
   end;

   Screen.Cursor := crHourGlass;
   try
      if GC7111SR = nil then
      begin
         GC7111SR := TGC7111SR.Create(Application);
      end;
      GC7111SR.FJunkNo     := ls_JunkNo;
      GC7111SR.WindowState := wsNormal;
      GC7111SR.Show;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC7110SO.CDSet1CalcFields(DataSet : TDataSet);
begin
   CDSet2CalcFields(CDSet1);
end;

procedure TGC7110SO.DBLCBoxCUClick(Sender : TObject);
begin
   ed_dept.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC7110SO.DealDataSearch(Sender : TObject);
var
   lQuery : TADOQuery;
   TmpJunkNo : string;
begin

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   lQuery.LockType   := ltBatchOptimistic;

   // 믈리어 버튼 클리후 조회버튼클릭이벤트가 호출되었는지 검사.
   if not (Sender = BitBtnNew1) then
   begin
      if lb_JunkNo.itemIndex < 0 then
      begin
         MessageDlg('등록번호를 선택하세요.!!', mtInformation, [mbOK], 0);
         lb_JunkNo.itemIndex := 0;
         Exit;
      end;
   end;

   if (Sender = lb_JunkNo) or (Sender = BitBtnSav1) or (Sender = BitBtnSel1) then
      TmpJunkNo := lb_JunkNo.Items[lb_JunkNo.itemIndex]
   else
   begin
      TmpJunkNo := 'Z-9999-9999-9';
      blnSearch := True;
   end;

   if Pagecontrol1.ActivePageIndex = 0 then
   begin                                          //관리부서 처분요청
      Screen.Cursor := crHourGlass;
      CDSet1.Active := False;
      (*사용부서 처분요청 승인내역 및 운영부서 처분요청*)
      with CDSet1 do
      begin
         SQL.Clear;
         SQL.Add(' SELECT                                                                    ');
         SQL.Add('        A.MGTNO                                MGTNO,                      ');
         SQL.Add('        1                                     SEQNO,                       ');
         SQL.Add('        MAX(B.ACCT_CD)                        ACCT_CD,                     ');
         SQL.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.MODEL_NM ELSE '' '' END) MODEL_NM,  ');
         SQL.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.SZ       ELSE '' '' END)       SZ,  ');
         SQL.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.UNT      ELSE '' '' END)      UNT,  ');
         SQL.Add('        ''1''                                   QTY,                       ');
         SQL.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.ACQ_DTE ELSE '' ''END) ACQ_DTE,     ');
         SQL.Add('        SUM(A.ACQ_PRC)                        ACQ_PRC,                     ');
         SQL.Add('        MAX(B.ASSET_OPER_DEPT)                ASSET_OPER_DEPT,             ');
         SQL.Add('        MAX(B.ASSET_SENTA_DEPT)               ASSET_SENTA_DEPT,            ');
         SQL.Add('        MAX(D.DEPT_NM)                        DEPT_NM,                     ');
         SQL.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.DEAL_YN1 ELSE '' '' END) DEAL_YN1,  ');
         SQL.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.DEAL_YN2 ELSE '' '' END) DEAL_YN2,  ');
         SQL.Add('        SUM(A.DEAL_MONY)                      DEAL_MONY,                   ');
         SQL.Add('        SUM(C.PRE_DPRC_SUM)                   PRE_DPRC_SUM,                ');
         SQL.Add('        SUM(C.DPRC01)                         DPRC01,                      ');
         SQL.Add('        SUM(C.DPRC02)                         DPRC02,                      ');
         SQL.Add('        SUM(C.DPRC03)                         DPRC03,                      ');
         SQL.Add('        SUM(C.DPRC04)                         DPRC04,                      ');
         SQL.Add('        SUM(C.DPRC05)                         DPRC05,                      ');
         SQL.Add('        SUM(C.DPRC06)                         DPRC06,                      ');
         SQL.Add('        SUM(C.DPRC07)                         DPRC07,                      ');
         SQL.Add('        SUM(C.DPRC08)                         DPRC08,                      ');
         SQL.Add('        SUM(C.DPRC09)                         DPRC09,                      ');
         SQL.Add('        SUM(C.DPRC10)                         DPRC10,                      ');
         SQL.Add('        SUM(C.DPRC11)                         DPRC11,                      ');
         SQL.Add('        SUM(C.DPRC12)                         DPRC12,                      ');
         SQL.Add('        0                                     REMAIN,                      ');
         SQL.Add('        0                                     SSUM,                        ');
         SQL.Add('        0                                     BENEFIT,                     ');
         SQL.Add('        MAX(E.JUNK_NO) AS JUNK_NO                                          ');
         SQL.Add('   FROM GCFXASDT A, GCFXASTT B,   GCFADYDT C,   CCDEPART D,                ');
         SQL.Add('        (SELECT P.MGTNO AS MGTNO, P.JUNK_NO AS JUNK_NO                     ');
         SQL.Add('           FROM GCFXASDT P, GCFXASTT Q                                     ');
         SQL.Add('          WHERE P.MGTNO = Q.MGTNO                                          ');
         SQL.Add('            AND Q.ASSET_OPER_DEPT = ''' + ed_dept.Text + '''               ');
         SQL.Add('            AND P.JUNK_NO = ''' + Trim(TmpJunkNo) + '''                    ');
         SQL.Add('       GROUP BY P.MGTNO) E                                                 ');
         SQL.Add('  WHERE A.MGTNO          = B.MGTNO                                         ');
         SQL.Add('    AND A.MGTNO          *= C.MGTNO                                        ');
         SQL.Add('    AND A.SEQNO          *= C.SEQNO                                        ');
         SQL.Add('    AND A.MGTNO          = E.MGTNO                                         ');
         SQL.Add('    AND B.ASSET_SENTA_DEPT *= D.DEPT_CD                                    ');
         SQL.Add('    AND C.FIS_YR         = ''' + st_fisyr.Text + '''                       ');
         SQL.Add('    AND A.DEAL_YN1       = ''Y''                                           ');
         SQL.Add('    AND A.DEAL_YN2       = ''N''                                           ');
         SQL.Add('  GROUP BY A.MGTNO                                                         ');

         if memo1.Visible then
            memo1.Lines.Add(SQL.Text);

         SQLWriter(CDSet1);

         Open;
      end;

      Screen.Cursor := crDefault;
      if CDSet1.RecordCount <> 0 then
      begin
         CDSet1.First;
         while not CDSet1.Eof do
         begin
            CDSet1.Edit;
            CDSet1.FieldByName('REMAIN').value := CDSet1.FieldByName('ca_remain').Value;
            CDSet1.Next;
         end;
      end;

      memReason.Clear;

      with lQuery do
      begin
         SQL.Clear;
         SQL.Add('SELECT ISNULL(REASON, '' '') AS REASON         ');
         SQL.Add('  FROM GCJUNKRT                                ');
         SQL.Add(' WHERE JUNK_NO = ''' + Trim(TmpJunkNo) + '''   ');

         SQLWriter(lQuery);

         Open;
         memReason.Text := FieldByName('REASON').AsString;
      end

   end;
end;

procedure TGC7110SO.DealCompleteDataSearch;
begin
   lb_CompleteJunkNo.Clear;
   ADOQuery1.Close;

   with self.CDSetJunkNo do
   begin
      Close;
      Parameters.ParamByName('I_DEPT_CD').Value := ed_Dept.Text;
      Parameters.ParamByName('YEAR').Value := 'Z-' + Self.ed_dept.Text + '-' + Trim(Self.st_fisyr.Text) + '%';

      SQLWriter(CDSetJunkNo);

      Open;

      while not Eof do
      begin
         lb_CompleteJunkNo.Items.Add(FieldByName('JUNK_NO').AsString);
         Next;
      end;
      Close;

      // 처분 완료된건이 1건 이상인경우 첫번째 번호에 대한 자료를 조회한다.
      if lb_CompleteJunkNo.Count > 0 then
      begin
         lb_CompleteJunkNo.ItemIndex := 0;
         lb_CompleteJunkNoClick(lb_CompleteJunkNo);
      end;
   end;

end;

procedure TGC7110SO.BitBtnSel1Click(Sender : TObject);
begin
   if varIsNull(DBLCBoxCU.KeyValue) then
   begin
      MessageDlgTimer('부서 선택이 잘못되었습니다.');
      exit;
   end;

   case Self.PageControl1.ActivePageIndex of
      0 :
         begin
            if Sender = BitBtnSel1 then
               Get_JunkNo(ed_dept.Text);

            Self.DealDataSearch(Sender);
         end;
      1 :
         begin
            Self.DealCompleteDataSearch;
         end;
   end;
end;

procedure TGC7110SO.EnterKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
      begin
         ed_deptExit(Sender);
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7110SO.BackKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key = Vk_Back) or (Key = Vk_Delete) then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
      if TDBLookupComboBox(Sender) = DBLCBoxCU then
         Ed_dept.Text := '';
   end;
end;

procedure TGC7110SO.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7110SO.DBLCBoxCUKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
         PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7110SO.DBGrid1ColExit(Sender : TObject);
begin
   if Trim(DBGrid1.Fields[0].Text) = '' then
      exit;

   case DBGrid1.SelectedIndex of
      0 :
         begin
            CDSet1.Edit;
            pc_Cdset9_select(DBGrid1.Fields[0].Text, st_fisyr.Text);

            if CDSet9.RecordCount < 1 then
            begin
               MessageDlg('해당코드에 대한 자료가 없습니다.!!', mtInformation, [mbOK], 0);
               DBGrid1.Fields[0].Text := '';
               CDSet1.Cancel;
               DBGrid1.SelectedIndex := 0;
               Exit;
            end
            else
               if CDSet9.FieldByName('ASSET_OPER_DEPT').Value <> ed_dept.Text then
            begin
               MessageDlg(DBLCBoxCU.Text + '의 자산이 아닙니다.!!', mtInformation, [mbOK], 0);
               DBGrid1.Fields[0].Text := '';
               CDSet1.Cancel;
               DBGrid1.SelectedIndex := 0;
               Exit;
            end
            else
               if Trim(CDSet9.FieldByName('DEAL_DTE').AsString) <> '' then
            begin
               MessageDlg('처분된 자료입니다.!!', mtInformation, [mbOK], 0);
               DBGrid1.Fields[0].Text := '';
               CDSet1.Cancel;
               DBGrid1.SelectedIndex := 0;
               Exit;
            end
            else
               if CDSet9.FieldByName('DEAL_YN1').Value = 'Y' then
            begin
               MessageDlg('처분요청이 된 자료입니다.!!', mtInformation, [mbOK], 0);
               DBGrid1.Fields[0].Text := '';
               CDSet1.Cancel;
               DBGrid1.SelectedIndex := 0;
               Exit;
            end;
            CDSet1.Edit;
            with DBGrid1.Columns do
            begin
               CDSet1.FieldByName('SEQNO').Value := CDSet9.FieldByName('SEQNO').Value;
               Items[1].Field.Value := CDSet9.FieldByName('MODEL_NM').Value;
               Items[2].Field.Value := CDSet9.FieldByName('SZ').Value;
               Items[3].Field.Value := CDSet9.FieldByName('ACQ_DTE').Value;
               Items[4].Field.Value := CDSet9.FieldByName('ACQ_PRC').Value;
               Items[5].Field.Value := CDSet9.FieldByName('ca_remain').Value;
               Items[6].Field.Value := CDSet9.FieldByName('ASSET_SENTA_DEPT').Value;
               Items[7].Field.Value := CDSet9.FieldByName('DEPT_NM').Value;
               CDSet1.FieldByName('deal_YN1').AsString := 'Y';
               CDSet1.FieldByName('deal_YN2').AsString := 'N';
               CDSet1.Post
            end;
            DBGrid1.SelectedIndex := 0;
         end;
   end;
end;

procedure TGC7110SO.BitBtnNew1Click(Sender : TObject);
begin
   blnSearch := True;

   try
      CDSet1.Close;
      CDSet1.Active := True;
   except
   end;

   // 신규등록이 가능하도록..
   DBGrid1.ReadOnly := False;

   st_fisyr.Text := Copy(FormatDateTime('YYYYMMDD', Date), 1, 4);
   st_fismn.Text := Copy(FormatDateTime('YYYYMMDD', Date), 5, 2);

   BitBtnSel1Click(Sender);
   Get_JunkNo(ed_dept.Text);
   memReason.Clear;

   DBGrid1.SelectedIndex := 0;
   DBGrid1.SetFocus;

end;

procedure TGC7110SO.BitBtn1Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin

   if lb_JunkNo.itemIndex < 0 then
   begin
      MessageDlg('등록번호를 선택하세요.!!', mtInformation, [mbOK], 0);
      lb_JunkNo.itemIndex := 0;
      lb_JunkNo.SetFocus;
      Exit;
   end;

   if not (CDSet1.Active) then
      Exit;

   if CDSet1.State in [dsEdit, dsInsert] then
      CDSet2.Post;

   if CDSet1.RecordCount = 0 then
      Exit;

   if isGWProcessing(CDSET1, 'GCFXASDT') then
   begin
      MessageDlgTimer('그룹웨어 결재 자료입니다.');
   end;

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   with CDSet1 do
   begin
      First;
      while not Eof do
      begin
         lQuery.Sql.Clear;
         lQuery.sql.add(' SELECT MGTNO,                                                     ');
         lQuery.sql.add('        ISNULL(DEAL_YN1,''N'') DEAL_YN1,                           ');
         lQuery.sql.add('        ISNULL(DEAL_YN2,''N'') DEAL_YN2,                           ');
         lQuery.sql.add('        ISNULL(DEAL_YN3,''N'') DEAL_YN3                            ');
         lQuery.sql.add('   FROM GCFXASDT                                                   ');
         lQuery.sql.add('    WHERE MGTNO = ''' + CDSet1.FieldByName('MGTNO').AsString + ''' ');
         lQuery.sql.add('      AND SEQNO = ' + CDSet1.FieldByName('SEQNO').AsString + '     ');
         lQuery.Open;

         if (lQuery.FieldByName('DEAL_YN2').AsString = 'Y') or
            (lQuery.FieldByName('DEAL_YN3').AsString = 'Y') then
         begin
            MessageDlg('관리부서에서 처분중이거나 처분된 자료입니다.',
               mtConfirmation, [mbOK], 0);
            lQuery.Destroy;
            exit;
         end;
         Next;
      end;
   end;

   if MessageDlg('처분요청을 취소하시겠습니까?',
      mtConfirmation, [mbYes, mbNo], 0) = mrNo then
   begin
      lQuery.Destroy;
      exit;
   end;

   Screen.Cursor := crHourGlass;
   llRc := begin_work(lQuery);
   CDSet1.DisableControls;
   try
      with CDSet1 do
      begin
         First;
         while not Eof do
         begin
            lQuery.Sql.Clear;
            lQuery.sql.add('UPDATE GCFXASDT SET                                      ');
            lQuery.sql.add('       DEAL_DTE     = NULL,                              ');
            lQuery.sql.add('       DEAL_MONY    = 0,                                 ');
            lQuery.sql.add('       DEAL_CTNT_CD = NULL,                              ');
            lQuery.sql.add('       DEAL_YN1     = ''N'',                             ');
            lQuery.sql.add('       DEAL_YN2     = ''N'',                             ');
            lQuery.sql.add('       DEAL_YN3     = ''N'',                             ');
            lQuery.SQL.Add('       DEAL_RQ_DTE = NULL,                               ');
            lQuery.sql.add('       UPDT_DTE  = CONVERT(VARCHAR(08), GETDATE(), 112), ');
            lQuery.sql.add('       UPDTPS    = ''' + gUserId + ''',                  ');
            lQuery.sql.add('       JUNK_NO      = '' ''                              ');
            lQuery.sql.add(' WHERE MGTNO = ''' + FieldByName('MGTNO').AsString + ''' ');
            lQuery.sql.add('   AND SEQNO = ' + FieldByName('SEQNO').AsString);
            lQuery.ExecSQL;
            Next;
         end;
         lQuery.Sql.Clear;
         lQuery.sql.add('DELETE GCJUNKRT                                      ');
         lQuery.sql.add(' WHERE JUNK_NO = ''' + lb_JunkNo.Items[lb_JunkNo.itemIndex] + ''' ');
         lQuery.ExecSQL;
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
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   BitBtnNew1Click(nil);
   MessageDlg('처분요청이 취소되었습니다.!!', mtInformation, [mbOK], 0);

end;

procedure TGC7110SO.DS_DDataChange(Sender : TObject; Field : TField);
begin
   //사용부서가 처분요청한 관리번호
   Screen.Cursor := crHourGlass;
   with CDSet2 do
   begin
      SQL.Clear;
      SQL.Add(' SELECT 	                                                                    ');
      SQL.Add('        A.MGTNO            MGTNO,                                            ');
      SQL.Add('        1                  SEQNO,                                            ');
      SQL.Add('        MAX(A.ACCT_CD)          ACCT_CD,                                     ');
      SQL.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.MODEL_NM ELSE '' '' END)  MODEL_NM,   ');
      SQL.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.SZ       ELSE '' '' END)        SZ,   ');
      SQL.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.ACQ_DTE  ELSE '' '' END)  ACQ_DTE,    ');
      SQL.Add('        SUM(A.ACQ_PRC)          ACQ_PRC,                                     ');
      SQL.Add('        MAX(B.ASSET_OPER_DEPT)  ASSET_OPER_DEPT,                             ');
      SQL.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.DEAL_YN1 ELSE '' '' END)  DEAL_YN1,   ');
      SQL.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.DEAL_YN2 ELSE '' '' END)  DEAL_YN2,   ');
      SQL.Add('        SUM(C.PRE_DPRC_SUM)     PRE_DPRC_SUM,                                ');
      SQL.Add('        SUM(C.DPRC01)           DPRC01,                                      ');
      SQL.Add('        SUM(C.DPRC02)           DPRC02,                                      ');
      SQL.Add('        SUM(C.DPRC03)           DPRC03,                                      ');
      SQL.Add('        SUM(C.DPRC04)           DPRC04,                                      ');
      SQL.Add('        SUM(C.DPRC05)           DPRC05,                                      ');
      SQL.Add('        SUM(C.DPRC06)           DPRC06,                                      ');
      SQL.Add('        SUM(C.DPRC07)           DPRC07,                                      ');
      SQL.Add('        SUM(C.DPRC08)           DPRC08,                                      ');
      SQL.Add('        SUM(C.DPRC09)           DPRC09,                                      ');
      SQL.Add('        SUM(C.DPRC10)           DPRC10,                                      ');
      SQL.Add('        SUM(C.DPRC11)           DPRC11,                                      ');
      SQL.Add('        SUM(C.DPRC12)           DPRC12                                       ');
      SQL.Add(' 	                                                                          ');
      SQL.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C,                                  ');
      SQL.Add('        (SELECT                                                              ');
      SQL.Add('                 P.MGTNO    MGTNO                                            ');
      SQL.Add('            FROM GCFXASDT P, GCFXASTT Q                                      ');
      SQL.Add('           WHERE P.MGTNO = Q.MGTNO                                           ');
      SQL.Add('             AND P.DEAL_YN1 = ''Y''                                          ');
      SQL.Add('             AND P.DEAL_YN2 = ''N''                                          ');
      SQL.Add('             AND Q.ASSET_OPER_DEPT = ''' + ed_dept.Text + '''                ');
      SQL.Add('            GROUP BY P.MGTNO ) D                                             ');
      SQL.Add('   WHERE	 A.MGTNO = B.MGTNO                                                  ');
      SQL.Add('     AND  A.MGTNO *= C.MGTNO                                                 ');
      SQL.Add('     AND  A.SEQNO *= C.SEQNO                                                 ');
      SQL.Add('     AND  A.MGTNO = D.MGTNO                                                  ');
      SQL.Add('     AND  C.FIS_YR = ''' + st_fisyr.Text + '''                               ');
      SQL.Add('     GROUP BY A.MGTNO                                                        ');

      MEMO1.TEXT := SQL.Text;
      open;
   end;
   Screen.Cursor := crDefault;
end;

procedure TGC7110SO.CDSET2CalcFields(DataSet : TDataSet);
var
   i, a : integer;
   acqprc, bsum : double;
   arrValue : array[1..12] of Double;
   sPeriod : string;
begin
   with DataSet do
   begin
      a      := strtoint(st_fismn.Text);
      acqprc := FieldByName('ACQ_PRC').AsFloat;
      bsum   := FieldByName('PRE_DPRC_SUM').AsFloat;

      //월별 값 할당
      for i := 1 to 12 do
      begin
         sPeriod     := 'DPRC' + FormatFloat('00', i);
         arrValue[i] := FieldByName(sPeriod).AsFloat;
      end;

      //현재 월까지 값 누적
      for i := 1 to a do
      begin
         bsum := bsum + arrValue[i];
      end;

      FieldByName('ca_remain').value := acqprc - bsum;
   end;
end;

procedure TGC7110SO.BitBtnSve2Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if not (CDSet2.Active) then
      Exit;
   if CDSet2.State in [dsEdit, dsInsert] then
      CDSet2.Post;
   if CDSet2.RecordCount = 0 then
      Exit;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   try
      with CDSet2 do
      begin
         First;
         while not Eof do
         begin
            lQuery.Sql.Clear;
            lQuery.sql.add(' UPDATE GCFXASDT SET   ');
            lQuery.sql.add('   DEAL_YN1  = ''Y'',  ');
            lQuery.sql.add('   DEAL_YN2  = ''N'',  ');
            lQuery.sql.add('   DEAL_YN3  = ''N''   ');
            lQuery.sql.add(' WHERE MGTNO = ''' + FieldByName('MGTNO').AsString + '''');
            lQuery.sql.add('   AND SEQNO = ' + FieldByName('SEQNO').AsString + '');
            lQuery.ExecSQL;

            next;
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
   CDSet2.EnableControls;
   llRc := commit_work(lQuery);
   CDSET_D.Close;
   CDSET_D.Open;

   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('사용부서 처분요청이 승인되었습니다 !', mtInformation, [mbOK], 0);
end;

procedure TGC7110SO.BitBtnCal2Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if not (CDSet2.Active) then
      Exit;
   if CDSet2.State in [dsEdit, dsInsert] then
      CDSet2.Post;
   if CDSet2.RecordCount = 0 then
      Exit;

   if MessageDlg('처분요청전체를 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;
   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   try
      with CDSet2 do
      begin
         First;
         while not Eof do
         begin
            lQuery.Sql.Clear;
            lQuery.sql.add(' UPDATE GCFXASDT SET                 ');
            lQuery.sql.add('          DEAL_DTE       =   null,   ');
            lQuery.sql.add('          DEAL_MONY      =   0,      ');
            lQuery.sql.add('          DEAL_CTNT_CD   =   null,   ');
            lQuery.sql.add('          DEAL_YN1       =   ''N'',  ');
            lQuery.sql.add('          DEAL_YN2       =   ''N'',  ');
            lQuery.sql.add('          DEAL_YN3       =   ''N'',  ');
            lQuery.sql.add('          UPDT_DTE       =   ''' + FormatDateTime('yyyymmdd', Date) + ''', ');
            lQuery.sql.add('          UPDTPS         =   ''' + gUserId + '''                           ');
            lQuery.sql.add('    WHERE MGTNO = ''' + FieldByName('MGTNO').AsString + '''');
            lQuery.sql.add('      AND SEQNO = ' + FieldByName('SEQNO').AsString + '');
            lQuery.ExecSQL;

            next;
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
   CDSet2.EnableControls;
   llRc := commit_work(lQuery);
   CDSet2.Close;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('처분요청이 취소되었습니다.!!', mtInformation, [mbOK], 0);

end;

procedure TGC7110SO.CDSet9CalcFields(DataSet : TDataSet);
var
   a : integer;
   acqprc, bsum, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12 : double;
begin
   with DataSet do
   begin

      if (FieldByName('ACCT_CD').AsString = '1352') or (FieldByName('ACCT_CD').AsString = '1331') then
         FieldByName('ca_remain').Value := 0
      else
      begin
         a      := StrToInt(st_fismn.Text);
         acqprc := FieldByName('ACQ_PRC').AsFloat;
         bsum   := FieldByName('PRE_DPRC_SUM').AsFloat;
         a1  := FieldByName('DPRC01').AsFloat;
         a2  := FieldByName('DPRC02').AsFloat;
         a3  := FieldByName('DPRC03').AsFloat;
         a4  := FieldByName('DPRC04').AsFloat;
         a5  := FieldByName('DPRC05').AsFloat;
         a6  := FieldByName('DPRC06').AsFloat;
         a7  := FieldByName('DPRC07').AsFloat;
         a8  := FieldByName('DPRC08').AsFloat;
         a9  := FieldByName('DPRC09').AsFloat;
         a10 := FieldByName('DPRC10').AsFloat;
         a11 := FieldByName('DPRC11').AsFloat;
         a12 := FieldByName('DPRC12').AsFloat;

         case a of
            1  : FieldByName('ca_remain').Value := acqprc - (bsum + a1);
            2  : FieldByName('ca_remain').Value := acqprc - (bsum + a1 + a2);
            3  : FieldByName('ca_remain').Value := acqprc - (bsum + a1 + a2 + a3);
            4  : FieldByName('ca_remain').Value := acqprc - (bsum + a1 + a2 + a3 + a4);
            5  : FieldByName('ca_remain').Value := acqprc - (bsum + a1 + a2 + a3 + a4 + a5);
            6  : FieldByName('ca_remain').Value := acqprc - (bsum + a1 + a2 + a3 + a4 + a5 + a6);
            7  : FieldByName('ca_remain').Value := acqprc - (bsum + a1 + a2 + a3 + a4 + a5 + a6 + a7);
            8  : FieldByName('ca_remain').Value := acqprc - (bsum + a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8);
            9  : FieldByName('ca_remain').Value := acqprc - (bsum + a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9);
            10 : FieldByName('ca_remain').Value := acqprc - (bsum + a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10);
            11 : FieldByName('ca_remain').Value := acqprc - (bsum + a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10 + a11);
            12 : FieldByName('ca_remain').Value := acqprc - (bsum + a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10 + a11 + a12);
         end;
      end;
   end;
end;

procedure TGC7110SO.CDSET2BeforeDelete(DataSet : TDataSet);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if not (CDSet2.Active) then
      Exit;
   if CDSet2.State in [dsEdit, dsInsert] then
      CDSet2.Post;
   if CDSet2.RecordCount = 0 then
      Exit;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   try
      with CDSet2 do
      begin
         lQuery.Sql.Clear;
         lQuery.sql.add(' UPDATE GCFXASDT SET   ');
         lQuery.sql.add('    UPDATE GCFXASDT    ');
         lQuery.sql.add('       SET             ');
         lQuery.sql.add('          DEAL_DTE     = null, ');
         lQuery.sql.add('          DEAL_MONY    = 0,    ');
         lQuery.sql.add('          DEAL_CTNT_CD = null, ');
         lQuery.sql.add('          DEAL_YN1     = ''N'',');
         lQuery.sql.add('          DEAL_YN2     = ''N'',');
         lQuery.sql.add('          DEAL_YN3     = ''N'',');
         lQuery.sql.add('          UPDT_DTE     = ''' + FormatDateTime('yyyymmdd', Date) + ''', ');
         lQuery.sql.add('          UPDTPS       = ''' + gUserId + '''                           ');
         lQuery.sql.add('    WHERE MGTNO 	      = ''' + FieldByName('MGTNO').AsString + '''     ');
         lQuery.sql.add('      AND SEQNO        = ' + IntToStr(FieldByName('SEQNO').AsInteger));
         lQuery.ExecSQL;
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
   CDSet2.EnableControls;
   llRc := commit_work(lQuery);
   CDSet2.Close;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('처분요청이 취소되었습니다.!!', mtInformation, [mbOK], 0);

end;

procedure TGC7110SO.CDSet1BeforeDelete(DataSet : TDataSet);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if not (CDSet1.Active) then
      Exit;
   if CDSet1.State in [dsEdit, dsInsert] then
      CDSet1.Post;
   if CDSet1.RecordCount = 0 then
      Exit;
   if lb_JunkNo.itemIndex < 0 then
      Exit;

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;

   lQuery.Sql.Clear;
   lQuery.sql.add(' SELECT MGTNO,                             ');
   lQuery.sql.add('        ISNULL(DEAL_YN1,''N'') DEAL_YN1,   ');
   lQuery.sql.add('        ISNULL(DEAL_YN2,''N'') DEAL_YN2,   ');
   lQuery.sql.add('        ISNULL(DEAL_YN3,''N'') DEAL_YN3    ');
   lQuery.sql.add('   FROM GCFXASDT                           ');
   lQuery.sql.add('    WHERE MGTNO = ''' + CDSet1.FieldByName('MGTNO').AsString + '''');
   lQuery.sql.add('      AND SEQNO = ' + CDSet1.FieldByName('SEQNO').AsString + '    ');
   lQuery.Open;

   if CDSet1.RecordCount = 1 then

      if (lQuery.FieldByName('DEAL_YN2').AsString = 'Y') or (lQuery.FieldByName('DEAL_YN3').AsString = 'Y') then
      begin
         MessageDlg('관리부서에서 처분중이거나 처분된 자료입니다.', mtConfirmation, [mbOK], 0);
         lQuery.Destroy;
         Exit;
      end;

   if MessageDlg('처분요청을 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
   begin
      lQuery.Destroy;
      Exit;
   end;

   Screen.Cursor := crHourGlass;
   llRc := begin_work(lQuery);
   CDSet1.DisableControls;

   try
      with CDSet1 do
      begin
         lQuery.Sql.Clear;
         lQuery.sql.add('    UPDATE GCFXASDT             ');
         lQuery.sql.add('       SET                      ');
         lQuery.sql.add('          DEAL_DTE     = null,  ');
         lQuery.sql.add('          DEAL_MONY    = 0,     ');
         lQuery.sql.add('          DEAL_CTNT_CD = null,  ');
         lQuery.sql.add('          DEAL_YN1     = ''N'', ');
         lQuery.sql.add('          DEAL_YN2     = ''N'', ');
         lQuery.sql.add('          DEAL_YN3     = ''N'', ');
         lQuery.sql.add('          UPDT_DTE     = ''' + FormatDateTime('yyyymmdd', Date) + ''', ');
         lQuery.sql.add('          UPDTPS       = ''' + gUserId + ''',                          ');
         lQuery.sql.add('          JUNK_NO      = '' ''                                         ');
         lQuery.sql.add('    WHERE MGTNO 	      = ''' + FieldByName('MGTNO').AsString + '''     ');
         lQuery.sql.add('      AND SEQNO        = ' + IntToStr(FieldByName('SEQNO').AsInteger) + '');
         lQuery.ExecSQL;
         if CDSet1.RecordCount = 1 then
         begin
            lQuery.Sql.Clear;
            lQuery.sql.add('DELETE GCJUNKRT                                      ');
            lQuery.sql.add(' WHERE JUNK_NO = ''' + lb_JunkNo.Items[lb_JunkNo.itemIndex] + '''          ');
            lQuery.ExecSQL;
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
         Exit;
      end;
   end;
   CDSet1.EnableControls;
   llRc := commit_work(lQuery);
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('처분요청이 취소되었습니다.!!', mtInformation, [mbOK], 0);

   if CDSet1.RecordCount = 1 then
   begin
      lb_JunkNo.Clear;
      memReason.Clear;
   end;

end;

procedure TGC7110SO.FormShow(Sender : TObject);
begin
   st_fisyr.Text := Copy(FormatDateTime('YYYYMMDD', Date), 1, 4);
   st_fismn.Text := Copy(FormatDateTime('YYYYMMDD', Date), 5, 2);

   GC7DMS.pc_CDSetCU_pro;                         // 부서코드
   ed_dept.Text := gUserDept;

   Get_JunkNo(ed_dept.Text);
   DBLCBoxCU.KeyValue := ed_dept.Text;
   memReason.Clear;
   CDSet1.Active := True;
   blnSearch := True;

   Self.PageControl1.ActivePageIndex := 0;
   DBGrid1.SetFocus;

end;

procedure TGC7110SO.DBGrid1KeyDown(Sender : TObject; var Key : Word; Shift : TShiftState);
begin
   if Key = Vk_Return then
   begin
      SendMessage(DBGrid1.handle, WM_KEYDOWN, VK_TAB, 0);
   end;
end;

procedure TGC7110SO.N1Click(Sender : TObject);
var
   sText : string;
   i : Integer;
begin
   sText := Clipboard.AsText;
   while True do
   begin
      i := Pos(chr(10), sText);
      CDSet1.Edit;
      pc_Cdset9_select(Copy(sText, 1, i - 2), st_fisyr.Text);
      if CDSet9.RecordCount < 1 then
      begin
         MessageDlg('해당코드에 대한 자료가 없습니다.!!', mtInformation, [mbOK], 0);
         dbgrid1.Fields[0].Text := '';
         CDSET1.Cancel;
         Dbgrid1.SelectedIndex := 0;
         exit;
      end
      else
         if CDSet9.FieldByName('ASSET_OPER_DEPT').value <> ed_dept.Text then
      begin
         MessageDlg(DBLCBoxCU.Text + '의 자산이 아닙니다.!!', mtInformation, [mbOK], 0);
         dbgrid1.Fields[0].Text := '';
         CDSET1.Cancel;
         Dbgrid1.SelectedIndex := 0;
         Exit;
      end
      else
         if CDSet9.FieldByName('DEAL_DTE').Value <> '' then
      begin
         MessageDlg('처분된 자료입니다.!!', mtInformation, [mbOK], 0);
         DBGrid1.Fields[0].Text := '';

         CDSet1.Cancel;
         DBGrid1.SelectedIndex := 0;
         Exit;
      end
      else
         if (CDSet9.FieldByName('DEAL_YN1').Value = 'Y') then
      begin
         MessageDlg('처분요청이 된 자료입니다.!!', mtInformation, [mbOK], 0);
         DBGrid1.Fields[0].Text := '';
         CDSet1.Cancel;
         DBGrid1.SelectedIndex := 0;
         Exit;
      end;

      // 해당관리번호에 대한 정보를 세팅
      CDSet1.Edit;
      CDSet1.Append;
      with DBGrid1.Columns do
      begin
         Items[0].Field.Value := Copy(sText, 1, i - 2);
         CDSet1.FieldByName('SEQNO').value := CDSet9.FieldByName('SEQNO').Value;
         Items[1].Field.Value := CDSet9.FieldByName('MODEL_NM').Value;
         Items[2].Field.Value := CDSet9.FieldByName('SZ').Value;
         Items[3].Field.Value := CDSet9.FieldByName('ACQ_DTE').Value;
         Items[4].Field.Value := CDSet9.FieldByName('ACQ_PRC').Value;
         Items[5].Field.Value := CDSet9.FieldByName('ca_remain').Value;
         Items[6].Field.Value := CDSet9.FieldByName('ASSET_SENTA_DEPT').Value;
         Items[7].Field.Value := CDSet9.FieldByName('DEPT_NM').Value;
         CDSet1.FieldByName('deal_YN1').AsString := 'Y';
         CDSet1.FieldByName('deal_YN2').AsString := 'N';
         CDSet1.Post
      end;
      Delete(sText, 1, i);
      if sText = '' then
         Break;
   end;
end;

procedure TGC7110SO.DBGrid1EditButtonClick(Sender : TObject);
begin

   GCCommon.st_Gb := '2';
   sOperDept := ed_dept.TEXT;
   GC9004S1  := TGC9004S1.Create(Application);
   GC9004S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9004S1.sMgtNo) > 0 then
   begin
      CDSet1.Edit;
      CDSet1.FieldByName('MGTNO').AsString := GC9004S1.sMgtNo;
      GC9004S1.Free;
      DBGrid1.SelectedIndex := 7;
      DBGrid1.SetFocus;
      Exit;
   end;
   GC9004S1.Free;

end;

procedure TGC7110SO.ed_deptExit(Sender : TObject);
begin
   DBLCBoxCU.KeyValue := Ed_dept.Text;
end;

function TGC7110SO.Get_NextSeq(I_SLP_CLS : string; I_DEPT_CD : string; I_YR : string;
   I_SEQ : integer) : string;

var
   lQuery : TADOQuery;
   llRc   : Integer;
   lsNextSeq, lsStep : string;
begin
   Result := '0';
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   lQuery.LockType   := ltBatchOptimistic;
   lsNextSeq := '1';

   with lQuery do
   begin
      SQL.Clear;
      SQL.Add('SELECT ISNULL(MAX(SEQ),0)+1 NextSeq          ');
      SQL.Add('  FROM GESSSNMT                              ');
      SQL.Add(' WHERE SLP_CLS = ''' + I_SLP_CLS + '''       ');
      SQL.Add('   AND DEPT_CD = ''' + I_DEPT_CD + '''       ');
      SQL.Add('   AND YR      = ''' + I_YR + '''            ');
      Open;
      if lQuery.FieldByName('NextSeq').Value > 1 then
      begin
         lsNextSeq := FieldByName('NextSeq').Value;
         Close;

         SQL.Clear;
         SQL.Add('UPDATE GESSSNMT                               ');
         SQL.Add('   SET SEQ     = ' + lsNextSeq + '            ');
         SQL.Add(' WHERE SLP_CLS = RTRIM(''' + I_SLP_CLS + ''') ');
         SQL.Add('   AND DEPT_CD = RTRIM(''' + I_DEPT_CD + ''') ');
         SQL.Add('   AND YR      = RTRIM(''' + I_YR + ''')      ');
      end
      else
         if lQuery.FieldByName('NextSeq').Value = 1 then
      begin
         Close;
         SQL.Clear;
         SQL.Add('INSERT INTO GESSSNMT (SLP_CLS, DEPT_CD, YR, SEQ)  ');
         SQL.Add('VALUES (RTRIM(''' + I_SLP_CLS + ''')              ');
         SQL.Add('       ,RTRIM(''' + I_DEPT_CD + ''')              ');
         SQL.Add('       ,RTRIM(''' + I_YR + ''')                   ');
         SQL.Add('       , 1 )                                      ');
      end;

      lQuery.ExecSQL;
      Close;
      Result := lsNextSeq;
   end;
   lQuery.Destroy;
end;

procedure TGC7110SO.FormDestroy(Sender : TObject);
begin
   GC7110SO := nil;
end;

procedure TGC7110SO.Get_JunkNo(DeptCd : string);
begin
   lb_JunkNo.Clear;

   GC7DMS.CDSetJunkNo.Active := False;
   GC7DMS.CDSetJunkNo.Parameters.ParamByName('I_DEPT_CD').Value := DeptCd;
   GC7DMS.CDSetJunkNo.Active := True;

   with GC7DMS.CDSetJunkNo do
   begin
      if not (Active) then
         Open;
      First;
      while not EOF do
      begin
         lb_JunkNo.Items.Add(FieldbyName('JUNK_NO').AsString);
         Next;
      end;
   end;
end;

procedure TGC7110SO.Search_JunkNo(JunkNo : string);
var
   i : integer;
begin
   for i := 0 to (lb_JunkNo.Items.Count - 1) do
   begin
      if lb_JunkNo.Items.Strings[i] = JunkNo then
      begin
         lb_JunkNo.ItemIndex := i;
         break;
      end;
   end;
end;

procedure TGC7110SO.PageControl1Change(Sender : TObject);
begin
   case self.PageControl1.ActivePageIndex of
      0 :
         begin
            GC7DMS.CDSetJunkNo.Close;
            GC7DMS.CDSetJunkNo.Open;

            if lb_JunkNo.Count > 0 then
            begin
               lb_JunkNo.ItemIndex := 0;
               lb_JunkNoClick(lb_JunkNo);
            end;
         end;
      1 :
         begin
            Self.DealCompleteDataSearch;
         end;
   end;
end;

procedure TGC7110SO.lb_CompleteJunkNoClick(Sender : TObject);
begin
   if self.lb_CompleteJunkNo.ItemIndex < 0 then
      exit;

   Screen.Cursor := crHourGlass;
   try
      (*사용부서 처분요청 승인내역 및 운영부서 처분요청*)
      with ADOQuery1 do
      begin
         Close;
         SQL.Clear;
         SQL.Add('  SELECT ');
         SQL.Add('         A.MGTNO                               MGTNO,    ');
         SQL.Add('         1                                     SEQNO,    ');
         SQL.Add('         MAX(B.ACCT_CD)                        ACCT_CD,  ');
         SQL.Add('         MAX(CASE A.SEQNO WHEN 1 THEN A.MODEL_NM ELSE '' '' END) MODEL_NM, ');
         SQL.Add('         MAX(CASE A.SEQNO WHEN 1 THEN A.SZ       ELSE '' '' END)       SZ, ');
         SQL.Add('         MAX(CASE A.SEQNO WHEN 1 THEN A.UNT      ELSE '' '' END)      UNT, ');
         SQL.Add('         ''1''                                   QTY,                      ');
         SQL.Add('         MAX(CASE A.SEQNO WHEN 1 THEN A.ACQ_DTE ELSE '' ''END) ACQ_DTE,    ');
         SQL.Add('         SUM(A.ACQ_PRC)                        ACQ_PRC,         ');
         SQL.Add('         MAX(B.ASSET_OPER_DEPT)                ASSET_OPER_DEPT, ');
         SQL.Add('         MAX(B.ASSET_SENTA_DEPT)               ASSET_SENTA_DEPT,');
         SQL.Add('         MAX(D.DEPT_NM)                        DEPT_NM,         ');
         SQL.Add('         MAX(CASE A.SEQNO WHEN 1 THEN A.DEAL_YN1 ELSE '' '' END) DEAL_YN1, ');
         SQL.Add('         MAX(CASE A.SEQNO WHEN 1 THEN A.DEAL_YN2 ELSE '' '' END) DEAL_YN2, ');
         SQL.Add('         SUM(A.DEAL_MONY)                      DEAL_MONY,    ');
         SQL.Add('         SUM(C.PRE_DPRC_SUM)                   PRE_DPRC_SUM, ');
         SQL.Add('         SUM(C.DPRC01)                         DPRC01, ');
         SQL.Add('         SUM(C.DPRC02)                         DPRC02, ');
         SQL.Add('         SUM(C.DPRC03)                         DPRC03, ');
         SQL.Add('         SUM(C.DPRC04)                         DPRC04, ');
         SQL.Add('         SUM(C.DPRC05)                         DPRC05, ');
         SQL.Add('         SUM(C.DPRC06)                         DPRC06, ');
         SQL.Add('         SUM(C.DPRC07)                         DPRC07, ');
         SQL.Add('         SUM(C.DPRC08)                         DPRC08, ');
         SQL.Add('         SUM(C.DPRC09)                         DPRC09, ');
         SQL.Add('         SUM(C.DPRC10)                         DPRC10, ');
         SQL.Add('         SUM(C.DPRC11)                         DPRC11, ');
         SQL.Add('         SUM(C.DPRC12)                         DPRC12, ');
         SQL.Add('         0                                     REMAIN, ');
         SQL.Add('         0                                     SSUM,   ');
         SQL.Add('         0                                     BENEFIT,');
         SQL.Add('         MAX(E.JUNK_NO) AS JUNK_NO,                    ');
         SQL.Add('         MAX(R.REASON) AS REASON                       ');
         SQL.Add('    FROM GCFXASDT A, GCJUNKRT R, GCFXASTT B,  GCFADYDT C, CCDEPART D, ');
         SQL.Add('         (SELECT P.MGTNO AS MGTNO, P.JUNK_NO AS JUNK_NO               ');
         SQL.Add('            FROM GCFXASDT P, GCFXASTT Q                               ');
         SQL.Add('           WHERE P.MGTNO = Q.MGTNO                                    ');
         SQL.Add('             AND Q.ASSET_OPER_DEPT = ''' + Trim(ed_dept.Text) + ''' ');
         SQL.Add('             AND P.JUNK_NO         = ''' + self.lb_CompleteJunkNo.Items[self.lb_CompleteJunkNo.itemIndex] + ''' ');
         SQL.Add('        GROUP BY P.MGTNO) E              ');
         SQL.Add('   WHERE A.MGTNO             = B.MGTNO   ');
         SQL.Add('     AND A.MGTNO            *= C.MGTNO   ');
         SQL.Add('     AND A.SEQNO            *= C.SEQNO   ');
         SQL.Add('     AND A.MGTNO             = E.MGTNO   ');
         SQL.Add('     AND A.JUNK_NO          *= R.JUNK_NO ');
         SQL.Add('     AND B.ASSET_SENTA_DEPT *= D.DEPT_CD ');
         SQL.Add('     AND C.FIS_YR         = ''' + Trim(st_fisyr.Text) + ''' ');
         SQL.Add('     AND A.DEAL_YN1       = ''Y'' ');
         SQL.Add('     AND A.DEAL_YN2       = ''N'' ');
         SQL.Add('   GROUP BY A.MGTNO ');

         if memo1.Visible then
            memo1.Lines.Add(SQL.Text);
         Open;
      end;

   finally
      Screen.Cursor := crDefault;
   end;

   DBGrid2.SelectedIndex := 0;

end;

procedure TGC7110SO.lb_JunkNoClick(Sender : TObject);
begin
   blnSearch := True;
   BitBtnSel1Click(Sender);
end;

procedure TGC7110SO.FormActivate(Sender : TObject);
begin
   GC7DMS.pc_CDSetCU_pro2(gUserDept);
end;

procedure TGC7110SO.CDSet1NewRecord(DataSet : TDataSet);
var
   lQuery : TADOQuery;
begin

   if SameText(Trim(DataSet.FieldByName('JUNK_NO').AsString), EmptyStr) then
      Exit;

   lQuery := TADOQuery.Create(Application);
   try
      lQuery.Connection := GC7DMS.ADOConnection1;
      lQuery.LockType := ltBatchOptimistic;

      with lQuery do
      begin
         SQL.Clear;
         SQL.Add(' SELECT JUNK_NO                      ');
         SQL.Add('   FROM GCFXASTT A, GCFXASDT B       ');
         SQL.Add('  WHERE A.ASSET_OPER_DEPT = ' + QuotedStr(ed_dept.Text) + ' ');
         SQL.Add('    AND A.MGTNO = B.MGTNO            ');
         SQL.Add('    AND B.JUNK_NO = ' + QuotedStr(DataSet.FieldByName('JUNK_NO').AsString) + '  ');
         SQL.Add('    AND B.DEAL_YN1 = ''Y''           ');
         SQL.Add('    AND B.DEAL_YN3 = ''Y''           ');

         Open;

         if not isEmpty then
         begin
            MessageDlgTimer('이미 승인된 자료입니다.'        + #13 +
                            '폐기요청을 수정할 수 없습니다.' + #13 +
                            '신규등록을 이용하십시오.  ');

            DataSet.Close;
            Get_JunkNo(ed_dept.Text);
            Abort;
         end;
         Close;
      end;

   finally
      lQuery.Close;
      lQuery.Destroy;
   end;

end;

end.
