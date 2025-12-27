// 프로그램명 : 부서별단시간근무자근무시간입력(GA5700S)
unit GA5700T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Spin, StdCtrls, Mask, Grids, DBGrids, ComCtrls, Buttons, ExtCtrls,
   DBGridEH, DBCtrls, Db, ADODB, Excels, AdvCombo, ColCombo;

type
   TGA5700S = class(TForm)
      DSnm: TDataSource;
      DS1: TDataSource;
      DBGrid1: TDBGrid;
      Panel2: TPanel;
      GroupBox1: TGroupBox;
      Label14: TLabel;
      Label2: TLabel;
      Label7: TLabel;
      SpinEditYY: TSpinEdit;
      SpinEditMM: TSpinEdit;
      Panel4: TPanel;
      DBNavigator1: TDBNavigator;
      pl_Wait2: TPanel;
      Label17: TLabel;
      Animate1: TAnimate;
      RG1: TRadioGroup;
      Panel11: TPanel;
      Panel8: TPanel;
      StatusBar1: TStatusBar;
      CDSetnm: TADOQuery;
      CDSet1: TADOQuery;
      CDSet1ID: TStringField;
      CDSet1NM: TStringField;
      CDSet1Lu_POSRK_CD: TStringField;
      CDSet1REM: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1YR_MON: TStringField;
      CDSet1POSRK_CD: TStringField;
      CDSet1APPR_ID: TStringField;
      CDSet1APPR_YN: TStringField;
      CDSet1MON_YN: TStringField;
      CDSet1Ca_AMT: TFloatField;
      CDSet1JOBTYPE_CD: TStringField;
      CDSetnmID: TStringField;
      CDSetnmNM: TStringField;
      CDSet1PTMPY: TBCDField;
      CDSet1SUMMARY: TBCDField;
      CDSet1EDIT_DTE: TStringField;
      CDSet1EDIT_ID: TStringField;
      CDSet1ALW: TBCDField;
      CDSet1NORMAL: TBCDField;
      CDSet1NGT: TBCDField;
      CDSet1HOLI_CNT: TBCDField;
      CDSet1SUPPAMT: TBCDField;
      CDSet1CONT_WKTM: TBCDField;
      CDSet1COST_UNT_CD: TStringField;
      AdvExcel1: TAdvExcel;
      bbt_input: TBitBtn;
      bbt_delete: TBitBtn;
      bbt_save: TBitBtn;
      bbt_Preview: TBitBtn;
      BitBtn1: TBitBtn;
      bbt_print: TBitBtn;
      Label1: TLabel;
      ed_NAME: TEdit;
      ed_ID: TEdit;
      Memo1: TMemo;
      CDSetnmITM_MN: TBCDField;
      CDSetnmPOSRK_CD: TStringField;
      CDSetnmDEPT_CD: TStringField;
      CDSetnmCOST_UNT_CD: TStringField;
      CDSetnmJOBTYPE_CD: TStringField;
      CDSetnmRET_DTE: TStringField;
      cb_deptcd: TColumnComboBox;
      CDSet3: TADOQuery;
      CDSet3DEPT_CD: TStringField;
      CDSet3DEPT_NM: TStringField;
      CDSet1GW_STEP: TStringField;
      CDSet1GW_DOCID: TStringField;
      BitBtn4: TBitBtn;
      CDSet1PAY_MON: TStringField;
      CDSet1PMMPY: TBCDField;
      CDSet1MONGBN: TStringField;
      CDSet1Ca_SUM: TFloatField;
      bbt_find: TBitBtn;
      bbt_close: TBitBtn;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_closeClick(Sender: TObject);
      procedure bbt_printClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbt_findClick(Sender: TObject);
      procedure bbt_inputClick(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure CDSet1PTMPYChange(Sender: TField);
      procedure CDSet1ALWChange(Sender: TField);
      procedure CDSet1NORMALChange(Sender: TField);
      procedure CDSet1NGTChange(Sender: TField);
      procedure CDSet1HOLI_CNTChange(Sender: TField);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure SpinEditYYChange(Sender: TObject);
      procedure SpinEditMMChange(Sender: TObject);
      procedure CDSet1BeforeClose(DataSet: TDataSet);
      procedure RG1Click(Sender: TObject);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
                                      DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure CDSet1BeforeDelete(DataSet: TDataSet);
      procedure BitBtn1Click(Sender: TObject);
      procedure ed_NAMEChange(Sender: TObject);
      procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
      procedure FormKeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
      procedure cb_deptcdKeyDown(Sender: TObject; var Key: Word;   Shift: TShiftState);

    procedure BitBtn4Click(Sender: TObject);
   private
          { Private declarations }
      st_DeptCd: TStringList;
      rc: integer;
      iResult: string;
      procedure ReadOnly_True;
      procedure ReadOnly_False;
      procedure CDSet_CDSetnm_Open_procedure(ID: string);
   public
          { Public declarations }
   end;

var
   GA5700S: TGA5700S;

implementation

uses
   GA1000T,   GWFuncs , GA1001T, GA8893B,  GADMCOT,   PCLASS2,   mUtils   ;

{$R *.DFM}

procedure TGA5700S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA5700S := nil;
   Action  := caFree;
end;

procedure TGA5700S.bbt_closeClick(Sender: TObject);
begin
   GA5700S.Close;
   GA5700S.Free;
end;


procedure TGA5700S.FormShow(Sender: TObject);
begin
   st_DeptCd := TStringList.Create;

   with CDSet3 do
   begin
      Sql.Clear;
      Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
      Sql.Add('  WHERE GA_YN IS NOT NULL                 ');
      Sql.Add('  ORDER BY DEPT_NM                        ');
      Memo1.Text := Sql.Text;
      Open;
      cb_deptcd.ComboItems.Clear;

      First;
      while not Eof do
      begin
         with cb_deptcd.ComboItems.Add do
         begin
            Strings.Add(FieldByName('DEPT_NM').AsString);
            Strings.Add(FieldByName('DEPT_CD').AsString);
         end;
         Next;
      end;
   end;

   GADMCOS.CDSet_Sysdate.Active := False;
   GADMCOS.CDSet_Sysdate.Active := True;

   SpinEditYY.Value := StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
   SpinEditMM.Value := StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value);


   cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1, s_UserDept);

