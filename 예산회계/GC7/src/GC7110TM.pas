unit GC7110TM;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics,
   Controls, Forms   , Dialogs , myDialogs, Grids   ,
   DBGrids , StdCtrls, Buttons , ExtCtrls , ComCtrls,
   DBGridEH, Mask    , Variants, DBCtrls  , Db      ,
   Clipbrd , Menus   , ADODB;

type
   TGC7110SM = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Label3 : TLabel;
      Label4 : TLabel;
      DS9 : TDataSource;
      ed_dept : TEdit;
      DBLCBoxCUFA : TDBLookupComboBox;
      BitBtnPri : TBitBtn;
      DS_D : TDataSource;
      PageControl1 : TPageControl;
      TabSheet1 : TTabSheet;
      TabSheet2 : TTabSheet;
      BitBtnSel : TBitBtn;
      DS2 : TDataSource;
      DBGrid2 : TDBGrid;
      DBGrid1 : TDBGrid;
      DBGrid3 : TDBGrid;
      BitBtnEnd : TBitBtn;
      DS1 : TDataSource;
      med_mdte : TMaskEdit;
      DTP1 : TDateTimePicker;
      TabSheet3 : TTabSheet;
      DS3 : TDataSource;
      DBGrid4 : TDBGrid;
      BitBtn1 : TBitBtn;
      PopupMenu1 : TPopupMenu;
      N1 : TMenuItem;
      CDSET_CTNT : TADOQuery;
      CDSET2 : TADOQuery;
      CDSET2ca_remain : TFloatField;
      CDSET2lu_ctnt : TStringField;
      CDSET2MGTNO : TStringField;
      CDSET2SEQNO : TIntegerField;
      CDSET2ACCT_CD : TStringField;
      CDSET2MODEL_NM : TStringField;
      CDSET2SZ : TStringField;
      CDSET2UNT : TStringField;
      CDSET2ACQ_DTE : TStringField;
      CDSET2ACQ_PRC : TFloatField;
      CDSET2DEAL_RQ_DTE : TStringField;
      CDSET2DEAL_YN1 : TStringField;
      CDSET2DEAL_YN2 : TStringField;
      CDSET2DEAL_YN3 : TStringField;
      CDSET2DEAL_DTE : TStringField;
      CDSET2DEAL_MONY : TFloatField;
      CDSET2DEAL_CTNT_CD : TStringField;
      CDSET2REMAINDER : TFloatField;
      CDSET2ASSET_OPER_DEPT : TStringField;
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
      CDSET2_1 : TADOQuery;
      CDSET3 : TADOQuery;
      CDSET3MGTNO : TStringField;
      CDSET3SEQNO : TIntegerField;
      CDSET3MODEL_NM : TStringField;
      CDSET3SZ : TStringField;
      CDSET3ACQ_DTE : TStringField;
      CDSET3ACQ_PRC : TFloatField;
      CDSET3ACCT_CD : TStringField;
      CDSET3ASSET_USE_DEPT : TStringField;
      CDSET3ASSET_OPER_DEPT : TStringField;
      CDSET3DEAL_YN1 : TStringField;
      CDSET3DEAL_YN2 : TStringField;
      CDSET3DEAL_YN3 : TStringField;
      CDSET3DEAL_DTE : TStringField;
      CDSET3DEAL_CTNT_CD : TStringField;
      CDSET3PRE_DPRC_SUM : TFloatField;
      CDSET3DPRC01 : TFloatField;
      CDSET3DPRC02 : TFloatField;
      CDSET3DPRC03 : TFloatField;
      CDSET3DPRC04 : TFloatField;
      CDSET3DPRC05 : TFloatField;
      CDSET3DPRC06 : TFloatField;
      CDSET3DPRC07 : TFloatField;
      CDSET3DPRC08 : TFloatField;
      CDSET3DPRC09 : TFloatField;
      CDSET3DPRC10 : TFloatField;
      CDSET3DPRC11 : TFloatField;
      CDSET3DPRC12 : TFloatField;
      CDSET3lu_ctnt : TStringField;
      CDSET3ca_remain : TFloatField;
      CDSET3lu_deptnm : TStringField;
      CDSET3UNT : TStringField;
      CDSET3QTY : TStringField;
      CDSET3REMAIN : TFloatField;
      CDSET3SSUM : TFloatField;
      CDSET3BENEFIT : TFloatField;
      CDSET3DEAL_MONY : TFloatField;
      CDSet9 : TADOQuery;
      CDSet9ca_remain : TFloatField;
      CDSet9MGTNO : TStringField;
      CDSet9SEQNO : TIntegerField;
      CDSet9MODEL_NM : TStringField;
      CDSet9SZ : TStringField;
      CDSet9ACQ_DTE : TStringField;
      CDSet9ACQ_PRC : TFloatField;
      CDSet9ACCT_CD : TStringField;
      CDSet9ASSET_USE_DEPT : TStringField;
      CDSet9ASSET_OPER_DEPT : TStringField;
      CDSet9DEAL_YN1 : TStringField;
      CDSet9DEAL_YN2 : TStringField;
      CDSet9DEAL_YN3 : TStringField;
      CDSet9DEAL_DTE : TStringField;
      CDSet9DEAL_CTNT_CD : TStringField;
      CDSet9PRE_DPRC_SUM : TFloatField;
      CDSet9DPRC01 : TFloatField;
      CDSet9DPRC02 : TFloatField;
      CDSet9DPRC03 : TFloatField;
      CDSet9DPRC04 : TFloatField;
      CDSet9DPRC05 : TFloatField;
      CDSet9DPRC06 : TFloatField;
      CDSet9DPRC07 : TFloatField;
      CDSet9DPRC08 : TFloatField;
      CDSet9DPRC09 : TFloatField;
      CDSet9DPRC10 : TFloatField;
      CDSet9DPRC11 : TFloatField;
      CDSet9DPRC12 : TFloatField;
      CDSet9DEAL_MONY : TFloatField;
      CDSET1 : TADOQuery;
      CDSET_D : TADOQuery;
      CDSET2ENDUYR : TIntegerField;
      CDSET3ENDUYR : TIntegerField;
      CDSet9ENDUYR : TIntegerField;
      CDSET_DASSET_OPER_DEPT : TStringField;
      CDSET_DDEPT_NM : TStringField;
      CDSET1MGTNO : TStringField;
      CDSET1SEQNO : TIntegerField;
      CDSET1ACCT_CD : TStringField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1UNT : TStringField;
      CDSET1QTY : TStringField;
      CDSET1ACQ_DTE : TStringField;
      CDSET1ACQ_PRC : TBCDField;
      CDSET1ASSET_OPER_DEPT : TStringField;
      CDSET1ASSET_USE_DEPT : TStringField;
      CDSET1ENDUYR : TIntegerField;
      CDSET1DEPT_NM : TStringField;
      CDSET1DEAL_YN1 : TStringField;
      CDSET1DEAL_YN2 : TStringField;
      CDSET1DEAL_YN3 : TStringField;
      CDSET1DEAL_DTE : TStringField;
      CDSET1DEAL_MONY : TBCDField;
      CDSET1DEAL_CTNT_CD : TStringField;
      CDSET1PRE_DPRC_SUM : TBCDField;
      CDSET1DPRC01 : TBCDField;
      CDSET1DPRC02 : TBCDField;
      CDSET1DPRC03 : TBCDField;
      CDSET1DPRC04 : TBCDField;
      CDSET1DPRC05 : TBCDField;
      CDSET1DPRC06 : TBCDField;
      CDSET1DPRC07 : TBCDField;
      CDSET1DPRC08 : TBCDField;
      CDSET1DPRC09 : TBCDField;
      CDSET1DPRC10 : TBCDField;
      CDSET1DPRC11 : TBCDField;
      CDSET1DPRC12 : TBCDField;
      CDSET1REMAIN : TBCDField;
      CDSET1SSUM : TBCDField;
      CDSET1BENEFIT : TBCDField;
      CDSET1ca_remain : TFloatField;
      CDSET1lu_ctnt : TStringField;
      CDSET1lu_deptnm : TStringField;
      Label7 : TLabel;
      st_fisyr : TEdit;
      UpDown2 : TUpDown;
      Panel3 : TPanel;
      DBNavigator1 : TDBNavigator;
      BitBtnPSve2 : TBitBtn;
      BitBtnSve2 : TBitBtn;
      BitBtnCal2 : TBitBtn;
      Panel4 : TPanel;
      BitBtnSve3 : TBitBtn;
      BitBtnCal3 : TBitBtn;
      DBNavigator3 : TDBNavigator;
      Panel5 : TPanel;
      Label1 : TLabel;
      Label2 : TLabel;
      Label5 : TLabel;
      rg1 : TRadioGroup;
      dtp_f : TDateTimePicker;
      dtp_t : TDateTimePicker;
      Panel6 : TPanel;
      BitBtnNew : TBitBtn;
      BitBtnSav1 : TBitBtn;
      BitbtnCal1 : TBitBtn;
      BitBtnPSve1 : TBitBtn;
      DBNavigator2 : TDBNavigator;
      bbtnDateSelector : TBitBtn;

      procedure BitBtnEndClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure BitBtnSav1Click(Sender : TObject);
      procedure BitBtnPriClick(Sender : TObject);
      procedure Edit2KeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure DBGrid1DrawColumnCell(Sender : TObject; const Rect : TRect;
         DataCol : Integer; Column : TColumn; State : TGridDrawState);
      procedure EnterKeyPress(Sender : TObject; var Key : Char);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtnNewClick(Sender : TObject);
      procedure DS_DDataChange(Sender : TObject; Field : TField);
      procedure BitBtnSelClick(Sender : TObject);
      procedure PageControl1Change(Sender : TObject);
      procedure DBGrid1ColExit(Sender : TObject);
      procedure BitbtnCal1Click(Sender : TObject);
      procedure CDSet9CalcFields(DataSet : TDataSet);
      procedure CDSET2CalcFields(DataSet : TDataSet);
      procedure BitBtnPSve2Click(Sender : TObject);
      procedure BitBtnPSve1Click(Sender : TObject);
      procedure BitBtnSve2Click(Sender : TObject);
      procedure BitBtnCal2Click(Sender : TObject);
      procedure DBGrid3ColExit(Sender : TObject);
      procedure DBGrid3KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure BitBtnCal3Click(Sender : TObject);
      procedure BitBtnSve3Click(Sender : TObject);
      procedure CDSET2BeforeDelete(DataSet : TDataSet);
      procedure CDSET1BeforeDelete(DataSet : TDataSet);
      procedure CDSET3BeforeDelete(DataSet : TDataSet);
      procedure BitBtn1Click(Sender : TObject);
      procedure DBGrid4KeyPress(Sender : TObject; var Key : Char);
      procedure DBGrid4ColExit(Sender : TObject);
      procedure CDSET3CalcFields(DataSet : TDataSet);
      procedure N1Click(Sender : TObject);
      procedure DBGrid3EditButtonClick(Sender : TObject);
      procedure CDSET1BeforePost(DataSet : TDataSet);
      procedure CDSET1AfterScroll(DataSet : TDataSet);
      procedure CDSET2AfterInsert(DataSet : TDataSet);
      procedure CDSET3AfterInsert(DataSet : TDataSet);
      procedure ed_deptExit(Sender : TObject);
      procedure CDSET1MoveChk(DataSet : TDataSet);
      procedure FormDestroy(Sender : TObject);
      procedure DTP1Change(Sender : TObject);
      procedure med_mdteChange(Sender : TObject);
      procedure FormCreate(Sender : TObject);
      procedure DBGrid4TitleClick(Column : TColumn);
      procedure DBGrid1TitleClick(Column : TColumn);
      procedure DBGrid3TitleClick(Column : TColumn);
      procedure CDSET2DEAL_CTNT_CDChange(Sender : TField);
      procedure CDSET3DEAL_CTNT_CDChange(Sender : TField);
      procedure bbtnDateSelectorClick(Sender : TObject);
      procedure CDSET1DEAL_CTNT_CDChange(Sender : TField);
   private
      CHK : string;
      procedure no_record;
      procedure multiline_settext;
      function Hip_Del(wk_str : string) : string;

      function IsEndYR(sStDte, sEdDte:String; iEndYr: Integer): Boolean;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7110SM : TGC7110SM;

