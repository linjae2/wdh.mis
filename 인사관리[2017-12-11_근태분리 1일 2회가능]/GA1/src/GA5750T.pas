//------------------------------------------------------------------------------
// 프로그램명 : 단시간근무자근무시간확인(GA5750S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA5750T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, shellapi,
   Spin, Grids, DBGridEH, StdCtrls, Mask, Buttons, ExtCtrls, DBCtrls, Db,
   DBClient, DBGrids, ComCtrls, Variants, ADODB, AdvCombo, ColCombo;

type
   TGA5750S = class(TForm)
      DSnm: TDataSource;
      DS1: TDataSource;
      DBGrid1: TDBGrid;
      Panel2: TPanel;
      GroupBox1: TGroupBox;
      Label14: TLabel;
      Label1: TLabel;
      Label3: TLabel;
      SpinEditYY: TSpinEdit;
      SpinEditMM: TSpinEdit;
      Panel4: TPanel;
      rg_1: TRadioGroup;
      pl_Wait2: TPanel;
      Label17: TLabel;
      Animate1: TAnimate;
      DBNavigator1: TDBNavigator;
      Panel11: TPanel;
      Panel8: TPanel;
      RG1: TRadioGroup;
      CDSetnm: TADOQuery;
      CDSet1: TADOQuery;
      CDSetnmID: TStringField;
      CDSetnmNM: TStringField;
      CDSetnmDEPT_CD: TStringField;
      CDSetnmJOBTYPE_CD: TStringField;
      CDSetnmPOSRK_CD: TStringField;
      CDSetnmLu_DEPT_CD: TStringField;
      CDSetnmLu_JOBTYPE_CD: TStringField;
      CDSetnmLu_POSRK_CD: TStringField;
      CDSetnmRET_DTE: TStringField;
      CDSetnmCOST_UNT_CD: TStringField;
      CDSetnmLu_CODNM2: TStringField;
      CDSet1NM: TStringField;
      CDSet1Lu_POSRK_CD: TStringField;
      CDSet1REM: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1YR_MON: TStringField;
      CDSet1POSRK_CD: TStringField;
      CDSet1APPR_ID: TStringField;
      CDSet1APPR_YN: TStringField;
      CDSet1MON_YN: TStringField;
      CDSet1Lu_DEPT_CD: TStringField;
      CDSet1Ca_NO: TIntegerField;
      CDSet1JOBTYPE_CD: TStringField;
      CDSet1COST_UNT_CD: TStringField;
      CDSet1EDIT_ID: TStringField;
      CDSet1PTMPY: TBCDField;
      CDSet1ALW: TBCDField;
      CDSet1NORMAL: TBCDField;
      CDSet1NGT: TBCDField;
      CDSet1SUMMARY: TBCDField;
      CDSet1HOLI_CNT: TBCDField;
      CDSet1SUPPAMT: TBCDField;
      CDSet1CONT_WKTM: TBCDField;
      CDSet1ID: TStringField;
      CDSet1EDIT_DTE: TStringField;
      bbt_find: TBitBtn;
      bbt_input: TBitBtn;
      bbt_delete: TBitBtn;
      bbt_save: TBitBtn;
      bbt_Preview: TBitBtn;
      bbt_print: TBitBtn;
    bbt_excel: TBitBtn;
      bbt_close: TBitBtn;
      Label4: TLabel;
      ed_NAME: TEdit;
      ed_ID: TEdit;
      CDSet4: TADOQuery;
      CDSet3DEPT_CD: TStringField;
      CDSet3DEPT_NM: TStringField;
      cb_deptcd: TColumnComboBox;
      CDSetnmITM_MN: TBCDField;
      BitBtn2: TBitBtn;
      BitBtn3: TBitBtn;
      ADOQuery1: TADOQuery;
      BitBtn4: TBitBtn;
      ADOCommand1: TADOCommand;
      CDSet1PAY_MON: TStringField;
      CDSet1GW_STEP: TStringField;
      CDSet1GW_DOCID: TStringField;
    CDSet1PMMPY: TBCDField;
    CDSet1MONGBN: TStringField;
    CDSet1Ca_SUM: TFloatField;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_closeClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbt_findClick(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure bbt_inputClick(Sender: TObject);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
      procedure CDSet1PTMPYChange(Sender: TField);
      procedure CDSet1ALWChange(Sender: TField);
      procedure CDSet1NORMALChange(Sender: TField);
      procedure CDSet1NGTChange(Sender: TField);
      procedure CDSet1HOLI_CNTChange(Sender: TField);
      procedure rg_1Click(Sender: TObject);
      procedure bbt_printClick(Sender: TObject);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure cbb_DeptChange(Sender: TObject);
      procedure SpinEditYYChange(Sender: TObject);
      procedure SpinEditMMChange(Sender: TObject);
      procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure SpinEditMMExit(Sender: TObject);
      procedure RG1Click(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure bbt_excelClick(Sender: TObject);
      procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed_NAMEChange(Sender: TObject);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure BitBtn2Click(Sender: TObject);
      procedure BitBtn3Click(Sender: TObject);
      procedure BitBtn4Click(Sender: TObject);
   private
      { Private declarations }
      st_DeptCd: TStringList;
      procedure CDSet_CDSetnm_Open_procedure(ID: string);
   public
      { Public declarations }
   end;

var
   GA5750S: TGA5750S;

const
   GW_CLS_REFRESH_MPP = 'SITT';
implementation

uses
   GA1000T,
   GA1001T,
   GA8894B,
   GADMCOT,
   PCLASS2,
   mUtils, GWFuncs
   ;

{$R *.DFM}

procedure TGA5750S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA5750S := nil;
   Action := caFree;
end;

procedure TGA5750S.bbt_closeClick(Sender: TObject);
begin
   GA5750S.Close;
   GA5750S.Free;
end;

procedure TGA5750S.FormShow(Sender: TObject);
begin
   st_DeptCd := TStringList.Create;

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
            //Strings.Add(FieldByName('DEPT_NM').AsString);
         end;
         Next;
      end;
   end;

   with GADMCOS do
   begin
      // 직종
      CDSet005.Active := False;
      CDSet005.Active := True;
      // 직급
      CDSet007.Active := False;
      CDSet007.Active := True;

      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;

      SpinEditYY.Value := StrToInt(CDSet_Sysdate.FieldByName('SYS_Y').Value);
      SpinEditMM.Value := StrToInt(CDSet_Sysdate.FieldByName('SYS_M').Value);
   end;

   //클라이언트 데이터셋을 활성화한다.
     //CDSetnm.Parameters.ParamByName('IN_ID').Value := '';
     //CDSetnm.Active := True;
   cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1, s_UserDept)
end;

procedure TGA5750S.bbt_findClick(Sender: TObject);
var
   sString, YYMM: string;
begin
   with CDSet1 do
      if (Modified) or (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo], 0) of
            mrYes:
               begin
                  with CDSet1 do
                  begin
                     Post;
                  end;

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

      Screen.Cursor := crHourGlass;

      if (Length(SpinEditMM.Text) = 1) and (SpinEditMM.Value < 10) then
         SpinEditMM.Text := '0' + SpinEditMM.Text;

      YYMM := '';
      YYMM := SpinEditYY.Text + SpinEditMM.Text;

      CDSet1.SQL.Clear;
      sString := ' SELECT ' + Quotedstr(YYMM) + ' PAY_MON, A.*, '
         + ' B.JOBTYPE_CD JOBTYPE_CD, B.COST_UNT_CD COST_UNT_CD, '
         + ' B.NM NM, B.ID ID1, A.YR_MON YR_MON '
         + ' FROM GAHRWRKT A, GAINSAMT B '
         + ' WHERE A.ID *= B.ID '
         + '   AND A.JOBTYPE_CD in (''61'', ''62'') '
         + '   AND A.YR_MON = ''' + SpinEditYY.Text + SpinEditMM.Text + '''';

      if rg_1.ItemIndex = 1 then
         sString := sString + ' AND A.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + '''';

      //결재구분별조회
      if RG1.ItemIndex = 1 then // 미확인
         sString := sString + ' AND ISNULL(APPR_YN,''N'') <> ''Y'''
      else if RG1.ItemIndex = 2 then // 확인
         sString := sString + ' AND ISNULL(APPR_YN,''N'') = ''Y''';

      if Trim(ed_ID.Text) <> '' then
         sString := sString + ' AND A.ID  = ''' + Trim(ed_ID.Text) + '''';
      sString := sString + ' ORDER BY A.DEPT_CD,A.ID  ';

      CDSet1.SQL.Text := sString;
      CDSet1.Active := True;

      if CDSet1.IsEmpty then
      begin
         pl_Wait2.Visible := False;
         MessageDlg('자료가 없습니다 !', mtWarning, [mbOk], 0);
         Exit;
      end;

      DBGrid1.SelectedIndex := 1;
      DBGrid1.SetFocus;

   finally
      pl_Wait2.Visible := False;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5750S.bbt_deleteClick(Sender: TObject);
var
   iResult: string;
begin
   if CDSet1.IsEmpty then
   begin
      MessageDlg('삭제할 내용이 없습니다 !', mtWarning, [mbOk], 0);
      Exit;
   end;

   if MessageDlg('삭제하시겠습니까 ?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   with CDSet1 do
   begin
      iResult := FAllTableFieldDeleteQuery_I(CDSet1, 'GAHRWRKT');
      if iResult = 'OK' then
         Delete;
   end;
end;

procedure TGA5750S.bbt_saveClick(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if CDSet1.State in [DsInsert, DsEdit] then
         CDSet1.Post;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5750S.CDSet1CalcFields(DataSet: TDataSet);
begin
   //번호를 매긴다
   DataSet.FieldByName('Ca_NO').AsInteger := ABS(DataSet.RecNo);
   //   //근무시간계 = 통상 + 야간
   //   if (CDSetnmPTM_WKTM.Value <> 0) and (CDSetnmPTM_WKTM.Value < (CDSet1NORMAL.Value)) then
   //     CDSet1Ca_SUM.Value := CDSetnmPTM_WKTM.Value + CDSet1NGT.Value
   //   else
   CDSet1Ca_SUM.Value := CDSet1NORMAL.AsFloat;//.AsInteger;
   //CDSet1Ca_SUM.Value := CDSet1NORMAL.AsInteger + CDSet1NGT.AsInteger;

   // 계약시간보다 근무시간이 클경우 계약시간으로 계산한다. 추후 처리
//   if (CDSetnmPTM_WKTM.Value <> 0) and (CDSetnmPTM_WKTM.Value < (CDSet1NORMAL.Value)) then
//   begin
//     CDSet1Ca_AMT.Value := (CDSetnmPTM_WKTM.Value*CDSet1PTMPY.Value)+
//                           (CDSet1NGT.Value*CDSet1PTMPY.Value*1.5)+
//                           ((CDSetnmPTM_WKTM.Value+CDSet1NGT.Value)*CDSet1ALW.Value)+
//                           (CDSet1HOLI_CNT.Value*CDSet1PTMPY.Value);
//   end
//   else
   begin
//      CDSet1Ca_AMT.Value := (CDSet1NORMAL.AsInteger * CDSet1PTMPY.AsInteger) +
//         (CDSet1NGT.AsInteger * CDSet1PTMPY.AsInteger * 1.5) +
//         ((CDSet1NORMAL.AsInteger + CDSet1NGT.AsInteger) * CDSet1ALW.AsInteger) +
//         (CDSet1HOLI_CNT.AsInteger * CDSet1PTMPY.AsInteger);
   end;

//   if CDSet1ALW.Value = 1660 then
//      CDSet1Ca_AMT.Value := CDSet1Ca_AMT.Value + 1000;

end;

procedure TGA5750S.CDSet_CDSetnm_Open_procedure(ID: string);
begin
   with CDSetnm do
   begin
      Sql.clear;
      Sql.Add(' SELECT A.ID,A.NM,A.POSRK_CD,A.JOBTYPE_CD,A.COST_UNT_CD,A.DEPT_CD,B.ITM_MN,A.RET_DTE FROM GAINSAMT A ,GBPYNMMT B ');
      Sql.Add(' WHERE A.ID = ' + '''' + Trim(ID) + ''' ');
      Sql.Add('   AND B.ITM_LAR_CD = ''EA'' ');
      Sql.Add('   AND A.POSRK_CD *= B.ITM_SMA_CD ');
      Open;
   end;