//   if (s_UserId <> '2009073')  then
//   if (s_UserId <> '2015114')  then    //2015.07.16
   if (s_UserId <> '2015114') and (s_UserId <> '2017147') then        //2016.02.22
   begin
      cb_deptcd.Enabled := False;
   end
   else
   begin
      cb_deptcd.Enabled := True;
   end;

   if GADMCOS.CDSet007.Active = False then GADMCOS.CDSet007.Active := True;
   if GADMCOS.CDSet099.Active = False then GADMCOS.CDSet099.Active := True;

end;

procedure TGA5700S.bbt_printClick(Sender: TObject);
begin
   if (CDSet1.Active = False) or (CDSet1.IsEmpty) then
   begin
      ShowMessage('데이터가 존재하지 않습니다.' + #13
                + '데이터를 조회하신후 인쇄버튼을 누르세요!');
      Exit;
   end;

   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
      begin
         ShowMessage('변경사항이 있습니다 !' + #13 + '먼저, 저장을 하십시오...');
         Exit;
      end;

   try
      Screen.Cursor := crHourGlass; //모래시계시작

      GA8893R := TGA8893R.create(Application);
      GA8893R.QuickRep1.PreviewInitialState := wsMaximized;
      Screen.Cursor := crDefault; //모래시계끝

      GA8893R.QRlbl_yr.Caption   := IntToStr(SpinEditYY.Value);
      GA8893R.QRlbl_mon.Caption  := IntToStr(SpinEditMM.Value);
      GA8893R.QRlbl_yr1.Caption  := IntToStr(SpinEditYY.Value);
      GA8893R.QRlbl_mon1.Caption := IntToStr(SpinEditMM.Value);
      GA8893R.QRlbl_date_start.Caption := IntToStr(SpinEditYY.Value) + '년 '
                                        + IntToStr(SpinEditMM.Value) + '월 1일';
      GA8893R.QRlbl_date_End.Caption := kcStrDateMonthDays(SpinEditMM.Value, SpinEditYY.Value);

      GADMCOS.CDSet_Sysdate.Active := True;
      GA8893R.QRLabel38.Caption    := s_UserNm;
      GA8893R.QRlbl_dept1.Caption  := cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 0];

      GA8893R.QRlbl_dept3.Caption := cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 0] + '장 (인)';
      GA8893R.QRLblEdit.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                         + '년 ' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                         + '월 ' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value
                         + '일';

      if (Sender as TBitBtn).Tag = 1 then
      begin
         GA8893R.QuickRep1.Preview;
         GA8893R.Close;
      end
      else if (Sender as TBitBtn).Tag = 2 then
      begin
         GA8893R.QuickRep1.Print;
         GA8893R.Close;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5700S.bbt_findClick(Sender: TObject);