implementation

uses GC7DMT , GCCommon, mUtils  , GWFuncs, DateUtils ,
     GC7000T, GC7110TR, GC9004T1 ;
{$R *.DFM}
//------------------------------------------------------------------------------

procedure TGC7110SM.FormShow(Sender : TObject);
begin
   // 관리부서 설정
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue   := gUserDept;
   ed_dept.Text := gUserDept;

   // 페기구분 설정
   GC7DMS.pc_CDSet_pro('113', CDSet_CTNT);

   // 부서코드설정
   GC7DMS.pc_CDSetCU_pro;

   dtp_f.Date := Date;
   dtp_t.Date := Date;
   dtp1.Date := Date;
   // 회계년도설정
   GC7DMS.pc_CDSET_FIS_pro;
   sFIS_YR := GC7DMS.CDSET_FIS.FieldByName('FIS_YR').Value;

   st_fisyr.Clear;
   st_fisyr.Text := sFIS_YR;

   PageControl1.ActivePageIndex := 1;
   BitBtnSelClick(nil);
end;

procedure TGC7110SM.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7110SM.no_record;
begin
   DBGrid3.Fields[0].Text := '';
   CDSet1.Close;
   DBGrid3.SelectedIndex  := 0;
end;

procedure TGC7110SM.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7110SM.BitBtnSav1Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if not (CDSET1.Active) then
      Exit;
   if CDSet1.State in [dsEdit, dsInsert] then
      CDSet1.Post;
   if CDSET1.RecordCount = 0 then
      Exit;

   CDSet1.First;
   while not CDSet1.Eof do
   begin
      if Hip_Del(Trim(CDSet1.FieldByName('DEAL_DTE').Value)) = '' then
      begin
         MessageDlg(CDSet1.FieldByName('MGTNO').Value + '처분등록에는 반드시 처분일자가 등록되어야만 합니다.!!', mtInformation, [mbOK], 0);
         exit;
      end;
      CDSet1.Next;
   end;
   // 처분예정 저장루틴
   try
      with CDSet1 do
      begin
         First;
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := GC7DMS.ADOConnection1;
         llRc := begin_work(lQuery);
         while not CDSet1.Eof do
         begin
            lQuery.Sql.Clear;

            if Hip_Del(Trim(CDSet1.FieldByName('DEAL_DTE').Value)) <> '' then
            begin                                 //처분일자가 등록된 사항만 확정
               lQuery.sql.add('   UPDATE GCFXASDT SET  ');
               lQuery.sql.add('          DEAL_DTE      = ''' + FieldByName('DEAL_DTE').AsString + ''',');

               if FieldByName('SEQNO').AsFloat = 1 then
               begin
                  if Length(FieldByName('DEAL_MONY').AsString) = 0 then
                     lQuery.sql.add('          DEAL_MONY     = 0 ,')
                  else
                     lQuery.sql.add('          DEAL_MONY     = ' + FieldByName('DEAL_MONY').AsString + ',')
               end
               else
                  lQuery.sql.add('          DEAL_MONY     = 0 ,');

               lQuery.sql.add('          DEAL_CTNT_CD  = ''' + FieldByName('DEAL_CTNT_CD').AsString + ''',');
               lQuery.sql.add('          DEAL_YN3  = ''Y'', ');
               lQuery.sql.add('          UPDT_DTE  = CONVERT(VARCHAR(08), GETDATE(), 112), ');
               lQuery.sql.add('          UPDTPS    = NULL  ');
               lQuery.sql.add('    WHERE MGTNO = ''' + FieldByName('MGTNO').AsString + '''');
               lQuery.sql.add('      AND SEQNO = ' + FieldByName('SEQNO').AsString);
               lQuery.ExecSQL;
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
         Exit;
      end;
   end;
   CDSet1.EnableControls;
   llRc := commit_work(lQuery);
   CDSet1.Close;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('처분 되었습니다.!!', mtInformation, [mbOK], 0);

end;

procedure TGC7110SM.BitBtnPriClick(Sender : TObject);
begin
   CreateChildForm(TForm(GC7110SR), TGC7110SR);
   GC7110SR.ed_mgtdept.Text      := ed_dept.Text;
   GC7110SR.st_mgtdeptnm.Caption := DBLCBoxCUFA.Text;
end;

procedure TGC7110SM.Edit2KeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      ed_dept.Text := GC7DMS.CDSetCUFA.FieldByName('COST_UNT').Value;
      DBLCBoxCUFA.KeyValue := ed_dept.Text;
   end;
end;

procedure TGC7110SM.DBLCBoxCUFAClick(Sender : TObject);
begin
   ed_dept.Text := DBLCBoxCUFA.KeyValue;
   BitBtnSelClick(nil);
end;

procedure TGC7110SM.DBGrid1DrawColumnCell(Sender : TObject;
   const Rect : TRect; DataCol : Integer; Column : TColumn;
   State : TGridDrawState);
begin
   if Column.ReadOnly then
      Column.Color := $00E8E8E8
   else
      Column.Color := clWhite;
end;

procedure TGC7110SM.EnterKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
      begin
         ed_deptExit(Sender);
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;

   if Key = #13 then
   begin
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7110SM.BitBtnNewClick(Sender : TObject);
begin
   CDSet1.Close;
end;

procedure TGC7110SM.DS_DDataChange(Sender : TObject; Field : TField);
begin
   Screen.Cursor := crHourGlass;
   CDSet2.DisableControls;
   CDSet2.Active := False;
   with CDSet2 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT 	A.MGTNO	                      MGTNO,           ');
      Sql.Add('  	1	                                  SEQNO,           ');
      Sql.Add('  	MAX(B.ACCT_CD)                      ACCT_CD,         ');
      Sql.Add('  	MAX(CASE A.SEQNO WHEN 1 THEN  A.MODEL_NM ELSE '' '' END)     MODEL_NM,    ');
      Sql.Add('  	MAX(CASE A.SEQNO WHEN 1 THEN  A.SZ       ELSE '' '' END)     SZ,          ');
      Sql.Add('  	MAX(CASE A.SEQNO WHEN 1 THEN  A.UNT      ELSE '' '' END)     UNT,         ');
      Sql.Add('  	MAX(CASE A.SEQNO WHEN 1 THEN  A.ACQ_DTE  ELSE '' '' END)     ACQ_DTE,     ');
      Sql.Add('  	SUM(A.ACQ_PRC)                            ACQ_PRC,                        ');
      Sql.Add('  	MAX(CASE A.SEQNO WHEN 1 THEN  A.DEAL_RQ_DTE ELSE '' '' END)  DEAL_RQ_DTE, ');
      Sql.Add('  	MAX(CASE A.SEQNO WHEN 1 THEN  A.DEAL_YN1    ELSE '' '' END)     DEAL_YN1, ');
      Sql.Add('  	MAX(CASE A.SEQNO WHEN 1 THEN  A.DEAL_YN2    ELSE '' '' END)     DEAL_YN2, ');
      Sql.Add('  	MAX(CASE A.SEQNO WHEN 1 THEN  A.DEAL_YN3    ELSE '' '' END)     DEAL_YN3, ');
      Sql.Add('  	MAX(CASE A.SEQNO WHEN 1 THEN  A.DEAL_DTE    ELSE '' '' END)     DEAL_DTE, ');
      Sql.Add('  	SUM(A.DEAL_MONY)                          DEAL_MONY,                      ');
      Sql.Add('  	MAX(CASE A.SEQNO WHEN 1  THEN A.DEAL_CTNT_CD ELSE '' '' END) DEAL_CTNT_CD,');
      Sql.Add('  	SUM(A.REMAINDER)                          REMAINDER,	     ');
      Sql.Add('  	MAX(B.ASSET_OPER_DEPT)                    ASSET_OPER_DEPT, ');
      Sql.Add(' 	MAX(B.ENDUYR)                             ENDUYR,          ');
      Sql.Add(' 	SUM(C.PRE_DPRC_SUM)                       PRE_DPRC_SUM,    ');
      Sql.Add(' 	SUM(C.DPRC01)                             DPRC01,          ');
      Sql.Add(' 	SUM(C.DPRC02)                             DPRC02,          ');
      Sql.Add(' 	SUM(C.DPRC03)                             DPRC03,          ');
      Sql.Add(' 	SUM(C.DPRC04)                             DPRC04,          ');
      Sql.Add(' 	SUM(C.DPRC05)                             DPRC05,          ');
      Sql.Add(' 	SUM(C.DPRC06)                             DPRC06,          ');
      Sql.Add(' 	SUM(C.DPRC07)                             DPRC07,          ');
      Sql.Add(' 	SUM(C.DPRC08)                             DPRC08,          ');
      Sql.Add(' 	SUM(C.DPRC09)                             DPRC09,          ');
      Sql.Add(' 	SUM(C.DPRC10)                             DPRC10,          ');
      Sql.Add(' 	SUM(C.DPRC11)                             DPRC11,          ');
      Sql.Add(' 	SUM(C.DPRC12)                             DPRC12           ');
      Sql.Add('    FROM GCFXASDT A, GCFXASTT B, GCFADYDT C,                  ');
      Sql.Add('         (SELECT P.MGTNO    MGTNO                             ');
      Sql.Add('            FROM GCFXASDT P, GCFXASTT Q                       ');
      Sql.Add('           WHERE P.MGTNO = Q.MGTNO                            ');
      Sql.Add('             AND P.DEAL_YN1 = ''Y''                           ');
      Sql.Add('             AND P.DEAL_YN2 = ''N''                           ');
      Sql.Add('             AND P.DEAL_YN3 <> ''Y''                          ');
      Sql.Add(' 	    AND Q.ASSET_OPER_DEPT = ''' + cdset_d.fieldbyname('ASSET_OPER_DEPT').asstring + ''' ');
      Sql.Add(' 	    AND Q.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = ''' + VarToStr(DBLCBoxCUFA.KeyValue) + ''') ');
      Sql.Add('          GROUP BY P.MGTNO ) D  ');
      Sql.Add('   WHERE	 A.MGTNO = B.MGTNO     ');
      Sql.Add('     AND  A.MGTNO = C.MGTNO     ');
      Sql.Add('     AND  A.SEQNO = C.SEQNO     ');
      Sql.Add('     AND  A.MGTNO = D.MGTNO     ');
      Sql.Add('     AND  C.FIS_YR = ''' + Trim(st_fisyr.Text) + '''  ');
      Sql.Add('  GROUP BY A.MGTNO           ');
      Sql.Add('  ORDER BY A.MGTNO           ');
      SQLWriter(CDSet2);

      Open;
   end;
   try
      CDSet2.Active := True;
      med_mdte.Text := '';

      //DBGrid1ColExit 이벤트를 디비그리드가 완전히 셋팅전에 발생하여 발생하는 오류방지.
      self.DBGrid1.OnColExit := nil;

      while not CDSet2.Eof do
      begin
         CDSet2.edit;
         CDSet2.fieldbyname('DEAL_CTNT_CD').AsString := '1';
         if med_mdte.Text <> '    -  -  ' then
            CDSet2.FieldByName('DEAL_DTE').value := Copy(med_mdte.Text, 1, 4) + Copy(med_mdte.Text, 6, 2) + Copy(med_mdte.Text, 9, 2);
         CDSet2.Next;
      end;
   finally
      // 디비그리드 OnColExit이벤트 다시 지정.
      self.DBGrid1.OnColExit := self.DBGrid1ColExit;

      CDSet2.EnableControls;
      Screen.Cursor := crDefault;
   end;
   DBGrid2.SetFocus;
end;

procedure TGC7110SM.BitBtnSelClick(Sender : TObject);
begin
   if ed_dept.Text = '' then
   begin
      MessageDlg('관리부서를 입력하세요', mtInformation, [mbOK], 0);
      exit;
   end;

   if Pagecontrol1.ActivePage = TabSheet1 then
   begin
      Screen.Cursor := crHourGlass;
      CDSet1.DisableControls;
      with CDSet1 do
      begin
         Sql.Clear;
         Sql.Add(' SELECT A.MGTNO            MGTNO,              ');
         Sql.Add('        A.SEQNO            SEQNO,              ');
         Sql.Add('        A.ACCT_CD          ACCT_CD,            ');
         Sql.Add('        A.MODEL_NM         MODEL_NM,	         ');
         Sql.Add('        ISNULL(A.SZ,  '' '')  SZ,	             ');
         Sql.Add('        ISNULL(A.UNT, '' '')  UNT,             ');
         Sql.Add('        ''1''              QTY,                ');
         Sql.Add('        A.ACQ_DTE          ACQ_DTE,	           ');
         Sql.Add('        A.ACQ_PRC          ACQ_PRC,            ');
         Sql.Add('        B.ASSET_OPER_DEPT  ASSET_OPER_DEPT,    ');
         Sql.Add('        B.ASSET_OPER_DEPT   ASSET_USE_DEPT,    ');
         Sql.Add('        B.ENDUYR           ENDUYR,             ');
         Sql.Add('        D.DEPT_NM          DEPT_NM,            ');
         Sql.Add('        ISNULL(A.DEAL_YN1, '' '')   DEAL_YN1,  ');
         Sql.Add('        ISNULL(A.DEAL_YN2, '' '')   DEAL_YN2,  ');
         Sql.Add('        ISNULL(A.DEAL_YN3, '' '')   DEAL_YN3,  ');
         Sql.Add('        ISNULL(A.DEAL_DTE, '' '')   DEAL_DTE,  ');
         Sql.Add('        ISNULL(A.DEAL_MONY, 0.0)    DEAL_MONY, ');
         Sql.Add('        ''1''              DEAL_CTNT_CD,       ');
         Sql.Add('        C.PRE_DPRC_SUM     PRE_DPRC_SUM,       ');
         Sql.Add('        C.DPRC01           DPRC01,             ');
         Sql.Add('        C.DPRC02           DPRC02,             ');
         Sql.Add('        C.DPRC03           DPRC03,             ');
         Sql.Add('        C.DPRC04           DPRC04,             ');
         Sql.Add('        C.DPRC05           DPRC05,             ');
         Sql.Add('        C.DPRC06           DPRC06,             ');
         Sql.Add('        C.DPRC07           DPRC07,             ');
         Sql.Add('        C.DPRC08           DPRC08,             ');
         Sql.Add('        C.DPRC09           DPRC09,             ');
         Sql.Add('        C.DPRC10           DPRC10,             ');
         Sql.Add('        C.DPRC11           DPRC11,             ');
         Sql.Add('        C.DPRC12           DPRC12,             ');
         Sql.Add('        0.0                REMAIN,             ');
         Sql.Add('        0.0                SSUM,               ');
         Sql.Add('        0.0                BENEFIT             ');
         Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C, CCDEPART D ');
         Sql.Add('  WHERE A.MGTNO = B.MGTNO                              ');
         Sql.Add('    AND A.MGTNO *= C.MGTNO                             ');
         Sql.Add('    AND A.SEQNO *= C.SEQNO                             ');
         Sql.Add('    AND B.ASSET_USE_DEPT *= D.DEPT_CD                  ');
         Sql.Add('    AND A.DEAL_YN2 = ''Y''                     ');
         Sql.Add('    AND A.DEAL_YN3 = ''N''                     ');
         Sql.Add('    AND C.FIS_YR   = ''' + st_fisyr.Text + ''' ');
         Sql.Add('    AND A.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT  WHERE COST_UNT = ''' + VarToStr(DBLCBoxCUFA.KeyValue) + ''') ');
         Sql.Add('    ORDER BY  A.MGTNO, C.SEQNO');
         SQLWriter(CDSet1);

         Open;
      end;
      Screen.Cursor := crDefault;
      CDSet1.Active := True;
      if med_mdte.Text <> '    -  -  ' then
      begin
         if CDSet1.RecordCount <> 0 then
         begin
            CDSet1.First;
            while not CDSet1.Eof do
            begin
               CDSet1.Edit;
               CDSet1.FieldByName('DEAL_DTE').Value := copy(med_mdte.Text, 1, 4) + copy(med_mdte.Text, 6, 2) +
                  copy(med_mdte.Text, 9, 2);
               CDSet1.Next;
            end;
            CDSet1.First;
         end
         else
            CDSet1.Insert;
      end;

      CDSet1.EnableControls;

   end
   else
      if Pagecontrol1.ActivePage = TabSheet2 then
   begin
      Screen.Cursor := crHourGlass;
      CDSet_D.DisableControls;
      with CDSet_D do
      begin
         Sql.Clear;
         Sql.Add(' SELECT  DISTINCT B.ASSET_OPER_DEPT ASSET_OPER_DEPT,  C.DEPT_NM DEPT_NM  ');
         Sql.Add('   FROM GCFXASDT A, GCFXASTT B, CCDEPART C ');
         Sql.Add(' WHERE B.ASSET_OPER_DEPT *=  C.DEPT_CD     ');
         Sql.Add('   AND A.MGTNO            =  B.MGTNO       ');
         Sql.Add('   AND A.DEAL_YN1         =  ''Y'' ');
         Sql.Add('   AND A.DEAL_YN2         =  ''N'' ');
         Sql.Add('   AND A.DEAL_YN3         =  ''N'' ');
         Sql.Add('   AND A.ACCT_CD          IN (SELECT ACCT_CD FROM GCFXMGDT  WHERE COST_UNT = ''' + VarToStr(DBLCBoxCUFA.KeyValue) + ''') ');
         SQLWriter(CDSet_D);

         Open;
      end;
      try

      finally
         CDSet_D.EnableControls;
         Screen.Cursor := crDefault;
      end;
   end
   else
      if Pagecontrol1.ActivePage = TabSheet3 then
   begin
      Screen.Cursor := crHourGlass;
      with CDSet3 do
      begin
         Close;
         Sql.Clear;
         Sql.Add(' SELECT   ');
         Sql.Add('        A.MGTNO            MGTNO,               ');
         Sql.Add('        A.SEQNO            SEQNO,               ');
         Sql.Add('        A.MODEL_NM         MODEL_NM,            ');
         Sql.Add('        A.SZ               SZ,                  ');
         Sql.Add('        A.UNT              UNT,                 ');
         Sql.Add('        ''1''              QTY,                 ');
         Sql.Add('        A.ACQ_DTE          ACQ_DTE,             ');
         Sql.Add('        A.ACQ_PRC          ACQ_PRC,             ');
         Sql.Add('        A.ACCT_CD          ACCT_CD,             ');
         Sql.Add('        B.ASSET_USE_DEPT   ASSET_USE_DEPT,      ');
         Sql.Add('        B.ASSET_OPER_DEPT  ASSET_OPER_DEPT,     ');
         Sql.Add('        B.ENDUYR           ENDUYR,              ');
         Sql.Add('        A.DEAL_YN1         DEAL_YN1,            ');
         Sql.Add('        A.DEAL_YN2         DEAL_YN2,            ');
         Sql.Add('        A.DEAL_YN3         DEAL_YN3,            ');
         Sql.Add('        A.DEAL_DTE         DEAL_DTE,            ');
         Sql.Add('        A.DEAL_MONY        DEAL_MONY,           ');
         Sql.Add('        A.DEAL_CTNT_CD     DEAL_CTNT_CD,        ');
         Sql.Add('        C.PRE_DPRC_SUM     PRE_DPRC_SUM,        ');
         Sql.Add('        C.DPRC01           DPRC01,              ');
         Sql.Add('        C.DPRC02           DPRC02,              ');
         Sql.Add('        C.DPRC03           DPRC03,              ');
         Sql.Add('        C.DPRC04           DPRC04,              ');
         Sql.Add('        C.DPRC05           DPRC05,              ');
         Sql.Add('        C.DPRC06           DPRC06,              ');
         Sql.Add('        C.DPRC07           DPRC07,              ');
         Sql.Add('        C.DPRC08           DPRC08,              ');
         Sql.Add('        C.DPRC09           DPRC09,              ');
         Sql.Add('        C.DPRC10           DPRC10,              ');
         Sql.Add('        C.DPRC11           DPRC11,              ');
         Sql.Add('        C.DPRC12           DPRC12,              ');
         Sql.Add('        0.0                REMAIN,              ');
         Sql.Add('        0.0                SSUM,                ');
         Sql.Add('        0.0                BENEFIT              ');
         Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C      ');
         Sql.Add('  WHERE  A.MGTNO = B.MGTNO                      ');
         Sql.Add('    AND  A.MGTNO   *= C.MGTNO                   ');
         Sql.Add('    AND  A.SEQNO   *= C.SEQNO                   ');
         Sql.Add('    AND  A.DEAL_DTE  BETWEEN ''' + formatdatetime('yyyymmdd', dtp_f.Date) + ''' AND ''' + formatdatetime('yyyymmdd', dtp_t.Date) + '''');
         Sql.Add('    AND  C.FIS_YR   = ''' + st_fisyr.Text + ''' ');
         Sql.Add('    AND  A.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT  WHERE COST_UNT = ''' + VarToStr(DBLCBoxCUFA.KeyValue) + ''') ');
         case rg1.ItemIndex of
            0 :
               begin
                  Sql.Add(' ORDER BY A.DEAL_DTE, A.MGTNO ');
               end;
            1 :
               begin
                  Sql.Add(' ORDER BY A.MGTNO ');
               end;
            2 :
               begin
                  Sql.Add(' ORDER BY B.ASSET_OPER_DEPT,A.MGTNO ');
               end;
            3 :
               begin
                  Sql.Add(' ORDER BY A.MODEL_NM, A.SZ');
               end;
         end;
         SQLWriter(CDSet3);
         Open;
      end;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC7110SM.PageControl1Change(Sender : TObject);
begin
   if Pagecontrol1.ActivePage = TabSheet1 then
   begin
      Label3.Visible   := True;
      med_mdte.Visible := True;
      BitBtn1.Visible  := False;
      DTP1.Visible     := True;
      BitBtnPri.Visible:= True;
      BitBtnSelClick(nil);
   end
   else
      if Pagecontrol1.ActivePage = TabSheet2 then
   begin
      Label3.Visible    := True;
      med_mdte.Visible  := True;
      BitBtn1.Visible   := False;
      DTP1.Visible      := True;
      BitBtnPri.Visible := False;
      BitBtnSelClick(nil);
   end
   else
      if Pagecontrol1.ActivePage = TabSheet3 then
   begin
      Label3.Visible   := False;
      med_mdte.Visible := False;
      BitBtn1.Visible  := False;
      DTP1.Visible     := False;
      BitBtnPri.Visible:= True;
   end;
end;

procedure TGC7110SM.DBGrid1ColExit(Sender : TObject);
begin
   case DBGrid1.SelectedIndex of
      7 :                                         // 처분일자
         begin
            if CDSet2.FieldByName('deal_dte').AsString = '' then
               exit;

            if DateFail(CDSet2.FieldByName('deal_dte').AsString) then
            begin
               CDSet2.Edit;
               CDSet2.FieldByName('deal_dte').AsString := '';
            end;

            CDSet2.Edit;

            // 처분금액에 잔존가액을 넣어준다.
            // 폐기인경우는 금액을 처분금액을 '0'으로 넣어준다.
            if (SameText(Trim(CDSET2.FieldByName('DEAL_CTNT_CD').AsString), '1')  or
                SameText(Trim(CDSET2.FieldByName('DEAL_CTNT_CD').AsString), '4')) and
                IsEndYR(Trim(CDSET2.FieldByName('ACQ_DTE').AsString),
                        Trim(CDSET2.FieldByName('DEAL_DTE').AsString),
                        CDSET2.FieldByName('ENDUYR').AsInteger) then
               dbgrid1.Fields[9].Value := '0'
            else
               dbgrid1.Fields[9].Value := dbgrid1.Fields[5].Value;
         end;
      8 :                                         // 처분일자
         begin

            CDSet2.Edit;

            // 처분금액에 잔존가액을 넣어준다.
            // 폐기인경우는 금액을 처분금액을 '0'으로 넣어준다.
            if (SameText(Trim(CDSET2.FieldByName('DEAL_CTNT_CD').AsString), '1')  or
                SameText(Trim(CDSET2.FieldByName('DEAL_CTNT_CD').AsString), '4')) and
                IsEndYR(Trim(CDSET2.FieldByName('ACQ_DTE').AsString),
                        Trim(CDSET2.FieldByName('DEAL_DTE').AsString),
                        CDSET2.FieldByName('ENDUYR').AsInteger) then
               dbgrid1.Fields[9].Value := '0'
            else
               dbgrid1.Fields[9].Value := dbgrid1.Fields[5].Value;
         end;
   end;
end;

//------------------------------------------------------------------------------

procedure TGC7110SM.BitbtnCal1Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if not (CDSET1.Active) then
      Exit;
   if CDSet1.State in [dsEdit, dsInsert] then
      CDSet1.Post;
   if CDSET1.RecordCount = 0 then
      Exit;

   if MessageDlg('처분예정등록 전체를 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;

   try
      with CDSet1 do
      begin
         First;
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := GC7DMS.ADOConnection1;
         llRc := begin_work(lQuery);
         while not CDSet1.Eof do
         begin
            lQuery.Sql.Clear;
            lQuery.sql.add(' UPDATE GCFXASDT SET          ');
            lQuery.sql.add('        DEAL_DTE     = NULL,  ');
            lQuery.sql.add('        DEAL_MONY    = 0,     ');
            lQuery.sql.add('        DEAL_CTNT_CD = NULL,  ');
            lQuery.sql.add('        DEAL_YN2     = ''N'', ');
            lQuery.sql.add('        DEAL_YN3     = ''N'', ');
            lQuery.sql.add('        UPDT_DTE  = CONVERT(VARCHAR(08), GETDATE(), 112), ');
            lQuery.sql.add('        UPDTPS    = ''' + gUserId + '''                   ');
            lQuery.sql.add('  WHERE MGTNO = ''' + FieldByName('MGTNO').AsString + ''' ');
            lQuery.sql.add('    AND SEQNO = ' + FieldByName('SEQNO').AsString);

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
   CDSet1.Close;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('처분요청이 취소되었습니다.!!', mtInformation, [mbOK], 0);
end;

procedure TGC7110SM.CDSet9CalcFields(DataSet : TDataSet);
var
   i, a : integer;
   acqprc, bsum : double;
   arrValue : array[1..12] of Double;
   sPeriod : string;
begin
   with DataSet do
   begin
      if (not varisnull(FieldByName('DEAL_DTE').value))
          and (Trim(FieldByName('DEAL_DTE').value) <> '')
          and (DateFail(FieldByName('DEAL_DTE').value) = False) then
      begin
         a      := StrToInt(Copy(FieldByName('DEAL_DTE').value, 5, 2));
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
end;

procedure TGC7110SM.CDSET2CalcFields(DataSet : TDataSet);
var
   i, a : integer;
   acqprc, bsum : double;
   arrValue : array[1..12] of Double;
   sPeriod  : string;

begin
   with DataSet do
   begin
      if (not varisnull(FieldByName('DEAL_DTE').value))
          and (Trim(FieldByName('DEAL_DTE').value) <> '')
          and (DateFail(FieldByName('DEAL_DTE').value) = False) then
      begin
         a := StrToInt(Copy(FieldByName('DEAL_DTE').value, 5, 2));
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
end;

procedure TGC7110SM.BitBtnPSve2Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   // 처분예정등록  yn2 : N -> Y,   YN3 :'' ->  N
   // 처분일자가 ''이어야 함 (조건체크) DEAL_DTE
   // 저장과 동시에 그리드에서 없어짐, 불용처분등록화면으로 넘어감
   if not (CDSET2.Active) then
      Exit;
   if CDSet2.State in [dsEdit, dsInsert] then
      CDSet2.Post;
   if CDSET2.RecordCount = 0 then
      Exit;

   CDSet2.First;
   while not CDSet2.Eof do
   begin
      if Trim(CDSet2.FieldByName('DEAL_DTE').Value) <> '' then
      begin
         MessageDlg(CDSet2.FieldByName('MGTNO').Value + '처분예정등록에는 처분일자가 등록되면 안됩니다.!!', mtInformation, [mbOK], 0);
         exit;
      end;
      CDSet2.Next;
   end;
   try
      with CDSet2 do
      begin
         First;
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := GC7DMS.ADOConnection1;
         llRc := begin_work(lQuery);
         while not CDSet2.Eof do
         begin
            lQuery.Sql.Clear;
            with CDSet2_1 do
            begin
               Close;
               Sql.Clear;
               Sql.Add(' SELECT MGTNO,   ');
               Sql.Add('        SEQNO    ');
               Sql.Add('  FROM GCFXASDT  ');
               Sql.Add(' WHERE MGTNO = :I_MGTNO');
               Sql.Add(' AND DEAL_DTE IS NULL  ');
               Parameters.ParamByName('I_MGTNO').Value := CDSet2.FieldByName('MGTNO').value;
               Open;
            end;
            CDSet2_1.Active := True;
            while not CDSet2_1.Eof do
            begin
               lQuery.Sql.Clear;
               lQuery.sql.add('   UPDATE GCFXASDT SET          ');
               lQuery.sql.add('          DEAL_YN2      = ''Y'',');
               lQuery.sql.add('          DEAL_YN3      = ''N'',');

               if Length(FieldByName('DEAL_MONY').AsString) = 0 then
                  lQuery.sql.add('          DEAL_MONY     = 0 ,')
               else
                  lQuery.sql.add('          DEAL_MONY     = ' + FieldByName('DEAL_MONY').AsString + ',');

               lQuery.sql.add('          UPDT_DTE      = CONVERT(VARCHAR(08), GETDATE(), 112),');
               lQuery.sql.add('          UPDTPS        = ''' + gUserId + '''');
               lQuery.sql.add('    WHERE MGTNO = ''' + CDSet2_1.FieldByName('MGTNO').AsString + '''');
               lQuery.sql.add('      AND SEQNO = ' + CDSet2_1.FieldByName('SEQNO').AsString);
               lQuery.ExecSQL;
               Next;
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
   MessageDlg('처분예정을 등록하였습니다.!!', mtInformation, [mbOK], 0);
end;

procedure TGC7110SM.BitBtnPSve1Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;

begin
   if not (CDSET1.Active) then
      Exit;
   if CDSet1.State in [dsEdit, dsInsert] then
      CDSet1.Post;
   if CDSET1.RecordCount = 0 then
      Exit;

   CDSet1.First;
   while not CDSet1.Eof do
   begin
      if Hip_Del(Trim(CDSet1.FieldByName('DEAL_DTE').Value)) <> '' then
      begin
         MessageDlg(CDSet1.FieldByName('MGTNO').Value + '처분예정등록에는 처분일자가 등록되면 안됩니다.!!', mtInformation, [mbOK], 0);
         exit;
      end;

      CDSet1.Next;
   end;
   // 처분예정 저장루틴
   try
      with CDSet1 do
      begin
         First;
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := GC7DMS.ADOConnection1;
         llRc := begin_work(lQuery);
         CDSet1.DisableControls;

         while not CDSet1.Eof do
         begin
            lQuery.Sql.Clear;
            lQuery.sql.add(' UPDATE GCFXASDT SET  ');
            lQuery.sql.add('        DEAL_DTE      = ''' + FieldByName('DEAL_DTE').AsString + ''',');

            if Length(FieldByName('DEAL_MONY').AsString) = 0 then
               lQuery.sql.add('          DEAL_MONY     = 0 ,')
            else
               lQuery.sql.add('          DEAL_MONY     = ' + FieldByName('DEAL_MONY').AsString + ',');

            lQuery.sql.add('       DEAL_CTNT_CD  = ''' + FieldByName('DEAL_CTNT_CD').AsString + ''',');
            lQuery.sql.add('       DEAL_YN2  = ''Y'', ');
            lQuery.sql.add('       DEAL_YN3  = ''N''  ');
            lQuery.sql.add(' WHERE MGTNO = ''' + FieldByName('MGTNO').AsString + '''');
            lQuery.sql.add('   AND SEQNO = ' + FieldByName('SEQNO').AsString);

            lQuery.ExecSQL;
            Next;
         end;
      end;
   except
      on E : Exception do
      begin
         SQLWriter(lQuery);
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
   CDSet1.Close;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('처분예정이 등록되었습니다.!!', mtInformation, [mbOK], 0);

end;

procedure TGC7110SM.BitBtnSve2Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc   : Integer;
begin
   //처분등록 YN1, YN2, YN3 => ''
   //처분일자 반드시 필수
   if not (CDSET2.Active) then
      Exit;
   if CDSet2.State in [dsEdit, dsInsert] then
      CDSet2.Post;
   if CDSET2.RecordCount = 0 then
      Exit;

   CDSet2.First;
   while not CDSet2.Eof do
   begin
      if Trim(CDSet2.FieldByName('DEAL_DTE').AsString) = '' then
      begin
         MessageDlg(CDSet2.FieldByName('MGTNO').Value + ' 처분등록에는 반드시 처분일자가 등록되어야만 합니다.!!', mtInformation, [mbOK], 0);
         Exit;
      end;
      CDSet2.Next;
   end;
   try
      with CDSet2 do
      begin
         First;
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := GC7DMS.ADOConnection1;
         llRc := begin_work(lQuery);
         CDSet2.DisableControls;
         while not CDSet2.Eof do
         begin
            lQuery.Sql.Clear;
            CDSet2_1.Sql.Clear;
            CDSet2_1.Sql.Add(' SELECT MGTNO, ');
            CDSet2_1.Sql.Add('        SEQNO  ');
            CDSet2_1.Sql.Add('  FROM GCFXASDT  ');
            CDSet2_1.Sql.Add(' WHERE MGTNO = ''' + CDSet2.FieldByName('MGTNO').value + '''');
            CDSet2_1.Sql.Add(' AND ((DEAL_DTE IS NULL) OR (DEAL_DTE = '' ''))  ');
            CDSet2_1.Open;
            CDSet2_1.First;
            while not CDSet2_1.Eof do
            begin
               lQuery.Sql.Clear;
               lQuery.sql.add('   UPDATE GCFXASDT SET  ');
               lQuery.sql.add('          DEAL_DTE      = ''' + FieldByName('DEAL_DTE').AsString + ''',');
               lQuery.sql.add('          DEAL_CTNT_CD  = ''' + FieldByName('DEAL_CTNT_CD').AsString + ''',');

               if CDSet2_1.FieldByName('SEQNO').AsFloat = 1 then
               begin
                  if Length(FieldByName('DEAL_MONY').AsString) = 0 then
                     lQuery.sql.add('          DEAL_MONY     = 0 ,')
                  else
                     lQuery.sql.add('          DEAL_MONY     = ' + FieldByName('DEAL_MONY').AsString + ',')
               end
               else
                  lQuery.sql.add('          DEAL_MONY     = 0 ,');

               lQuery.sql.add('          DEAL_YN3      = ''Y'',');
               lQuery.sql.add('          UPDT_DTE      = CONVERT(VARCHAR(08), GETDATE(), 112),');
               lQuery.sql.add('          UPDTPS        = ''' + gUserId + '''');
               lQuery.sql.add('    WHERE MGTNO = ''' + CDSet2_1.FieldByName('MGTNO').AsString + '''');
               lQuery.sql.add('      AND SEQNO = ' + CDSet2_1.FieldByName('SEQNO').AsString);
               lQuery.ExecSQL;

               CDSet2_1.Next;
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
   MessageDlg('처분되었습니다.!!', mtInformation, [mbOK], 0);
end;

procedure TGC7110SM.BitBtnCal2Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   // 처분요청취소예정등록  yn2 : N -> Y,   YN3 :'' ->  N
   {DEAL_DTE,DEAL_MONY, DEAL_CTNT_CD, DEAL_YN1, DEAL_YN2, DEAL_YN3}
   // 저장과 동시에 그리드에서 없어짐
   if not (CDSET2.Active) then
      Exit;
   if CDSet2.State in [dsEdit, dsInsert] then
      CDSet2.Post;
   if CDSet2.RecordCount = 0 then
      Exit;

   if MessageDlg('사용부서 처분요청전체를  취소하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   try
      with CDSet2 do
      begin
         First;
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := GC7DMS.ADOConnection1;
         llRc := begin_work(lQuery);
         while not CDSet2.Eof do
         begin
            lQuery.Sql.Clear;
            lQuery.sql.add('UPDATE GCFXASDT SET          ');
            lQuery.sql.add('       DEAL_DTE      = NULL, ');
            lQuery.sql.add('       DEAL_CTNT_CD  = NULL, ');
            lQuery.sql.add('       DEAL_MONY     = 0,    ');
            lQuery.sql.add('       DEAL_YN1      = ''N'',');
            lQuery.sql.add('       DEAL_YN2      = ''N'',');
            lQuery.sql.add('       DEAL_YN3      = ''N'',');
            lQuery.sql.add('       UPDT_DTE      = CONVERT(VARCHAR(08), GETDATE(), 112),');
            lQuery.sql.add('       UPDTPS        = ''' + gUserId + '''                  ');
            lQuery.sql.add(' WHERE MGTNO = ''' + FieldByName('MGTNO').AsString + '''    ');
            lQuery.sql.add('   AND SEQNO = ' + FieldByName('SEQNO').AsString);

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
   MessageDlg('처분요청이 취소되었습니다.', mtInformation, [mbOK], 0);

end;

procedure TGC7110SM.DBGrid3ColExit(Sender : TObject);
begin
   case DBGrid3.SelectedIndex of
      9 :
         begin
            if CDSet1.FieldByName('deal_dte').AsString = '' then
               Exit;
            if DateFail(CDSet1.FieldByName('deal_dte').AsString) = True then
            begin
               CDSet1.Edit;
               CDSet1.FieldByName('deal_dte').AsString := '';
               Exit;
            end;
            if st_fisyr.Text <> Copy(CDSet1.FieldByName('deal_dte').AsString, 1, 4) then
            begin
               MessageDlg('회계년도와 처분년도가 같아야합니다.!!', mtInformation, [mbOK], 0);
               CDSet1.Edit;
               CDSet1.FieldByName('deal_dte').AsString := '';
               Exit;
            end;

            CDSet1.Edit;

            // 처분금액에 잔존가액을 넣어준다.
            // 폐기인경우는 금액을 처분금액을 '0'으로 넣어준다.
            if (SameText(Trim(CDSet1.FieldByName('DEAL_CTNT_CD').AsString), '1') or
                SameText(Trim(CDSet1.FieldByName('DEAL_CTNT_CD').AsString), '4')) and
                IsEndYR(Trim(CDSet1.FieldByName('ACQ_DTE').AsString),
                        Trim(CDSet1.FieldByName('DEAL_DTE').AsString),
                        CDSet1.FieldByName('ENDUYR').AsInteger) then
               dbgrid3.Fields[11].Value := '0'
            else
               dbgrid3.Fields[11].Value := dbgrid3.Fields[7].Value;
         end;

      10 :
         begin

            CDSet1.Edit;

            // 처분금액에 잔존가액을 넣어준다.
            // 폐기인경우는 금액을 처분금액을 '0'으로 넣어준다.
            if (SameText(Trim(CDSet1.FieldByName('DEAL_CTNT_CD').AsString), '1') or
                SameText(Trim(CDSet1.FieldByName('DEAL_CTNT_CD').AsString), '4')) and
                IsEndYR(Trim(CDSet1.FieldByName('ACQ_DTE').AsString),
                        Trim(CDSet1.FieldByName('DEAL_DTE').AsString),
                        CDSet1.FieldByName('ENDUYR').AsInteger) then
               dbgrid3.Fields[11].Value := '0'
            else
               dbgrid3.Fields[11].Value := dbgrid3.Fields[7].Value;
         end;
   end;

   if trim(dbgrid3.Fields[0].Text) = '' then
      exit;

   case DBGrid3.SelectedIndex of
      0 :
         begin
            CDSet1.Edit;
            with CDSet9 do
            begin
               Sql.Clear;
               Sql.Add(' SELECT                                      ');
               Sql.Add('        A.MGTNO            MGTNO,            ');
               Sql.Add('        A.SEQNO            SEQNO,            ');
               Sql.Add('        A.MODEL_NM         MODEL_NM,         ');
               Sql.Add('        A.SZ               SZ,               ');
               Sql.Add('        A.ACQ_DTE          ACQ_DTE,          ');
               Sql.Add('        A.ACQ_PRC          ACQ_PRC,          ');
               Sql.Add('        A.ACCT_CD          ACCT_CD,          ');
               Sql.Add('        B.ASSET_USE_DEPT   ASSET_USE_DEPT,   ');
               Sql.Add('        B.ASSET_OPER_DEPT  ASSET_OPER_DEPT,  ');
               Sql.Add('        B.ENDUYR           ENDUYR,           ');
               Sql.Add('        A.DEAL_YN1         DEAL_YN1,         ');
               Sql.Add('        A.DEAL_YN2         DEAL_YN2,         ');
               Sql.Add('        A.DEAL_YN3         DEAL_YN3,         ');
               Sql.Add('        ISNULL(A.DEAL_DTE, '' '')  DEAL_DTE, ');
               Sql.Add('        A.DEAL_MONY        DEAL_MONY,        ');
               Sql.Add('        A.DEAL_CTNT_CD     DEAL_CTNT_CD,     ');
               Sql.Add('        C.PRE_DPRC_SUM     PRE_DPRC_SUM,     ');
               Sql.Add('        C.DPRC01           DPRC01,           ');
               Sql.Add('        C.DPRC02           DPRC02,           ');
               Sql.Add('        C.DPRC03           DPRC03,           ');
               Sql.Add('        C.DPRC04           DPRC04,           ');
               Sql.Add('        C.DPRC05           DPRC05,           ');
               Sql.Add('        C.DPRC06           DPRC06,           ');
               Sql.Add('        C.DPRC07           DPRC07,           ');
               Sql.Add('        C.DPRC08           DPRC08,           ');
               Sql.Add('        C.DPRC09           DPRC09,           ');
               Sql.Add('        C.DPRC10           DPRC10,           ');
               Sql.Add('        C.DPRC11           DPRC11,           ');
               Sql.Add('        C.DPRC12           DPRC12            ');
               Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C   ');
               Sql.Add('  WHERE A.MGTNO = B.MGTNO                    ');
               Sql.Add('    AND  A.MGTNO *= C.MGTNO                  ');
               Sql.Add('    AND  A.SEQNO *= C.SEQNO                  ');
               Sql.Add('    AND  A.MGTNO = ''' + trim(dbgrid3.Fields[0].Text) + ''' ');
               Sql.Add('    AND  C.FIS_YR = ''' + st_fisyr.Text + '''                ');
               Sql.Add('    AND  A.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = ''' + VarToStr(DBLCBoxCUFA.KeyValue) + ''') ');
               Sql.Add('    ORDER BY A.MGTNO, A.SEQNO  ');

               SQLWriter(CDSet9);

               Open;
            end;

            if CDSet9.RecordCount < 1 then
            begin
               MessageDlg('해당코드에 대한 자료가 없습니다.!!', mtInformation, [mbOK], 0);
               DBGrid3.Fields[0].Text := '';
               CDSet1.Cancel;
               DBGrid3.SelectedIndex := 0;
               Exit;
            end
            else
               if CDSet9.RecordCount = 1 then
            begin
               if Trim(CDSet9.FieldByName('DEAL_DTE').Value) <> '' then
               begin
                  MessageDlg('처분된 자료입니다.!!', mtInformation, [mbOK], 0);
                  DBGrid3.Fields[0].Text := '';
                  CDSet1.Cancel;
                  DBGrid3.SelectedIndex := 0;
                  Exit;
               end
               else
                  if (CDSet9.FieldByName('DEAL_YN1').value = 'Y') or (CDSet9.FieldByName('DEAL_YN2').value = 'Y') then
               begin
                  MessageDlg('처분요청이 된 자료입니다.!!', mtInformation, [mbOK], 0);
                  DBGrid3.Fields[0].Text := '';
                  CDSet1.Cancel;
                  DBGrid3.SelectedIndex := 0;
                  Exit;
               end;
               // 해당관리번호에 대한 정보를 세팅
               with DBGrid3.Columns do
               begin
                  CDSet1.FieldByName('DEAL_CTNT_CD').value := '1';
                  Items[1].Field.Value := CDSet9.FieldByName('SEQNO').Value;
                  Items[2].Field.Value := CDSet9.FieldByName('MODEL_NM').Value;
                  Items[3].Field.Value := CDSet9.FieldByName('SZ').Value;
                  CDSet1.FieldByName('ASSET_OPER_DEPT').value := CDSet9.FieldByName('ASSET_OPER_DEPT').Value;
                  Items[5].Field.Value := CDSet9.FieldByName('ACQ_DTE').Value;
                  Items[6].Field.Value := CDSet9.FieldByName('ACQ_PRC').Value;
                  Items[7].Field.Value := CDSet9.FieldByName('ca_remain').Value;
                  Items[8].Field.Value := CDSet9.FieldByName('ENDUYR').Value;

                  Items[11].Field.Value := CDSet9.FieldByName('DEAL_MONY').Value;
                  //-----
                  CDSet1.FieldByName('PRE_DPRC_SUM').Value := CDSet9.FieldByName('PRE_DPRC_SUM').Value;
                  CDSet1.FieldByName('DPRC01').Value := CDSet9.FieldByName('DPRC01').Value;
                  CDSet1.FieldByName('DPRC02').Value := CDSet9.FieldByName('DPRC02').Value;
                  CDSet1.FieldByName('DPRC03').Value := CDSet9.FieldByName('DPRC03').Value;
                  CDSet1.FieldByName('DPRC04').Value := CDSet9.FieldByName('DPRC04').Value;
                  CDSet1.FieldByName('DPRC05').Value := CDSet9.FieldByName('DPRC05').Value;
                  CDSet1.FieldByName('DPRC06').Value := CDSet9.FieldByName('DPRC06').Value;
                  CDSet1.FieldByName('DPRC07').Value := CDSet9.FieldByName('DPRC07').Value;
                  CDSet1.FieldByName('DPRC08').Value := CDSet9.FieldByName('DPRC08').Value;
                  CDSet1.FieldByName('DPRC09').Value := CDSet9.FieldByName('DPRC09').Value;
                  CDSet1.FieldByName('DPRC10').Value := CDSet9.FieldByName('DPRC10').Value;
                  CDSet1.FieldByName('DPRC11').Value := CDSet9.FieldByName('DPRC11').Value;
                  CDSet1.FieldByName('DPRC12').Value := CDSet9.FieldByName('DPRC12').Value;
                  //-----

                  CDSet1.FieldByName('deal_YN1').AsString := 'N';
                  CDSet1.FieldByName('deal_YN2').AsString := 'Y';
                  CDSet1.FieldByName('deal_YN3').AsString := 'N';
                  if med_mdte.Text <> '    -  -  ' then
                     Items[9].Field.Value := copy(med_mdte.Text, 1, 4) + copy(med_mdte.Text, 6, 2) + copy(med_mdte.Text, 9, 2)
                  else
                     Items[9].Field.Value := '';
               end;
            end
            else
               if CDSet9.RecordCount > 1 then
            begin
               CHK := '1';
               multiline_settext;
            end;
         end;
   end;
end;

procedure TGC7110SM.multiline_settext;
var
   i : integer;
   cflag : string;
begin
   for i := 1 to CDSet9.recordcount do
   begin
      cflag := 'Y';
      if Trim(CDSet9.FieldByName('DEAL_DTE').AsString) <> '' then
      begin
         MessageDlg('<' + CDSet9.FieldByName('mgtno').value + '> ' + inttostr(CDSet9.FieldByName('seqno').value) + '처분된 자료입니다.!!', mtInformation, [mbOK], 0);
         cflag := 'N';
         if i = CDSet9.recordcount then
         begin
            DBGrid3.Fields[0].Text := '';
            CDSet1.Close;
            DBGrid3.SelectedIndex := 0;
         end;
      end

      else
         if (CDSet9.FieldByName('DEAL_YN1').value = 'Y') or (CDSet9.FieldByName('DEAL_YN2').value = 'Y') then
      begin
         MessageDlg('<' + CDSet9.FieldByName('mgtno').value + '> ' + inttostr(CDSet9.FieldByName('seqno').value) + '처분요청이 된 자료입니다.!!', mtInformation, [mbOK], 0);
         cflag := 'N';
         if i = CDSet9.recordcount then
         begin
            dbgrid3.Fields[0].Text := '';
            CDSet1.Close;
            Dbgrid3.SelectedIndex := 0;
         end;
      end;

      // 해당관리번호에 대한 정보를 세팅
      if cflag = 'Y' then
      begin
         CDSet1.Edit;
         with dbgrid3.Columns do
         begin
            if CHK = '1' then
            begin
               if CDSet9.FieldByName('SEQNO').value <> 1 then
                  CDSet1.Append;
            end
            else
            begin
               CDSet1.Append;
            end;

            CDSet1.FieldByName('DEAL_CTNT_CD').value := '1';
            Items[0].Field.Value := CDSet9.FieldByName('MGTNO').value;
            Items[1].Field.Value := CDSet9.FieldByName('SEQNO').value;
            Items[2].Field.Value := CDSet9.FieldByName('MODEL_NM').value;
            Items[3].Field.Value := CDSet9.FieldByName('SZ').value;
            CDSet1.FieldByName('ASSET_OPER_DEPT').value := CDSet9.FieldByName('ASSET_OPER_DEPT').value;
            Items[5].Field.Value := CDSet9.FieldByName('ACQ_DTE').value;
            Items[6].Field.Value := CDSet9.FieldByName('ACQ_PRC').value;
            Items[7].Field.Value := CDSet9.FieldByName('ca_remain').value;
            Items[8].Field.Value := CDSet9.FieldByName('ENDUYR').value;
            //-----
            CDSet1.FieldByName('PRE_DPRC_SUM').Value := CDSet9.FieldByName('PRE_DPRC_SUM').Value;
            CDSet1.FieldByName('DPRC01').Value := CDSet9.FieldByName('DPRC01').Value;
            CDSet1.FieldByName('DPRC02').Value := CDSet9.FieldByName('DPRC02').Value;
            CDSet1.FieldByName('DPRC03').Value := CDSet9.FieldByName('DPRC03').Value;
            CDSet1.FieldByName('DPRC04').Value := CDSet9.FieldByName('DPRC04').Value;
            CDSet1.FieldByName('DPRC05').Value := CDSet9.FieldByName('DPRC05').Value;
            CDSet1.FieldByName('DPRC06').Value := CDSet9.FieldByName('DPRC06').Value;
            CDSet1.FieldByName('DPRC07').Value := CDSet9.FieldByName('DPRC07').Value;
            CDSet1.FieldByName('DPRC08').Value := CDSet9.FieldByName('DPRC08').Value;
            CDSet1.FieldByName('DPRC09').Value := CDSet9.FieldByName('DPRC09').Value;
            CDSet1.FieldByName('DPRC10').Value := CDSet9.FieldByName('DPRC10').Value;
            CDSet1.FieldByName('DPRC11').Value := CDSet9.FieldByName('DPRC11').Value;
            CDSet1.FieldByName('DPRC12').Value := CDSet9.FieldByName('DPRC12').Value;
            //-----

            Items[11].Field.Value := CDSet9.FieldByName('DEAL_MONY').value;
            CDSet1.FieldByName('deal_YN1').asstring := 'N';
            CDSet1.FieldByName('deal_YN2').asstring := 'Y';
            CDSet1.FieldByName('deal_YN3').asstring := 'N';

            if med_mdte.Text <> '    -  -  ' then
               Items[9].Field.Value := copy(med_mdte.Text, 1, 4) + copy(med_mdte.Text, 6, 2) + copy(med_mdte.Text, 9, 2)
            else
               Items[9].Field.Value := '';

            CDSet1.Post
         end;
      end;
      CDSet9.Next;
   end;
end;

procedure TGC7110SM.DBGrid3KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = Vk_Escape then
      CDSet1.Cancel;
   if Key = Vk_Return then
      SendMessage(DBGrid3.handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC7110SM.BitBtnCal3Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   // 처분요청취소예정등록  yn2 : N -> Y,   YN3 :'' ->  N
   {DEAL_DTE,DEAL_MONY, DEAL_CTNT_CD, DEAL_YN1, DEAL_YN2, DEAL_YN3}
   // 저장과 동시에 그리드에서 없어짐
   if not (CDSET3.Active) then
      Exit;
   if CDSet3.State in [dsEdit, dsInsert] then
      CDSet3.Post;
   if CDSet3.RecordCount = 0 then
      Exit;

   if isGWProcessing(CDSet3, 'GCFXASDT') then
   begin
      MessageDlgTimer('그룹웨어 결재 자료입니다.');
   end;

   if MessageDlg('조회된 전체자료를 처분 취소하시겠습니까?' + #13#13 + '처분요청상태로 되돌립니다.', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;

   // 불용처분 전체삭제
   try
      with CDSet3 do
      begin
         First;
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := GC7DMS.ADOConnection1;
         llRc := begin_work(lQuery);
         while not CDSet3.Eof do
         begin
            lQuery.Sql.Clear;
            lQuery.sql.add(' UPDATE GCFXASDT SET          ');
            lQuery.sql.add('        DEAL_DTE      = NULL, ');
            lQuery.sql.add('        DEAL_CTNT_CD  = NULL, ');
            lQuery.sql.add('        DEAL_MONY     = 0,    ');
            lQuery.sql.add('        DEAL_YN1      = ''Y'','); // 처분요청상태로 돌려놓는다.
            lQuery.sql.add('        DEAL_YN2      = ''N'',');
            lQuery.sql.add('        DEAL_YN3      = ''N'',');
            lQuery.sql.add('        UPDT_DTE      = CONVERT(VARCHAR(08), GETDATE(), 112),');
            lQuery.sql.add('        UPDTPS        = ''' + gUserId + '''                  ');
            lQuery.sql.add('  WHERE MGTNO = ''' + FieldByName('MGTNO').AsString + '''    ');
            lQuery.sql.add('    AND SEQNO = ' + FieldByName('SEQNO').AsString);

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
         CDSet3.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSet3.EnableControls;
   llRc := commit_work(lQuery);
   CDSet3.Close;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('불용처분이 취소되었습니다.!!', mtInformation, [mbOK], 0);

end;

procedure TGC7110SM.BitBtnSve3Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if not (CDSet3.Active) then
      Exit;
   if CDSet3.State in [dsEdit, dsInsert] then
      CDSet3.Post;
   if CDSet3.RecordCount = 0 then
      Exit;

   if isGWProcessing(CDSet3, 'GCFXASDT') then
   begin
      MessageDlgTimer('그룹웨어 결재 자료입니다.');
   end;

   CDSet3.First;
   while not CDSet3.Eof do
   begin
      if Trim(CDSet3.FieldByName('DEAL_DTE').Value) = '' then
      begin
         MessageDlg(CDSet3.FieldByName('MGTNO').Value + ' 처분일자는 필수입력입니다.!!' + #13 + '처분을 취소하려면 처분취소버튼을 누르세요', mtInformation, [mbOK], 0);
         Exit;
      end;
      CDSet3.Next;
   end;

   // 불용처분 저장
   try
      with CDSet3 do
      begin
         First;
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := GC7DMS.ADOConnection1;
         llRc := begin_work(lQuery);
         while not CDSet3.Eof do
         begin
            lQuery.Sql.Clear;
            lQuery.sql.add('   UPDATE GCFXASDT SET  ');
            lQuery.sql.add('          DEAL_DTE      = ''' + FieldByName('DEAL_DTE').AsString + ''',');
            lQuery.sql.add('          DEAL_CTNT_CD  = ''' + FieldByName('DEAL_CTNT_CD').AsString + ''',');
            if FieldByName('SEQNO').AsFloat = 1 then
            begin
               if Length(FieldByName('DEAL_MONY').AsString) = 0 then
                  lQuery.sql.add('     DEAL_MONY  = 0 ,')
               else
                  lQuery.sql.add('     DEAL_MONY  = ' + FieldByName('DEAL_MONY').AsString + ',')
            end
            else
               lQuery.sql.add('        DEAL_MONY  = 0 ,');
            lQuery.sql.add('          UPDT_DTE    = CONVERT(VARCHAR(08), GETDATE(), 112),');
            lQuery.sql.add('          UPDTPS      = ''' + gUserId + '''');
            lQuery.sql.add('    WHERE MGTNO = ''' + FieldByName('MGTNO').AsString + '''');
            lQuery.sql.add('      AND SEQNO = ' + FieldByName('SEQNO').AsString);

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
         CDSet3.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSet3.EnableControls;
   llRc := commit_work(lQuery);
   CDSet3.Close;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('불용처분이 수정되었습니다.!!', mtInformation, [mbOK], 0);

end;

procedure TGC7110SM.CDSET2BeforeDelete(DataSet : TDataSet);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if not (CDSET2.Active) then
      Exit;
   if CDSET2.State in [dsEdit, dsInsert] then
      CDSET2.Post;
   if CDSET2.RecordCount = 0 then
      Exit;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   try
      with CDSET2 do
      begin
         lQuery.Sql.Clear;
         lQuery.sql.add(' UPDATE GCFXASDT               ');
         lQuery.sql.add('    SET                        ');
         lQuery.sql.add('       DEAL_DTE     =   null,  ');
         lQuery.sql.add('       DEAL_MONY    =   0,     ');
         lQuery.sql.add('       DEAL_CTNT_CD =   null,  ');
         lQuery.sql.add('       DEAL_YN1     =   ''N'', ');
         lQuery.sql.add('       DEAL_YN2     =   ''N'', ');
         lQuery.sql.add('       DEAL_YN3     =   ''N'', ');
         lQuery.sql.add('       UPDT_DTE     =   ''' + FormatDateTime('yyyymmdd', Date) + ''', ');
         lQuery.sql.add('       UPDTPS       =   ''' + gUserId + '''                           ');
         lQuery.sql.add(' WHERE MGTNO 	     =   ''' + FieldByName('MGTNO').AsString + '''     ');
         lQuery.sql.add('   AND SEQNO        =   ' + IntToStr(FieldByName('SEQNO').AsInteger));
         lQuery.ExecSQL;
      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSET2.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSET2.EnableControls;
   llRc := commit_work(lQuery);
   CDSET2.Close;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('처분요청이 취소되었습니다.!!', mtInformation, [mbOK], 0);

end;

procedure TGC7110SM.CDSET1BeforeDelete(DataSet : TDataSet);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if not (CDSET1.Active) then
      Exit;
   if CDSET1.State in [dsEdit, dsInsert] then
      CDSET1.Post;
   if CDSET1.RecordCount = 0 then
      Exit;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   try
      with CDSET1 do
      begin
         lQuery.Sql.Clear;
         lQuery.sql.add(' UPDATE GCFXASDT              ');
         lQuery.sql.add('    SET                       ');
         lQuery.sql.add('       DEAL_DTE     =   null, ');
         lQuery.sql.add('       DEAL_MONY    =   0,    ');
         lQuery.sql.add('       DEAL_CTNT_CD =   null, ');
         lQuery.sql.add('       DEAL_YN1     =   ''N'',');
         lQuery.sql.add('       DEAL_YN2     =   ''N'',');
         lQuery.sql.add('       DEAL_YN3     =   ''N'',');
         lQuery.sql.add('       UPDT_DTE     =   ''' + FormatDateTime('yyyymmdd', Date) + ''', ');
         lQuery.sql.add('       UPDTPS       =   ''' + gUserId + '''                           ');
         lQuery.sql.add(' WHERE MGTNO 	     =   ''' + FieldByName('MGTNO').AsString + '''     ');
         lQuery.sql.add('   AND SEQNO        =   ' + IntToStr(FieldByName('SEQNO').AsInteger));
         lQuery.ExecSQL;
      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSET1.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSET1.EnableControls;
   llRc := commit_work(lQuery);
   CDSET1.Close;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('처분요청이 취소되었습니다.!!', mtInformation, [mbOK], 0);

end;

procedure TGC7110SM.CDSET3BeforeDelete(DataSet : TDataSet);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if not (CDSET3.Active) then
      Exit;
   if CDSET3.State in [dsEdit, dsInsert] then
      CDSET3.Post;
   if CDSET3.RecordCount = 0 then
      Exit;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   try
      with CDSET3 do
      begin
         lQuery.Sql.Clear;
         lQuery.sql.add(' UPDATE GCFXASDT             ');
         lQuery.sql.add('    SET                      ');
         lQuery.sql.add('       DEAL_DTE     =  null, ');
         lQuery.sql.add('       DEAL_MONY    =  0,    ');
         lQuery.sql.add('       DEAL_CTNT_CD =  null, ');
         lQuery.sql.add('       DEAL_YN1     =  ''N'',');
         lQuery.sql.add('       DEAL_YN2     =  ''N'',');
         lQuery.sql.add('       DEAL_YN3     =  ''N'',');
         lQuery.sql.add('       UPDT_DTE     =  ''' + FormatDateTime('yyyymmdd', Date) + ''', ');
         lQuery.sql.add('       UPDTPS       =  ''' + gUserId + '''                           ');
         lQuery.sql.add(' WHERE MGTNO 	     =  ''' + FieldByName('MGTNO').AsString + '''     ');
         lQuery.sql.add('   AND SEQNO        = ' + IntToStr(FieldByName('SEQNO').AsInteger));
         lQuery.ExecSQL;
      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSET3.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSET1.EnableControls;
   llRc := commit_work(lQuery);
   CDSET3.Close;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('처분요청이 취소되었습니다.!!', mtInformation, [mbOK], 0);
   Abort;
end;

procedure TGC7110SM.BitBtn1Click(Sender : TObject);
begin
   if Length(GetNumber(med_mdte.Text)) <> 8 then
      exit;

   if Pagecontrol1.ActivePage = TabSheet1 then
   begin
      if CDSet1.RecordCount = 0 then
         Exit;

      CDSet1.First;
      if Hip_Del(med_mdte.Text) <> '' then
      begin
         while not cdset1.Eof do
         begin
            CDSET1.Edit;
            CDSet1.FieldByName('DEAL_DTE').Value := copy(med_mdte.Text, 1, 4) + copy(med_mdte.Text, 6, 2) + copy(med_mdte.Text, 9, 2);
            CDSET1.Next;
         end;
      end
      else
      begin
         while not CDSet1.Eof do
         begin
            CDSet1.Edit;
            CDSet1.FieldByName('DEAL_DTE').Value := '';
            CDSet1.Next;
         end;
      end;
   end
   else
      if Pagecontrol1.ActivePage = TabSheet2 then
   begin
      if CDSet2.RecordCount = 0 then
         Exit;
      CDSet2.First;

      if Hip_Del(med_mdte.Text) <> '' then
      begin
         while not CDSet2.Eof do
         begin
            CDSet2.Edit;
            CDSet2.FieldByName('DEAL_DTE').value := copy(med_mdte.Text, 1, 4) + copy(med_mdte.Text, 6, 2) + copy(med_mdte.Text, 9, 2);
            CDSet2.Next;
         end;
      end
      else
      begin
         while not CDSet2.Eof do
         begin
            CDSet2.edit;
            CDSet2.FieldByName('DEAL_DTE').Value := '';
            CDSet2.Next;
         end;
      end;
   end;
end;

procedure TGC7110SM.DBGrid4KeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7110SM.DBGrid4ColExit(Sender : TObject);
begin
   case DBGrid4.SelectedIndex of
      9 :                                         // 처분일자
         begin
            if CDSet3.FieldByName('deal_dte').AsString = '' then
               Exit;
            if DateFail(CDSet3.FieldByName('deal_dte').AsString) then
            begin
               CDSet3.Edit;
               CDSet3.FieldByName('deal_dte').AsString := '';
            end;

            CDSet3.Edit;

            // 처분금액에 잔존가액을 넣어준다.
            // 폐기인경우는 금액을 처분금액을 '0'으로 넣어준다.
            if (SameText(Trim(CDSet3.FieldByName('DEAL_CTNT_CD').AsString), '1') or
                SameText(Trim(CDSet3.FieldByName('DEAL_CTNT_CD').AsString), '4')) and
                IsEndYR(Trim(CDSet3.FieldByName('ACQ_DTE').AsString),
                        Trim(CDSet3.FieldByName('DEAL_DTE').AsString),
                        CDSet3.FieldByName('ENDUYR').AsInteger) then
               dbgrid4.Fields[11].Value := '0'
            else
               dbgrid4.Fields[11].Value := dbgrid4.Fields[7].Value;
         end;
      10 :
         begin
            CDSet3.Edit;

            // 처분금액에 잔존가액을 넣어준다.
            // 폐기인경우는 금액을 처분금액을 '0'으로 넣어준다.

            if (SameText(Trim(CDSet3.FieldByName('DEAL_CTNT_CD').AsString), '1') or
                SameText(Trim(CDSet3.FieldByName('DEAL_CTNT_CD').AsString), '4')) and
                IsEndYR(Trim(CDSet3.FieldByName('ACQ_DTE').AsString),
                        Trim(CDSet3.FieldByName('DEAL_DTE').AsString),
                        CDSet3.FieldByName('ENDUYR').AsInteger) then
               dbgrid4.Fields[11].Value := '0'
            else
               dbgrid4.Fields[11].Value := dbgrid4.Fields[7].Value;
         end;
   end;
end;

procedure TGC7110SM.CDSET3CalcFields(DataSet : TDataSet);
begin
   CDSet2CalcFields(CDSet3);
end;

procedure TGC7110SM.N1Click(Sender : TObject);
var
   sText : string;
   i, sCNT : Integer;
begin
   Screen.Cursor := crHourGlass;
   sCNT  := 0;
   sText := Clipboard.AsText;
   while True do
   begin
      i := Pos(chr(10), sText);
      CDSet1.Edit;

      CDSet9.Active := False;
      with CDSet9 do
      begin
         Close;
         Sql.Clear;
         Sql.Add(' SELECT                                      ');
         Sql.Add('        A.MGTNO            MGTNO,            ');
         Sql.Add('        A.SEQNO            SEQNO,            ');
         Sql.Add('        A.MODEL_NM         MODEL_NM,         ');
         Sql.Add('        A.SZ               SZ,               ');
         Sql.Add('        A.ACQ_DTE          ACQ_DTE,          ');
         Sql.Add('        A.ACQ_PRC          ACQ_PRC,          ');
         Sql.Add('        A.ACCT_CD          ACCT_CD,          ');
         Sql.Add('        B.ASSET_USE_DEPT   ASSET_USE_DEPT,   ');
         Sql.Add('        B.ASSET_OPER_DEPT  ASSET_OPER_DEPT,  ');
         Sql.Add('        B.ENDUYR           ENDUYR,           ');
         Sql.Add('        A.DEAL_YN1         DEAL_YN1,         ');
         Sql.Add('        A.DEAL_YN2         DEAL_YN2,         ');
         Sql.Add('        A.DEAL_YN3         DEAL_YN3,         ');
         Sql.Add('        A.DEAL_DTE         DEAL_DTE,         ');
         Sql.Add('        A.DEAL_MONY        DEAL_MONY,        ');
         Sql.Add('        A.DEAL_CTNT_CD     DEAL_CTNT_CD,     ');
         Sql.Add('        C.PRE_DPRC_SUM     PRE_DPRC_SUM,     ');
         Sql.Add('        C.DPRC01           DPRC01,           ');
         Sql.Add('        C.DPRC02           DPRC02,           ');
         Sql.Add('        C.DPRC03           DPRC03,           ');
         Sql.Add('        C.DPRC04           DPRC04,           ');
         Sql.Add('        C.DPRC05           DPRC05,           ');
         Sql.Add('        C.DPRC06           DPRC06,           ');
         Sql.Add('        C.DPRC07           DPRC07,           ');
         Sql.Add('        C.DPRC08           DPRC08,           ');
         Sql.Add('        C.DPRC09           DPRC09,           ');
         Sql.Add('        C.DPRC10           DPRC10,           ');
         Sql.Add('        C.DPRC11           DPRC11,           ');
         Sql.Add('        C.DPRC12           DPRC12            ');
         Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C   ');
         Sql.Add('  WHERE A.MGTNO = B.MGTNO                    ');
         Sql.Add('    AND  A.MGTNO *= C.MGTNO                  ');
         Sql.Add('    AND  A.SEQNO *= C.SEQNO                  ');
         Sql.Add('    AND  A.MGTNO = ''' + Copy(sText, 1, i - 2) + '''                 ');
         Sql.Add('    AND  C.FIS_YR = ''' + sFIS_YR + '''      ');
         Sql.Add('    AND  A.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = ''' + VarToStr(DBLCBoxCUFA.KeyValue) + ''') ');
         Sql.Add('    ORDER BY A.MGTNO, A.SEQNO  ');
         Open;
      end;
      CDSet9.Active := True;
      if CDSet9.RecordCount < 1 then
      begin
         MessageDlg(Copy(sText, 1, i - 2) + ' 해당코드에 대한 자료가 없습니다!!',
            mtInformation, [mbOK], 0);
         no_record;
      end
      else
         if CDSet9.RecordCount = 1 then
      begin
         if Trim(CDSet9.FieldByName('DEAL_DTE').value) <> '' then
         begin
            MessageDlg(Copy(sText, 1, i - 2) + ' 처분된 자료입니다!!',
               mtInformation, [mbOK], 0);
            no_record;
         end
         else
            if (CDSet9.FieldByName('DEAL_YN1').value = 'Y') or (CDSet9.FieldByName('DEAL_YN2').value = 'Y') then
         begin
            MessageDlg(Copy(sText, 1, i - 2) + ' 처분요청이 된 자료입니다!!',
               mtInformation, [mbOK], 0);
            no_record;
         end;

         //해당관리번호에 대한 정보를 세팅
         CDSet1.Edit;
         CDSet1.Append;
         sCNT := sCNT + 1;
         with DBGrid3.Columns do
         begin
            CDSet1.FieldByName('DEAL_CTNT_CD').value := '1';
            Items[0].Field.Value := CDSet9.FieldByName('MGTNO').value;
            Items[1].Field.Value := CDSet9.FieldByName('SEQNO').value;
            Items[2].Field.Value := CDSet9.FieldByName('MODEL_NM').value;
            Items[3].Field.Value := CDSet9.FieldByName('SZ').value;
            CDSet1.FieldByName('ASSET_OPER_DEPT').value
                                                      := CDSet9.FieldByName('ASSET_OPER_DEPT').value;
            Items[5].Field.Value := CDSet9.FieldByName('ACQ_DTE').value;
            Items[6].Field.Value := CDSet9.FieldByName('ACQ_PRC').value;
            Items[7].Field.Value := CDSet9.FieldByName('ca_remain').value;
            Items[8].Field.Value := CDSet9.FieldByName('ENDUYR').value;

            if med_mdte.Text <> '    -  -  ' then
               Items[9].Field.Value :=   copy(med_mdte.Text, 1, 4)
                                       + copy(med_mdte.Text, 6, 2)
                                       + copy(med_mdte.Text, 9, 2)
            else
               Items[9].Field.Value := '';

            Items[11].Field.Value := CDSet9.FieldByName('DEAL_MONY').value;
            CDSet1.FieldByName('deal_YN1').asstring := CDSet9.FieldByName('deal_YN1').value;
            CDSet1.FieldByName('deal_YN2').asstring := 'Y';
            CDSet1.FieldByName('deal_YN3').asstring := 'N';
            CDSet1.Post
         end;
      end
      else
         if CDSet9.RecordCount > 1 then
      begin
         CHK := '2';
         multiline_settext;
      end;
      Delete(sText, 1, i);
      if sText = '' then
         Break;
   end;
   Screen.Cursor := crDefault;
   MessageDlgTimer(IntToStr(sCNT) + '건의 자료가 이동하였습니다.');
end;

function TGC7110SM.Hip_Del(wk_str : string) : string;
var
   i : Word;
begin
   Result := '';
   for i := 1 to length(wk_str) do
      if copy(wk_str, i, 1) <> '-' then
         Result := Result + copy(wk_str, i, 1);
end;

procedure TGC7110SM.DBGrid3EditButtonClick(Sender : TObject);
begin
   GCCommon.st_Gb := '1';
   sSentaDept := ed_dept.Text;
   GC9004S1 := TGC9004S1.Create(Application);
   GC9004S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9004S1.sMgtNo) > 0 then
   begin
      CDSet1.Edit;
      CDSet1.FieldByName('MGTNO').AsString := GC9004S1.sMgtNo;
      GC9004S1.Free;
      DBGrid3.SelectedIndex := 9;
      DBGrid3.SetFocus;
      Exit;
   end;
   GC9004S1.Free;

end;

procedure TGC7110SM.CDSET1BeforePost(DataSet : TDataSet);
begin
   CDSet1.FieldByName('REMAIN').AsFloat := CDSet1.FieldByName('ca_remain').AsFloat;
end;

procedure TGC7110SM.CDSET1AfterScroll(DataSet : TDataSet);
begin

   if Length(CDSet1.FieldByName('REMAIN').AsString) = 0 then
   begin
      CDSet1.Edit;
      CDSet1.FieldByName('REMAIN').AsFloat := 0.0;
   end;

end;

procedure TGC7110SM.CDSET2AfterInsert(DataSet : TDataSet);
begin
   CDSET2.Cancel;
end;

procedure TGC7110SM.CDSET3AfterInsert(DataSet : TDataSet);
begin
   CDSET3.Cancel;

end;

procedure TGC7110SM.ed_deptExit(Sender : TObject);
begin
   DBLCBoxCUFA.KeyValue := ed_dept.Text;
end;

procedure TGC7110SM.CDSET1MoveChk(DataSet : TDataSet);
begin
   if DBGrid3.Fields[0].Text = '' then
   begin
      Abort;
   end;
   DBGrid3.SelectedIndex := 0;

end;

procedure TGC7110SM.FormDestroy(Sender : TObject);
begin
   GC7110SM := nil;
end;

procedure TGC7110SM.DTP1Change(Sender : TObject);
begin
   med_mdte.Text := DateToStr(DTP1.Date);
end;

procedure TGC7110SM.med_mdteChange(Sender : TObject);
begin
   BitBtn1Click(nil);
end;

procedure TGC7110SM.FormCreate(Sender : TObject);
begin
   self.PageControl1.ActivePage := TabSheet2;
end;

procedure TGC7110SM.DBGrid4TitleClick(Column : TColumn);
begin
   DBGridSort(Column);
end;

procedure TGC7110SM.DBGrid1TitleClick(Column : TColumn);
begin
   DBGridSort(Column);
end;

procedure TGC7110SM.DBGrid3TitleClick(Column : TColumn);
begin
   DBGridSort(Column);
end;

procedure TGC7110SM.CDSET2DEAL_CTNT_CDChange(Sender : TField);
begin
   {
   113	1	폐기
   113	2	매각
   113	3	망실
   113	4	자폐
   113	5	양여
   113	6	착오
   113	7	취소
   113	9	기타
   }
   case CDSET2.FieldByName('DEAL_CTNT_CD').AsInteger of
      2 : CDSET2.FieldByName('DEAL_MONY').AsFloat := CDSET2.FieldByName('ca_remain').AsFloat
   else
      CDSET2.FieldByName('DEAL_MONY').AsFloat := 0;
   end;

   DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1;
end;

procedure TGC7110SM.CDSET3DEAL_CTNT_CDChange(Sender : TField);
begin
   {
   113	1	폐기
   113	2	매각
   113	3	망실
   113	4	자폐
   113	5	양여
   113	6	착오
   113	7	취소
   113	9	기타
   }
   case CDSET3.FieldByName('DEAL_CTNT_CD').AsInteger of
      2 : CDSET3.FieldByName('DEAL_MONY').AsFloat := CDSET3.FieldByName('ca_remain').AsFloat;
   else
      CDSET3.FieldByName('DEAL_MONY').AsFloat := 0;
   end;

   DBGrid4.SelectedIndex := DBGrid4.SelectedIndex + 1;
end;

procedure TGC7110SM.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(dtp_f, dtp_t);
end;

procedure TGC7110SM.CDSET1DEAL_CTNT_CDChange(Sender : TField);
begin
   {
   113	1	폐기
   113	2	매각
   113	3	망실
   113	4	자폐
   113	5	양여
   113	6	착오
   113	7	취소
   113	9	기타
   }
   case CDSET1.FieldByName('DEAL_CTNT_CD').AsInteger of
      2 : CDSET1.FieldByName('DEAL_MONY').AsFloat := CDSET1.FieldByName('ca_remain').AsFloat;
   else
      CDSET1.FieldByName('DEAL_MONY').AsFloat := 0;
   end;

   DBGrid3.SelectedIndex := DBGrid3.SelectedIndex + 1;

end;

function TGC7110SM.IsEndYR(sStDte, sEdDte:String; iEndYr: Integer): Boolean;
var
   dtStDte, dtEdDte, dtTmpDte: TDateTime;
begin
   Result := False;
   if not TryEncodeDateTime(StrToIntDef(Copy(sStDte, 1, 4), 0),
                            StrToIntDef(Copy(sStDte, 5, 2), 0),
                            1, 0, 0, 0, 0, dtStDte) then exit;
   if not TryEncodeDateTime(StrToIntDef(Copy(sEdDte, 1, 4), 0),
                            StrToIntDef(Copy(sEdDte, 5, 2), 0),
                            1, 0, 0, 0, 0, dtEdDte) then exit;

   dtTmpDte := IncYear(dtStDte, iEndYr);
   dtTmpDte := IncMonth(dtTmpDte, -1);

   if CompareDate(dtTmpDte, dtEdDte) <= 0 then Result := True;
end;
end.