end;

procedure TGA5750S.bbt_inputClick(Sender: TObject);
begin
   if CDSet1.Active = False then
   begin
      MessageDlg('조회작업을 먼저 하십시오 !', mtWarning, [mbOk], 0);
      Exit;
   end;

   if rg_1.ItemIndex = 1 then
   begin
      if (Trim(cb_deptcd.Text) = '') or (Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 0]) = '') then
      begin
         MessageDlg('소속부서를 선택하세요 !', mtWarning, [mbOk], 0);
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
      //----------------------------------------------------------------------
      // Description	: 직원을 조회한다.
      // Relational Table: GAINSAMT
      //----------------------------------------------------------------------
      CDSet_CDSetnm_Open_procedure(Trim(ed_ID.Text));

      if CDSetnm.IsEmpty then
      begin
         MessageDlg('인사정보에 등록되지 않은 사번입니다 !', mtWarning, [mbOk], 0);
         CDSet1.Cancel;
         //CDSet1.Append;
         Exit;
      end;

      if CDSetnm.FieldByName('JOBTYPE_CD').AsString <> '61' then
      begin
         MessageDlg('단시간근무자가 아닙니다 !', mtWarning, [mbOk], 0);
         CDSet1.Cancel;
         //CDSet1.Append;
         Exit;
      end;

      if Length(Trim(CDSetnm.FieldByName('RET_DTE').AsString)) > 0 then
      begin
         MessageDlg('퇴직처리된 사원입니다 !', mtWarning, [mbOk], 0);
         CDSet1.Cancel;
         //CDSet1.Append;
         Exit;
      end;

      if CDSet1.Locate('ID', ed_ID.Text, []) then
      begin
         if CDSet1.Locate('YR_MON', SpinEditYY.Text + SpinEditMM.Text, []) then
         begin
            ShowMessage('이미 입력된 사항입니다 !');
            ed_NAME.Clear;
            ed_NAME.SetFocus;
            exit;
         end;
      end;

      CDSet1.Append;
      CDSet1.FieldByName('ID').Value := CDSetnm.FieldByName('ID').Value;
      CDSet1.FieldByName('YR_MON').Value := SpinEditYY.Text + SpinEditMM.Text;
      CDSet1.FieldByName('NM').Value := CDSetnm.FieldByName('NM').Value;
      CDSet1.FieldByName('JOBTYPE_CD').Value := CDSetnm.FieldByName('JOBTYPE_CD').Value;
      CDSet1.FieldByName('POSRK_CD').Value := CDSetnm.FieldByName('POSRK_CD').Value;
      CDSet1.FieldByName('DEPT_CD').Value := CDSetnm.FieldByName('DEPT_CD').Value;
      CDSet1.FieldByName('COST_UNT_CD').Value := CDSetnm.FieldByName('COST_UNT_CD').Value;
      CDSet1.FieldByName('EDIT_ID').Value := s_UserID;

      GADMCOS.CDSet_Sysdate.Active := True;
      CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
      GADMCOS.CDSet_Sysdate.Active := False;
      CDSet1.FieldByName('PTMPY').AsString := CDSetnm.FieldByName('ITM_MN').AsString;

      //if Length(CDSetnm.FieldByName('Lu_CODNM2').AsString) > 0 then
      //  CDSet1.FieldByName('PTMPY').AsString := CDSetnm.FieldByName('Lu_CODNM2').AsString;

   finally
      Screen.Cursor := crDefault;
   end;

   DBGrid1.SelectedIndex := 5;
   DBGrid1.SetFocus;
