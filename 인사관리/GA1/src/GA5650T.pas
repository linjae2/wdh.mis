// 프로그램명 : 초과근무확인(GA5650S)
unit GA5650T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   ComCtrls, StdCtrls, Grids, DBGridEH, Mask, Buttons, ExtCtrls, Spin,
   DBCtrls, Db, DBClient, DBGrids, Variants, ADODB, AdvCombo,
   ColCombo, NumEdit;

type
   TGA5650S = class(TForm)
      DSnm: TDataSource;
      DS1: TDataSource;
      Panel2: TPanel;
      GroupBox1: TGroupBox;
      Label13: TLabel;
      Label2: TLabel;
      Label1: TLabel;
      DTP1: TDateTimePicker;
      DTP2: TDateTimePicker;
      Panel4: TPanel;
      Panel3: TPanel;
      Label5: TLabel;
      DBNavigator1: TDBNavigator;
      Panel11: TPanel;
      Panel8: TPanel;
      RG1: TRadioGroup;
      CHK1: TCheckBox;
      Label3: TLabel;
      DTP3: TDateTimePicker;
      DS3: TDataSource;
      DBGrid1: TDBGrid;
      lbbx1: TListBox;
      pl_Wait2: TPanel;
      Label17: TLabel;
      Animate1: TAnimate;
      bbt_input: TBitBtn;
      bbt_delete: TBitBtn;
      bbt_save: TBitBtn;
      CDSetnm: TADOQuery;
      CDSetnmID: TStringField;
      CDSetnmNM: TStringField;
      CDSetnmJOBTYPE_CD: TStringField;
      CDSetnmPOSRK_CD: TStringField;
      CDSetnmDEPT_CD: TStringField;
      CDSetnmLu_JOBTYPE_CD: TStringField;
      CDSetnmLu_DEPT_CD: TStringField;
      CDSetnmLu_POSRK_CD: TStringField;
      CDSetnmRET_DTE: TStringField;
      CDSetnmCOST_UNT_CD: TStringField;
      CDSet2: TADOQuery;
      CDSet3: TADOQuery;
      CDSet2OT: TBCDField;
      CDSet2HOLI: TBCDField;
      CDSet2NGT: TBCDField;
      CDSet2NNGT: TBCDField;
      CDSet2TVAC: TBCDField;
      CDSet1: TADOQuery;
      CDSet1ID: TStringField;
      CDSet1DTE: TStringField;
      CDSet1REAPP_CLS: TStringField;
      CDSet1JOBTYPE_CD: TStringField;
      CDSet1POSRK_CD: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1COST_UNT_CD: TStringField;
      CDSet1OT: TBCDField;
      CDSet1HOLI: TBCDField;
      CDSet1NGT: TBCDField;
      CDSet1NNGT: TBCDField;
      CDSet1TVAC: TBCDField;
      CDSet1APPR_YN: TStringField;
      CDSet1APPR_ID: TStringField;
      CDSet1EDIT_ID: TStringField;
      CDSet1EDIT_DTE: TStringField;
      CDSet1IN_FLAG: TStringField;
      CDSet1Lu_DEPT_CD: TStringField;
      CDSet1Lu_JOBTYPE_CD: TStringField;
      CDSet1Lu_POSRK_CD: TStringField;
      CDSet1StringField: TStringField;
      CDSet1Ca_OT: TIntegerField;
      CDSet1Ca_HOLI: TIntegerField;
      CDSet1Ca_NGT: TIntegerField;
      CDSet1Ca_NNGT: TIntegerField;
      CDSet1Ca_TVAC: TIntegerField;
      CDSet1Ca_No: TIntegerField;
      CDSet1OT_NM: TStringField;
      CDSet1OT_AMT: TStringField;
      CDSet1OT_WORKAT: TStringField;
      CDSet1OT_STM: TStringField;
      CDSet1HOLI_STM: TStringField;
      CDSet1NGT_STM: TStringField;
      CDSet1OT_ETM: TStringField;
      CDSet1HOLI_ETM: TStringField;
      CDSet1NGT_ETM: TStringField;
      CDSet1REM: TStringField;
      CDSet1N_EVENING: TBCDField;
      CDSet1N_NIGTH: TBCDField;
      CDSet1N_BB: TBCDField;
      CDSet1N_CC: TBCDField;
      CDSet1N_CARRYOVER: TBCDField;
      CDSet1CLT_AA: TFloatField;
      CDSet1CLT_AABBCC: TFloatField;
      CDSet1CLT_SUMCARRY: TFloatField;
      CDSet1CLT_TVAC: TFloatField;
      CDSet1CLT_TOTAL: TFloatField;
      CDSet3OT: TBCDField;
      BitBtn1: TBitBtn;
      ed_ID: TEdit;
      Label4: TLabel;
      ed_NAME: TEdit;
      cb_deptcd: TColumnComboBox;
      CDSet4: TADOQuery;
      CDSet3DEPT_CD: TStringField;
      CDSet3DEPT_NM: TStringField;
      DataSource1: TDataSource;
      CDSet2CARRYOVER: TBCDField;
      rg_1: TRadioGroup;
      RG2: TRadioGroup;
      BitBtn3: TBitBtn;
      BitBtn2: TBitBtn;
      ADOQuery1: TADOQuery;
      bbt_Preview: TBitBtn;
      bbt_print: TBitBtn;
      BitBtn4: TBitBtn;
      CDSet1GW_STEP: TStringField;
      CDSet1GW_DOCID: TStringField;
      ed_OT: TNumEdit;
      ed_NGT: TNumEdit;
      ed_HOLI: TNumEdit;
      ed_NNGT: TNumEdit;
      ed_TVAC: TNumEdit;
      ed_NCC: TNumEdit;
      bbt_find: TBitBtn;
      bbt_close: TBitBtn;
      GroupBox2: TGroupBox;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_closeClick(Sender: TObject);
      procedure bbt_findClick(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbt_inputClick(Sender: TObject);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure DTP1Change(Sender: TObject);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
      procedure CDSet1DTEChange(Sender: TField);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure rg_1Click(Sender: TObject);
      procedure cbb_DeptChange(Sender: TObject);
      procedure ed_NAMEChange(Sender: TObject);
      procedure CDSet2AfterOpen(DataSet: TDataSet);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure RG1Click(Sender: TObject);
      procedure CDSet1OTChange(Sender: TField);
      procedure CDSet1APPR_YNChange(Sender: TField);
      procedure DTP2Change(Sender: TObject);
      procedure DTP3Change(Sender: TObject);
      procedure DBGrid1ColEnter(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure BitBtn1Click(Sender: TObject);
      procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure BitBtn2Click(Sender: TObject);
      procedure BitBtn3Click(Sender: TObject);
      procedure bbt_printClick(Sender: TObject);
      procedure BitBtn4Click(Sender: TObject);
   private
      chk, chk2: Boolean;
      st_DeptCd: TStringList;
      gb_Date, iResult: string;
      procedure ReadOnly_True;
      procedure ReadOnly_False;
      { Private declarations }
      procedure GA8891R_CDSet1_Open_Procedure;
   public
      { Public declarations }
   end;

var
   GA5650S: TGA5650S;

implementation

uses
   GA1000T, GA1001T, GADMCOT, PCLASS2, mUtils, GWFuncs , GA8891B;

{$R *.DFM}

procedure TGA5650S.FormShow(Sender: TObject);
begin
   st_DeptCd := TStringList.Create;

   //----------------------------------------------------------------------
   // Description	: 공통부서테이블을 조회한다.(인사사용만)
   // Relational Table: CCDEPART
   //----------------------------------------------------------------------
   with CDSet4 do
   begin
      Sql.Clear;
      Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
      Sql.Add('  WHERE GA_YN IS NOT NULL ');
      Sql.Add('  ORDER BY CONVERT(INT,GA_YN),SEQ1 ');
      Open;

      cb_deptcd.ComboItems.Clear;
      First;
      while not Eof do
      begin
         with cb_deptcd.ComboItems.Add do
         begin
            Strings.Add(Fields[1].AsString);
            Strings.Add(Fields[0].AsString);
         end;
         Next;
      end;
   end;

   with GADMCOS do
   begin
      // 현재일자
      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;
      // 직종
      CDSet005.Active := False;
      CDSet005.Active := True;

      // 직급
      CDSet007.Active := False;
      CDSet007.Active := True;

      // 현 시스템의 일자를 가져온다.
      DTP1.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP2.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP3.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   end;

   //클라이언트 데이터셋을 활성화한다.
   CDSetnm.Parameters.ParamByName('IN_ID').Value := '';
   CDSetnm.Active := True;
   cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1, s_UserDept)
end;

procedure TGA5650S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA5650S := nil;
   Action := caFree;
end;

procedure TGA5650S.bbt_closeClick(Sender: TObject);
begin
   GA5650S.Close;
   GA5650S.Free;
end;

procedure TGA5650S.GA8891R_CDSet1_Open_Procedure;
begin
   with GA8891R.CDSet1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT  A.*, B.* ');
      Sql.Add(' FROM GASPWRKT A, GAINSAMT_VIEW B, GBSALBCT C ');
      Sql.Add(' WHERE A.ID = B.ID ');
      Sql.Add('   AND A.ID = C.ID ');
      if (RG2.ItemIndex = 1) then
         Sql.Add('   AND C.JOBTYPE1_CD = ''1''')
      else if (RG2.ItemIndex = 2) then
         Sql.Add('   AND C.JOBTYPE1_CD IN (''4'', ''5'')');
      Sql.Add(' AND (A.DTE >= ''' + Trim(DateToStr2(DTP1.Date)) + ''' AND A.DTE <= ''' + Trim(DateToStr2(DTP2.Date)) +
         ''')  ');
      if (rg_1.ItemIndex = 1) then
         Sql.Add(' AND A.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ');
      if (Trim(ed_ID.Text) <> '') then
         Sql.Add(' AND A.ID = ' + '''' + Trim(ed_ID.Text) + ''' ');
      if RG1.ItemIndex = 1 then
         Sql.Add(' AND  (A.APPR_YN <> ''Y''  OR A.APPR_YN IS NULL) ')
      else if RG1.ItemIndex = 2 then
         Sql.Add(' AND APPR_YN = ''Y'' ');
      Sql.Add(' ORDER BY A.ID , A.DTE');
      Open;
   end;
end;

procedure TGA5650S.bbt_findClick(Sender: TObject);
var
   sString: string;
begin
   with CDSet1 do
      if (Modified) or (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo], 0) of
            mrYes:
               begin
                  CDSet1.Post;
                  Exit;
               end;
         end;

   if (rg_1.ItemIndex = 1) then
   begin
      if (cb_deptcd.Text = '') or (cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 0] = '') then
      begin
         MessageDlg('소속부서를 선택하세요.', mtWarning, [mbOk], 0);
         Exit;
      end;
   end;

   try
      pl_Wait2.Visible := True;
      Application.ProcessMessages;
      Label17.Caption := '자료조회 중 입니다...';
      Screen.Cursor := crHourGlass; //모래시계시작

      //---------------------------------------------------------------------------
     // Description	: 직원테이블을 조회한다.
      // Relational Table: GAINSAMT
      //---------------------------------------------------------------------------
      ed_OT.Clear;
      ed_HOLI.Clear;
      ed_NGT.Clear;
      ed_NNGT.Clear;
      ed_TVAC.Clear;

      //특근일자로 조회
      //---------------------------------------------------------------------------
     // Description	: 특근사항테이블을 조회한다.
      // Relational Table: GASPWRKT, GAINSAMT
      //---------------------------------------------------------------------------
      CDSet1.SQL.Clear;
      sString := ' SELECT A.*, B.NM NM '
               + ' FROM GASPWRKT A, GAINSAMT B, GBSALBCT C  '
               + ' WHERE B.ID = A.ID '
               + '   AND B.ID = C.ID ';
      if (RG2.ItemIndex = 1) then
         sString := sString + ' AND C.JOBTYPE1_CD = ''1'''
      else if (RG2.ItemIndex = 2) then
         sString := sString + ' AND C.JOBTYPE1_CD IN (''4'', ''5'')';
      if Trim(ed_ID.Text) <> '' then
         sString := sString + ' AND  A.ID = ''' + ed_ID.Text + ''' ';

      if (rg_1.ItemIndex = 1) then
         sString := sString + ' AND A.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ';

      sString := sString + ' AND (A.DTE >= ''' + Trim(DateToStr2(DTP1.Date)) + ''' AND A.DTE <= ''' +
         Trim(DateToStr2(DTP2.Date)) + ''') ';

      if RG1.ItemIndex = 1 then // 미확인
         sString := sString + ' AND (A.APPR_YN <> ''Y''  OR A.APPR_YN IS NULL)'
      else if RG1.ItemIndex = 2 then // 확인
         sString := sString + ' AND A.APPR_YN = ''Y''';

      sString := sString + ' ORDER BY A.ID,A.DTE ';
      CDSet1.SQL.Text := sString;
      CDSet1.Active := True;

      if CDSet1.IsEmpty then
      begin
         pl_Wait2.Visible := False;
         ShowMessage('자료가 없습니다.');
         Exit;
      end;

      sString := '';
      //---------------------------------------------------------------------------
      // Description	: 특근사항테이블을 조회한다.
      // Relational Table: GASPWRKT, GAINSAMT
      //---------------------------------------------------------------------------
      CDSet2.Close;
      CDSet2.SQL.Clear;
      sString :=   ' SELECT '
                 + '    SUM(OT)     OT,   '
                 + '    SUM(HOLI)   HOLI, '
                 + '    SUM(NGT)    NGT,  '
                 + '    SUM(NNGT)   NNGT, '
                 + '    SUM(TVAC)   TVAC,  '
                 + '    SUM(N_CARRYOVER)   CARRYOVER  '
                 + ' FROM GASPWRKT A, GBSALBCT B'
                 + ' WHERE 1 = 1 '
                 + '   AND A.ID = B.ID '
                 + '   AND A.ID IS NOT NULL';

      if Trim(ed_ID.Text) <> '' then
         sString := sString + ' AND A.ID = ''' + Trim(ed_ID.Text) + ''' ';
      if rg_1.ItemIndex = 1 then
         sString := sString + ' AND A.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ';

      sString := sString + ' AND (DTE >= ''' + Trim(DateToStr2(DTP1.Date)) + ''' AND DTE <= ''' +
         Trim(DateToStr2(DTP2.Date)) + ''') ';
      if (RG2.ItemIndex = 1) then
         sString := sString + ' AND B.JOBTYPE1_CD = ''1'''
      else if (RG2.ItemIndex = 2) then
         sString := sString + ' AND B.JOBTYPE1_CD IN (''4'', ''5'')';

      if RG1.ItemIndex = 1 then // 미확인
         sString := sString + ' AND (A.APPR_YN <> ''Y''  OR A.APPR_YN IS NULL)'
      else if RG1.ItemIndex = 2 then // 확인
         sString := sString + ' AND A.APPR_YN = ''Y''';

      CDSet2.SQL.Text := sString;
      CDSet2.Open;

      lbbx1.Clear;
      CDSet1.DisableControls;

      while not CDSet1.Eof do
      begin
         lbbx1.Items.Add(CDSet1.FieldByName('ID').AsString + CDSet1.FieldByName('DTE').AsString);
         CDSet1.Next;
      end;

      CDSet1.First;
      CDSet1.EnableControls;
      DBGrid1.SelectedIndex := 1;
      DBGrid1.SetFocus;

   finally
      pl_Wait2.Visible := False;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5650S.bbt_deleteClick(Sender: TObject);