var
   Year_Month, sString: string;
begin
   if (Trim(cb_deptcd.Text) = '') then
   begin
      ShowMessage('소속부서를 선택하세요 !');
      cb_deptcd.SetFocus;
      Exit;
   end;

   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo], 0) of
            mrYes: begin
                  with CDSet1 do
                  begin
                     Post;
                  end;
                  if iResult = 'OK' then ShowMessage('저장 되었습니다 !');
                  Exit;
               end;
         end;

   try
      pl_Wait2.Visible := True;
      Application.ProcessMessages;

      Screen.Cursor := crSqlWait;

          //------------------------------------------------------------------------------+
          //	RPC Name	: gaa_sel_GAHRWRKT5700					|
          //	Description	: 시간제근무테이블을 조회한다.				|
          //	Relational Table: GAHRWRKT, GAINSAMT					|
          //------------------------------------------------------------------------------+
      Year_Month := '';
      if (Length(SpinEditMM.Text) = 1) then
         SpinEditMM.Text := '0' + SpinEditMM.Text;

      with CDSet1 do
      begin
         Sql.Clear;
         Sql.Add('    SELECT  A.* , B.NM NM, ' + QuotedStr(SpinEditYY.Text + SpinEditMM.Text) + ' PAY_MON ');
         Sql.Add('    FROM GAHRWRKT A, GAINSAMT B ');
         Sql.Add('    WHERE A.ID *= B.ID ');
         Sql.Add('    AND A.JOBTYPE_CD in (''61'', ''62'') ');
         Sql.Add('    AND A.YR_MON = ''' + SpinEditYY.Text + SpinEditMM.Text + ''' ');
         if (s_UserDept <> '') then
         Sql.Add('   AND A.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ');
         if RG1.ItemIndex = 1 then
            Sql.Add('  AND APPR_YN <> ''Y'' ')
         else if RG1.ItemIndex = 2 then
            Sql.Add('  AND APPR_YN = ''Y'' ');
         Sql.Add('ORDER BY A.DEPT_CD,A.ID ');
         Memo1.Text := '';
         Memo1.Text := Sql.Text;
         Open;
      end;

      Screen.Cursor := crDefault;
      if CDSet1.IsEmpty then
      begin
         pl_Wait2.Visible := False;

         ShowMessage('자료가 없습니다.');
         Exit;
      end;
      DBGrid1.SelectedIndex := 0;
      DBGrid1.SetFocus;
   finally
      pl_Wait2.Visible := False;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5700S.CDSet_CDSetnm_Open_procedure(ID: string);
begin
   with CDSetnm do
   begin
      Sql.clear;

      Sql.Add(' SELECT A.ID,A.NM,A.POSRK_CD,A.JOBTYPE_CD,A.COST_UNT_CD,A.DEPT_CD,B.ITM_MN,A.RET_DTE ');
      Sql.Add(' FROM GAINSAMT A ,GBPYNMMT B ');
      Sql.Add(' WHERE A.ID = ' + '''' + Trim(ID) + ''' ');
      Sql.Add('   AND B.ITM_LAR_CD = ''EA'' ');
      Sql.Add('   AND A.POSRK_CD *= B.ITM_SMA_CD ');
      Open;
   end;
end;

procedure TGA5700S.bbt_inputClick(Sender: TObject);
begin
   if CDSet1.Active = False then
   begin
      ShowMessage('조회작업을 먼저 하십시오 !');
      Exit;
   end;

   if (Trim(cb_deptcd.Text) = '') then
   begin
      ShowMessage('소속부서를 선택하세요 !');
      cb_deptcd.SetFocus;
      Exit;
   end;

   if Trim(ed_NAME.Text) = '' then
   begin
      ShowMessage('성명을 입력한 후 Enter 키를 누르십시오. !');
      ed_NAME.SetFocus;
      Exit;
   end;

   try
      Screen.Cursor := crHourGlass;
          //----------------------------------------------------------------------
          // Description	: 직원을 조회한다.
          // Relational Table: GAINSAMT
          //----------------------------------------------------------------------
      CDSet_CDSetnm_Open_procedure(ed_ID.Text);

      if CDSetnm.IsEmpty then
      begin
         MessageDlg('인사정보에 등록되지 않은 사번입니다 !', mtWarning, [mbOk], 0);
         Exit;
      end;

      if (CDSetnm.FieldByName('JOBTYPE_CD').AsString <> '61') and (CDSetnm.FieldByName('JOBTYPE_CD').AsString <> '62') then
      begin
         MessageDlg('단시간근무자가 아닙니다 !', mtWarning, [mbOk], 0);
         Exit;
      end;

      if Length(Trim(CDSetnm.FieldByName('RET_DTE').AsString)) > 0 then
      begin
         MessageDlg('퇴직처리된 사원입니다 !', mtWarning, [mbOk], 0);
         Exit;
      end;

      CDSet1.Append;
      CDSet1.FieldByName('ID').AsString         := CDSetnm.FieldByName('ID').AsString;
      CDSet1.FieldByName('NM').AsString         := CDSetnm.FieldByName('NM').AsString;
      CDSet1.FieldByName('POSRK_CD').AsString   := CDSetnm.FieldByName('POSRK_CD').AsString;
      CDSet1.FieldByName('JOBTYPE_CD').AsString := CDSetnm.FieldByName('JOBTYPE_CD').AsString;
      CDSet1.FieldByName('DEPT_CD').AsString    := CDSetnm.FieldByName('DEPT_CD').AsString;
      CDSet1.FieldByName('COST_UNT_CD').AsString:= CDSetnm.FieldByName('COST_UNT_CD').AsString;
      CDSet1.FieldByName('PTMPY').AsString      := CDSetnm.FieldByName('ITM_MN').AsString;
      CDSet1.FieldByName('MONGBN').Value        := '0';

      {월의 자릿수가 1자리면서 값이 10보다 작을때 앞에 '0'을 붙여주기 위해}
      if (Length(SpinEditMM.Text) = 1) and (SpinEditMM.Value < 10) then
         SpinEditMM.Text := '0' + SpinEditMM.Text;

      CDSet1.FieldByName('YR_MON').Value := SpinEditYY.Text + SpinEditMM.Text;

      ed_NAME.Clear;
      ed_ID.Clear;

      DBGrid1.SelectedIndex := 3;
      DBGrid1.SetFocus;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5700S.bbt_deleteClick(Sender: TObject);
begin
   if CDSet1.IsEmpty then
   begin
      ShowMessage('삭제할 내용이 없습니다 !');
      Exit;
   end;

   with CDSet1 do
   begin
      if FieldByName('APPR_YN').AsString = 'Y' then
      begin
         ShowMessage('확인된 초과근무는 삭제가 않됩니다 !');
         Exit;
      end;
   end;

   if MessageDlg('삭제하시겠습니까 ?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   with CDSet1 do
   begin
      iResult := FAllTableFieldDeleteQuery_I(CDSet1, 'GAHRWRKT');
      if iResult = 'OK' then
      begin
         Delete;
         ShowMessage('삭제되었습니다 !');
      end;
   end;
end;

procedure TGA5700S.bbt_saveClick(Sender: TObject);
begin
   if (CDSet1.State in [dsEdit, dsInsert]) then
   begin
      CDSet1.Post;

      if iResult = 'OK' then
      begin
        Showmessage('저장되었습니다.');
        bbt_findClick(bbt_find)
      end;
   end;
end;

procedure TGA5700S.CDSet1CalcFields(DataSet: TDataSet);
begin
     //근무시간계 = 통상 + 야간
   CDSet1Ca_SUM.AsFloat := CDSet1NORMAL.Value + CDSet1NGT.Value;

     // 계약시간보다 근무시간이 클경우 계약시간으로 계산한다. 추후 처리
  {   if (CDSetnmPTM_WKTM.Value <> 0) and (CDSetnmPTM_WKTM.Value < (CDSet1NORMAL.Value)) then
     begin
       CDSet1Ca_AMT.Value := (CDSetnmPTM_WKTM.Value*CDSet1PTMPY.Value)+
                             (CDSet1NGT.Value*CDSet1PTMPY.Value*1.5)+
                             ((CDSetnmPTM_WKTM.Value+CDSet1NGT.Value)*CDSet1ALW.Value)+
                             (CDSet1HOLI_CNT.Value*CDSet1PTMPY.Value);
     end
     else
  }
   begin
      CDSet1Ca_AMT.Value := (CDSet1NORMAL.Value * CDSet1PTMPY.Value) +
         (CDSet1NGT.Value * CDSet1PTMPY.Value * 1.5) +
         ((CDSet1NORMAL.Value + CDSet1NGT.Value) * CDSet1ALW.Value) +
         (CDSet1HOLI_CNT.Value * CDSet1PTMPY.Value);
   end;

   if CDSet1ALW.Value = 1660 then
   begin
      CDSet1Ca_AMT.Value := CDSet1Ca_AMT.Value + 1000;
   end

end;

procedure TGA5700S.CDSet1PTMPYChange(Sender: TField);
var
   sum: LongInt;
begin
   sum := CDSet1.FieldByName('PTMPY').AsInteger * (CDSet1NORMAL.AsInteger + CDSet1HOLI_CNT.AsInteger);

   if CDSet1NGT.AsInteger > 0 then
      sum := sum + Trunc((CDSet1.FieldByName('PTMPY').AsInteger * CDSet1NGT.AsInteger) * 1.5);

   sum := sum + CDSet1ALW.AsInteger;
   CDSet1.FieldByName('SUPPAMT').AsInteger := sum;
end;

procedure TGA5700S.CDSet1ALWChange(Sender: TField);
var
   sum: LongInt;
begin
   sum := CDSet1.FieldByName('PTMPY').AsInteger * (CDSet1NORMAL.AsInteger + CDSet1HOLI_CNT.AsInteger);

   if CDSet1NGT.AsInteger > 0 then
      sum := sum + Trunc((CDSet1.FieldByName('PTMPY').AsInteger * CDSet1NGT.AsInteger) * 1.5);

   sum := sum + CDSet1ALW.AsInteger;
   CDSet1.FieldByName('SUPPAMT').AsInteger := sum;
end;

procedure TGA5700S.CDSet1NORMALChange(Sender: TField);
var
   sum: LongInt;
begin
   sum := CDSet1.FieldByName('PTMPY').AsInteger * (CDSet1NORMAL.AsInteger + CDSet1HOLI_CNT.AsInteger);

   if CDSet1NGT.AsInteger > 0 then
      sum := sum + Trunc((CDSet1.FieldByName('PTMPY').AsInteger * CDSet1NGT.AsInteger) * 1.5);

   sum := sum + CDSet1ALW.AsInteger;
   CDSet1.FieldByName('SUPPAMT').AsInteger := sum;
end;

procedure TGA5700S.CDSet1NGTChange(Sender: TField);
var
   sum: LongInt;
begin
   sum := CDSet1.FieldByName('PTMPY').AsInteger * (CDSet1NORMAL.AsInteger + CDSet1HOLI_CNT.AsInteger);

   if CDSet1NGT.AsInteger > 0 then
      sum := sum + Trunc((CDSet1.FieldByName('PTMPY').AsInteger * CDSet1NGT.AsInteger) * 1.5);

   sum := sum + CDSet1ALW.AsInteger;
   CDSet1.FieldByName('SUPPAMT').AsInteger := sum;
end;

procedure TGA5700S.CDSet1HOLI_CNTChange(Sender: TField);
var
   sum: LongInt;
begin
   sum := CDSet1.FieldByName('PTMPY').AsInteger * (CDSet1NORMAL.AsInteger + CDSet1HOLI_CNT.AsInteger);
   if CDSet1NGT.AsInteger > 0 then
      sum := sum + Trunc((CDSet1.FieldByName('PTMPY').AsInteger * CDSet1NGT.AsInteger) * 1.5);

   sum := sum + CDSet1ALW.AsInteger;
   CDSet1.FieldByName('SUPPAMT').AsInteger := sum;
end;

procedure TGA5700S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      with DBGrid1 do
      begin
         if (SelectedIndex = 0) and (Columns[3].ReadOnly) then
         begin
            Key := #0;
            SelectedIndex := 0;
            Exit;
         end;

         if (DBGrid1.SelectedIndex = 0) and (Length(CDSet1.FieldByName('NM').AsString) > 0) then
         begin
            if Key = #13 then
               DBGrid1.SelectedIndex := 3;
            Key := #0;
            Exit;
         end;

         if (DBGrid1.SelectedIndex = 5) or (DBGrid1.SelectedIndex = 6) or (DBGrid1.SelectedIndex = 8) then
         begin
            DBGrid1.Fields[9].AsFloat := DBGrid1.Fields[3].AsInteger * (DBGrid1.Fields[5].AsInteger + DBGrid1.Fields[6].AsInteger + DBGrid1.Fields[8].AsInteger);
         end;

         Key := #0;
         if SelectedIndex = (FieldCount - 1) then
            SelectedIndex := 0
         else
            SelectedIndex := SelectedIndex + 1;
      end;
   end;
end;

procedure TGA5700S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo, mbCancel], 0) of
            mrYes: bbt_saveClick(Sender);
            mrCancel: CanClose := False;
         end;
