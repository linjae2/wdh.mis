unit GA7430T;

interface

uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, DB, ADODB, ComCtrls, StdCtrls, ExtCtrls, AdvCombo, ColCombo,
   Buttons, Spin, Grids, BaseGrid, AdvGrid, GradRoundBtn, sButtonControl,
   sCustomButton, Gauges, Menus;

type
   TGA7430S = class(TForm)
      GroupBox1: TGroupBox;
      Label2: TLabel;
      DTP1: TDateTimePicker;
      c: TPanel;
      StaticText1: TStaticText;
      Panel1: TPanel;
      Panel3: TPanel;
      StatusBar1: TStatusBar;
      aQuery: TADOQuery;
      Label3: TLabel;
      Label4: TLabel;
      SpinEditYY: TSpinEdit;
      SpinEditMM: TSpinEdit;
      cb_deptcd: TColumnComboBox;
      sg_Grid1: TAdvStringGrid;
      sClose: TsBitBtn;
      bbt_find: TGradRoundBtn;
      sBitBtn1: TsBitBtn;
      Gauge1: TGauge;
      Memo1: TMemo;
      PopupMenu1: TPopupMenu;
      N1: TMenuItem;
      N2: TMenuItem;
      procedure FormShow(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_findClick(Sender: TObject);
      procedure sCloseClick(Sender: TObject);
      procedure sg_Grid1GetAlignment(Sender: TObject; ARow, ACol: Integer;
         var HAlign: TAlignment; var VAlign: TVAlignment);
      procedure sBitBtn1Click(Sender: TObject);
      procedure sg_Grid1DblClick(Sender: TObject);
      procedure cb_deptcdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure N1Click(Sender: TObject);
      procedure N2Click(Sender: TObject);
      procedure sg_Grid1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      { Private declarations }
      procedure Clear_Grid(aGrid: TAdvStringGrid);
   public
      { Public declarations }
   end;

var
   GA7430S: TGA7430S;

implementation

{$R *.dfm}

uses
   GADMCOT,
   PCLASS2,
   mUtils
   , GA1000T;

procedure TGA7430S.FormShow(Sender: TObject);
begin
   with GADMCOS do
   begin
      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;

      DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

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

end;

procedure TGA7430S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7430S := nil;
   Action := Cafree;
end;

procedure TGA7430S.bbt_findClick(Sender: TObject);
var
   YR: string;
   nRow: Integer;
begin
   Clear_Grid(sg_Grid1);

   if Length(SpinEditMM.Text) = 1 then
      YR := SpinEditYY.Text + '0' + SpinEditMM.Text
   else
      YR := SpinEditYY.Text + SpinEditMM.Text;
   with aQuery do
   begin
      Sql.Clear;
      Sql.Add(' SELECT A.ID, B.NM,B.SSN,IN_DTE,JOBTYPE_NAME,POSRK_NAME,DEPT_NAME,D.DEPT_NM,COST_UNT_NAME,A.DEPT_CD COST_DEPT_CD  ');
      Sql.Add(' FROM GAINRTPTT A, GAINSAMT B, GAINSAMT_VIEW C,CCDEPART D');
      Sql.Add(' WHERE 1 = 1 ');
      Sql.Add('   AND A.ID = B.ID ');
      Sql.Add('   AND A.ID = C.ID ');
      Sql.Add('   AND A.DEPT_CD = D.DEPT_CD ');
      Sql.Add('   AND B.RET_DTE IS NULL  ');  // 2007-08-09 임대섭 : 중간퇴직자의 경우는 이동 스케쥴이 있어도 대상자에서 제외 시킬 것.
      Sql.Add('   AND YR_MON  = ' + '''' + Trim(YR) + ''' ');
      if (cb_deptcd.Text) <> '' then
         Sql.Add('   AND A.DEPT_CD = ' + '''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ');
      Open;
      if RecordCount > 0 then
         sg_Grid1.RowCount := RecordCount + 1;
      nRow := 1;
      First;
      while not Eof do
      begin
         with sg_Grid1 do
         begin
            Cells[1, nRow] := FieldByName('ID').AsString;
            Cells[2, nRow] := FieldByName('NM').AsString;
            Cells[3, nRow] := Copy(FieldByName('SSN').AsString, 1, 6) + '-' + Copy(FieldByName('SSN').AsString, 7, 8);
            Cells[4, nRow] := InsertBar(FieldByName('IN_DTE').AsString);
            Cells[5, nRow] := FieldByName('JOBTYPE_NAME').AsString;
            Cells[6, nRow] := FieldByName('DEPT_NAME').AsString;
            Cells[7, nRow] := FieldByName('COST_UNT_NAME').AsString;
            Cells[8, nRow] := FieldByName('DEPT_NM').AsString;
            Cells[9, nRow] := FieldByName('COST_DEPT_CD').AsString;
         end;
         INC(nRow);
         Next;
      end;
      sg_Grid1.ColWidths[9] := 0;
   end;
end;

procedure TGA7430S.Clear_Grid(aGrid: TAdvStringGrid);
var
   nRow, nCol: Integer;
begin
   for nRow := 1 to aGrid.RowCount - 1 do
   begin
      for nCol := 1 to aGrid.ColCount - 1 do
      begin
         aGrid.Cells[nCol, nRow] := '';
      end;
   end;
   aGrid.RowCount := 2;
end;

procedure TGA7430S.sCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGA7430S.sg_Grid1GetAlignment(Sender: TObject; ARow,
   ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
   HAlign := taCenter;
end;

procedure TGA7430S.sBitBtn1Click(Sender: TObject);
var
   iResult, i: Integer;
begin
   if sg_Grid1.RowCount < 1 then
   begin
      ShowMessage('선택된 내용이 없습니다 !');
      Exit;
   end;
   {
      if Trim(cb_Deptcd2.Text) = '' then
      begin
         ShowMessage('이동할 부서를 선택하세요 !');
         cb_Deptcd2.SetFocus;
         Exit;
      end;
   }
   with sg_Grid1 do
   begin
      Gauge1.Visible := True;
      Gauge1.Progress := 0;
      Gauge1.MaxValue := sg_Grid1.RowCount;
      for i := 1 to sg_Grid1.RowCount - 1 do
      begin
         try
            iResult := 0;
            with aQuery do
            begin
               Sql.Clear;
               Sql.Add('INSERT INTO GAAPOINT (ID,SEQ,DTE,CLS_CD,JOBTYPE_CD,POSRK_CD,BLN_CD,WKAT_CD,CTNT,EDIT_DTE,EDIT_ID ) VALUES ( ');
               Sql.Add('    :ID,:SEQ,:DTE,''51'',:JOB_TYPE,''25'',:BLN_CD,:WKAT_CD,:CTNT,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID )  ');
               Parameters.ParamByName('ID').Value := Trim(sg_Grid1.Cells[1, i]);
               Parameters.ParamByName('SEQ').Value := gaapoint_maxSeq_Return(Trim(sg_Grid1.Cells[1, i]),
                  DateToStr2(DTP1.DateTime));
               Parameters.ParamByName('DTE').Value := DateToStr2(DTP1.DateTime);
               if Trim(sg_Grid1.Cells[1, i]) = 'R9005' then
               // 무급전공의 홍진선 직종코드를 파라미터로 처리 해서 일괄발령시 전공의로 등록되는 현상 방지.
               begin
                  Parameters.ParamByName('JOB_TYPE').Value := '94'; // 무급전공의
               end
               else
               begin
                  Parameters.ParamByName('JOB_TYPE').Value := '16'; // 전공의
               end;
               Parameters.ParamByName('BLN_CD').Value := '23AO';
               Parameters.ParamByName('WKAT_CD').Value := Trim(sg_Grid1.Cells[9, i]);
               //Trim(cb_Deptcd2.ColumnItems[cb_Deptcd2.ItemIndex, 1]);
               Parameters.ParamByName('EDIT_ID').Value := s_UserID;
               Parameters.ParamByName('CTNT').Value := Trim(sg_Grid1.Cells[8, i]) +
                  //Trim(cb_Deptcd2.ColumnItems[cb_Deptcd2.ItemIndex, 0]) +
               '로 근무지 이동을 명함';
               ExecSql;
               //발령데이타에 대한 인사테이타 변경
               SQL.Clear;
               SQL.Text := ' EXEC PRC_GAAPOINT ''' + Trim(sg_Grid1.Cells[1, i]) + ''' ';
               ExecSQL;
               //if UpperCase(DataBaseString_Returnn_Value) <> 'MIS' then
               iResult := Update_OcsMasterData_Workdept(Trim(sg_Grid1.Cells[1, i]), Trim(sg_Grid1.Cells[9, i]));
               if iResult < 0 then
               begin
                  ShowMessage('근무지 이동 발령 오류입니다. 의료정보팀으로 문의하시기 바랍니다. ');
                  Break;
               end;
            end;
            Gauge1.Progress := Gauge1.Progress + 1;
            {
               Sql.Clear;
               Sql.Add('INSERT INTO GAAPOINT (ID,SEQ,DTE,CLS_CD,JOBTYPE_CD,POSRK_CD,BLN_CD,WKAT_CD,CTNT,EDIT_DTE,EDIT_ID ) VALUES ( ');
               Sql.Add('    :ID,:SEQ,:DTE,''51'',''16'',''25'',:BLN_CD,:WKAT_CD,:CTNT,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID )  ');
               Parameters.ParamByName('ID').Value := Trim(sg_Grid1.Cells[1, i]);
               Parameters.ParamByName('SEQ').Value := gaapoint_maxSeq_Return(Trim(sg_Grid1.Cells[1, i]),
                  DateToStr2(DTP1.DateTime));
               Parameters.ParamByName('DTE').Value := DateToStr2(DTP1.DateTime);
               Parameters.ParamByName('BLN_CD').Value := '23AO';
               Parameters.ParamByName('WKAT_CD').Value := Trim(sg_Grid1.Cells[9, i]);
               //Trim(cb_Deptcd2.ColumnItems[cb_Deptcd2.ItemIndex, 1]);
               Parameters.ParamByName('EDIT_ID').Value := s_UserID;
               Parameters.ParamByName('CTNT').Value := Trim(sg_Grid1.Cells[8, i]) +
                  //Trim(cb_Deptcd2.ColumnItems[cb_Deptcd2.ItemIndex, 0]) +
               '로 근무지 이동을 명함';
               ExecSql;
               //발령데이타에 대한 인사테이타 변경
               SQL.Clear;
               SQL.Text := ' EXEC PRC_GAAPOINT ''' + Trim(sg_Grid1.Cells[1, i]) + ''' ';
               ExecSQL;
               //if UpperCase(DataBaseString_Returnn_Value) <> 'MIS' then
               iResult := Update_OcsMasterData_Workdept(Trim(sg_Grid1.Cells[1, i]), Trim(sg_Grid1.Cells[9, i]));
               if iResult < 0 then
               begin
                  ShowMessage('근무지 이동 발령 오류입니다. 의료정보팀으로 문의하시기 바랍니다. ');
                  Break;
               end;
            end;
            Gauge1.Progress := Gauge1.Progress + 1;
            }
         except on E: Exception do
            begin
               ShowMessage('근무지 이동 발령 오류입니다. 의료정보팀으로 문의하시기 바랍니다. ');
               Break;
            end
         end;
      end;
   end;
   Gauge1.Visible := False;
end;

procedure TGA7430S.sg_Grid1DblClick(Sender: TObject);
begin
   if Trim(sg_Grid1.Cells[1, sg_Grid1.Row]) = '' then
      Exit;

   try
      Screen.Cursor := crHourGlass;

      if GA1000S = nil then
      begin
         GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

         GA1000S.ed_ID.Text := Trim(sg_Grid1.Cells[1, sg_Grid1.Row]);
         GA1000S.bbt_findClick(nil);
         GA1000S.show;
      end
      else
      begin
         GA1000S.WindowState := wsNormal;

         GA1000S.CDSetnm.Active := False;
         GA1000S.ed_ID.Text := Trim(sg_Grid1.Cells[1, sg_Grid1.Row]);
         GA1000S.bbt_findClick(nil);
         GA1000S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA7430S.cb_deptcdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_DELETE then
   begin
      cb_deptcd.Text := '';
      cb_deptcd.ItemIndex := -1;
   end;
end;

procedure TGA7430S.N1Click(Sender: TObject);
begin
   Sleep(100);
   if sg_Grid1.Row > 0 then
   begin
      if Trim(sg_Grid1.Cells[1, sg_Grid1.Row]) = '' then
         Exit;
      sg_Grid1.RemoveRows(sg_Grid1.Row, 1);
   end
   else
      Exit;
end;

procedure TGA7430S.N2Click(Sender: TObject);
var
   nRow: Integer;
begin
   sg_Grid1.ClearRows(1, sg_Grid1.RowCount - 1);
   sg_Grid1.RowCount := 2;
   Exit;
   for nRow := 1 to sg_Grid1.RowCount - 1 do
   begin
      sg_Grid1.ClearRows(1, sg_Grid1.RowCount - 1);
   end;
end;

procedure TGA7430S.sg_Grid1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_DELETE then
   begin
      if sg_Grid1.Row > 0 then
      begin
         N1Click(nil);
      end;
   end;
end;

end.