var
   sID, sDTE: string;
begin
   if CDSet1.IsEmpty then
   begin
      ShowMessage('삭제할 내용이 없습니다 !');
      Exit;
   end;

   if MessageDlg('삭제하시겠습니까 ?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   with CDSet1 do
   begin
      iResult := FAllTableFieldDeleteQuery_I(CDSet1, 'GASPWRKT');

      if iResult = 'OK' then
         Delete;

      if lbbx1.Items.Indexof(sID + sDTE) >= 0 then
      begin
         lbbx1.Items.Delete(lbbx1.Items.Indexof(sID + sDTE));
      end;
   end;
end;

procedure TGA5650S.bbt_saveClick(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if CDSet1.State in [DsInsert, DsEdit] then
      begin
         CDSet1.Post;
         ShowMessage('저장하였습니다.');
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5650S.bbt_inputClick(Sender: TObject);
var
   i: Integer;
   sID: string;
begin
   if CDSet1.Active = False then
   begin
      ShowMessage('조회작업을 먼저 하십시오 !');
      Exit;
   end;

   if rg_1.ItemIndex = 1 then
   begin
      if (Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) = '') then
      begin
         ShowMessage('소속부서를 선택하세요 !');
         Exit;
      end;
   end;

   if ed_NAME.Text <> '' then
   begin
      if ed_ID.Text = '' then
      begin
         ShowMessage('성명을 입력한 후 Enter키를 누르십시오. !');
         ed_NAME.SetFocus;
         exit;
      end;
   end;

   try
      Screen.Cursor := crHourGlass;

      CDSetnm.Active := False;
      CDSetnm.Parameters.ParamByName('IN_ID').Value := ed_ID.Text;
      CDSetnm.Active := True;

      with ADOQuery1 do
      begin
        Sql.Clear;
        Sql.Add('SELECT * FROM GBSALBCT ');
        Sql.Add('WHERE ID = ' + QuotedStr(Trim(ed_ID.Text)) + ' ');
        Open;
        if (FieldByName('JOBTYPE1_CD').AsString <> '1') AND (FieldByName('JOBTYPE1_CD').AsString <> '4')
            AND (FieldByName('JOBTYPE1_CD').AsString <> '5')  then
        begin
          ShowMessage('직종을 확인하시기 바랍니다.');
          Exit;
        end;
      end;

      if CDSetnm.IsEmpty then
      begin
         ShowMessage('인사정보에 등록되지 않은 사번입니다 !');
         chk := true;
         DBGrid1.SetFocus;
         Exit;
      end;

      if (rg_1.ItemIndex = 1) and
         (CDSetnm.FieldByName('DEPT_CD').AsString <> Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1])) then
      begin
         ShowMessage('소속부서가 틀립니다 !');
         chk := true;
         Exit;
      end;

      if Length(Trim(CDSetnm.FieldByName('RET_DTE').AsString)) > 0 then
      begin
         ShowMessage('퇴직처리된 사원입니다 !');
         chk := true;
      end;

      ReadOnly_False;

      if CDSet1.Locate('ID', ed_ID.Text, []) then
      begin
         if CDSet1.Locate('DTE', DateToStr2(DTP3.Date), []) then
         begin
            sID := CDSet1.FieldByName('ID').AsString;
            if lbbx1.Items.Indexof(sID + DateToStr2(DTP3.Date)) >= 0 then
            begin
               chk := true;
               ShowMessage('이미 입력된 사항입니다 !');

               CDSet1.First;
               CDSet1.MoveBy(lbbx1.Items.Indexof(sID + DateToStr2(DTP3.Date)));
               Exit;
            end;
         end;
      end;

      chk := false;
      chk2 := true;
      CDSet1.Append;
      CDSet1.FieldByName('ID').Value          := CDSetnm.FieldByName('ID').Value;
      CDSet1.FieldByName('NM').Value          := CDSetnm.FieldByName('NM').Value;
      CDSet1.FieldByName('JOBTYPE_CD').Value  := CDSetnm.FieldByName('JOBTYPE_CD').Value;
      CDSet1.FieldByName('POSRK_CD').Value    := CDSetnm.FieldByName('POSRK_CD').Value;
      CDSet1.FieldByName('DEPT_CD').Value     := CDSetnm.FieldByName('DEPT_CD').Value;
      CDSet1.FieldByName('COST_UNT_CD').Value := CDSetnm.FieldByName('COST_UNT_CD').Value;
      CDSet1.FieldByName('DTE').AsString      := DateToStr2(DTP3.Date);
      CDSet1.FieldByName('REAPP_CLS').AsString:= 'N';
      CDSet1.FieldByName('IN_FLAG').AsString  := 'Y';
      CDSet1.FieldByName('APPR_YN').AsString  := 'Y';
      CDSet1.FieldByName('EDIT_ID').Value     := s_UserID;

      GADMCOS.CDSet_Sysdate.Active := True;
      CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;

      if lbbx1.Items.Indexof(CDSet1.FieldByName('ID').AsString + DateToStr2(DTP3.Date)) < 0 then
         lbbx1.Items.Add(CDSet1.FieldByName('ID').AsString + DateToStr2(DTP3.Date));

   finally
      Screen.Cursor := crDefault;
   end;

   DBGrid1.SelectedIndex := 8;
   DBGrid1.SetFocus;