end;

procedure TGA5700S.SpinEditYYChange(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Active := False;
end;

procedure TGA5700S.SpinEditMMChange(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Active := False;
end;

procedure TGA5700S.ReadOnly_True;
begin
   DBGrid1.Columns[2].ReadOnly  := True;
   DBGrid1.Columns[3].ReadOnly  := True;
   DBGrid1.Columns[4].ReadOnly  := True;
   DBGrid1.Columns[5].ReadOnly  := True;
   DBGrid1.Columns[7].ReadOnly  := True;
   DBGrid1.Columns[9].ReadOnly  := True;
   DBGrid1.Columns[10].ReadOnly := True;
end;

procedure TGA5700S.ReadOnly_False;
begin
   DBGrid1.Columns[2].ReadOnly  := False;
   DBGrid1.Columns[3].ReadOnly  := False;
   DBGrid1.Columns[4].ReadOnly  := False;
   DBGrid1.Columns[5].ReadOnly  := False;
   DBGrid1.Columns[7].ReadOnly  := False;
   DBGrid1.Columns[9].ReadOnly  := False;
   DBGrid1.Columns[10].ReadOnly := False;
end;

procedure TGA5700S.CDSet1BeforeClose(DataSet: TDataSet);
begin
   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo], 0) of
            mrYes:
               begin
                  Post;

                  if iResult = 'OK' then ShowMessage('저장 되었습니다 !');
               end;
         end;
