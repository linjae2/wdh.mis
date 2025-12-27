//------------------------------------------------------------------------------
// 프로그램명 : 부서별단시간근무자근무시간입력(GA5700S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA5700T;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
     Spin, StdCtrls, Mask, Grids, DBGrids, ComCtrls, Buttons, ExtCtrls,
     DBGridEH, DBCtrls, Db, ADODB, AdvCombo, ColCombo;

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
          CDSet1Lu_POSRK_CD: TStringField;
          CDSet1REM: TStringField;
          CDSet1DEPT_CD: TStringField;
          CDSet1YR_MON: TStringField;
          CDSet1POSRK_CD: TStringField;
          CDSet1APPR_ID: TStringField;
          CDSet1APPR_YN: TStringField;
          CDSet1MON_YN: TStringField;
          CDSet1Ca_SUM: TIntegerField;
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
          bbt_find: TBitBtn;
          bbt_input: TBitBtn;
          bbt_delete: TBitBtn;
          bbt_save: TBitBtn;
          bbt_Preview: TBitBtn;
          BitBtn1: TBitBtn;
          bbt_print: TBitBtn;
          bbt_close: TBitBtn;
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
          CDSet_Temp: TADOQuery;
          cb_deptcd: TColumnComboBox;
          CDSet1Lu_NM: TStringField;
    CDSet1GW_STEP: TStringField;
    CDSet1GW_DOCID: TStringField;
    CDSet1NM: TStringField;
    CDSet1PAY_MON: TStringField;
          procedure FormClose(Sender: TObject; var Action: TCloseAction);
          procedure bbt_closeClick(Sender: TObject);
          procedure bbt_printClick(Sender: TObject);
          procedure FormShow(Sender: TObject);
          procedure bbt_findClick(Sender: TObject);
          procedure bbt_inputClick(Sender: TObject);
          procedure bbt_deleteClick(Sender: TObject);
          procedure bbt_saveClick(Sender: TObject);
          procedure CDSet1CalcFields(DataSet: TDataSet);
          procedure cbb_DeptExit(Sender: TObject);
          procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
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
          procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure DBGrid1DblClick(Sender: TObject);
          procedure FormKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
     private
    { Private declarations }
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
     GA1000T,
     GA1001T,
     GA8893B,
     GADMCOT,
     PCLASS2,
     mUtils
     ;

{$R *.DFM}

procedure TGA5700S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     GA5700S := nil;
     Action := caFree;
end;

procedure TGA5700S.bbt_closeClick(Sender: TObject);
begin
     Close;
end;


