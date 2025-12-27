//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7200S - 고정자산보험등록)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7200T;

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
   Buttons,
   ExtCtrls,
   ComCtrls,
   Mask,
   Db,
   DBCtrls,
   DBGridEH,
   Numedit,
   ADODB;

type
   TGC7200S = class(TForm)
      Panel1 : TPanel;
      Panel3 : TPanel;
      BitBtnEnd : TBitBtn;
      BitBtnSav : TBitBtn;
      Label3 : TLabel;
      ed_dept : TEdit;
      DBLCBoxCUFA : TDBLookupComboBox;
      ed_mgtno : TEdit;
      ed_ins : TEdit;
      Label7 : TLabel;
      Label8 : TLabel;
      dtp_f : TDateTimePicker;
      dtp_t : TDateTimePicker;
      Label6 : TLabel;
      Label9 : TLabel;
      med1 : TMaskEdit;
      med2 : TMaskEdit;
      CDSET_MGTNO : TADOQuery;
      CDSET_MGTNOMGTNO : TStringField;
      CDSET_MGTNOMODEL_NM : TStringField;
      CDSET_MGTNOSZ : TStringField;
      CDSET_MGTNOACQ_PRC : TFloatField;
      DBLCBox08 : TDBLookupComboBox;
      BitBtn5 : TBitBtn;
      CDSET_MGTNOINS_BANK : TStringField;
      CDSET_MGTNOINS_FROM : TStringField;
      CDSET_MGTNOINS_TO : TStringField;
      CDSET_MGTNOINS_MONY : TBCDField;
      Label10 : TLabel;
      dtp_kijun : TDateTimePicker;
      med_kijun : TMaskEdit;
      DBGrid1 : TDBGrid;
      DataSource1 : TDataSource;
      CDSET_MGTNOACCT_CD : TStringField;
      CDSET_MGTNOACCT_NM : TStringField;
      CDSET_MGTNODPRC_SUM : TBCDField;
      ed_acctcd : TEdit;
      BitBtn1 : TBitBtn;
      rg_insmoney : TRadioGroup;
      ne_insmoney : TNumEdit;
      RadioButton1 : TRadioButton;
      RadioButton2 : TRadioButton;
      BitBtnSaveAll : TBitBtn;
      procedure EnterKeyPress(Sender : TObject; var Key : Char);
      procedure BitBtnEndClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure ed_mgtnoKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure DBLCBox08Click(Sender : TObject);
      procedure BitBtnSavClick(Sender : TObject);
      procedure dtp_fChange(Sender : TObject);
      procedure dtp_tChange(Sender : TObject);
      procedure ed_insKeyPress(Sender : TObject; var Key : Char);
      procedure BitBtn5Click(Sender : TObject);
      procedure ed_mgtnoChange(Sender : TObject);
      procedure ed_insChange(Sender : TObject);
      procedure dtp_kijunChange(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
      procedure ed_acctcdChange(Sender : TObject);
      procedure ed_acctcdKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure rg_insmoneyClick(Sender : TObject);
      procedure SearchKeySelect(Sender : TObject);
      procedure BitBtnSaveAllClick(Sender : TObject);
      procedure DBGrid1CellClick(Column : TColumn);
   private
      { Private declarations }
      procedure pc_GCFXASDT_pro(st_MgtNo, st_cost_Unit, gb : string);
   public
      { Public declarations }
   end;

var
   GC7200S : TGC7200S;

implementation

uses GC7DMT,
   mUtils,
   GCCommon,
   GC9005T1;                                      //, ccc111p1;

{$R *.DFM}
//------------------------------------------------------------------------------

procedure TGC7200S.pc_GCFXASDT_pro(st_MgtNo, st_cost_Unit, gb : string);
begin
   CDSET_MGTNO.Active := False;
   with CDSET_MGTNO do
   begin
      //    Close;
      Sql.Clear;
      Sql.Add(' SELECT      ');
      Sql.Add('        B.MGTNO     MGTNO, ');
      Sql.Add('        B.MODEL_NM  MODEL_NM,     ');
      Sql.Add('        A.ACCT_CD   ACCT_CD, ');
      Sql.Add('        G.ACCT_NM   ACCT_NM, ');
      Sql.Add('        B.SZ        SZ,           ');
      Sql.Add('        B.ACQ_PRC   ACQ_PRC,      ');
      Sql.Add('        A.INS_BANK  INS_BANK,      ');
      Sql.Add('        SUBSTRING(A.INS_FROM, 1,4)  + ''-'' + SUBSTRING(A.INS_FROM, 5,2) + ''-'' + SUBSTRING(A.INS_FROM, 7,2)  INS_FROM,      ');
      Sql.Add('        SUBSTRING(A.INS_TO, 1,4)  + ''-'' + SUBSTRING(A.INS_TO, 5,2) + ''-'' + SUBSTRING(A.INS_TO, 7,2)    INS_TO,       ');
      Sql.Add('        A.INS_MONY  INS_MONY,      ');
      Sql.Add('        ISNULL(CASE ' + QuotedStr(Copy(med_kijun.Text, 5, 2)) + ' WHEN ''01'' THEN C.PRE_DPRC_SUM+C.DPRC01 ');
      Sql.Add('                         WHEN ''02'' THEN C.PRE_DPRC_SUM+C.DPRC01+C.DPRC02 ');
      Sql.Add('                         WHEN ''03'' THEN C.PRE_DPRC_SUM+C.DPRC01+C.DPRC02+C.DPRC03 ');
      Sql.Add('                         WHEN ''04'' THEN C.PRE_DPRC_SUM+C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04 ');
      Sql.Add('                         WHEN ''05'' THEN C.PRE_DPRC_SUM+C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05 ');
      Sql.Add('                         WHEN ''06'' THEN C.PRE_DPRC_SUM+C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06 ');
      Sql.Add('                         WHEN ''07'' THEN C.PRE_DPRC_SUM+C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07 ');
      Sql.Add('                         WHEN ''08'' THEN C.PRE_DPRC_SUM+C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08 ');
      Sql.Add('                         WHEN ''09'' THEN C.PRE_DPRC_SUM+C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09 ');
      Sql.Add('                         WHEN ''10'' THEN C.PRE_DPRC_SUM+C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09+C.DPRC10 ');
      Sql.Add('                         WHEN ''11'' THEN C.PRE_DPRC_SUM+C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09+C.DPRC10+C.DPRC11 ');
      Sql.Add('                                   ELSE C.PRE_DPRC_SUM+C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09+C.DPRC10+C.DPRC11+C.DPRC12 END,0) DPRC_SUM ');
      Sql.Add('   FROM GCFXASTT A, GCFXASDT B, GCFADYDT C, GCCACCTT G   ');
      Sql.Add('        WHERE A.MGTNO = B.MGTNO  ');
      Sql.Add('         AND B.MGTNO *= C.MGTNO  ');
      Sql.Add('         AND B.SEQNO *= C.SEQNO  ');
      Sql.Add('         AND A.ACCT_CD = G.ACCT_CD  ');
      Sql.Add('         AND C.FIS_YR = ' + QuotedStr(Copy(med_kijun.Text, 1, 4)) + ' ');

      if gb = '1' then
         Sql.Add('        AND B.MGTNO = ''' + Trim(st_MgtNo) + '''   ')
      else
         Sql.Add('        AND A.ACCT_CD = ''' + Trim(st_MgtNo) + '''   ');

      Sql.Add('        AND B.SEQNO = 1          ');
      Sql.Add('        AND A.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = ''' + Trim(st_cost_Unit) + ''')  ');
      //    Parameters.ParamByName('I_MGTNO').Value := Trim(st_MgtNo);
      //    Parameters.ParamByName('I_COST_UNT').Value := Trim(st_cost_Unit);

      SQLWriter(CDSET_MGTNO);
      Open;
   end;
   CDSET_MGTNO.Active := True;

end;

procedure TGC7200S.EnterKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
      begin
         ////pc_CDSET_DEPT_pro
         //       GC7DMS.CDSET_DEPT.FieldByName('COST_UNT').Value := ed_dept.Text;
         //       ed_dept.Text:= GC7DMS.CDSET_DEPT.FieldByName('COST_UNT').Value;
         DBLCBoxCUFA.KeyValue := ed_dept.Text;
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7200S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7200S.FormShow(Sender : TObject);
begin
   DTP_F.Date := Date;
   DTP_T.Date := Date;

   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   ed_dept.Text := gUserDept;

   GC7DMS.pc_CDSet_pro('107', GC7DMS.CDSet08);
   DBLCBox08.ListSource := GC7DMS.DS08;

   Self.dtp_kijun.DateTime := now;
   Self.med_kijun.Text := formatdatetime('yyyy-MM-dd', now);

end;

procedure TGC7200S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7200S.DBLCBoxCUFAClick(Sender : TObject);
begin
   ed_dept.Text := DBLCBoxCUFA.KeyValue;
end;

procedure TGC7200S.ed_mgtnoKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = Vk_Return then
   begin
      pc_GCFXASDT_pro(ed_mgtno.Text, ed_dept.Text, '1');
      if CDSet_MGTNO.RecordCount <> 0 then
      begin
         ed_ins.Text := CDSet_MGTNO.FieldByName('INS_BANK').AsString;
         med1.Text := CDSet_MGTNO.FieldByName('INS_FROM').AsString;
         med2.Text := CDSet_MGTNO.FieldByName('INS_TO').AsString;
      end
      else
      begin
         MessageDlgTimer('해당관리부서의 관리번호가 아니거나, 존재하지 않는 관리번호입니다.');
      end;
   end;
end;

procedure TGC7200S.DBLCBox08Click(Sender : TObject);
begin
   ed_ins.Text := DBLCBox08.KeyValue;
end;

procedure TGC7200S.BitBtnSavClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if not CDSet_MGTNO.Active then
      Exit;
   if CDSet_MGTNO.RecordCount = 0 then
      Exit;

   if trim(ed_ins.Text) = '' then
   begin
      MessageDlgTimer('보험코드를 입력하세요');
      ed_ins.SetFocus;
      Exit;
   end;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   //---------------------------------------------------------------------------
   try
      with self.CDSET_MGTNO do
      begin
         lQuery.Sql.Clear;
         lQuery.sql.add('    UPDATE GCFXASTT SET ');
         lQuery.sql.add('           INS_BANK  = ''' + ed_ins.Text + ''',');
         case rg_insmoney.ItemIndex of
            1 : lQuery.sql.add('           INS_MONY  = ' + FieldByName('ACQ_PRC').AsString + ',');
            2 : lQuery.sql.add('           INS_MONY  = ' + formatfloat('###0', FieldByName('ACQ_PRC').AsFloat - FieldByName('DPRC_SUM').AsFloat) + ',');
            3 : lQuery.sql.add('           INS_MONY  = ' + formatfloat('###0', self.ne_insmoney.Value) + ',');
         end;
         lQuery.sql.add('           INS_FROM  = ''' + copy(med1.Text, 1, 4) + copy(med1.Text, 6, 2) + copy(med1.Text, 9, 2) + ''',');
         lQuery.sql.add('           INS_TO    = ''' + copy(med2.Text, 1, 4) + copy(med2.Text, 6, 2) + copy(med2.Text, 9, 2) + ''',');
         lQuery.sql.add('           UPDT_DTE         =  CONVERT(VARCHAR(08), GETDATE(), 112),');
         lQuery.sql.add('           UPDTPS           = ''' + gUserId + '''');
         lQuery.sql.add('     WHERE MGTNO    = ''' + ed_mgtno.Text + '''');
         lQuery.ExecSQL;
      end;
   except
      on E : Exception do
      begin
         SQLWriter(lQuery);
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   llRc := commit_work(lQuery);

   CDSET_MGTNO.Close;
   CDSET_MGTNO.Open;

   self.ed_ins.Clear;
   self.DBLCBox08.KeyValue := EmptyStr;
   self.med1.Clear;
   self.med2.Clear;

   self.rg_insmoney.ItemIndex := 0;

   self.ne_insmoney.Value := 0;

   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);

end;

procedure TGC7200S.dtp_fChange(Sender : TObject);
begin
   med1.Text := DateToStr(DTP_f.Date);
end;

procedure TGC7200S.dtp_tChange(Sender : TObject);
begin
   med2.Text := DateToStr(DTP_t.Date);
end;

procedure TGC7200S.ed_insKeyPress(Sender : TObject; var Key : Char);
begin
   DBLCBox08.KeyValue := ed_ins.Text;

end;

procedure TGC7200S.BitBtn5Click(Sender : TObject);
begin
   GCCommon.st_Gb := '1';
   //  sOperDept  :=  '';
   //  sUseDept   :=  '';
   sSentaDept := ed_dept.Text;
   GC9005S1 := TGC9005S1.Create(Application);
   GC9005S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9005S1.sMgtNo) > 0 then
      ed_mgtno.Text := GC9005S1.sMgtNo;
   GC9005S1.Free;

end;

procedure TGC7200S.ed_mgtnoChange(Sender : TObject);
begin
   if Length(ed_mgtno.Text) = 8 then
   begin
      pc_GCFXASDT_pro(ed_mgtno.Text, ed_dept.Text, '1');
      if CDSet_MGTNO.RecordCount <> 0 then
      begin
         ed_ins.Text := CDSet_MGTNO.FieldByName('INS_BANK').AsString;
         med1.Text := CDSet_MGTNO.FieldByName('INS_FROM').AsString;
         med2.Text := CDSet_MGTNO.FieldByName('INS_TO').AsString;
      end
      else
      begin
         MessageDlgTimer('해당관리부서의 관리번호가 아니거나, 존재하지 않는 관리번호입니다.');
      end;
   end;

end;

procedure TGC7200S.ed_insChange(Sender : TObject);
begin
   DBLCBox08.KeyValue := ed_ins.Text;
end;

procedure TGC7200S.dtp_kijunChange(Sender : TObject);
begin
   med_kijun.Text := DateToStr(dtp_kijun.Date);
end;

procedure TGC7200S.BitBtn1Click(Sender : TObject);
begin
   GCCommon.st_Gb := '1';
   sSentaDept := ed_dept.Text;
   GC9005S1 := TGC9005S1.Create(Application);
   GC9005S1.ShowModal;

   // 인수를 받는다.
   if Length(GC9005S1.sACCT_CD) > 0 then
      ed_acctcd.Text := GC9005S1.sACCT_CD;
   GC9005S1.Free;

end;

procedure TGC7200S.ed_acctcdChange(Sender : TObject);
begin
   if Length(ed_acctcd.Text) >= 5 then
   begin
      pc_GCFXASDT_pro(ed_acctcd.Text, ed_dept.Text, '2');
      if CDSet_MGTNO.RecordCount <> 0 then
      begin
         ed_ins.Text := CDSet_MGTNO.FieldByName('INS_BANK').AsString;
         med1.Text := CDSet_MGTNO.FieldByName('INS_FROM').AsString;
         med2.Text := CDSet_MGTNO.FieldByName('INS_TO').AsString;
      end
      else
      begin
         MessageDlgTimer('해당관리부서의 관리번호가 아니거나, 존재하지 않는 관리번호입니다.');
      end;
   end;

end;

procedure TGC7200S.ed_acctcdKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = Vk_Return then
   begin
      pc_GCFXASDT_pro(ed_acctcd.Text, ed_dept.Text, '2');
      if CDSet_MGTNO.RecordCount <> 0 then
      begin
         ed_ins.Text := CDSet_MGTNO.FieldByName('INS_BANK').AsString;
         med1.Text := CDSet_MGTNO.FieldByName('INS_FROM').AsString;
         med2.Text := CDSet_MGTNO.FieldByName('INS_TO').AsString;
      end
      else
      begin
         MessageDlgTimer('해당관리부서의 관리번호가 아니거나, 존재하지 않는 관리번호입니다.');
      end;
   end;
end;

procedure TGC7200S.rg_insmoneyClick(Sender : TObject);
begin
   ne_insmoney.Enabled := self.rg_insmoney.ItemIndex = 3;

   if not ne_insmoney.Enabled then
      ne_insmoney.Value := 0;
end;

procedure TGC7200S.SearchKeySelect(Sender : TObject);
begin
   self.ed_mgtno.Enabled := RadioButton1.Checked;
   self.BitBtn5.Enabled := RadioButton1.Checked;

   self.ed_acctcd.Enabled := RadioButton2.Checked;
   self.BitBtn1.Enabled := RadioButton2.Checked;
end;

procedure TGC7200S.BitBtnSaveAllClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if not CDSet_MGTNO.Active then
      Exit;
   if CDSet_MGTNO.RecordCount = 0 then
      Exit;

   if trim(ed_ins.Text) = '' then
   begin
      MessageDlgTimer('보험코드를 입력하세요');
      ed_ins.SetFocus;
      Exit;
   end;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   //---------------------------------------------------------------------------
   try
      with self.CDSET_MGTNO do
      begin
         First;
         while not Eof do
         begin
            lQuery.Sql.Clear;
            lQuery.sql.add('    UPDATE GCFXASTT SET ');
            lQuery.sql.add('           INS_BANK  = ''' + ed_ins.Text + ''',');
            case rg_insmoney.ItemIndex of
               1 : lQuery.sql.add('           INS_MONY  = ' + FieldByName('ACQ_PRC').AsString + ',');
               2 : lQuery.sql.add('           INS_MONY  = ' + formatfloat('###0', FieldByName('ACQ_PRC').AsFloat - FieldByName('DPRC_SUM').AsFloat) + ',');
               3 : lQuery.sql.add('           INS_MONY  = ' + formatfloat('###0', self.ne_insmoney.Value) + ',');
            end;
            lQuery.sql.add('           INS_FROM  = ''' + copy(med1.Text, 1, 4) + copy(med1.Text, 6, 2) + copy(med1.Text, 9, 2) + ''',');
            lQuery.sql.add('           INS_TO    = ''' + copy(med2.Text, 1, 4) + copy(med2.Text, 6, 2) + copy(med2.Text, 9, 2) + ''',');
            lQuery.sql.add('           UPDT_DTE         =  CONVERT(VARCHAR(08), GETDATE(), 112),');
            lQuery.sql.add('           UPDTPS           = ''' + gUserId + '''');
            lQuery.sql.add('     WHERE MGTNO    = ''' + ed_mgtno.Text + '''');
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
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   llRc := commit_work(lQuery);

   CDSET_MGTNO.Close;
   CDSET_MGTNO.Open;

   self.ed_ins.Clear;
   self.DBLCBox08.KeyValue := EmptyStr;
   self.med1.Clear;
   self.med2.Clear;

   self.rg_insmoney.ItemIndex := 0;

   self.ne_insmoney.Value := 0;

   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
end;

procedure TGC7200S.DBGrid1CellClick(Column : TColumn);
begin
   self.ed_ins.Text := self.CDSET_MGTNO.FieldByName('INS_BANK').AsString;
   self.med1.Text := self.CDSET_MGTNO.FieldByName('INS_FROM').AsString;
   self.med2.Text := self.CDSET_MGTNO.FieldByName('INS_TO').AsString;
   ;
   self.rg_insmoney.ItemIndex := 0;
end;

end.

