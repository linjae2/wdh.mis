unit GA5677T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid, Buttons, ComCtrls,
  ExtCtrls, DB, ADODB, ComObj, ShellAPI;

type
  TGA5677S = class(TForm)
    Panel9: TPanel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label1: TLabel;
    dtMonth: TDateTimePicker;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    BitBtn1: TBitBtn;
    Panel5: TPanel;
    Panel1: TPanel;
    AdvCGrid: TAdvColumnGrid;
    Memo1: TMemo;
    AdoQry: TADOQuery;
    BitBtn2: TBitBtn;
    BitBtn7: TBitBtn;
    pnl_Msg: TPanel;
    Panel3: TPanel;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    Label3: TLabel;
    AdvColumnGrid1: TAdvColumnGrid;
    BitBtn8: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn7Click(Sender: TObject);
    procedure BitBtn8Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
  private
    { Private declarations }
    procedure InitControl;
    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure InitHeader(aGrid: TAdvColumnGrid);

    procedure SetQry(aQry: TAdoQuery; aDestMM: String);
    procedure DispGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

    procedure GridToExcel_t(aGrid: TAdvColumnGrid);

    procedure PreviewReport(bapplyMsg: Integer);

  public
    { Public declarations }
  end;

var
  GA5677S: TGA5677S;

implementation

uses GADMCOT, mUtils, DateUtils, GA5677B;

{$R *.dfm}


procedure TGA5677S.InitControl;
begin
   dtMonth.Date := IncMonth(StrToDate(Get_SYS_DATE),-1);
   InitGrid(AdvCGrid);
   InitHeader(AdvCGrid);
end;

procedure TGA5677S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(aGrid.FixedRows, aGrid.RowCount-aGrid.FixedRows);
   aGrid.RowCount := aGrid.FixedRows + 1;
end;

procedure TGA5677S.InitHeader(aGrid: TAdvColumnGrid);
begin
   aGrid.ColCount  := 15;
   aGrid.FixedRows := 2;
   aGrid.RowCount  := aGrid.FixedRows + 1;

   aGrid.Cells[0,0] := #13#10 + '부서';
   aGrid.MergeCells(0,0,1,2);

   aGrid.Cells[1,0] := #13#10 + '성명';
   aGrid.MergeCells(1,0,1,2);

   aGrid.Cells[2,0] := '시간외' + #13#10 + '근무(일)';
   aGrid.MergeCells(2,0,1,2);

   aGrid.Cells[3,0] := '결근(일)' + #13#10 + '(무단결근)';
   aGrid.MergeCells(3,0,1,2);

   aGrid.Cells[4,0] := '입/퇴사' + #13#10 + '현황';
   aGrid.MergeCells(4,0,1,2);

   aGrid.Cells[5,0] := '질병 및 부상(일)';
   aGrid.MergeCells(5,0,2,1);
   aGrid.Cells[5,1] := '산업재해';
   aGrid.Cells[6,1] := '병가';

   aGrid.Cells[7,0] := '휴가(일)';
   aGrid.MergeCells(7,0,2,1);
   aGrid.Cells[7,1] := '특별휴가';
   aGrid.Cells[8,1] := '정기휴가';

   aGrid.Cells[9,0]  := '조퇴 및 미처리(회)';
   aGrid.MergeCells(9,0,5,1);
   aGrid.Cells[9,1]  := '지각';
   aGrid.Cells[10,1]  := '미처리';
   aGrid.Cells[11,1] := '조퇴';
   aGrid.Cells[12,1]  := '미처리';
   aGrid.Cells[13,1] := '합계';

   aGrid.MergeCells(14,0,1,2);
   aGrid.Cells[14,0] :=  #13#10 + '비고';

end;

