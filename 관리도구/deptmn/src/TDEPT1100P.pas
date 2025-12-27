unit TDEPT1100P;

interface

uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, Grids, BaseGrid, AdvGrid, ComCtrls, ExtCtrls, sButtonControl, DBTables,
   sCustomButton, StdCtrls, Menus, GradRoundBtn, Gauges, DB, ADODB;

type
   TTDEPT1100S = class(TForm)
      Panel1: TPanel;
      StatusBar1: TStatusBar;
      Panel2: TPanel;
      sBitBtn1: TsBitBtn;
      sBitBtn2: TsBitBtn;
      rg1: TRadioGroup;
      sg_Grid1: TAdvStringGrid;
      PopupMenu1: TPopupMenu;
      N1: TMenuItem;
      N2: TMenuItem;
      GradRoundBtn1: TGradRoundBtn;
      sg_FieldGrid: TAdvStringGrid;
      Memo1: TMemo;
      Gauge1: TGauge;
    ADOQuery1: TADOQuery;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure sBitBtn1Click(Sender: TObject);
      procedure sBitBtn2Click(Sender: TObject);
      procedure rg1Click(Sender: TObject);
      procedure sg_Grid1CanEditCell(Sender: TObject; ARow, ACol: Integer;
         var CanEdit: Boolean);
      procedure sg_Grid1RowMoved(Sender: TObject; FromIndex,
         ToIndex: Integer);
      procedure sg_Grid1RowMove(Sender: TObject; ARow: Integer;
         var Allow: Boolean);
      procedure N1Click(Sender: TObject);
      procedure N2Click(Sender: TObject);
      procedure sg_Grid1KeyPress(Sender: TObject; var Key: Char);
      procedure GradRoundBtn1Click(Sender: TObject);
      procedure sg_Grid1DrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure sg_Grid1CellValidate(Sender: TObject; ACol, ARow: Integer;
         var Value: string; var Valid: Boolean);
   private
      { Private declarations }
      procedure DeptMaster_Open;
      procedure Clear_StringGrid;
      procedure ResetCounting;
      procedure MovingRow_ConfigSetting(nRow: Integer);
   public
      { Public declarations }
   end;

var
   TDEPT1100S: TTDEPT1100S;

implementation

uses TDEPTMAIN, mUtils,GBDMT;

{$R *.dfm}

procedure TTDEPT1100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   TDEPT1100S := nil;
   Action := Cafree;
end;

procedure TTDEPT1100S.sBitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TTDEPT1100S.Clear_StringGrid;
var
   nRow, nCol: Integer;
begin
   for nRow := 1 to sg_Grid1.RowCount - 1 do
   begin
      for nCol := 0 to sg_Grid1.ColCount - 1 do
      begin
         sg_Grid1.Cells[nCol, nRow] := '';
      end;
   end;
end;

procedure TTDEPT1100S.ResetCounting;
var
   nRow, nCol: Integer;
begin
   for nRow := 1 to sg_Grid1.RowCount - 1 do
   begin
      sg_Grid1.Cells[0, nRow] := f_SpaceFillString3(5, IntToStr(nRow));
   end;
end;

procedure TTDEPT1100S.DeptMaster_Open;
var
   aQuery: TADOQuery;
   nRow, j, i, k: Integer;