end;

procedure TGA5650S.CDSet1NewRecord(DataSet: TDataSet);
begin
   if rg_1.ItemIndex = 1 then
   begin
      if (Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) = '') then
      begin
         ShowMessage('소속부서를 선택하세요 !');
         CDSet1.Cancel;
         Exit;
      end;
   end;

   DBGrid1.SelectedIndex := 1;
   DBGrid1.SetFocus;
end;

procedure TGA5650S.DTP1Change(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Active := False;

   if not ((DTP3.Date >= DTP1.Date) and (DTP3.Date <= DTP2.Date)) then
   begin
      DTP3.Date := DTP1.Date;
   end;
end;

procedure TGA5650S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if chk then
      Exit;

   if (DBGrid1.SelectedIndex = 1) and (Length(CDSet1.FieldByName('DTE').AsString) > 0) then
   begin
      if Key = #13 then
         DBGrid1.SelectedIndex := 8;

      Key := #0;
      Exit;
   end;

   if Key = #13 then
   begin
      if DBGrid1.SelectedIndex = (DBGrid1.FieldCount - 1) then
         DBGrid1.SelectedIndex := 1
      else
         DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1;

      if (DBGrid1.SelectedIndex = 2) and (DBGrid1.Columns[2].ReadOnly) then
      begin
         DBGrid1.SelectedIndex := 1;
      end;
   end;
end;

procedure TGA5650S.CDSet1DTEChange(Sender: TField);
var
   dDate, dSDate, dEDate: TDate;
   i: Integer;
begin
   if Length(CDSet1.FieldByName('DTE').AsString) = 8 then
   begin
      try
         dDate := StrToDate(InsertBar(CDSet1.FieldByName('DTE').AsString));

         if (dDate < DTP1.Date) or (dDate > DTP2.Date) then
         begin
            ShowMessage('조회조건의 특근일자범위를 벗어났습니다 !');
            CDSet1.FieldByName('DTE').AsString := ''; //DateToStr2(DTP3.Date);
            Exit;
         end;

         if chk2 then
         begin
            chk2 := False;
            Exit;
         end;

         for i := 0 to lbbx1.Items.Count - 1 do
         begin
            if lbbx1.Items[i] = CDSet1.FieldByName('ID').AsString + CDSet1.FieldByName('DTE').AsString then
            begin
               chk := true;
               ShowMessage('이미 입력된 사항입니다 !');

               CDSet1.Cancel;

               CDSet1.First;
               CDSet1.MoveBy(i);
               DBGrid1.SelectedIndex := 1;
               DBGrid1.SetFocus;
               Exit;
            end;
         end;

         {
         for i := 0 to lbbx1.Items.Count-1 do
         begin
           if lbbx1.Items[i] = CDSet1.FieldByName('ID').AsString+CDSet1.FieldByName('DTE').AsString) then
           begin
             ShowMessage('같은 일자가 입력되었습니다 !');

             if lbbx1.Items.Indexof(CDSet1.FieldByName('ID').AsString+CDSet1.FieldByName('DTE').AsString) < 0 then
             begin
               lbbx1.Items.Add(CDSet1.FieldByName('ID').AsString+CDSet1.FieldByName('DTE').AsString);
             end;

             DBGrid1.SelectedIndex := 1;
             DBGrid1.SetFocus;
           end;
         end;
         }
         if lbbx1.Items.Indexof(CDSet1.FieldByName('ID').AsString + gb_Date) >= 0 then
            lbbx1.Items[lbbx1.Items.Indexof(CDSet1.FieldByName('ID').AsString + gb_Date)] :=
               CDSet1.FieldByName('ID').AsString + CDSet1.FieldByName('DTE').AsString;

         //if lbbx1.Items.Indexof(CDSet1.FieldByName('ID').AsString+CDSet1.FieldByName('DTE').AsString) < 0 then
         //  lbbx1.Items.Add(CDSet1.FieldByName('ID').AsString+CDSet1.FieldByName('DTE').AsString);
      except
         ShowMessage('올바른 날짜형식이 아닙니다 !');
         CDSet1.FieldByName('DTE').AsString := '';
         Exit;
      end;
   end;