end;

procedure TGA5750S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if (DBGrid1.SelectedIndex = 1) and (Length(CDSet1.FieldByName('YR_MON').AsString) > 0) then
   begin
      if Key = #13 then
      begin
         DBGrid1.SelectedIndex := 5;
      end;
      Key := #0;
      Exit;
   end;

   try
      if Key = #13 then
      begin
         Key := #0;
         with TDBGrid(Sender) do
         begin
            if (SelectedIndex = 1) and (Columns[3].ReadOnly) then
            begin
               SelectedIndex := 1;
               Exit;
            end;

            if SelectedIndex = (FieldCount - 1) then
               SelectedIndex := 1
            else
               SelectedIndex := SelectedIndex + 1;
         end;
      end;

   finally
   end;
end;

procedure TGA5750S.CDSet1PTMPYChange(Sender: TField);
var
   sum: LongInt;
begin
   sum := CDSet1.FieldByName('PTMPY').AsInteger * (CDSet1NORMAL.AsInteger + CDSet1HOLI_CNT.AsInteger);

   if CDSet1NGT.AsInteger > 0 then
      sum := sum + Trunc((CDSet1.FieldByName('PTMPY').AsInteger * CDSet1NGT.AsInteger) * 1.5);

   sum := sum + CDSet1ALW.AsInteger;
   CDSet1.FieldByName('SUPPAMT').AsInteger := sum;