end;

procedure TGA5700S.RG1Click(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Active := False;
end;

procedure TGA5700S.CDSet1AfterScroll(DataSet: TDataSet);
begin
   with CDSet1 do
   begin
      if FieldByName('APPR_YN').AsString = 'Y' then
      begin
         DBGrid1.Options := DBGrid1.Options - [dgEditing];
      end
      else
      begin
         DBGrid1.Options := DBGrid1.Options + [dgEditing];
      end
   end;
end;

procedure TGA5700S.DBGrid1DrawColumnCell(Sender: TObject;
   const Rect: TRect; DataCol: Integer; Column: TColumn;
   State: TGridDrawState);
begin
   if (Sender as TDBGrid).DataSource.DataSet.FieldByName('APPR_YN').AsString = 'Y' then
   begin
      if (DataCol = 1) then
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

procedure TGA5700S.CDSet1BeforePost(DataSet: TDataSet);
begin
   try
      Screen.Cursor := crHourGlass;

      GADMCOS.CDSet_Sysdate.Active := True;
      CDSet1.FieldByName('EDIT_DTE').Value   := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
      CDSet1.FieldByName('EDIT_ID').Value    := s_UserId;
      CDSet1.FieldByName('APPR_YN').AsString := 'N';
      CDSet1.FieldByName('GW_STEP').Value    := '0';
      CDSet1.FieldByName('GW_DOCID').Value   := '0';

      GADMCOS.CDSet_Sysdate.Active := False;

      if CDSet1.State in [DsInsert] then
         iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GAHRWRKT')
      else if CDSet1.State in [DsEdit] then
         iResult := FAllTableFieldUpdateQuery_I(CDSet1, 'GAHRWRKT');

      if iResult <> 'OK' then CDSet1.Cancel;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5700S.CDSet1BeforeDelete(DataSet: TDataSet);
begin
   try
      Screen.Cursor := crHourGlass;

      iResult := FAllTableFieldDeleteQuery_I(CDSet1, 'GAHRWRKT');
      if iResult <> 'OK' then CDSet1.Cancel;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5700S.BitBtn1Click(Sender: TObject);
var
   i: LongInt;
   iRow, iCol: integer;
   Cnt: Integer;
begin
   if CDSet1.IsEmpty then
      exit;

   AdvExcel1.Connect;
   if not AdvExcel1.Connected then
   begin
      MessageDlg('Excel을 찾을수 없습니다.', mtError, [mbOk], 0);
      Exit;
   end;

   try
      Screen.Cursor := crHourGlass;
      pl_Wait2.Visible := True;
      Label17.Caption := '자료변환 중 입니다 !';
      Application.ProcessMessages;

      AdvExcel1.StartTable;

      with CDSet1 do
      begin
         First;
         DisableControls;
         iRow := 1;
         Cnt := 1;

         for iCol := 0 to FieldCount - 1 do
         begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
            if (Fields[iCol].tag = 1) or (Fields[iCol].tag = 2) then
            begin
                         // Title
               AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].DisplayName);
               Inc(Cnt);
            end;
         end;
         iRow := 2;

         First;
         while not EOF do
         begin
            Cnt := 1;
            for iCol := 0 to FieldCount - 1 do
            begin
               if (Fields[iCol].tag <> 1) and (Fields[iCol].tag <> 2) then
               begin
                  Continue;
               end;

               if (Fields[iCol].tag = 2) then
                  AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
               else
                  AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);
               Inc(Cnt);
            end;
            Next;
            iRow := iRow + 1; //다음 row로 이동
         end;
      end;

   finally
      pl_Wait2.Visible := False;
      CDSet1.EnableControls;
      AdvExcel1.EndTable;
      AdvExcel1.Disconnect;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5700S.ed_NAMEChange(Sender: TObject);