begin
   try
      Clear_StringGrid;
      aQuery := TADOQuery.Create(Application);
      aQuery.Connection := GBDMS.ADOConnection1;
      with aQuery do
      begin
         Sql.BeginUpdate;
         Sql.Clear;
         Sql.Add('  SELECT * FROM (                                                  ');
         Sql.Add('  SELECT DEPT_NM  AS DEPT1,'' ''  AS DEPT2,'' ''  AS DEPT3,   ');
         Sql.Add('    B.DEPT_CD, DEPT_ENGNM, HSP_CLS, DEPT_RNK, DEPT_PLACE, B.SUP_DEPT_CD, B.DEPT_LEVEL, ACT_UNT_YN, DP_YN ');
         Sql.Add('  , DPCD, PRSGWCD, TRND_YN, AS_DPCD, AS_DP_SEQ, AS_FC_CL, PRTH_SEQ, PHONE, CHA_DEPT_CD, CHA_DTE, FACOM_CD  ');
         Sql.Add('  , GA_YN, GC_YN, GE_YN, COST_YN, OUT_YN, WARD_YN, CONS_YN, REQ_YN, ORDIS_YN, ORDPRF_YN, INSPECT_YN, ARTICLE_YN  ');
         Sql.Add('  , REGDTE, REG_USR, RELAT_DEPT_CD, GAR_DTE,B.SEQ1                ');
         Sql.Add('  FROM CCDEPART_CON A,CCDEPART B                                   ');
         Sql.Add('  WHERE A.DEPT_CD = B.DEPT_CD                                      ');
         Sql.Add('   AND B.DEPT_LEVEL = 0                                            ');
         Sql.Add('  UNION  ALL                                                          ');
         Sql.Add('  SELECT '' ''  AS DEPT1,DEPT_NM   AS DEPT2,'' ''  AS DEPT3,   ');
         Sql.Add('    B.DEPT_CD, DEPT_ENGNM, HSP_CLS, DEPT_RNK, DEPT_PLACE, B.SUP_DEPT_CD, B.DEPT_LEVEL, ACT_UNT_YN, DP_YN ');
         Sql.Add('  , DPCD, PRSGWCD, TRND_YN, AS_DPCD, AS_DP_SEQ, AS_FC_CL, PRTH_SEQ, PHONE, CHA_DEPT_CD, CHA_DTE, FACOM_CD  ');
         Sql.Add('  , GA_YN, GC_YN, GE_YN, COST_YN, OUT_YN, WARD_YN, CONS_YN, REQ_YN, ORDIS_YN, ORDPRF_YN, INSPECT_YN, ARTICLE_YN  ');
         Sql.Add('  , REGDTE, REG_USR, RELAT_DEPT_CD, GAR_DTE,B.SEQ1                ');
         Sql.Add('  FROM CCDEPART_CON A,CCDEPART B                                   ');
         Sql.Add('  WHERE A.DEPT_CD = B.DEPT_CD                                      ');
         Sql.Add('  AND B.DEPT_LEVEL = 1                                             ');
         Sql.Add('  UNION  ALL                                                          ');
         Sql.Add('  SELECT '' ''  AS DEPT1,'' ''  AS DEPT2,DEPT_NM   AS DEPT3,   ');
         Sql.Add('    B.DEPT_CD, DEPT_ENGNM, HSP_CLS, DEPT_RNK, DEPT_PLACE, B.SUP_DEPT_CD, B.DEPT_LEVEL, ACT_UNT_YN, DP_YN ');
         Sql.Add('  , DPCD, PRSGWCD, TRND_YN, AS_DPCD, AS_DP_SEQ, AS_FC_CL, PRTH_SEQ, PHONE, CHA_DEPT_CD, CHA_DTE, FACOM_CD  ');
         Sql.Add('  , GA_YN, GC_YN, GE_YN, COST_YN, OUT_YN, WARD_YN, CONS_YN, REQ_YN, ORDIS_YN, ORDPRF_YN, INSPECT_YN, ARTICLE_YN  ');
         Sql.Add('  , REGDTE, REG_USR, RELAT_DEPT_CD, GAR_DTE,B.SEQ1                ');
         Sql.Add('  FROM CCDEPART_CON A,CCDEPART B                                   ');
         Sql.Add('  WHERE A.DEPT_CD = B.DEPT_CD                                      ');
         Sql.Add('  AND B.DEPT_LEVEL = 2                                             ');
         Sql.Add('  ) GG                                                             ');
         Sql.Add('  ORDER BY SEQ1                                                    ');
         sql.EndUpdate;
         Open;
         if RecordCount > 0 then
         begin
            nRow := 1;
            sg_Grid1.RowCount := RecordCount + 1;
            sg_Grid1.ColCount := aQuery.FieldCount;
            //for j := 0 to aQuery.FieldCount - 1 do
            //begin
            //   sg_Grid1.Cells[j + 1, 0] := aQuery.FieldDefs.Items[j].DisplayName;
            //end;
            First;
            while not Eof do
            begin
               sg_Grid1.Cells[0, nRow] := f_SpaceFillString3(5, IntToStr(nRow));
               for j := 0 to aQuery.FieldCount - 2 do
               begin
                  sg_Grid1.Cells[j + 1, nRow] := aQuery.Fields[j].AsString;
               end;
               INC(nRow);
               Next;
            end;
         end;
      end;
   finally
      aQuery.Destroy;
   end;
   for j := 0 to sg_Grid1.ColCount - 1 do
   begin
      AutoSizeGridColumnSync(sg_Grid1, j);
   end;
   //sg_Grid1.ColWidths[1] := 0;
   //sg_Grid1.ColWidths[2] := 0;
   //sg_Grid1.ColWidths[3] := 0;
   //sg_Grid1.ColWidths[4] := 0;
   //sg_Grid1.ColWidths[5] := 0;