end;

procedure TGA5750S.CDSet1ALWChange(Sender: TField);
var
   sum: LongInt;
begin
   sum := CDSet1.FieldByName('PTMPY').AsInteger * (CDSet1NORMAL.AsInteger + CDSet1HOLI_CNT.AsInteger);

   if CDSet1NGT.AsInteger > 0 then
      sum := sum + Trunc((CDSet1.FieldByName('PTMPY').AsInteger * CDSet1NGT.AsInteger) * 1.5);

   sum := sum + CDSet1ALW.AsInteger;
   CDSet1.FieldByName('SUPPAMT').AsInteger := sum;
end;

procedure TGA5750S.CDSet1NORMALChange(Sender: TField);
var
   sum: LongInt;
begin
   sum := CDSet1.FieldByName('PTMPY').AsInteger * (CDSet1NORMAL.AsInteger + CDSet1HOLI_CNT.AsInteger);

   if CDSet1NGT.AsInteger > 0 then
      sum := sum + Trunc((CDSet1.FieldByName('PTMPY').AsInteger * CDSet1NGT.AsInteger) * 1.5);

   sum := sum + CDSet1ALW.AsInteger;
   CDSet1.FieldByName('SUPPAMT').AsInteger := sum;
end;

procedure TGA5750S.CDSet1NGTChange(Sender: TField);
var
   sum: LongInt;