procedure TGA5700S.FormShow(Sender: TObject);
begin

     with CDSet_Temp do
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
                    Strings.Add(FieldByName('DEPT_NM').AsString);
                    Strings.Add(FieldByName('DEPT_CD').AsString);
               end;
               Next;
          end;
     end;
     cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1, s_UserDept);

     GADMCOS.CDSet_Sysdate.Active := False;
     GADMCOS.CDSet_Sysdate.Active := True;
     GADMCOS.Lockup_Query.Active := False;
     GADMCOS.Lockup_Query.Active := True;

     SpinEditYY.Value := StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
     SpinEditMM.Value := StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value);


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
               ShowMessage('변경사항이 있습니다 !' + #13 + '먼저, 저장을 하십시요...');
               Exit;
          end;

     try
          Screen.Cursor := crHourGlass; //모래시계시작

          GA8893R := TGA8893R.create(Application);
          GA8893R.QuickRep1.PreviewInitialState := wsMaximized;
          Screen.Cursor := crDefault; //모래시계끝

          GA8893R.QRlbl_yr.Caption := IntToStr(SpinEditYY.Value);
          GA8893R.QRlbl_mon.Caption := IntToStr(SpinEditMM.Value);
          GA8893R.QRlbl_yr1.Caption := IntToStr(SpinEditYY.Value);
          GA8893R.QRlbl_mon1.Caption := IntToStr(SpinEditMM.Value);
          GA8893R.QRlbl_date_start.Caption := IntToStr(SpinEditYY.Value) + '년 '
               + IntToStr(SpinEditMM.Value) + '월 1일';
          GA8893R.QRlbl_date_End.Caption := kcStrDateMonthDays(SpinEditMM.Value, SpinEditYY.Value);

          GADMCOS.CDSet_Sysdate.Active := True;
          GA8893R.QRLabel38.Caption := s_UserNm;
          GA8893R.QRlbl_dept1.Caption := Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 0]); //cb_deptcd.Text;
          GA8893R.QRlbl_dept3.Caption := Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 0]) + '장 (인)';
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
               sString := ' SELECT  A.* ' 
                    + ' FROM GAHRWRKT A, GAINSAMT B '
                    + ' WHERE A.ID *= B.ID '
                    + ' AND A.JOBTYPE_CD = ''61'' '
                    + ' AND A.YR_MON = ''' + SpinEditYY.Text + SpinEditMM.Text + ''' '
                    + ' AND A.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ';

               if RG1.ItemIndex = 1 then
                    sString := sString + ' AND APPR_YN <> ''Y'' '
               else if RG1.ItemIndex = 2 then
                    sString := sString + ' AND APPR_YN = ''Y'' ';

               Sql.Text := sString;
               Memo1.Text := '';
               Memo1.Text := Sql.Text;
               Open;
          end;

          Screen.Cursor := crDefault; //모래시계끝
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
          Screen.Cursor := crDefault; //모래시계끝
     end;
end;

procedure TGA5700S.CDSet_CDSetnm_Open_procedure(ID: string);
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

procedure TGA5700S.bbt_inputClick(Sender: TObject);
begin
     if CDSet1.Active = False then
     begin
          ShowMessage('조회작업을 먼저 하십시요 !');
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

          if CDSetnm.FieldByName('JOBTYPE_CD').AsString <> '61' then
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
          CDSet1.FieldByName('ID').AsString := CDSetnm.FieldByName('ID').AsString;
          //CDSet1.FieldByName('NM').AsString := CDSetnm.FieldByName('NM').AsString;
          CDSet1.FieldByName('POSRK_CD').AsString := CDSetnm.FieldByName('POSRK_CD').AsString;
          CDSet1.FieldByName('JOBTYPE_CD').AsString := CDSetnm.FieldByName('JOBTYPE_CD').AsString;
    //CDSet1.FieldByName('DEPT_CD').AsString := DBLCBox099.KeyValue;
          CDSet1.FieldByName('DEPT_CD').AsString := CDSetnm.FieldByName('DEPT_CD').AsString;
          CDSet1.FieldByName('COST_UNT_CD').AsString := CDSetnm.FieldByName('COST_UNT_CD').AsString;
    //if Length(CDSetnm.FieldByName('Lu_COMNM2').AsString) > 0 then
          CDSet1.FieldByName('PTMPY').AsString := CDSetnm.FieldByName('ITM_MN').AsString;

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

          if iResult = 'OK' then Showmessage('저장되었습니다.');
     end;
end;

procedure TGA5700S.CDSet1CalcFields(DataSet: TDataSet);
begin
   //근무시간계 = 통상 + 야간
//   if (CDSetnmPTM_WKTM.Value <> 0) and (CDSetnmPTM_WKTM.Value < (CDSet1NORMAL.Value)) then
//     CDSet1Ca_SUM.Value := CDSetnmPTM_WKTM.Value + CDSet1NGT.Value
//   else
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

procedure TGA5700S.cbb_DeptExit(Sender: TObject);
begin
{
  if cbb_Dept.ItemIndex >= 0 then
  begin
    DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;
  cbb_Dept.Visible := False;
  DBLCBox099.Visible := True;
}
end;

procedure TGA5700S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
var
     S: array[0..255] of Char;
     sText: string;
begin
{
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
        bbt_FindClick(Sender);
      end;
      cbb_Dept.DroppedDown := False;
    end
    else
    begin
      sText := cbb_Dept.Text;
      StrPCopy(S, sText);
      cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;
}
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
{
begin
  CDSet1.FieldByName('SUPPAMT').AsInteger := CDSet1.FieldByName('PTMPY').AsInteger*(CDSet1NORMAL.AsInteger+
                                           CDSet1HOLI_CNT.AsInteger)+Trunc((CDSet1.FieldByName('PTMPY').AsInteger+CDSet1NGT.AsInteger)*1.5)+CDSet1ALW.AsInteger;
end;
}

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
{
   if (DBGrid1.SelectedIndex = 0) and (Length(CDSet1.FieldByName('NM').AsString) > 0) then
   begin
     if Key = #13 then
     begin
       DBGrid1.SelectedIndex := 3;
     end;
     Key := #0;
     Exit;
   end;
}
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
     DBGrid1.Columns[2].ReadOnly := True;
     DBGrid1.Columns[3].ReadOnly := True;
     DBGrid1.Columns[4].ReadOnly := True;
     DBGrid1.Columns[5].ReadOnly := True;
     DBGrid1.Columns[7].ReadOnly := True;
     DBGrid1.Columns[9].ReadOnly := True;
     DBGrid1.Columns[10].ReadOnly := True;
end;

procedure TGA5700S.ReadOnly_False;
begin
     DBGrid1.Columns[2].ReadOnly := False;
     DBGrid1.Columns[3].ReadOnly := False;
     DBGrid1.Columns[4].ReadOnly := False;
     DBGrid1.Columns[5].ReadOnly := False;
     DBGrid1.Columns[7].ReadOnly := False;
     DBGrid1.Columns[9].ReadOnly := False;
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
          CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
          CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
          CDSet1.FieldByName('GW_STEP').Value := '0';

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
     if CDSet1.IsEmpty then      exit;
     CDSToExcel(CDSet1);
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
                    + '    SSN,		    ' //*주민등록번호*/
                    + '    JOBTYPE_CD,	' //*현재직종코드*/
                    + '    POSRK_CD,	  ' //*현재직급코드*/
                    + '    DEPT_CD,    '
                    + '    RET_DTE     '
                    + ' FROM GAINSAMT   '
                    + ' WHERE 1 = 1 '
                    + ' AND JOBTYPE_CD = ''61'' ';
               if Trim(cb_deptcd.Text) <> '' then
                    sString := sString + ' AND DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ';
               if Trim(ed_NAME.Text) <> '' then
                    sString := sString + ' AND NM LIKE ''' + Trim(ed_NAME.Text) + '%''';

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
                    ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
                    ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
                    GA1001S.Free;
                    Exit;
               end;
      //동명이인이 있을 경우 화면을 띄운다
               if GA1001S.ShowModal = mrOk then
               begin
                    ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
                    ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
                    GA1001S.Close;
                    GA1001S.Free;
               end;

          finally
               Screen.Cursor := crDefault;
          end;
     end;
end;

procedure TGA5700S.DBGrid1DblClick(Sender: TObject);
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


procedure TGA5700S.FormKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if Key = VK_F12 then
     begin
          if Memo1.Visible = False then Memo1.Visible := True
          else Memo1.Visible := False;
     end;
end;

end.

