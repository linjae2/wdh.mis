//------------------------------------------------------------------------------
// 프로그램명 : 인턴배치관리(GA7400S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA7400_1T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls, Spin, Grids, DBGridEH, Buttons, ExtCtrls, AxCtrls, OleCtrls, Variants,
   vcf1, Db, DBClient, DBGrids, ComCtrls, ADODB, Excels, DBCtrls, BaseGrid,
   AdvGrid, AdvCombo, ColCombo, DBAdvGrd;

type
   TGA7400_1S = class(TForm)
      DS1: TDataSource;
      GroupBox1: TGroupBox;
      Label2: TLabel;
      SpinEditYY: TSpinEdit;
      bbt_search: TBitBtn;
      bbt_print: TBitBtn;
      bbt_close: TBitBtn;
      Panel5: TPanel;
      bbt_save: TBitBtn;
      StatusBar1: TStatusBar;
      CDSet1: TADOQuery;
      btn_EXCEL: TBitBtn;
      AdvExcel1: TAdvExcel;
      pl_Wait2: TPanel;
      Label17: TLabel;
      Animate1: TAnimate;
      bbt_Find: TBitBtn;
      Label1: TLabel;
      SpinEditMM: TSpinEdit;
      Memo1: TMemo;
      Panel1: TPanel;
      Panel2: TPanel;
      sg_Grid1: TAdvStringGrid;
      sg_Grid2: TAdvStringGrid;
      cb_deptcd: TColumnComboBox;
      Panel3: TPanel;
      bbt_Insert: TBitBtn;
      BitBtn1: TBitBtn;
      ADOQuery1: TADOQuery;
      Panel4: TPanel;
      CheckBox1: TCheckBox;
      BitBtn2: TBitBtn;
      SpeedButton1: TSpeedButton;
      Svdlg_File: TSaveDialog;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_closeClick(Sender: TObject);
      procedure bbt_searchClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure bbt_printClick(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure btn_EXCELClick(Sender: TObject);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure bbt_FindClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpinEditYYChange(Sender: TObject);
      procedure sg_Grid1CanEditCell(Sender: TObject; ARow, ACol: Integer;
         var CanEdit: Boolean);
      procedure sg_Grid1CheckBoxClick(Sender: TObject; ACol, ARow: Integer;
         State: Boolean);
      procedure sg_Grid1GetAlignment(Sender: TObject; ARow, ACol: Integer;
         var HAlign: TAlignment; var VAlign: TVAlignment);
      procedure cb_deptcdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_InsertClick(Sender: TObject);
      procedure sg_Grid2DrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure BitBtn1Click(Sender: TObject);
      procedure sg_Grid2CanEditCell(Sender: TObject; ARow, ACol: Integer;
         var CanEdit: Boolean);
      procedure sg_Grid2ClickCell(Sender: TObject; ARow, ACol: Integer);
      procedure sg_Grid2DblClickCell(Sender: TObject; ARow, ACol: Integer);
      procedure CheckBox1Click(Sender: TObject);
      procedure BitBtn2Click(Sender: TObject);
      procedure sg_Grid2CheckBoxClick(Sender: TObject; ACol, ARow: Integer;
         State: Boolean);
      procedure cb_deptcdChange(Sender: TObject);
   private
      { Private declarations }
      iResult, Sql_String: string;
      procedure GAINSAMT_Select_Row;
      procedure Select_DataSet_Proce;
      procedure Data_Grid_Title_Setting;
      function Select_Row_Return: Integer;
      procedure Insert_Table_procedure(nRow: Integer);
      procedure GA7130R_CDSet_Open(YYMM, DEPT_CD: string);
   public
      { Public declarations }
      SelectRow: Integer;
   end;

var
   GA7400_1S: TGA7400_1S;

implementation

uses
   GA1000T,
   GA1001T,
   GA7410T,
   GA7130B,
   GADMCOT,
   PCLASS2,
   mUtils
   ;

{$R *.DFM}

procedure TGA7400_1S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7400_1S := nil;
   Action := caFree;
end;

procedure TGA7400_1S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA7400_1S.FormShow(Sender: TObject);
begin
   SelectRow := 2;
   with GADMCOS do
   begin
      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;

      SpinEditYY.Value := StrToInt(CDSet_Sysdate.FieldByName('SYS_Y').Value);
      SpinEditMM.Value := StrToInt(CDSet_Sysdate.FieldByName('SYS_M').Value);
      CDSet049.Active := False;
      CDSet049.Active := True;
      with CDSet049 do
      begin
         First;
         while not Eof do
         begin
            with cb_deptcd.ComboItems.Add do
            begin
               Strings.Add(FieldByName('CDNM').AsString);
               Strings.Add(FieldByName('CCD').AsString);
            end;
            Next;
         end;
      end;
   end;
   cb_deptcd.ItemIndex := 0;
   GAINSAMT_Select_Row;
end;

procedure TGA7400_1S.GAINSAMT_Select_Row;
var
   nRow, nCol: Integer;
   YR: string;
begin
   for nCol := 1 to sg_Grid1.ColCount - 1 do
   begin
      for nRow := 1 to sg_Grid1.RowCount - 1 do
      begin
         sg_Grid1.Cells[nCol, nRow] := '';
      end;
   end;
   if Length(SpinEditMM.Text) = 1 then
      YR := SpinEditYY.Text + '0' + SpinEditMM.Text
   else
      YR := SpinEditYY.Text + SpinEditMM.Text;
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add('SELECT * FROM GAINSAMT ');
      Sql.Add('WHERE JOBTYPE_CD = ''16'' ');
      Sql.Add(' AND  POSRK_CD   = ''25'' ');
      Sql.Add(' AND RTRIM(RET_DTE) IS NULL ');
      //Sql.Add(' AND  IN_DTE LIKE ''' + SpinEditYY.Text + '%'' ');
      if CheckBox1.Checked = False then
      begin
         Sql.Add(' AND ID NOT IN ( SELECT DISTINCT ID FROM GAINRTPTT ');
         Sql.Add('                 WHERE YR_MON = ' + '''' + Trim(YR) + ''') ');
         //Sql.Add('                 AND   DEPT_CD = ' + '''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]) + ''') ');
      end;
      Memo1.Text := Sql.Text;
      Open;
      sg_Grid1.Cells[2, 0] := '개인번호';
      sg_Grid1.Cells[3, 0] := '성    명';
      nRow := 1;
      sg_Grid1.RowCount := RecordCount + 1;
      First;
      while not Eof do
      begin
         sg_Grid1.Cells[0, nRow] := IntToStr(nRow);
         sg_Grid1.AddCheckBox(1, nRow, True, True);
         sg_Grid1.Cells[1, nRow] := '';
         sg_Grid1.Cells[2, nRow] := FieldByName('ID').AsString;
         sg_Grid1.Cells[3, nRow] := FieldByName('NM').AsString;
         sg_Grid1.Cells[4, nRow] := 'N';
         INC(nRow);
         Next;
      end;
   end;
   Data_Grid_Title_Setting;
   for nRow := 0 to sg_Grid1.ColCount - 1 do
   begin
      AutoSizeGridColumnSync(sg_Grid1, nRow);
   end;
   for nRow := 0 to sg_Grid2.ColCount - 1 do
   begin
      AutoSizeGridColumnSync(sg_Grid2, nRow);
   end;
   sg_Grid1.ColWidths[3] := 100;
   sg_Grid1.ColWidths[4] := 0;
   sg_Grid2.ColWidths[1] := 0;
end;

procedure TGA7400_1S.Data_Grid_Title_Setting;
var
   nRow: Integer;
begin
   with sg_Grid2 do
   begin
      MergeCells(0, 0, 1, 2);
      Cells[0, 1] := '순번';

      //AddCheckBox(1,0,True,True);
  //Cells[ 1,0] := '';
  //Cells[14,0] := 'N';
      MergeCells(1, 0, 1, 2);
      Cells[1, 1] := '';

      MergeCells(2, 0, 1, 2);
      Cells[2, 1] := '개인번호';

      MergeCells(3, 0, 1, 2);
      Cells[3, 1] := '성    명';

      MergeCells(4, 0, 1, 2);
      Cells[4, 1] := '입 사 일';

      MergeCells(5, 0, 1, 2);
      Cells[5, 1] := '근 무 부 서';

      MergeCells(6, 0, 1, 2);
      Cells[6, 1] := '직   종';

      MergeCells(7, 0, 2, 1);
      Cells[7, 0] := '근무수행능력';
      Cells[7, 1] := '전문지식';
      Cells[8, 1] := '업무의질';

      MergeCells(9, 0, 3, 1);
      Cells[9, 0] := '근무수행태도';
      Cells[9, 1] := '협동심';
      Cells[10, 1] := '출퇴근';
      Cells[11, 1] := '환자관계및 품행';

      MergeCells(12, 0, 2, 1);
      Cells[12, 0] := '근무실적';
      Cells[12, 1] := '책임감';
      Cells[13, 1] := '실행력';

      MergeCells(14, 0, 1, 2);
      Cells[14, 1] := '총점';

      MergeCells(15, 0, 1, 2);
      Cells[15, 1] := '평균';
   end;
   for nRow := 0 to sg_Grid1.ColCount - 1 do
   begin
      AutoSizeGridColumnSync(sg_Grid1, nRow);
   end;

end;

procedure TGA7400_1S.Select_DataSet_Proce;
var
   YR: string;
   nRow: Integer;
begin
   if Length(SpinEditMM.Text) = 1 then
      YR := SpinEditYY.Text + '0' + SpinEditMM.Text
   else
      YR := SpinEditYY.Text + SpinEditMM.Text;
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT A.*,B.NM,B.JOBTYPE_NAME,POSRK_NAME,DEPT_NM,IN_DTE FROM GAINRTPTT A,GAINSAMT_VIEW B,CCDEPART C, GAINSAMT D');
      Sql.Add(' WHERE YR_MON = ' + '''' + Trim(YR) + ''' ');
      Sql.Add('   AND A.ID = B.ID  ');
      Sql.Add('   AND A.ID = D.ID  ');
      Sql.Add('   AND A.DEPT_CD *= C.DEPT_CD  ');
      if Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) <> '' then
         Sql.Add('   AND A.DEPT_CD = ' + '''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ');
      Sql.Add('   ORDER BY DEPT_NM,A.ID ');
      Open;
      sg_Grid2.RowCount := RecordCount + 2;
      First;
      nRow := 2;
      while not Eof do
      begin
         with sg_Grid2 do
         begin
            sg_Grid2.Cells[0, nRow] := IntToStr(nRow - 1);
            sg_Grid2.AddCheckBox(1, nRow, True, True);
            sg_Grid2.Cells[1, nRow] := '';
            sg_Grid2.Cells[2, nRow] := Trim(FieldByName('ID').AsString);
            sg_Grid2.Cells[3, nRow] := Trim(FieldByName('NM').AsString);
            sg_Grid2.Cells[4, nRow] := insertBar(Trim(FieldByName('IN_DTE').AsString));
            sg_Grid2.Cells[5, nRow] := Trim(FieldByName('DEPT_NM').AsString);
            sg_Grid2.Cells[6, nRow] := Trim(FieldByName('JOBTYPE_NAME').AsString);
            sg_Grid2.Cells[7, nRow] := Trim(FieldByName('R1').AsString);
            sg_Grid2.Cells[8, nRow] := Trim(FieldByName('R2').AsString);
            sg_Grid2.Cells[9, nRow] := Trim(FieldByName('R3').AsString);
            sg_Grid2.Cells[10, nRow] := Trim(FieldByName('R4').AsString);
            sg_Grid2.Cells[11, nRow] := Trim(FieldByName('R5').AsString);
            sg_Grid2.Cells[12, nRow] := Trim(FieldByName('R6').AsString);
            sg_Grid2.Cells[13, nRow] := Trim(FieldByName('R7').AsString);
            //sg_Grid2.Cells[14,nRow] := Trim(FieldByName('RKNG').AsString);
            sg_Grid2.Cells[14, nRow] := Trim(FieldByName('T_PT').AsString);
            sg_Grid2.Cells[15, nRow] := Trim(FieldByName('AVR').AsString);
         end;
         INC(nRow);
         Next;
      end;
   end;
end;

procedure TGA7400_1S.bbt_searchClick(Sender: TObject);
begin
   Select_DataSet_Proce;
end;

procedure TGA7400_1S.bbt_saveClick(Sender: TObject);
var
   nRow, ncol: Integer;
   YR: string;
   aQuery: TADOQuery;
begin
   if Length(SpinEditMM.Text) = 1 then
      YR := SpinEditYY.Text + '0' + SpinEditMM.Text
   else
      YR := SpinEditYY.Text + SpinEditMM.Text;

   aQuery := TADOQuery.Create(Application);
   aQuery.Connection := GADMCOS.ADOConn;
   with aQuery do
   begin
      Sql.Clear;
      Sql.Add(' DELETE FROM GAINRTPTT ');
      Sql.Add(' WHERE 1 = 1 ');
      Sql.Add('   AND YR_MON  = ' + '''' + Trim(YR) + ''' ');
      Sql.Add('   AND DEPT_CD = ' + '''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ');
      ExecSql;
   end;
   aQuery.Close;
   aQuery.Free;

   for nRow := 2 to sg_Grid2.RowCount - 1 do
   begin
      Insert_Table_procedure(nRow);
   end;
   CheckBox1Click(nil);
   ShowMessage('완료하였습니다.');
end;

procedure TGA7400_1S.Insert_Table_procedure(nRow: Integer);
var
   aQuery: TADOQuery;
   YR: string;
begin
   if Length(SpinEditMM.Text) = 1 then
      YR := SpinEditYY.Text + '0' + SpinEditMM.Text
   else
      YR := SpinEditYY.Text + SpinEditMM.Text;

   aQuery := TADOQuery.Create(Application);
   aQuery.Connection := GADMCOS.ADOConn;
   with aQuery do
   begin
      Sql.Clear;
      //Sql.Add(' DELETE FROM GAINRTPTT ');
      //Sql.Add(' WHERE ID = ' + '''' + Trim(sg_Grid2.Cells[3, nRow]) + ''' ');
      //Sql.Add('   AND YR_MON  = ' + '''' + Trim(YR) + ''' ');
      //Sql.Add('   AND DEPT_CD = ' + '''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ');
      //ExecSql;
      Sql.Clear;
      Sql.Add(' INSERT INTO GAINRTPTT (ID,YR_MON,DEPT_CD,R1,R2,R3,R4,R5,R6,R7,RKNG,T_PT,AVR,GRD_ID,EDIT_DTE,EDIT_ID,DEPT_GUBN) VALUES (');
      Sql.Add(' ' + '''' + Trim(sg_Grid2.Cells[2, nRow]) + ''', ');
      Sql.Add(' ' + '''' + Trim(YR) + ''', ');
      Sql.Add(' ' + '''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''', ');
      Sql.Add(' ' + IntToStr(StrToIntDef(Trim(sg_Grid2.Cells[7, nRow]), 0)) + ', ');
      Sql.Add(' ' + IntToStr(StrTOIntDef(Trim(sg_Grid2.Cells[8, nRow]), 0)) + ', ');
      Sql.Add(' ' + IntToStr(StrTOIntDef(Trim(sg_Grid2.Cells[9, nRow]), 0)) + ', ');
      Sql.Add(' ' + IntToStr(StrTOIntDef(Trim(sg_Grid2.Cells[10, nRow]), 0)) + ', ');
      Sql.Add(' ' + IntToStr(StrTOIntDef(Trim(sg_Grid2.Cells[11, nRow]), 0)) + ', ');
      Sql.Add(' ' + IntToStr(StrTOIntDef(Trim(sg_Grid2.Cells[12, nRow]), 0)) + ', ');
      Sql.Add(' ' + IntToStr(StrTOIntDef(Trim(sg_Grid2.Cells[13, nRow]), 0)) + ', ');
      Sql.Add(' NULL, ');
      Sql.Add(' NULL, ');
      Sql.Add(' NULL, ');
      Sql.Add(' ' + '''' + Trim(s_UserID) + ''', ');
      Sql.Add(' CONVERT(CHAR(8),GETDATE(),112), ');
      Sql.Add(' ' + '''' + Trim(s_UserID) + ''', ');
      Sql.Add(' NULL ) ');
      Memo1.Text := Sql.Text;
      ExecSql;
   end;
   aQuery.Close;
   aQuery.Free;
end;

procedure TGA7400_1S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo, mbCancel], 0) of
            mrYes: Post;
            mrCancel: CanClose := False;
         end;

end;

procedure TGA7400_1S.bbt_printClick(Sender: TObject);
var
   strYY: string;
begin
   if Length(SpinEditMM.Text) = 1 then
      strYY := SpinEditYY.Text + '0' + SpinEditMM.Text
   else
      strYY := SpinEditYY.Text + SpinEditMM.Text;

   try
      Screen.Cursor := crHourGlass; //모래시계시작

      //strYY := IntToStr(StrToInt(Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value,2,4)) + 1);
      //if Length(strYY) = 1 then
      //  strYY := '0' + strYY;

      GA7130R := TGA7130R.create(Application);
      GA7130R.QuickRep1.PreviewInitialState := wsMaximized;
      GA7130R_CDSet_Open(SpinEditYY.Text, Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]));

      if GA7130R.ADOQuery1.IsEmpty then
      begin
         ShowMessage('출력할 내용이 없습니다 !');
         GA7130R.Free;
         Exit;
      end;

      Screen.Cursor := crDefault; //모래시계끝
      GA7130R.Qlbl_1.Caption := IntToStr(SpinEditYY.Value - 1) + '. 1월';
      GA7130R.Qlbl_2.Caption := IntToStr(SpinEditYY.Value - 1) + '. 2월';
      GA7130R.QRLabel19.Caption := SpinEditYY.Text;
      GA7130R.QuickRep1.Preview;
      GA7130R.Free;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA7400_1S.CDSet1BeforePost(DataSet: TDataSet);
begin
   try
      Screen.Cursor := crHourGlass; //모래시계시작

      GADMCOS.CDSet_Sysdate.Active := True;
      CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
      CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
      GADMCOS.CDSet_Sysdate.Active := False;

      if CDSet1.State in [DsInsert] then
         iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GAINRTPT')
      else if CDSet1.State in [DsEdit] then
         iResult := FAllTableFieldUpdateQuery_I(CDSet1, 'GAINRTPT');

      if iResult <> 'OK' then
         CDSet1.Cancel;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA7400_1S.btn_EXCELClick(Sender: TObject);
var
   i: LongInt;
   iRow, iCol: integer;
   Cnt: Integer;
   s_FileName: string;
begin
   {   case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
         [mbYes, mbNo, mbCancel], 0) of
         mrYes: bbt_saveClick(nil);
         mrCancel:
            begin
               Exit;
            end;
      end;
   }
   Svdlg_File.Options := [ofAllowMultiSelect, ofFileMustExist];
   Svdlg_File.Filter := 'xls files (*.xls)|*.xls';
   Svdlg_File.FilterIndex := 1;

   if Svdlg_File.Execute then
   begin
      s_FileName := Svdlg_File.FileName;
      sg_Grid2.SaveToXLS(s_FileName + '.xls');
      ShowMessage('완료되었습니다.');
   end;
   {
     if CDSet1.IsEmpty then
       exit;

     AdvExcel1.Connect;
     if not AdvExcel1.Connected  then
     begin
       MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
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

         for iCol := 0 to FieldCount-1 do
         begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
           if (Fields[iCol].tag = 1)  then
           begin
           // Title
             AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
             Inc(Cnt);
           end;
         end;
         iRow := 2;

         First ;
         while not EOF do
         begin
           Cnt := 1;
           for iCol := 0 to FieldCount - 1 do
           begin
             if (Fields[iCol].tag = 1)  then
             begin
               if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                 AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
               else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                 AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
               else
                 AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);

               Inc(Cnt);
             end;
           end;
           Next;
           iRow := iRow + 1;  //다음 row로 이동
         end;
       end;

     finally
       pl_Wait2.Visible := False;
       CDSet1.EnableControls;
       AdvExcel1.EndTable;
       AdvExcel1.Disconnect;
       Screen.Cursor := crDefault;
     end;
    }
end;

procedure TGA7400_1S.DBGrid1DblClick(Sender: TObject);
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
         GA1000S.Free;
         GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화
         GA1000S.CDSetnm.Active := False;
         GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
         GA1000S.bbt_findClick(Sender);
         GA1000S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

function TGA7400_1S.Select_Row_Return: Integer;
var
   nRow, nCol: Integer;
begin
   for nRow := 2 to sg_Grid2.RowCount - 1 do
   begin
      for nCol := 2 to sg_Grid2.ColCount - 1 do
      begin
      end;
      //if sg_Grid2.SelectedText
   end;
end;

procedure TGA7400_1S.bbt_FindClick(Sender: TObject);
var
   Month, FieldString1, FieldString2: string;
begin
   try
      Screen.Cursor := crHourGlass;

      if GA7410S = nil then
      begin
         GA7410S := TGA7410S.create(Application);

         GA7410S.lbl_DEPT.Caption := '';
         GA7410S.lbl_MASTER.Caption := '';
         GA7410S.lbl_ID.Caption := Trim(sg_Grid2.Cells[2, SelectRow]);
         GA7410S.lbl_NM.Caption := Trim(sg_Grid2.Cells[3, SelectRow]);
         GA7410S.lbl_DEPT.Caption := Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 0]);
         GA7410S.lbl_DEPT_CD.Caption := Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]);
         if Length(SpinEditMM.Text) = 1 then
            SpinEditMM.Text := '0' + SpinEditMM.Text;
         GA7410S.lbl_YYMM.Caption := SpinEditYY.Text + '.' + Trim(SpinEditMM.Text);
         (*
               if Length(Month) = 1 then
                 Month := '0' + Month;
               FieldString1 := 'Lu_DEPT_CD' + Month;
               FieldString2 := 'DEPT_CD' + Month;
               GA7410S.lbl_YYMM.Caption  := CDSet1.FieldByName('YR').AsString + '.' + Trim(Month);
               GA7410S.lbl_DEPT.Caption  := CDSet1.FieldByName(FieldString1).AsString ;
               GA7410S.lbl_DEPT_CD.Caption := CDSet1.FieldByName(FieldString2).AsString ;
         *)
         GA7410S.bbt_searchClick(Sender);
         GA7410S.CDSet7400_Open_Procedure('');
         GA7410S.show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA7400_1S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_F12 then
   begin
      if memo1.Visible = False then
         Memo1.Visible := True
      else
         Memo1.Visible := False;
   end;