begin
   if Length(Trim(ed_NAME.Text)) = 0 then
      ed_ID.Clear;
end;

procedure TGA5700S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   sString: string;
begin

   if (Key = VK_Return) then
   begin
      try
         Screen.Cursor := crHourGlass;

         GA1001S := TGA1001S.Create(Self);
         GA1001S.CDSetnm.Close;
         GA1001S.CDSetnm.SQL.Clear;

         sString := ' SELECT '
                  + '    ID,	        ' //*Y*/	/*개인번호*/
                  + '    NM,		      ' //*성명*/
                  + '    SSN,		      ' //*주민등록번호*/
                  + '    JOBTYPE_CD,	' //*현재직종코드*/
                  + '    POSRK_CD,	  ' //*현재직급코드*/
                  + '    DEPT_CD,     '
                  + '    RET_DTE      '
                  + ' FROM GAINSAMT   '
                  + ' WHERE 1 = 1 '
                  + ' AND JOBTYPE_CD in (''61'', ''62'') ';

            if Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) <> '' then
               sString := sString + ' AND DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ';

         if Trim(ed_NAME.Text) <> '' then
         begin
            sString := sString + ' AND (NM = ''' + Trim(ed_NAME.Text) + '''';
            sString := sString + '  OR  ID = ''' + Trim(ed_NAME.Text) + ''')';
         end;

         GA1001S.CDSetnm.SQL.Text := sString;
         GA1001S.CDSetnm.Open;

         if GA1001S.CDSetnm.IsEmpty then
         begin
            ShowMessage('동일명이 없습니다 !');
            GA1001S.Close;
            GA1001S.Free;
            Exit;
         end;

               //동명이인이 없을경우 조회한다
         if (GA1001S.CDSetnm.RecordCount = 1) then
         begin
            ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
            ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
            GA1001S.Free;
            Exit;
         end;
               //동명이인이 있을 경우 화면을 띄운다
         if GA1001S.ShowModal = mrOk then
         begin
            ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
            ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
            GA1001S.Close;
            GA1001S.Free;
         end;

      finally
         Screen.Cursor := crDefault;
      end;
   end;
end;

procedure TGA5700S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_F12 then
   begin
      if Memo1.Visible = False then Memo1.Visible := True
      else Memo1.Visible := False;
   end;
end;

procedure TGA5700S.cb_deptcdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      cb_deptcd.ItemIndex := -1;
end;

procedure TGA5700S.BitBtn4Click(Sender: TObject);
begin
  if CDSet1.Active = False then Exit;
  ReportSend2GW('SITT',CDSet1,'GAHRWRKT',True);
end;

end.