{
   i := 1;
   j := 1;
   with sg_Grid1 do
   begin
      while (i < rowcount - 1) do
      begin
         k := 0;
         while (j < rowcount - 1) do
         begin
            if (Trim(Cells[1,j]) = Trim(Cells[1,j + 1])) and (k < rowcount - 1) then
            begin
              inc(j);
            end;
         end;
         if (i <> j) then
            AddNode(i, j + 1);
         i := j + 1;
         j := i;
      end;

      i := 1;
      j := 1;
      while (i < rowcount - 1) do
      begin
         while (cells[2, j] = cells[2, j + 1]) and (j < rowcount - 1) do
         begin
            inc(j);
         end;
         if (i <> j) then
            AddNode(i - 1, j + 1);
         i := j + 1;
         j := i;
      end;

      i := 1;
      j := 1;
      while (i < rowcount - 1) do
      begin
         while (cells[3, j] = cells[3, j + 1]) and (j < rowcount - 1) do
         begin
            inc(j);
         end;
         if (i <> j) then
            AddNode(i - 1, j + 1);
         i := j + 1;
         j := i;
      end;

      i := 1;
      j := 1;
      while (i < rowcount - 1) do
      begin
         while (cells[4, j] = cells[4, j + 1]) and (j < rowcount - 1) do
         begin
            inc(j);
         end;
         if (i <> j) then
            AddNode(i - 1, j + 1);
         i := j + 1;
         j := i;
      end;
}

end;

procedure TTDEPT1100S.sBitBtn2Click(Sender: TObject);
begin
   DeptMaster_Open;
end;

procedure TTDEPT1100S.rg1Click(Sender: TObject);
begin
   if rg1.ItemIndex = 0 then
      sg_Grid1.Options := sg_Grid1.Options + [goRowSelect]
   else
      sg_Grid1.Options := sg_Grid1.Options - [goRowSelect];
end;

procedure TTDEPT1100S.sg_Grid1CanEditCell(Sender: TObject; ARow,
   ACol: Integer; var CanEdit: Boolean);
begin
   if (ARow > 0) and (ACol > 0) then
   begin
      if rg1.ItemIndex = 0 then
         CanEdit := False
      else
         CanEdit := True;
   end;
end;

procedure TTDEPT1100S.sg_Grid1RowMoved(Sender: TObject; FromIndex,
   ToIndex: Integer);
begin
   ResetCounting;
   MovingRow_ConfigSetting(ToIndex);
end;

procedure TTDEPT1100S.sg_Grid1RowMove(Sender: TObject; ARow: Integer;
   var Allow: Boolean);