end;

procedure TGA7400_1S.SpinEditYYChange(Sender: TObject);
begin
   GAINSAMT_Select_Row;
end;

procedure TGA7400_1S.sg_Grid1CanEditCell(Sender: TObject; ARow,
   ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;
   if (ARow > 0) and (ACol = 1) then
      CanEdit := True;
end;

procedure TGA7400_1S.sg_Grid1CheckBoxClick(Sender: TObject; ACol,
   ARow: Integer; State: Boolean);
begin
   if ARow > 0 then
   begin
      if State = True then
         sg_Grid1.Cells[4, ARow] := 'Y'
      else
         sg_Grid1.Cells[4, ARow] := 'N';
   end;
end;

procedure TGA7400_1S.sg_Grid1GetAlignment(Sender: TObject; ARow,
   ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
   //if ARow >= 0) then
   HAlign := taCenter;
end;

procedure TGA7400_1S.cb_deptcdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_DELETE then
   begin
      cb_deptcd.ItemIndex := -1;
   end;
end;

procedure TGA7400_1S.bbt_InsertClick(Sender: TObject);
var
   nRow, nRow2, nCol: Integer;
begin
   if CheckBox1.Checked = False then
   begin
      nRow2 := 2;
      for nRow := 2 to sg_Grid2.RowCount - 1 do
      begin
         if sg_Grid2.Cells[2, nRow] <> '' then
            nRow2 := nRow + 1;
      end;
   end
   else
   begin
      nRow2 := 2;
   end;
   //for nRow := 2 to sg_Grid2.RowCount - 1 do
   //begin
   //     if sg_Grid2.Cells[2, nRow] <> '' then nRow2 := nRow + 1;
   //end;

   for nRow := 1 to sg_Grid1.RowCount - 1 do
   begin
      if (sg_Grid1.Cells[4, nRow] = 'Y') and (sg_Grid1.Cells[2, nRow] <> '') then
      begin
         with ADOQuery1 do
         begin
            Sql.Clear;
            Sql.Add('SELECT A.ID,A.IN_DTE,B.POSRK_NAME,B.JOBTYPE_NAME,DEPT_NAME FROM GAINSAMT A,GAINSAMT_VIEW B');
            Sql.Add('WHERE A.ID = B.ID ');
            Sql.Add('  AND A.ID = ' + '''' + Trim(sg_Grid1.Cells[2, nRow]) + ''' ');
            Open;
            if RecordCount > 0 then
            begin
               sg_Grid2.Cells[0, nRow2] := IntToStr(nRow2 - 1);
               sg_Grid2.AddCheckBox(1, nRow2, True, True);
               sg_Grid2.Cells[1, nRow2] := '';
               sg_Grid2.Cells[2, nRow2] := Trim(sg_Grid1.Cells[2, nRow]);
               sg_Grid2.Cells[3, nRow2] := Trim(sg_Grid1.Cells[3, nRow]);
               sg_Grid2.Cells[4, nRow2] := insertBar(Trim(ADOQuery1.FieldByName('IN_DTE').AsString));
               sg_Grid2.Cells[5, nRow2] := Trim(ADOQuery1.FieldByName('DEPT_NAME').AsString);
               sg_Grid2.Cells[6, nRow2] := Trim(ADOQuery1.FieldByName('JOBTYPE_NAME').AsString);
               sg_Grid2.Cells[7, nRow2] := '0';
               sg_Grid2.Cells[8, nRow2] := '0';
               sg_Grid2.Cells[9, nRow2] := '0';
               sg_Grid2.Cells[10, nRow2] := '0';
               sg_Grid2.Cells[11, nRow2] := '0';
               sg_Grid2.Cells[12, nRow2] := '0';
               sg_Grid2.Cells[13, nRow2] := '0';
               sg_Grid2.Cells[14, nRow2] := '0';
               sg_Grid2.Cells[15, nRow2] := '0';
            end;
         end;
         INC(nRow2);
         sg_Grid2.RowCount := nRow2;
      end;
   end;
   //sg_Grid2.ColWidths[14] := 0;
end;

procedure TGA7400_1S.sg_Grid2DrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
begin
   // 가운데 정렬
   if (ARow >= 0) then
   begin
      StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
   end;
end;

procedure TGA7400_1S.BitBtn1Click(Sender: TObject);
var
   nRow: Integer;
begin
   for nRow := 2 to sg_Grid2.RowCount - 1 do
   begin
      if Trim(sg_Grid2.Cells[14, nRow]) = 'Y' then
         //if nRow = SelectRow then
      begin
         sg_Grid2.RemoveRows(nRow, 1);
      end;
   end;
   for nRow := 2 to sg_Grid2.RowCount - 1 do
   begin
      sg_Grid2.Cells[0, nRow] := IntToStr(nRow - 1);
   end;
   sg_Grid2.Refresh;
end;

procedure TGA7400_1S.sg_Grid2CanEditCell(Sender: TObject; ARow,
   ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;
   if (ARow > 1) and (ACol = 1) then
      CanEdit := True;
end;

procedure TGA7400_1S.sg_Grid2ClickCell(Sender: TObject; ARow,
   ACol: Integer);
begin
   if ARow > 1 then
      SelectRow := ARow;
end;

procedure TGA7400_1S.sg_Grid2DblClickCell(Sender: TObject; ARow,
   ACol: Integer);
begin
   if ARow > 1 then
   begin
      SelectRow := ARow;
      if ACol > 0 then
         bbt_FindClick(nil)
      else
         BitBtn1Click(nil);
   end;
end;

procedure TGA7400_1S.CheckBox1Click(Sender: TObject);
begin
   if CheckBox1.Checked then
      CheckBox1.Caption := '전체 인원 검색(인턴)'
   else
      CheckBox1.Caption := '해당월에 등록되지 않은 인원';
   GAINSAMT_Select_Row;
end;

procedure TGA7400_1S.BitBtn2Click(Sender: TObject);
begin
   AutoClearGridColumnSync(sg_Grid2, 2);
end;

procedure TGA7400_1S.GA7130R_CDSet_Open(YYMM, DEPT_CD: string);
begin
   with GA7130R.ADOQuery1 do
   begin
      Sql.Clear;
      Sql.ADD('  SELECT  ID,                               ');
      Sql.ADD('  SUM(DEPT01) DEPT01,                       ');
      Sql.ADD('  SUM(DEPT02) DEPT02,                       ');
      Sql.ADD('  SUM(DEPT03) DEPT03,                       ');
      Sql.ADD('  SUM(DEPT04) DEPT04,                       ');
      Sql.ADD('  SUM(DEPT05) DEPT05,                       ');
      Sql.ADD('  SUM(DEPT06) DEPT06,                       ');
      Sql.ADD('  SUM(DEPT07) DEPT07,                       ');
      Sql.ADD('  SUM(DEPT08) DEPT08,                       ');
      Sql.ADD('  SUM(DEPT09) DEPT09,                       ');
      Sql.ADD('  SUM(DEPT10) DEPT10,                       ');
      Sql.ADD('  SUM(DEPT11) DEPT11,                       ');
      Sql.ADD('  SUM(DEPT12) DEPT12                        ');
      Sql.ADD('  FROM( SELECT                              ');
      Sql.ADD('  ID,                                       ');
      Sql.ADD('  CASE SUBSTRING(YR_MON,5,2) WHEN ''01'' THEN DEPT_CD ELSE 0  END DEPT01,  ');
      Sql.ADD('  CASE SUBSTRING(YR_MON,5,2) WHEN ''02'' THEN DEPT_CD ELSE 0  END DEPT02,  ');
      Sql.ADD('  CASE SUBSTRING(YR_MON,5,2) WHEN ''03'' THEN DEPT_CD ELSE 0  END DEPT03,  ');
      Sql.ADD('  CASE SUBSTRING(YR_MON,5,2) WHEN ''04'' THEN DEPT_CD ELSE 0  END DEPT04,  ');
      Sql.ADD('  CASE SUBSTRING(YR_MON,5,2) WHEN ''05'' THEN DEPT_CD ELSE 0  END DEPT05,  ');
      Sql.ADD('  CASE SUBSTRING(YR_MON,5,2) WHEN ''06'' THEN DEPT_CD ELSE 0  END DEPT06,  ');
      Sql.ADD('  CASE SUBSTRING(YR_MON,5,2) WHEN ''07'' THEN DEPT_CD ELSE 0  END DEPT07,  ');
      Sql.ADD('  CASE SUBSTRING(YR_MON,5,2) WHEN ''08'' THEN DEPT_CD ELSE 0  END DEPT08,  ');
      Sql.ADD('  CASE SUBSTRING(YR_MON,5,2) WHEN ''09'' THEN DEPT_CD ELSE 0  END DEPT09,  ');
      Sql.ADD('  CASE SUBSTRING(YR_MON,5,2) WHEN ''10'' THEN DEPT_CD ELSE 0  END DEPT10,  ');
      Sql.ADD('  CASE SUBSTRING(YR_MON,5,2) WHEN ''11'' THEN DEPT_CD ELSE 0  END DEPT11,  ');
      Sql.ADD('  CASE SUBSTRING(YR_MON,5,2) WHEN ''12'' THEN DEPT_CD ELSE 0  END DEPT12   ');
      Sql.ADD('  FROM (                                                                   ');
      Sql.ADD('  SELECT ID, YR_MON,CASE DEPT_CD WHEN ''11AA'' THEN 1                      ');
      Sql.ADD('                                 WHEN ''11CA'' THEN 2                      ');
      Sql.ADD('                                 WHEN ''11DA'' THEN 3                      ');
      Sql.ADD('                                 WHEN ''11EA'' THEN 4                      ');
      Sql.ADD('                                 WHEN ''11FA'' THEN 5                      ');
      Sql.ADD('                                 WHEN ''11GA'' THEN 6                      ');
      Sql.ADD('                                 WHEN ''12AO'' THEN 7                      ');
      Sql.ADD('                                 WHEN ''13AA'' THEN 8                      ');
      Sql.ADD('                                 WHEN ''13BA'' THEN 9                      ');
      Sql.ADD('                                 WHEN ''13CA'' THEN 10                     ');
      Sql.ADD('                                 WHEN ''41AO'' THEN 11                     ');
      Sql.ADD('                                 WHEN ''42AO'' THEN 12 END DEPT_CD         ');
      Sql.ADD('   FROM GAINRTPTT                    ');
      Sql.ADD('  WHERE 1 = 1                        ');
      if Trim(YYMM) <> '' then
         Sql.ADD('  AND YR_MON LIKE ''' + Trim(YYMM) + '%''  ');
      if Trim(DEPT_CD) <> '' then
         Sql.ADD('  AND DEPT_CD = ''' + Trim(DEPT_CD) + '''  ');
      Sql.ADD('  ) A ) A  GROUP BY ID                ');
      Sql.ADD('  ORDER BY ID      ');
      Open;
   end;
end;

procedure TGA7400_1S.sg_Grid2CheckBoxClick(Sender: TObject; ACol,
   ARow: Integer; State: Boolean);
begin
   //if sg_Grid2.Cells[17,ARow] <> 'Y' then
   //  sg_Grid2.Cells[17,ARow] := 'N'
   //else
   //  sg_Grid2.Cells[17,ARow] := 'Y';
end;

procedure TGA7400_1S.cb_deptcdChange(Sender: TObject);
begin
   Select_DataSet_Proce;
end;

end.