end;

procedure TGA5650S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet1 do
      if (Modified) or (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo, mbCancel], 0) of
            mrYes: bbt_saveClick(Sender);
            mrCancel: CanClose := False;
         end;
end;

procedure TGA5650S.rg_1Click(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Active := False;
end;

procedure TGA5650S.ReadOnly_True;
begin
   DBGrid1.Columns[1].ReadOnly  := True;
   DBGrid1.Columns[7].ReadOnly  := True;
   DBGrid1.Columns[8].ReadOnly  := True;
   DBGrid1.Columns[9].ReadOnly  := True;
   DBGrid1.Columns[10].ReadOnly := True;
   DBGrid1.Columns[11].ReadOnly := True;
   DBGrid1.Columns[12].ReadOnly := True;

end;

procedure TGA5650S.ReadOnly_False;
begin
   DBGrid1.Columns[1].ReadOnly  := False;
   DBGrid1.Columns[7].ReadOnly  := False;
   DBGrid1.Columns[8].ReadOnly  := False;
   DBGrid1.Columns[9].ReadOnly  := False;
   DBGrid1.Columns[10].ReadOnly := False;
   DBGrid1.Columns[11].ReadOnly := False;
   DBGrid1.Columns[12].ReadOnly := False;
end;

procedure TGA5650S.cbb_DeptChange(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Active := False;
end;

procedure TGA5650S.ed_NAMEChange(Sender: TObject);
begin
   if Length(Trim(ed_NAME.Text)) = 0 then
      ed_ID.Clear;
end;

procedure TGA5650S.CDSet2AfterOpen(DataSet: TDataSet);
begin
   ed_OT.Clear;
   ed_HOLI.Clear;
   ed_NGT.Clear;
   ed_NNGT.Clear;
   ed_TVAC.Clear;
   ed_NCC.Clear;

   ed_OT.Value   := (DataSet.FieldByName('OT').AsFloat);
   ed_HOLI.Value := (DataSet.FieldByName('HOLI').AsFloat);
   ed_NGT.Value  := (DataSet.FieldByName('NGT').AsFloat);
   ed_NNGT.Value := (DataSet.FieldByName('NNGT').AsFloat);
   ed_TVAC.Value := (DataSet.FieldByName('TVAC').AsFloat);
   ed_NCC.Value  := (DataSet.FieldByName('CARRYOVER').AsFloat);
end;

procedure TGA5650S.CDSet1AfterClose(DataSet: TDataSet);
begin
   ed_OT.Clear;
   ed_HOLI.Clear;
   ed_NGT.Clear;
   ed_NNGT.Clear;
   ed_TVAC.Clear;
   ed_NCC.Clear;
end;

procedure TGA5650S.CDSet1CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('Ca_NO').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGA5650S.DBGrid1DrawColumnCell(Sender: TObject;
   const Rect: TRect; DataCol: Integer; Column: TColumn;
   State: TGridDrawState);
begin
   if (Sender as TDBGrid).DataSource.DataSet.FieldByName('APPR_YN').AsString = 'Y' then
   begin
      if (DataCol = 1) or (DataCol = 14) then
      begin
         with (Sender as TDBGrid).Canvas do
         begin
            Brush.Color := $0080FF00;
            FillRect(Rect);
            TextOut(Rect.Left, Rect.Top, Column.Field.Text);
         end;
      end;
   end;
end;

procedure TGA5650S.RG1Click(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Active := False;
end;

procedure TGA5650S.CDSet1OTChange(Sender: TField);
var
   TempBookmark: TBookMark;
   iOT, Cnt: Integer;
   sString, sID, sDate: string;
begin
   if not CHK1.Checked then
      Exit;

   try
      CDSet1.DisableControls;
      TempBookmark := CDSet1.GetBookmark;

      with CDSet1 do
      begin
         sID := FieldByName('ID').AsString;
         sDate := Copy(FieldByName('DTE').AsString, 1, 6);
         iOT := FieldByName('OT').AsInteger;

         First;

         sString := '';
         while not Eof do
         begin
            if (sID = FieldByName('ID').AsString) and (Pos(sDate, FieldByName('DTE').AsString) > 0) then
            begin
               if sString = '' then
               begin
                  sString := 'AND DTE NOT IN (' + '''' + FieldByName('DTE').AsString + '''';
               end
               else
               begin
                  sString := sString + ',' + '''' + FieldByName('DTE').AsString + '''';
               end;
            end;
            Next;
         end;

         if sString <> '' then
            sString := sString + ')';

         //---------------------------------------------------------------------------
         // Description	: 특근사항테이블을 조회한다.
         // Relational Table: GASPWRKT, GAINSAMT
         //---------------------------------------------------------------------------
         CDSet3.SQL.Clear;
         CDSet3.SQL.Text :=  ' SELECT SUM(OT) OT '
                           + ' FROM GASPWRKT '
                           + ' WHERE ID = ISNULL(''' + CDSet1.FieldByName('ID').Value + ''',' + 'ID ) '
                           + ' AND  DTE LIKE ''' + sString + '%'' '
                           + ' AND  IN_FLAG = ''Y''';
         CDSet3.Open;

         Cnt := CDSet3.FieldByName('OT').Value;

         First;
         while not Eof do
         begin
            if (sID = FieldByName('ID').AsString) and (Pos(sDate, FieldByName('DTE').AsString) > 0) then
               Cnt := Cnt + FieldByName('OT').AsInteger;
            Next;
         end;

         if Cnt > 48 then
         begin
            iOT := Cnt - iOT;
            ShowMessage('한달에 48시간을 초과할 수 없습니다 !' + #13 +
                         Copy(sDate, 5, 2) + '월의 시간외 총시간은 ' + IntToStr(iOT) + '입니다 !');
            if FieldByName('APPR_YN').AsString = 'Y' then
            begin
               Edit;
               FieldByName('APPR_YN').AsString := 'N';
            end;
         end;

         GotoBookmark(TempBookmark);
         FreeBookmark(TempBookmark);
      end;

   finally
      CDSet1.EnableControls;
   end;
end;

procedure TGA5650S.CDSet1APPR_YNChange(Sender: TField);
var
   TempBookmark: TBookMark;
   iOT, Cnt: Integer;
   sString, sID, sDate: string;
begin
   if CHK1.Checked = False then
      Exit;

   if CDSet1APPR_YN.Value <> 'Y' then
      Exit;

   try
      CDSet1.DisableControls;
      TempBookmark := CDSet1.GetBookmark;

      with CDSet1 do
      begin
         sID := FieldByName('ID').AsString;
         sDate := Copy(FieldByName('DTE').AsString, 1, 6);
         iOT := FieldByName('OT').AsInteger;
         First;

         sString := '';
         while not Eof do
         begin
            if (sID = FieldByName('ID').AsString) and (Pos(sDate, FieldByName('DTE').AsString) > 0) then
            begin
               if sString = '' then
                  sString := ' AND DTE NOT IN (''' + FieldByName('DTE').AsString + ''' '
               else
                  sString := sString + ',' + '''' + FieldByName('DTE').AsString + ''' '
            end;
            Next;
         end;

         if sString <> '' then
            sString := sString + ')';

         //---------------------------------------------------------------------------
         // Description	: 특근사항테이블을 조회한다.
         // Relational Table: GASPWRKT, GAINSAMT
         //---------------------------------------------------------------------------
         CDSet3.SQL.Clear;
         CDSet3.SQL.Text := ' SELECT SUM(OT) OT '
                          + ' FROM GASPWRKT '
                          + ' WHERE ID = ''' + CDSet1.FieldByName('ID').Value + ''' '
                          + ' AND  DTE LIKE ''' + Copy(CDSet1.FieldByName('DTE').AsString, 1, 6) + '%'''
                          + sString;

         CDSet3.Open;

         Cnt := CDSet3.FieldByName('OT').AsInteger;

         First;
         while not Eof do
         begin
            if (sID = FieldByName('ID').AsString) and (Pos(sDate, FieldByName('DTE').AsString) > 0) then
               Cnt := Cnt + FieldByName('OT').AsInteger;
            Next;
         end;

         if Cnt > 48 then
         begin
            ShowMessage('한달에 48시간을 초과할 수 없습니다 !' + #13 +
                         Copy(sDate, 5, 2) + '월의 시간외 총시간은 ' + IntToStr(Cnt) + '입니다 !');
            Edit;
            FieldByName('APPR_YN').AsString := 'N';
         end;

         GotoBookmark(TempBookmark);
         FreeBookmark(TempBookmark);
      end;

   finally
      CDSet1.EnableControls;
   end;
end;

procedure TGA5650S.DTP2Change(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Active := False;

   if not ((DTP3.Date >= DTP1.Date) and (DTP3.Date <= DTP2.Date)) then
   begin
      DTP3.Date := DTP1.Date;
   end;
end;

procedure TGA5650S.DTP3Change(Sender: TObject);
begin
   if not ((DTP3.Date >= DTP1.Date) and (DTP3.Date <= DTP2.Date)) then
   begin
      Showmessage('입력할 특근일자는 조회기간안에 있어야 합니다 !');
      DTP3.Date := DTP1.Date;
   end;
end;

procedure TGA5650S.DBGrid1ColEnter(Sender: TObject);
begin
   gb_Date := CDSet1.FieldByName('DTE').AsString;
end;

procedure TGA5650S.CDSet1BeforePost(DataSet: TDataSet);
begin
   try
      Screen.Cursor := crHourGlass;

      GADMCOS.CDSet_Sysdate.Active := True;
      CDSet1.FieldByName('EDIT_ID').Value  := s_UserId;
      CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
      GADMCOS.CDSet_Sysdate.Active := False;
      CDSet1.FieldByName('GW_STEP').AsString := '0';

      if CDSet1.State in [DsInsert] then
         iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GASPWRKT')
      else if CDSet1.State in [DsEdit] then
         iResult := FAllTableFieldUpdateQuery_I(CDSet1, 'GASPWRKT');

      if iResult <> 'OK' then
         CDSet1.Cancel;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5650S.BitBtn1Click(Sender: TObject);
begin
   if CDSet1.IsEmpty then
      exit;
   CDSToExcel(CDSet1);
end;

procedure TGA5650S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   sString: string;
begin
   if (Key = VK_Return) then
   begin
      if (Length(Trim(ed_NAME.Text)) = 0) then
      begin
         ShowMessage('성명을 입력후 Enter키를 누르십시오.!');
         ed_NAME.SetFocus;
         exit;
      end;

      try
         Screen.Cursor := crHourGlass;

         GA1001S := TGA1001S.Create(Application);
         GA1001S.CDSetnm.Close;
         GA1001S.CDSetnm.SQL.Clear;

         sString :=   ' SELECT          '
                    + '    ID,	        ' //*Y*/	/*개인번호*/
                    + '    NM,		      ' //*성명*/
                    + '    SSN,		      ' //*주민등록번호*/
                    + '    JOBTYPE_CD,	' //*현재직종코드*/
                    + '    POSRK_CD,	  ' //*현재직급코드*/
                    + '    DEPT_CD,     '
                    + '    RET_DTE      '
                    + 'FROM GAINSAMT    '
                    + 'WHERE NM LIKE ''' + Trim(ed_NAME.Text) + '%'''
                    + '   OR ID LIKE ''' + Trim(ed_NAME.Text) + '%''';

         GA1001S.CDSetnm.SQL.Text := sString;
         GA1001S.CDSetnm.Open;

         if GA1001S.CDSetnm.IsEmpty then
         begin
            ShowMessage('동일명이 없습니다 !');
            GA1001S.Free;
            Exit;
         end;

         //동명이인이 없을경우 조회한다
         if (GA1001S.CDSetnm.RecordCount = 1) then
         begin
            ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
            ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
            GA1001S.Free;
            exit;
         end;
         //동명이인이 있을 경우 화면을 띄운다
         if GA1001S.ShowModal = mrOk then
         begin
            ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
            ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
            GA1001S.Free;
         end;

      finally
         Screen.Cursor := crDefault;
      end;
   end;
end;

procedure TGA5650S.DBGrid1DblClick(Sender: TObject);
begin
   if CDSet1.IsEmpty then
      Exit;

   try
      Screen.Cursor := crHourGlass;

      if GA1000S = nil then
      begin
         GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

         GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
         GA1000S.bbt_findClick(Sender);
         GA1000S.show;
      end
      else
      begin
         GA1000S.WindowState := wsNormal;

         GA1000S.CDSetnm.Active := False;
         GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
         GA1000S.bbt_findClick(Sender);
         GA1000S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5650S.BitBtn2Click(Sender: TObject);
var
   m_DEPT_CD, m_SDTE, m_EDTE, m_ID, m_CLS_CD: string;
begin
   if CDSet1.IsEmpty then
      Exit;
   m_DEPT_CD := '';
   m_SDTE := '';
   m_EDTE := '';
   m_ID := '';
   m_CLS_CD := '';

   m_SDTE := DateToStr2(DTP1.Date);
   m_EDTE := DateToStr2(DTP2.Date);

   // 조회조건 소속부서
   if (rg_1.ItemIndex = 0) then
      m_DEPT_CD := ''
   else
      m_DEPT_CD := Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]);
   //개인별조회
   if (Trim(ed_ID.Text) = '') then
      m_ID := ''
   else
      m_ID := Trim(ed_ID.Text);

   try
      Screen.Cursor := crHourGlass;

      with ADOQuery1 do
      begin
         Sql.Clear;
         Sql.Add(' UPDATE GASPWRKT SET ');
         Sql.Add('  APPR_YN = ''Y'' ');
         Sql.Add(' WHERE 1 = 1 ');
         if Trim(m_DEPT_CD) <> '' then
            Sql.Add(' AND DEPT_CD = ''' + m_DEPT_CD + ''' ');
         if (Trim(m_SDTE) <> '') and (Trim(m_EDTE) <> '') then
            Sql.Add(' AND DTE BETWEEN ''' + m_SDTE + ''' AND ''' + m_EDTE + ''' ');
         if Trim(m_ID) <> '' then
            Sql.Add(' AND ID = ''' + m_ID + ''' ');
         if RG2.ItemIndex = 1 then
            Sql.Add(' AND ID IN (SELECT  ID FROM GBSALBCT WHERE JOBTYPE1_CD = ''1'' )')
         else if RG2.ItemIndex = 2 then
            Sql.Add(' AND ID IN (SELECT  ID FROM GBSALBCT WHERE JOBTYPE1_CD IN (''4'', ''5'') )');
         ExecSql;
      end;
      bbt_findClick(nil);
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5650S.BitBtn3Click(Sender: TObject);
var
   m_DEPT_CD, m_SDTE, m_EDTE, m_ID, m_CLS_CD: string;
begin
   if CDSet1.IsEmpty then
      Exit;
   m_DEPT_CD := '';
   m_SDTE := '';
   m_EDTE := '';
   m_ID := '';
   m_CLS_CD := '';

   m_SDTE := DateToStr2(DTP1.Date);
   m_EDTE := DateToStr2(DTP2.Date);

   // 조회조건 소속부서
   if (rg_1.ItemIndex = 0) then
      m_DEPT_CD := ''
   else
      m_DEPT_CD := Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]);
   //개인별조회
   if (Trim(ed_ID.Text) = '') then
      m_ID := ''
   else
      m_ID := Trim(ed_ID.Text);

   try
      Screen.Cursor := crHourGlass;

      with ADOQuery1 do
      begin
         Sql.Clear;
         Sql.Add(' UPDATE GASPWRKT SET ');
         Sql.Add('  APPR_YN = ''N'' ');
         Sql.Add(' WHERE 1 = 1 ');
         if Trim(m_DEPT_CD) <> '' then
            Sql.Add(' AND DEPT_CD = ''' + m_DEPT_CD + ''' ');
         if (Trim(m_SDTE) <> '') and (Trim(m_EDTE) <> '') then
            Sql.Add(' AND DTE BETWEEN ''' + m_SDTE + ''' AND ''' + m_EDTE + ''' ');
         if Trim(m_ID) <> '' then
            Sql.Add(' AND ID = ''' + m_ID + ''' ');
         if RG2.ItemIndex = 1 then
            Sql.Add(' AND ID IN (SELECT  ID FROM GBSALBCT WHERE JOBTYPE1_CD = ''1'' )')
         else if RG2.ItemIndex = 2 then
            Sql.Add(' AND ID IN (SELECT  ID FROM GBSALBCT WHERE JOBTYPE1_CD IN (''4'', ''5'') )');
         ExecSql;
      end;
      bbt_findClick(nil);
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5650S.bbt_printClick(Sender: TObject);
var
   i: Integer;
   Year_Month: string;
begin
   if (CDSet1.Active = False) or (CDSet1.IsEmpty) then
   begin
      ShowMessage('<안내> 데이터가 존재하지 않습니다.' + #13
                + '데이터를 조회하신후 인쇄버튼을 누르세요!');
      Exit;
   end;

   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
      begin
         ShowMessage('변경사항이 있습니다 !+'#13 + '먼저, 저장을 하십시오...');
         Exit;
      end;

   try
      Screen.Cursor := crHourGlass; //모래시계시작

      GA8891R := TGA8891R.create(Application);
      GA8891R.QuickRep1.PreviewInitialState := wsMaximized;
      GA8891R_CDSet1_Open_Procedure;

      GADMCOS.CDSet_Sysdate.Active := True;
      GA8891R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                             + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                             + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

      if (Sender as TBitBtn).Tag = 1 then
      begin
         Screen.Cursor := crDefault;
         GA8891R.QuickRep1.Preview;
      end
      else if (Sender as TBitBtn).Tag = 2 then
         GA8891R.QuickRep1.Print;

      GA8891R.Free;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5650S.BitBtn4Click(Sender: TObject);
begin
   ReportSend2GW('OT', CDSet1, 'GASPWRKT', True);
end;

end.