procedure TGA5677S.SetQry(aQry: TAdoQuery; aDestMM: String);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;

      SQL.ADD('SELECT c.ID,                                                                         ');
      SQL.ADD('       c.NM,                                                                         ');
      SQL.ADD('       a.O_DAY,                                                                      ');
      SQL.ADD('       b.ABS_NO,                                                                     ');
      SQL.ADD('       b.SIC_NO,                                                                     ');
      SQL.ADD('       b.SVAC_NO,                                                                    ');
      SQL.ADD('       b.ANH_NO,                                                                     ');
      SQL.ADD('       b.S_LATE_NO,                                                                  ');
      SQL.ADD('       b.E_EARLY_NO,                                                                 ');
      SQL.ADD('       b.N_LATE_NO,                                                                  ');
      SQL.ADD('       b.N_EARLY_NO,                                                                 ');
      SQL.ADD('       CASE WHEN SUBSTRING(RTRIM(c.IN_DTE),1,6) = ''' + aDESTMM + '''                ');
      SQL.ADD('            THEN SUBSTRING(RTRIM(c.IN_DTE),5,2) || ''-'' ||                          ');
      SQL.ADD('                 SUBSTRING(RTRIM(c.IN_DTE),7,2) || ''입사''                          ');
      SQL.ADD('            ELSE '''' END IN_DTE,                                                    ');
      SQL.ADD('                                                                                     ');
      SQL.ADD('       CASE WHEN SUBSTRING(RTRIM(c.RET_DTE),1,6) = ''' + aDESTMM + '''               ');
      SQL.ADD('            THEN SUBSTRING(RTRIM(c.RET_DTE),5,2) || ''-'' ||                         ');
      SQL.ADD('                 SUBSTRING(RTRIM(c.RET_DTE),7,2) || ''퇴사''                         ');
      SQL.ADD('            ELSE '''' END RET_DTE,                                                   ');
      SQL.ADD('       c.COST_UNT_CD,                                                                ');
      SQL.ADD('       d.DEPT_NM,                                                                    ');
      SQL.ADD('       CASE WHEN RTRIM(c.POSRK_CD) <> '''' THEN c.POSRK_CD ELSE ''99'' END POSRK_CD, ');
      SQL.ADD('       c.ID                                                                          ');
      SQL.ADD('  FROM (  SELECT ID,                                                                 ');
      SQL.ADD('   		         SUM(CASE WHEN CONVERT(INTEGER, ISNULL(RTRIM(OT_AMT), ''0'')) > 0     ');
      SQL.ADD('			              THEN 1 ELSE 0 END) O_DAY -- 시간외수당                            ');
      SQL.ADD('		    FROM GASPWRKTJ                                                                ');
      SQL.ADD('           WHERE SUBSTRING(DTE,1,6) = ''' + aDESTMM + '''                            ');
      SQL.ADD('          GROUP BY ID                                                                ');
      SQL.ADD('       ) a,                                                                          ');
      SQL.ADD('       ( SELECT ID,                                                                  ');
      SQL.ADD('                SUM(CASE WHEN RTRIM(CLS_CD) = ''05''     -- 결근                     ');
      SQL.ADD('                          AND RTRIM(RSN_CD) = ''0501''                               ');
      SQL.ADD('                         THEN 1 ELSE 0 END) ABS_NO,                                  ');
      SQL.ADD('                SUM(CASE WHEN RTRIM(CLS_CD) = ''01''     -- 병가                     ');
      SQL.ADD('				          AND RTRIM(RSN_CD) = ''0101''                                        ');
      SQL.ADD('				         THEN 1 ELSE 0 END) SIC_NO,                                           ');
      SQL.ADD('			    SUM(CASE WHEN RTRIM(CLS_CD) = ''21''     -- 특별휴가                        ');
      SQL.ADD('				         THEN 1 ELSE 0 END) SVAC_NO,                                          ');
      SQL.ADD('			    SUM(CASE WHEN RTRIM(CLS_CD) = ''04''     -- 년차                            ');
      SQL.ADD('				         THEN 1 ELSE 0 END) ANH_NO,                                           ');
      SQL.ADD('			    SUM(CASE WHEN RTRIM(S_LATE_YN) = ''Y''                                      ');
      SQL.ADD('			             THEN 1 ELSE 0 END) S_LATE_NO, -- 지각                              ');
      SQL.ADD('			                                                                                ');
      SQL.ADD('			    SUM(CASE WHEN RTRIM(N_LATE_YN) = ''Y''                                      ');
      SQL.ADD('				         THEN 1 ELSE 0 END) N_LATE_NO,  -- 미처리          			             	');
      SQL.ADD('		        SUM(CASE WHEN RTRIM(E_EARLY_YN) = ''Y''                                   ');
      SQL.ADD('			             THEN 1 ELSE 0 END) E_EARLY_NO,-- 조퇴                              ');
      SQL.ADD('	                                                                                    ');
      SQL.ADD('			    SUM(CASE WHEN RTRIM(N_EARLY_YN) = ''Y''                                     ');
      SQL.ADD('				         THEN 1 ELSE 0 END) N_EARLY_NO  -- 미처리                             ');
      SQL.ADD('		  FROM GASPWRKTD                                                                  ');
      SQL.ADD('		 WHERE SUBSTRING(DTE,1,6) = ''' + aDESTMM + '''                                   ');
      SQL.ADD('		 GROUP BY ID                                                                      ');
      SQL.ADD('		) b,                                                                              ');
      SQL.ADD('		GAINSAMT c,                                                                       ');
      SQL.ADD('		CCDEPART d                                                                        ');
      SQL.ADD(' WHERE c.ID *= a.ID                                                                  ');
      SQL.ADD('   AND c.ID *= b.ID                                                                  ');
      SQL.ADD('   AND c.COST_UNT_CD = d.DEPT_CD                                                     ');
      SQL.ADD('   AND LEN(c.ID) = 7                                                                 ');
      SQL.ADD('   AND (RTRIM(c.COST_UNT_CD) IS NOT NULL )                                           ');
      SQL.ADD('   AND SUBSTRING(RTRIM(c.ID),1,1) NOT IN (''A'',''B'')                               ');
      SQL.ADD('   AND SUBSTRING(RTRIM(c.JOBTYPE_CD),1,1) <> ''6''                                   ');
      SQL.ADD('ORDER BY c.COST_UNT_CD, c.POSRK_CD, c.ID                                             ');
      Memo1.Lines.Add(Sql.Text);
      Open;
   end;
end;

procedure TGA5677S.DispGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
  aDestCD: String;
  ridx, rcnt:    Integer;
begin
   if aQry.RecordCount < 1 then
   begin
      MessageDlg('조회할 데이터가 없습니다.', mtWarning, [mbOk], 0);
      exit;
   end;                                                           

   aDestCD := '';
   ridx    := 2;
   rcnt    := 0;

   with aQry do
   begin
      First;
      aGrid.RowCount := RecordCount + 3;

      for i:=0 to RecordCount-1 do
      begin
         if Trim(aDestCD) <> Trim(FieldByName('COST_UNT_CD').AsString) then
         begin
            if rcnt > 1 then
               aGrid.MergeCells(0,ridx, 1, rcnt);
            ridx := ridx + rcnt;

            aDestCD := Trim(FieldByName('COST_UNT_CD').AsString);
            aGrid.Cells[0,  i+2] := Trim(FieldByName('DEPT_NM').AsString);

            rcnt := 0;
         end;

         Inc(rcnt);

         aGrid.Cells[1,  i+2] := Trim(FieldByName('NM').AsString);
         aGrid.Cells[2,  i+2] := IntToStr(FieldByName('O_DAY').AsInteger);      //시간외근무일수
         aGrid.Cells[3,  i+2] := IntToStr(FieldByName('ABS_NO').AsInteger);     //결근일수

         if (Trim(FieldByName('IN_DTE').AsString) <> '') then
            aGrid.Cells[4,  i+2] := Trim(FieldByName('IN_DTE').AsString)    // 직원 입퇴사
         else if (Trim(FieldByName('RET_DTE').AsString) <> '') then
            aGrid.Cells[4,  i+2] := Trim(FieldByName('RET_DTE').AsString)
         else
            aGrid.Cells[4,  i+2] := '';

         aGrid.Cells[5,  i+2] := '0';                                           // 산업재해
         aGrid.Cells[6,  i+2] := IntToStr(FieldByName('SIC_NO').AsInteger);     // 병가
         aGrid.Cells[7,  i+2] := IntToStr(FieldByName('SVAC_NO').AsInteger);    // 특별휴가
         aGrid.Cells[8,  i+2] := IntToStr(FieldByName('ANH_NO').AsInteger);     // 정기휴가

         aGrid.Cells[9,  i+2] := IntToStr(FieldByName('S_LATE_NO').AsInteger);  // 정기휴가
         aGrid.Cells[10,  i+2] := IntToStr(FieldByName('N_LATE_NO').AsInteger);  // 정기휴가
         aGrid.Cells[11, i+2] := IntToStr(FieldByName('E_EARLY_NO').AsInteger); // 정기휴가
         aGrid.Cells[12, i+2] := IntToStr(FieldByName('N_EARLY_NO').AsInteger); // 정기휴가

         aGrid.Cells[13, i+2] := IntToStr(FieldByName('S_LATE_NO').AsInteger  +
                                          FieldByName('N_LATE_NO').AsInteger  +
                                          FieldByName('E_EARLY_NO').AsInteger +
                                          FieldByName('N_EARLY_NO').AsInteger );
         aGrid.Cells[14, i+2] := '';

         Next;
      end;

      aGrid.MergeCells(0,aGrid.RowCount-1,2,1);
      aGrid.Cells[0,  aGrid.RowCount-1] := '합 계';

      aGrid.Cells[2,  aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(2,  2, aGrid.RowCount-2)));
      aGrid.Cells[3,  aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(3,  2, aGrid.RowCount-2)));
      aGrid.Cells[4,  aGrid.RowCount-1] := '';//IntToStr(Trunc(aGrid.ColumnSum(4,  2, aGrid.RowCount-2)));
      aGrid.Cells[5,  aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(5,  2, aGrid.RowCount-2)));
      aGrid.Cells[6,  aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(6,  2, aGrid.RowCount-2)));
      aGrid.Cells[7,  aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(7,  2, aGrid.RowCount-2)));
      aGrid.Cells[8,  aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(8,  2, aGrid.RowCount-2)));
      aGrid.Cells[9,  aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(9,  2, aGrid.RowCount-2)));
      aGrid.Cells[10, aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(10, 2, aGrid.RowCount-2)));
      aGrid.Cells[11, aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(11, 2, aGrid.RowCount-2)));
      aGrid.Cells[12, aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(12, 2, aGrid.RowCount-2)));
      aGrid.Cells[13, aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(13, 2, aGrid.RowCount-2)));

   end;
end;

procedure TGA5677S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA5677S := nil;
   Action  := caFree;
end;

procedure TGA5677S.GridToExcel_t(aGrid: TAdvColumnGrid);
var
  i, j,
  icol, irow,
  span, rowcnt : Integer;
  XL: Variant;
  jobtype1: String;
  oldExist: Boolean;
  stMerge : Integer;
  gbrow:    Integer;
  aDeptNM:  String;
begin
   oldExist := True;

   //엑셀을 실행
   try
      XL := GetActiveOLEObject('Excel.Application'); {기존의 Excel instance 인터페이스를 받는다}
   except
   end;
   if VarIsEmpty(XL) then {현재 Excel이 실행되어 있지 않을경우 생성 }
   begin
      try
         XL := CreateOLEObject('Excel.Applicatichon');
         oldExist := False;
      except
         MessageDlg('Excel이 설치되어 있지 않습니다.', MtWarning, [mbok], 0);
         Exit;
      end;
   end;
   try
      with aGrid do
      begin
         Application.ProcessMessages;
         XL.Visible := False;
         XL.WorkBooks.Add;          // 무조건 생성 시키는 걸로 변경...

         Application.ProcessMessages;

         XL.Visible := False;
         XL.Range['A1', 'A1'].Value     := FormatDateTime('YYYY년 MM월 ', dtMonth.Date) + ' 월별근태현황조회';
         XL.Range['A1', 'A1'].Font.Size := 14;
         XL.Range['A1', 'A1'].Font.Bold := True;

         icol := 0;

         // 셀 병합
         for i:=0 to aGrid.ColCount-1 do
         begin
            if aGrid.Columns[i].Width = 0 then
               Continue
            else
               Inc(icol);
                 
                             // CHR(64 + i) + IntToStr(i1)
            if not aGrid.IsMergedCell(i,0) or not aGrid.IsMergedNonBaseCell(i,0) then
               XL.Range[RATC(icol)+'2', RATC(icol)+'2'].Value := Trim(aGrid.Cells[i,0]);
            if not aGrid.IsMergedCell(i,1) or not aGrid.IsMergedNonBaseCell(i,1) then
               XL.Range[RATC(icol)+'3', RATC(icol)+'3'].Value := Trim(aGrid.Cells[i,1]);

            if aGrid.IsMergedCell(i,0) and aGrid.IsYMergedCell(i,0) then
               XL.Range[RATC(icol)+'2', RATC(icol)+'3'].MergeCells := True;
//
            if aGrid.IsMergedCell(i,0) and aGrid.IsXMergedCell(i,0) then
               if not(aGrid.IsMergedNonBaseCell(i,0)) then
               begin
                  j    := i+1;
                  span := 0;
                  while (aGrid.IsXMergedCell(j,0) and aGrid.IsMergedNonBaseCell(j,0)) do
                  begin
                     Inc(j);
                     Inc(span);
                  end;
                  XL.Range[RATC(icol)+'2', RATC(icol+span)+'2'].MergeCells := True;
               end;
         end;

         XL.Range['A2', RATC(icol)+IntToStr(aGrid.RowCount+4)].Font.Size := 8;
         XL.Range['A2', RATC(icol)+'3'].Font.Bold := True;
         XL.Range['A2', RATC(icol)+'3'].HorizontalAlignment := $00000003;

// 틀고정
         XL.Range[RATC(aGrid.FixedCols+1) + IntToStr(aGrid.FixedRows+2),
                  RATC(aGrid.FixedCols+1) + IntToStr(aGrid.FixedRows+2)].Select;
         XL.ActiveWindow.FreezePanes := True;

/// 내용
         jobtype1 := '';
         irow     := 2;
         gbrow    := 0;
         aDeptNM  := '';

         for i:=2 to aGrid.RowCount do
         begin
            // 데이터 입력
            icol := 0;

            for j:=0 to aGrid.ColCount-1 do
            begin
               if aGrid.Columns[j].Width = 0 then
                  Continue
               else
                  Inc(icol);
               XL.Range[RATC(icol)+IntToStr(irow+2), RATC(icol)+IntToStr(irow+2)].Value := Trim(aGrid.Cells[j,i]);
            end;
            Inc(irow);
         end;


// 선그리기
         XL.Range['A2', RATC(icol)+IntToStr(aGrid.RowCount+1)].Borders.lineStyle := 1;

   end
   finally
      XL.Visible := True;
   end;
end;

procedure TGA5677S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGA5677S.BitBtn5Click(Sender: TObject);
begin
   InitGrid(AdvCGrid);
   SetQry(AdoQry, FormatDateTime('YYYYMM', dtMonth.date));
   DispGrid(AdoQry, AdvCGrid);
end;

procedure TGA5677S.BitBtn2Click(Sender: TObject);
begin
   if (AdvCGrid.RowCount < 2) or (Trim(AdvCGrid.Cells[0, 1]) = '' ) then
   begin
      MessageDlg('변환할 대상이 없습니다. 조회 후 이용하세요', mtWarning, [mbOK], 0);
      exit;
   end;

   GridToExcel_t(AdvCGrid);
end;

procedure TGA5677S.BitBtn7Click(Sender: TObject);
begin
   if (AdvCGrid.RowCount < 2) or (Trim(AdvCGrid.Cells[0, 1]) = '' ) then
   begin
      MessageDlg('출력할 대상이 없습니다. 조회 후 이용하세요', mtWarning, [mbOK], 0);
      exit;
   end;

   if MessageDlg('참고사항을 입력하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      pnl_Msg.Visible := True;
      InitGrid(AdvColumnGrid1);
   end
   else
      PreviewReport(1);
end;

procedure TGA5677S.BitBtn8Click(Sender: TObject);
begin
   if AdvColumnGrid1.RowCount = 4 then
   begin
      MessageDlg('메시지는 입력은 3개까지만 가능합니다.', mtWarning, [mbOk], 0);
      exit;
   end;

   if Trim(AdvColumnGrid1.Cells[0, AdvColumnGrid1.RowCount-1]) <> '' then
      AdvColumnGrid1.RowCount := AdvColumnGrid1.RowCount + 1;

   AdvColumnGrid1.Row := AdvColumnGrid1.RowCount-1;
end;

procedure TGA5677S.BitBtn3Click(Sender: TObject);
begin
   if not (Sender is TBitBtn) then
      exit;

   pnl_Msg.Visible := False;

   PreviewReport((Sender as TBitBtn).Tag);
end;

procedure TGA5677S.PreviewReport(bapplyMsg: Integer);
var
  i: Integer;
  mMsg1, mMsg2, mMsg3: String;
begin
   Try
     Screen.Cursor := crHourGlass;

     GA5677R := TGA5677R.create(Application);

     SetQry(GA5677R.AdoQry, FormatDateTime('YYYYMM', dtMonth.Date));

     GA5677R.qrlblTitle.Caption := Format('서울시장애인치과병원 인력관리 지표(%s)', [FormatDateTime('YYYY년 MM월', dtMonth.Date)]);

     if bapplyMsg = 0 then  // 확인
     begin
        Ga5677R.ChildBand1.Enabled := True;
        for i:=0 to AdvColumnGrid1.RowCount-1 do
        begin
           if Trim(AdvColumnGrid1.Cells[0,i+1]) <> '' then
           begin
              GA5677R.AddMsg(Trim(AdvColumnGrid1.Cells[0,i+1]));
           end;
        end;
     end
     else
        Ga5677R.ChildBand1.Enabled := False;

     Screen.Cursor := crDefault;
     GA5677R.QuickRep1.Preview;
     GA5677R.Free;

   finally
     Screen.Cursor := crDefault ;//모래시계끝
   end;
end;
procedure TGA5677S.BitBtn6Click(Sender: TObject);
begin
close;
end;

end.