begin
   if Trim(sg_Grid1.Cells[1, ARow]) = '' then
   begin
      if Trim(sg_Grid1.Cells[2, ARow]) <> '' then
      begin
         if Trim(sg_Grid1.Cells[3, ARow]) = '' then
         begin
            if Trim(sg_Grid1.Cells[3, ARow + 1]) = '' then
               Allow := True
            else
            begin
               Allow := False;
               ShowMessage('이동할수 없는 항목입니다.' + #13#13 + '하위레벨의 부서를 확인하시기 바랍니다.');
            end;
         end
         else
         begin
            Allow := False;
            ShowMessage('이동할수 없는 항목입니다.' + #13#13 + '하위레벨의 부서를 확인하시기 바랍니다.');
         end;
      end
      else
      begin
         Allow := True;
      end;
   end
   else
   begin
      if (Trim(sg_Grid1.Cells[2, ARow]) = '') and (Trim(sg_Grid1.Cells[3, ARow]) = '') then
      begin
         if (Trim(sg_Grid1.Cells[2, ARow + 1]) = '') and (Trim(sg_Grid1.Cells[3, ARow + 1]) = '') then
         begin
            Allow := True;
         end
         else
         begin
            Allow := True;
            ShowMessage('이동할수 없는 항목입니다.' + #13#13 + '하위레벨의 부서를 확인하시기 바랍니다.');
         end;
      end
      else
      begin
         Allow := True;
         ShowMessage('이동할수 없는 항목입니다.' + #13#13 + '하위레벨의 부서를 확인하시기 바랍니다.');
      end;
   end;
end;

procedure TTDEPT1100S.N1Click(Sender: TObject);
begin
   sg_Grid1.InsertRows(sg_Grid1.Row, 1);
   ResetCounting;
   sg_Grid1.SelectRange(1, 1, sg_Grid1.Row, sg_Grid1.Row);
end;

procedure TTDEPT1100S.N2Click(Sender: TObject);
begin
   sg_Grid1.RemoveRows(sg_Grid1.Row, 1);
   ResetCounting;
   sg_Grid1.SelectRange(1, 1, sg_Grid1.Row, sg_Grid1.Row);
end;

procedure TTDEPT1100S.sg_Grid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
end;

//drogend

procedure TTDEPT1100S.MovingRow_ConfigSetting(nRow: Integer);
var
   sup_deptcd, sDeptString: string;
   dept_level, n, k, nLevel: Integer;
begin
   with sg_Grid1 do
   begin
      sDeptString := '';
      sup_deptcd := '';
      nLevel := 0;
      if Trim(Cells[1, nRow]) <> '' then
      begin
         sDeptString := Trim(Cells[1, nRow]);
         nLevel := 0;
      end
      else if Trim(Cells[2, nRow]) <> '' then
      begin
         sDeptString := Trim(Cells[2, nRow]);
         nLevel := 1;
      end
      else if Trim(Cells[3, nRow]) <> '' then
      begin
         sDeptString := Trim(Cells[3, nRow]);
         nLevel := 2;
      end;
      if nRow = 1 then
      begin
         Cells[1, nRow] := sDeptString;
         Cells[2, nRow] := '';
         Cells[3, nRow] := '';
         Cells[9, nRow] := '';
         Cells[10, nRow] := '0';
      end
      else
      begin
         for k := nRow downto 0 do
         begin
            if nLevel > StrToInt(sg_Grid1.Cells[10, k]) then
            begin
               sup_deptcd := Trim(Cells[4, k]);
               Break;
            end;
         end;
         Cells[9, nRow] := sup_deptcd;
         Cells[10, nRow] := IntToStr(nLevel);
      end;
   end;
end;

procedure TTDEPT1100S.GradRoundBtn1Click(Sender: TObject);
var
   aQuery: TADOQuery;
   nRow, j, i, k: Integer;
   nDept_name: string;
begin
   if MessageDlg('현재 내역을 저장하시겠습니까...?',
                 mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
         try
            aQuery := TADOQuery.Create(Application);
            aQuery.Connection := GBDMS.ADOConnection1;
            with aQuery do
            begin
               Sql.BeginUpdate;
               Sql.Clear;
               Sql.Add('DELETE FROM CCDEPART');
               Sql.EndUpdate;
               ExecSql;
            end;
            Gauge1.Progress := 0;
            Gauge1.MaxValue := sg_Grid1.RowCount;
            for i := 1 to sg_Grid1.RowCount - 1 do
            begin
               with aQuery do
               begin
                  Sql.BeginUpdate;
                  Sql.Clear;
                  Sql.Add('INSERT INTO CCDEPART (DEPT_CD,DEPT_NM,SEQ1 ');
                  for j := 0 to sg_FieldGrid.ColCount - 1 do
                  begin
                     if Trim(sg_FieldGrid.Cells[j, 0]) <> '' then
                     begin
                        Sql.Add(',' + Trim(Copy(Trim(sg_FieldGrid.Cells[j, 0]), 3, 20)) + ' ');
                     end;
                  end;
                  Sql.Add(' ) VALUES ( ' + QuotedStr(Trim(sg_Grid1.Cells[4, i])) + ', ');
                  nDept_name := '';
                  if Trim(sg_Grid1.Cells[1, i]) <> '' then
                     nDept_name := Trim(sg_Grid1.Cells[1, i])
                  else if Trim(sg_Grid1.Cells[2, i]) <> '' then
                     nDept_name := Trim(sg_Grid1.Cells[2, i])
                  else if Trim(sg_Grid1.Cells[3, i]) <> '' then
                     nDept_name := Trim(sg_Grid1.Cells[3, i]);

                  Sql.Add('   ' + QuotedStr(nDept_name) + ', ');
                  Sql.Add('   ' + QuotedStr(Trim(sg_Grid1.Cells[0, i])) + '  ');
                  for j := 5 to sg_Grid1.ColCount - 1 do
                  begin
                     if Trim(sg_FieldGrid.Cells[j - 5, 0]) <> '' then
                     begin
                        if Copy(Trim(sg_FieldGrid.Cells[j - 5, 0]), 1, 1) = 'S' then
                           Sql.Add(',' + QuotedStr(Trim(sg_Grid1.Cells[j, i])) + ' ')
                        else
                           Sql.Add(',' + Trim(sg_Grid1.Cells[j, i]) + ' ');
                     end;
                  end;
                  Sql.Add(' )  ');
                  Sql.EndUpdate;
                  Memo1.Text := Sql.Text;
                  ExecSql;
               end;
               Gauge1.Progress := Gauge1.Progress + 1;
            end;
         except on E: Exception do
            begin
            end;
         end;
         Gauge1.Progress := 0;
         with aQuery do
         begin
            Sql.BeginUpdate;
            Sql.Clear;
            Sql.Add('Exec  CCDEPART_CON');
            Sql.EndUpdate;
            ExecSql;
         end;

         ShowMessage('저장완료하였습니다.');
   end;
end;

procedure TTDEPT1100S.sg_Grid1DrawCell(Sender: TObject; ACol,
   ARow: Integer; Rect: TRect; State: TGridDrawState);
begin
   if (ACol in [6, 10]) then
   begin
      with TStringGrid(Sender).Canvas do
      begin
         Brush.Color := $00E4E6E1;
         FillRect(Rect);
         TextOut(Rect.Left + 2, Rect.Top + 2, sg_Grid1.Cells[ACOL, AROW]);
      end;
   end;
end;

procedure TTDEPT1100S.sg_Grid1CellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
begin
   if not Valid then
      Exit;
   if ARow > 0 then
   begin
      if ACol = 1 then
      begin
         sg_Grid1.Cells[2, ARow] := '';
         sg_Grid1.Cells[3, ARow] := '';
         sg_Grid1.Cells[10, ARow] := '0';
      end
      else if ACol = 2 then
      begin
         sg_Grid1.Cells[1, ARow] := '';
         sg_Grid1.Cells[3, ARow] := '';
         sg_Grid1.Cells[10, ARow] := '1';
      end
      else if ACol = 3 then
      begin
         sg_Grid1.Cells[2, ARow] := '';
         sg_Grid1.Cells[1, ARow] := '';
         sg_Grid1.Cells[10, ARow] := '2';
      end
   end;
end;

end.