begin
   sum := CDSet1.FieldByName('PTMPY').AsInteger * (CDSet1NORMAL.AsInteger + CDSet1HOLI_CNT.AsInteger);

   if CDSet1NGT.AsInteger > 0 then
      sum := sum + Trunc((CDSet1.FieldByName('PTMPY').AsInteger * CDSet1NGT.AsInteger) * 1.5);

   sum := sum + CDSet1ALW.AsInteger;
   CDSet1.FieldByName('SUPPAMT').AsInteger := sum;
end;

procedure TGA5750S.CDSet1HOLI_CNTChange(Sender: TField);
var
   sum: LongInt;
begin
   sum := CDSet1.FieldByName('PTMPY').AsInteger * (CDSet1NORMAL.AsInteger + CDSet1HOLI_CNT.AsInteger);

   if CDSet1NGT.AsInteger > 0 then
      sum := sum + Trunc((CDSet1.FieldByName('PTMPY').AsInteger * CDSet1NGT.AsInteger) * 1.5);

   sum := sum + CDSet1ALW.AsInteger;
   CDSet1.FieldByName('SUPPAMT').AsInteger := sum;
end;

procedure TGA5750S.rg_1Click(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Active := False;
end;

procedure TGA5750S.bbt_printClick(Sender: TObject);
begin
   if CDSet1.IsEmpty then
   begin
      MessageDlg('출력할 내용이 없습니다 !', mtWarning, [mbOk], 0);
      Exit;
   end;

   try
      Screen.Cursor := crHourGlass; //모래시계시작

      GA8894R := TGA8894R.create(Application);

      Screen.Cursor := crDefault; //모래시계끝
      with GA8894R do
      begin
         QRlbl_yr.Caption := IntToStr(SpinEditYY.Value);
         QRlbl_mon.Caption := IntToStr(SpinEditMM.Value);
         QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
            + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
            + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

         if (Sender as TBitBtn).Tag = 1 then
            QuickRep1.Preview
         else if (Sender as TBitBtn).Tag = 2 then
            QuickRep1.Print;

         Free;
      end;

   finally
      Screen.Cursor := crDefault; //모래시계끝
   end;
end;

procedure TGA5750S.CDSet1NewRecord(DataSet: TDataSet);
begin
   if rg_1.ItemIndex = 1 then
   begin
      if (Trim(cb_deptcd.Text) = '') or (Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 0]) = '') then
      begin
         MessageDlg('소속부서를 선택하세요 !', mtWarning, [mbOk], 0);
         CDSet1.Cancel;
         Exit;
      end;
   end;

   DBGrid1.SelectedIndex := 1;
   DBGrid1.SetFocus;
end;

procedure TGA5750S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet1 do
      if (Modified) or (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo, mbCancel], 0) of
            mrYes: bbt_saveClick(Sender);
            mrCancel: CanClose := False;
         end;
end;

procedure TGA5750S.cbb_DeptChange(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Active := False;
end;

procedure TGA5750S.SpinEditYYChange(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Active := False;

end;

procedure TGA5750S.SpinEditMMChange(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Active := False;

end;

procedure TGA5750S.DBGrid1DrawColumnCell(Sender: TObject;
   const Rect: TRect; DataCol: Integer; Column: TColumn;
   State: TGridDrawState);
begin
   if (Sender as TDBGrid).DataSource.DataSet.FieldByName('APPR_YN').AsString = 'Y' then
   begin
      if (DataCol = 1) or (DataCol = 13) then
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

procedure TGA5750S.SpinEditMMExit(Sender: TObject);
begin
   if Length(SpinEditMM.Text) = 1 then
   begin
      SpinEditMM.Text := '0' + SpinEditMM.Text;
   end;
end;

procedure TGA5750S.RG1Click(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Active := False;
end;

procedure TGA5750S.CDSet1BeforePost(DataSet: TDataSet);
var
   iResult: string;
begin
   try
      Screen.Cursor := crHourGlass;

      GADMCOS.CDSet_Sysdate.Active := True;
      CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
      CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
      CDSet1.FieldByName('GW_STEP').Value := '0';
      CDSet1.FieldByName('GW_DOCID').Value := '0';
      //CDSet1.FieldByName('APPR_YN').AsString := 'N';
      GADMCOS.CDSet_Sysdate.Active := False;

      if CDSet1.State in [DsInsert] then
         iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GAHRWRKT')
      else if CDSet1.State in [DsEdit] then
         iResult := FAllTableFieldUpdateQuery_I(CDSet1, 'GAHRWRKT');

      if iResult <> 'OK' then
         CDSet1.Cancel;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5750S.bbt_excelClick(Sender: TObject);
begin
   if CDSet1.IsEmpty then
      exit;
   CDSToExcel(CDSet1);
end;

procedure TGA5750S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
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

         GA1001S := TGA1001S.Create(Self);
         GA1001S.CDSetnm.Close;
         GA1001S.CDSetnm.SQL.Clear;

         sString := ' SELECT '
                  + '    ID,	        ' //*Y*/	/*개인번호*/
                  + '    NM,		      ' //*성명*/
                  + '    SSN,		    ' //*주민등록번호*/
                  + '    JOBTYPE_CD,	' //*현재직종코드*/
                  + '    POSRK_CD,	  ' //*현재직급코드*/
                  + '    DEPT_CD,    '
                  + '    RET_DTE     '
                  + ' FROM GAINSAMT   '
                  + ' WHERE (   (NM = ''' + Trim(ed_NAME.Text) + ')'''
                  + '        OR (ID = ''' + Trim(ed_NAME.Text) + '))'''
                  + ' AND JOBTYPE_CD = ''61'' ';
         if rg_1.ItemIndex = 1 then
            sString := sString + ' AND DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 0]) + '''';

         GA1001S.CDSetnm.SQL.Text := sString;
         GA1001S.CDSetnm.Open;

         if GA1001S.CDSetnm.IsEmpty then
         begin
            ShowMessage('동일명이 존재하지 않거나 단시간근무자가 아닙니다.!' + #13 + '확인하시길 바랍니다.');
            GA1001S.Free;
            Exit;
         end;

         //동명이인이 없을경우 조회한다
         if (GA1001S.CDSetnm.RecordCount = 1) then
         begin
            ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
            ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
            GA1001S.Free;
         end
         else
         begin
            //동명이인이 있을 경우 화면을 띄운다
            if GA1001S.ShowModal = mrOk then
            begin
               ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
               ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
               GA1001S.Free;
            end;
         end;
         bbt_inputClick(nil);

      finally
         Screen.Cursor := crDefault;
      end;
   end;
end;

procedure TGA5750S.ed_NAMEChange(Sender: TObject);
begin
   if Length(Trim(ed_NAME.Text)) = 0 then
      ed_ID.Clear;
end;

procedure TGA5750S.DBGrid1DblClick(Sender: TObject);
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

procedure TGA5750S.BitBtn2Click(Sender: TObject);
var
   m_DEPT_CD, m_Month, m_ID: string;
begin
   if CDSet1.IsEmpty then
      Exit;
   m_DEPT_CD := '';
   m_ID := '';
   if (Length(SpinEditMM.Text) = 1) and (SpinEditMM.Value < 10) then
      SpinEditMM.Text := '0' + SpinEditMM.Text;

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
         Sql.Add(' UPDATE GAHRWRKT SET ');
         Sql.Add('  APPR_YN = ''Y'' ');
         Sql.Add(' WHERE 1 = 1 ');
         if Trim(m_DEPT_CD) <> '' then
            Sql.Add(' AND DEPT_CD = ''' + m_DEPT_CD + ''' ');
         Sql.Add(' AND YR_MON = ''' + SpinEditYY.Text + SpinEditMM.Text + '''');
         if Trim(m_ID) <> '' then
            Sql.Add(' AND ID = ''' + m_ID + ''' ');
         ExecSql;
      end;
      bbt_findClick(nil);
   finally
      Screen.Cursor := crDefault;
   end;

end;

procedure TGA5750S.BitBtn3Click(Sender: TObject);
var
   m_DEPT_CD, m_Month, m_ID: string;
begin
   if CDSet1.IsEmpty then
      Exit;
   m_DEPT_CD := '';
   m_ID := '';
   if (Length(SpinEditMM.Text) = 1) and (SpinEditMM.Value < 10) then
      SpinEditMM.Text := '0' + SpinEditMM.Text;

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
         Sql.Add(' UPDATE GAHRWRKT SET ');
         Sql.Add('  APPR_YN = ''N'' ');
         Sql.Add(' WHERE 1 = 1 ');
         if Trim(m_DEPT_CD) <> '' then
            Sql.Add(' AND DEPT_CD = ''' + m_DEPT_CD + ''' ');
         Sql.Add(' AND YR_MON = ''' + SpinEditYY.Text + SpinEditMM.Text + '''');
         if Trim(m_ID) <> '' then
            Sql.Add(' AND ID = ''' + m_ID + ''' ');
         ExecSql;
      end;
      bbt_findClick(nil);
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5750S.BitBtn4Click(Sender: TObject);
begin
   if CDSet1.Active = False then
      exit;
   ReportSend2GW('SITT', CDSet1, 'GAHRWRKT', True);
end;

end.

