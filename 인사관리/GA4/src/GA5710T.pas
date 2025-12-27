//------------------------------------------------------------------------------
// 프로그램명 : 부서별단시간근무자근무시간입력(GA5700S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA5710T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Spin, StdCtrls, Mask, Grids, DBGrids, ComCtrls, Buttons, ExtCtrls,
   DBGridEH, DBCtrls, Db, ADODB, Excels, AdvCombo, ColCombo, BaseGrid,
   AdvGrid, AdvCGrid, NumEdit, {TimeEdit, }RzTabs, RzCmboBx;

type
   TGA5710S = class(TForm)
      PageControl1: TPageControl;
      TabSheet1: TTabSheet;
      TabSheet2: TTabSheet;
      Panel1: TPanel;
      Panel8: TPanel;
      edtID1: TEdit;
      Panel2: TPanel;
      edtNM: TEdit;
      Panel3: TPanel;
      Panel4: TPanel;
      Panel5: TPanel;
      edtWorkMM: TEdit;
      Bevel1: TBevel;
      AdvColumnGrid1: TAdvColumnGrid;
      BitBtn1: TBitBtn;
      BitBtn3: TBitBtn;
      BitBtn6: TBitBtn;
      Panel6: TPanel;
      Bevel2: TBevel;
      bbt_find: TBitBtn;
      Panel7: TPanel;
      edtID: TEdit;
      bbt_close: TBitBtn;
      dt_Year: TSpinEdit;
      Label3: TLabel;
      dt_Month: TSpinEdit;
      Label12: TLabel;
      nedtHourAmt: TNumEdit;
      nedtMin30: TNumEdit;
      AdoQry: TADOQuery;
      Panel9: TPanel;
      RzTabControl1: TRzTabControl;
      AdvColumnGrid3: TAdvColumnGrid;
      RzTabControl2: TRzTabControl;
      AdvColumnGrid2: TAdvColumnGrid;
      bbt_Add: TBitBtn;
      bbt_Save: TBitBtn;
      bbt_del: TBitBtn;
      rcbSalDay: TRzComboBox;
      Panel10: TPanel;
      edtDay: TEdit;
      BitBtn2: TBitBtn;
      BitBtn4: TBitBtn;
      Label1: TLabel;
      Panel11: TPanel;
      ccbJobType: TColumnComboBox;
      Panel12: TPanel;
      Panel13: TPanel;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_closeClick(Sender: TObject);
      procedure bbt_findClick(Sender: TObject);
      procedure bbt_AddClick(Sender: TObject);
      procedure bbt_delClick(Sender: TObject);
      procedure bbt_SaveClick(Sender: TObject);
      procedure AdvColumnGrid2CellsChanged(Sender: TObject; R: TRect);
      procedure AdvColumnGrid2DblClick(Sender: TObject);
      procedure dt_YearChange(Sender: TObject);
      procedure BitBtn6Click(Sender: TObject);
      procedure BitBtn3Click(Sender: TObject);
      procedure AdvColumnGrid1CellsChanged(Sender: TObject; R: TRect);
      procedure AdvColumnGrid1EditCellDone(Sender: TObject; ACol, ARow: Integer);
      procedure BitBtn1Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure edtIDEnter(Sender: TObject);
      procedure AdvColumnGrid3DblClick(Sender: TObject);
      procedure rcbSalDayChange(Sender: TObject);
      procedure AdvColumnGrid1KeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
      procedure BitBtn2Click(Sender: TObject);
      procedure BitBtn4Click(Sender: TObject);
      procedure ccbJobTypeChange(Sender: TObject);
   private
    { Private declarations }
     fWorkMM:  String;
     fMMGubn:  String;
     fJobType: String;

     procedure InitControl;
     procedure InitGrid(aGrid: TAdvColumnGrid);
     procedure InitDayofMonth(aDate: TDate);
     function  Isdayofholiday(aDate: TDate): Boolean;
     procedure SetCombo_JobType(aCombo: TColumnComboBox);

     procedure SetQryEmpList(JobType: String);  // 오른쪽 리스트
     procedure DispEmpList(aQry: TAdoQuery; aGrid: TAdvColumnGrid); // 오른쪽 리스트
     procedure DispPerInfo;       //상세보기

     procedure SetQryPerInfo(aQry: TAdoQuery; Id, WKDAY, GBN: String);
     procedure DispWorkinDay(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

     function  IsExist(ID, Month, Gubn: String): Boolean;
     procedure AddId(ID: String);
     procedure DelID(ID, Month, Gubn: String);
     procedure SaveEmpList(ID, Month, Gubn, JobTypeCD, DeptCd: String; PTMPY, PMMPY: Integer);

     function  CalcTime(STime, ETime: String): String;
     function  CalcAmt(WTime: String):  Integer;
     function  CalcGTax(WAmt: Integer): Integer;
     function  CalcJTax(GAmt: Integer): Integer;

     procedure SaveWorkPerInfo(ID, Date, STime, ETime, ATime: String; Amt, GAmt, JAmt: Integer);
     procedure SaveEmpInfo(ID: String);

     procedure SearchPartTimeEmpList(JobType: String); // 왼쪽 리스트
     procedure SetQryPartTimeEmpList(aQry: TAdoQuery; JobType: String);
     procedure DispPartTimeEmpList(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

     function CanEdit(ID: String): Boolean;

   public
          { Public declarations }
   end;

var
   GA5710S: TGA5710S;

implementation

uses
   GADMCOT, PCLASS2, mUtils,   Math,   DateUtils;

{$R *.DFM}

procedure TGA5710S.InitControl;
var
  i: Integer;
begin
   for i:=0 to PageControl1.PageCount-1 do
      (PageControl1.Pages[i] as TTabSheet).TabVisible := False;

   PageControl1.ActivePageIndex := 0;

   dt_Year.Value     := StrToInt(Copy(Get_SYS_DATE,1,4));
   dt_Month.Value    := StrToInt(Copy(Get_SYS_DATE,6,2));

   edtID.Text        := '';
   edtWorkMM.Text    := '';
   edtID1.Text       := '';
   edtNM.Text        := '';
   nedtHourAmt.Text  := '';
   nedtMin30.Text    := '';

   InitGrid(AdvColumnGrid2);
   InitGrid(AdvColumnGrid1);

   AdvColumnGrid1.DateTimePicker.Format  := 'HH:mm';
   AdvColumnGrid2.DateTimePicker.Format  := 'HH:mm';

   fWorkMM := dt_Year.Text + FormatFloat('00', dt_Month.Value);

   with rcbSalDay do
   begin
      Clear;
      Add('15일');
      Add('30일');
      rcbSalDay.ItemIndex := 0;

      fMMGubn := IntToStr(rcbSalDay.ItemIndex + 1);
   end;

   SetCombo_JobType(ccbJobType);
   ccbJobTypeChange(ccbJobType);

end;

procedure TGA5710S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row      := 1;
   aGrid.RowCount := 2;
end;

procedure TGA5710S.InitDayofMonth(aDate: TDate);
const
  SALCNT = 15;
var
  i, ii: Integer;
  Year, MM: String;
  StDay, EDay: Integer;
  tmpDay: String;
begin
   if StrToIntDef(fMMGubn,0) in [0,1] then
      aDate := IncMonth(aDate,-1);

   Year  := formatDateTime('YYYY', aDate);
   MM    := formatDateTime('MM', aDate);

   InitGrid(AdvColumnGrid1);

   if fMMGubn = '0' then
   begin
      StDay := DayOf(StartOfTheMonth(aDate));
      EDay  := DayOf(EndOfTheMonth(aDate));
      AdvColumnGrid1.RowCount := EDay + 1;
   end
   else if fMMGubn = '1' then
   begin
      StDay := SALCNT+1;
      EDay  := DayOf(EndOfTheMonth(aDate));
      AdvColumnGrid1.RowCount := (EDay + 1) - SALCNT;
   end
   else begin
      StDay := DayOf(StartOfTheMonth(aDate));
      EDay  := SALCNT;
      AdvColumnGrid1.RowCount := EDay + 1;

   end;

   for i:=StDay to EDay do
   begin
      tmpDay := Year + '-' + MM + '-' + FormatFloat('00', i);

      if StrToIntDef(fMMGubn,0) in [0,2] then
         ii := i
      else
         ii := i - SALCNT;

      AdvColumnGrid1.Cells[0, ii] := tmpDay;

      if (Isdayofholiday(StrToDate(tmpDay)) or (DayOfWeek(StrToDate(tmpDay)) = 1)) then// 공휴일 or 일요일
         AdvColumnGrid1.FontColors[0, ii] := $005959FF
      else if (DayOfWeek(StrToDate(tmpDay)) = 7) then  // 토요일
         AdvColumnGrid1.FontColors[0, ii] := $00FF3E3E
      else
         AdvColumnGrid1.FontColors[0, ii] := $00696969;
   end;

end;

function TGA5710S.Isdayofholiday(aDate: TDate): Boolean;
begin
   Result := False;
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM jocs..coholymt WHERE holiday = :holiday');
      Parameters.ParamByName('holiday').Value := FormatDateTime('YYYY-MM-DD', aDate);
      Open;

      if RecordCount >= 1 then Result := True;
   end;
end;

procedure TGA5710S.SetQryEmpList(JobType: String);
begin
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT a.ID,                                                    ');
      SQL.Add('        c.NM,                                                    ');
      SQL.Add('        a.PTMPY,                                                 ');
      SQL.Add('        a.PMMPY,                                                 ');
      SQL.Add('        b.HH + CONVERT(NUMERIC(12,1),(b.MM / 60)) WKTIME,        ');
      SQL.Add('        b.AMT,                                                   ');
      SQL.Add('        b.GTAX,                                                  ');
      SQL.Add('        b.JTAX,                                                  ');
      SQL.Add('        b.EAMT,                                                  ');
      SQL.Add('        a.APPR_YN                                                ');
      SQL.Add('   FROM GAHRWRKT  a,                                             ');
      SQL.Add('        (                                                        ');
      SQL.Add('          SELECT ID,                                             ');
      SQL.Add('                 SUBSTRING(WKDAY,1,6) WKDAY,                     ');
      SQL.Add('                 SUM(CONVERT(NUMERIC,SUBSTRING(WKTIME,1,2)))  HH,');
      SQL.Add('                 SUM(CONVERT(NUMERIC,SUBSTRING(WKTIME,3,2)))  MM,');
      SQL.Add('                 SUM(AMT)           AMT,                         ');
      SQL.Add('                 SUM(GTAX)          GTAX,                        ');
      SQL.Add('                 SUM(JTAX)          JTAX,                        ');
      SQL.Add('                 SUM(AMT-GTAX-JTAX) EAMT                         ');
      SQL.Add('            FROM GAHRWRKTS                                       ');
      SQL.Add('           WHERE YR_MON = :iMonth                                ');
      SQL.Add('             AND MONGBN = :iMONGBN                               ');
      SQL.Add('          GROUP BY ID, SUBSTRING(WKDAY,1,6) ) b,                 ');
      SQL.Add('        GAINSAMT  c                                              ');
      SQL.Add('  WHERE a.ID *= b.ID                                             ');
      SQL.Add('    AND a.YR_MON = :iMonth1                                      ');
      SQL.Add('    AND a.MONGBN = :MONGBN                                       ');
      SQL.Add('    AND a.ID = c.ID                                              ');
      SQL.Add('    AND c.JOBTYPE_CD = :JOBTYPECD                                ');


      Parameters.ParamByName('iMonth').Value    := fWorkMM;
      Parameters.ParamByName('iMonth1').Value   := fWorkMM;
      Parameters.ParamByName('iMONGBN').Value   := fMMGubn;

      Parameters.ParamByName('MONGBN').Value    := fMMGubn;
      Parameters.ParamByName('JOBTYPECD').Value := JobType;

      Open;
   end;
end;

procedure TGA5710S.SetQryPerInfo(aQry: TAdoQuery; Id, WKDAY, GBN: String);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT  WKDAY,                           ');
      Sql.Add('         STIME,                           ');
      Sql.Add('         ETIME,                           ');
      Sql.Add('         WKTIME,                          ');
      Sql.Add('         AMT,                             ');
      Sql.Add('         GTAX,                            ');
      Sql.Add('         JTAX                             ');
      Sql.Add('   FROM  GAHRWRKTS                        ');
      Sql.Add('  WHERE  ID = :ID                         ');
      Sql.Add('    AND  YR_MON = :WKDAY                  ');
      Sql.Add('    AND  MONGBN = :MONGBN                 ');
      Sql.Add(' ORDER BY WKDAY                           ');

      Parameters.ParamByName('ID').Value     := ID;
      Parameters.ParamByName('WKDAY').Value  := WKDAY;
      parameters.ParamByName('MONGBN').Value := GBN;

      Open;
   end;
end;


function DateToRIdx(aFindStr: String; aGrid: TAdvColumnGrid; cidx: Integer): Integer;
var
  i: Integer;
begin
   Result := -1;

   for i:=0 to aGrid.RowCount-1 do
   begin
      if AnsiCompareText(Trim(aFindStr), Trim(aGrid.Cells[cidx, i+1])) = 0 then
      begin
         Result := i+1;
         exit;
      end;
   end;
end;

function RtnTimeFormat(aTime: String): String;
begin
  Result := '';
  aTime  := Trim(aTime);

  if aTime = '' then exit;

  Result := Copy(aTime,1,2) + ':' + Copy(aTime,3,2);
end;

procedure TGA5710S.DispWorkinDay(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i, iRow: Integer;
  DateStr: String;
begin
   with aQry do
   begin
      if RecordCount < 1 then
         exit;

      First;
      for i:=0 to RecordCount-1 do
      begin
         DateStr := Trim(FieldByName('WKDAY').AsString);
         DateStr := Copy(DateStr,1,4) + '-' + Copy(DateStr,5,2) + '-' + Copy(DateStr,7,2);
         iRow    := DateToRIdx(DateStr, AdvColumnGrid1, 0);

         if iRow < 1 then
         begin
            Next;
            continue;
         end;

         aGrid.Cells[1, iRow] := RtnTimeFormat(Trim(FieldByName('STIME').AsString));
         aGrid.Cells[2, iRow] := RtnTimeFormat(Trim(FieldByName('ETIME').AsString));
         aGrid.Cells[3, iRow] := RtnTimeFormat(Trim(FieldByName('WKTIME').AsString));
         aGrid.Cells[4, iRow] := IntToStr(FieldByName('AMT').AsInteger);
         aGrid.Cells[5, iRow] := IntToStr(FieldByName('GTAX').AsInteger);
         aGrid.Cells[6, iRow] := IntToStr(FieldByName('JTAX').AsInteger);
         aGrid.Cells[7, iRow] := IntToStr(FieldByName('AMT').AsInteger -
                                          FieldByName('GTAX').AsInteger -
                                          FieldByName('JTAX').AsInteger);
         aGrid.Cells[8, iRow] := '';

         Next;
      end;
   end;

end;

procedure TGA5710S.DispEmpList(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
  sDay, eDay: String;
  dt: TDate;
begin
   if rcbSalDay.Visible then
   begin
      if fMMGUBN = '1' then
      begin
        dt   := StrToDate(dt_Year.Text + '-' + dt_Month.Text + '-01');
        dt   := IncMonth(dt, -1);
        sDay := FormatDateTime('YYYY년 MM월 16일', dt);
        eDay := FormatDateTime('YYYY년 MM월 DD일', EndOfTheMonth(dt))

      end
      else begin
        dt   := StrToDate(dt_Year.Text + '-' + dt_Month.Text + '-01');
        sDay := FormatDateTime('YYYY년 MM월 01일', dt);
        eDay := FormatDateTime('YYYY년 MM월 15일', dt)
      end;
   end
   else begin
      dt   := StrToDate(dt_Year.Text + '-' + dt_Month.Text + '-01');
      dt   := IncMonth(dt, -1);
      sDay := FormatDateTime('YYYY년 MM월 DD일', dt);
      eDay := FormatDateTime('YYYY년 MM월 DD일', EndOfTheMonth(dt))
   end;

   RzTabControl2.Tabs.Items[0].Caption := Format('%s - %s 근무내역', [sDay, eDay]);

   with aQry do
   begin
      if RecordCount < 1 then exit;

      aGrid.RowCount := RecordCount+1;

      First;

      for i:=0 to RecordCount-1 do
      begin
         aGrid.Cells[ 0, i+1] := FieldByName('ID').AsString;
         aGrid.Cells[ 1, i+1] := FieldByName('NM').AsString;
         aGrid.Cells[ 2, i+1] := IntToStr(FieldByName('PTMPY').AsInteger);
         aGrid.Cells[ 3, i+1] := IntToStr(FieldByName('PMMPY').AsInteger);
         aGrid.Cells[ 4, i+1] := FormatFloat('#0.#', FieldByName('WKTIME').AsFloat);
         aGrid.Cells[ 5, i+1] := IntToStr(FieldByName('AMT').AsInteger);    // 지급액
         aGrid.Cells[ 6, i+1] := IntToStr(FieldByName('GTAX').AsInteger);   // 갑근세
         aGrid.Cells[ 7, i+1] := IntToStr(FieldByName('JTAX').AsInteger);   // 주민세
         aGrid.Cells[ 8, i+1] := IntToStr(FieldByName('EAMT').AsInteger);   // 차인지급액
         aGrid.Cells[ 9, i+1] := Trim(FieldByName('APPR_YN').AsString);     // 결재여부
         aGrid.Cells[10, i+1] := '';
         Next;
      end;
   end;
end;


function  TGA5710S.IsExist(ID, Month, Gubn: String): Boolean;
var
  i: Integer;
begin
   Result := False;

   with AdoQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT *                                               ');
      Sql.Add('  FROM GAHRWRKTS                                       ');
      Sql.Add(' WHERE ID = :ID                                        ');
      Sql.Add('   AND YR_MON = :iMonth                                ');
      Sql.Add('   AND MONGBN = :iMONGBN                               ');

      Parameters.ParamByName('ID').Value     := ID;
      Parameters.ParamByName('iMonth').Value := Month;
      Parameters.ParamByName('iMONGBN').Value := Gubn;

      Open;

      if RecordCount > 0 then
      begin
         Result := True;
         exit;
      end;

      for i:=0 to AdvColumnGrid2.RowCount-1 do
      begin
         if AnsiCompareText(Trim(AdvColumnGrid2.Cells[0, i+1]), ID) = 0 then
         begin
            Result := True;
            exit;
         end;
      end;
   end;
end;

procedure TGA5710S.AddId(ID: String);
begin
   with AdoQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT b.ID,                                     ');
      Sql.Add('        b.NM,                                     ');
      Sql.Add('        a.PTMPY,                                  ');
      Sql.Add('        a.PMMPY,                                  ');
      Sql.Add('        b.DEPT_CD,                                ');
      Sql.Add('        b.JOBTYPE_CD                              ');
      Sql.Add('   FROM ( SELECT ID,                              ');
      Sql.Add('                 PTMPY,                           ');
      Sql.Add('                 PMMPY                            ');
      Sql.Add('            FROM GAHRWRKT                         ');
      Sql.Add('           WHERE ID = :ID                         ');
      Sql.Add('             AND YR_MON = (SELECT MAX(a.YR_MON)   ');
      Sql.Add('                             FROM GAHRWRKT a      ');
      Sql.Add('                            WHERE a.ID = ID)) a,  ');
      Sql.Add('        GAINSAMT b                                ');
      Sql.Add('  WHERE a.ID =* b.ID                              ');
      Sql.Add('    AND b.ID = :ID1                               ');

      Parameters.ParamByName('ID').Value := ID;
      Parameters.ParamByName('ID1').Value := ID;

      Open;


      if RecordCount < 1 then exit;

      if (AdvColumnGrid2.RowCount = 2) and (Trim(AdvColumnGrid2.Cells[0, 1]) = '') then
         AdvColumnGrid2.Row := 1
      else begin
         AdvColumnGrid2.RowCount := AdvColumnGrid2.RowCount + 1;
         AdvcolumnGrid2.Row := AdvColumnGrid2.RowCount-1;
      end;

      AdvColumnGrid2.Cells[ 0, AdvColumnGrid2.Row] := Trim(FieldByName('ID').AsString);
      AdvColumnGrid2.Cells[ 1, AdvColumnGrid2.Row] := Trim(FieldByName('NM').AsString);
      AdvColumnGrid2.Cells[ 2, AdvColumnGrid2.Row] := IntToStr(FieldByName('PTMPY').AsInteger);
      AdvColumnGrid2.Cells[ 3, AdvColumnGrid2.Row] := IntToStr(FieldByName('PMMPY').AsInteger);
      AdvColumnGrid2.Cells[ 9, AdvColumnGrid2.Row] := 'N';
      AdvColumnGrid2.Cells[10, AdvColumnGrid2.Row] := 'I';
      AdvColumnGrid2.Cells[11, AdvColumnGrid2.Row] := Trim(FieldByName('JOBTYPE_CD').AsString);
      AdvColumnGrid2.Cells[12, AdvColumnGrid2.Row] := Trim(FieldByName('DEPT_CD').AsString);
   end;

end;

procedure TGA5710S.DelID(ID, Month, Gubn: String);
var
  wQuery: TADOQuery;
  wRc: Integer;
begin
   if (Trim(ID) = '') or (Trim(Month) = '') then
      exit;

   try
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GADMCOS.ADOConn;
      wRc := begin_work(wQuery);

      with wQuery do
      begin
         wQuery.SQL.Clear;
         wQuery.SQL.Add(' DELETE FROM GAHRWRKTS                               ');
         wQuery.SQL.Add('  WHERE ID    = :ID                                  ');
         wQuery.SQL.Add('    AND YR_MON = :YR_MON                             ');
         wQuery.SQL.Add('    AND MONGBN = :MONGBN                             ');

         Parameters.ParamByName('ID').Value     := ID;
         Parameters.ParamByName('YR_MON').Value := Month;
         Parameters.ParamByName('MONGBN').Value := Gubn;

         wQuery.ExecSQL;

         wQuery.SQL.Clear;
         wQuery.SQL.Add(' DELETE FROM GAHRWRKT     ');
         wQuery.SQL.Add('  WHERE ID    = :ID       ');
         wQuery.SQL.Add('    AND YR_MON = :YR_MON  ');
         wQuery.SQL.Add('    AND MONGBN = :MONGBN  ');

         Parameters.ParamByName('ID').Value    := ID;
         Parameters.ParamByName('YR_MON').Value := Month;
         Parameters.ParamByName('MONGBN').Value := Gubn;

         wQuery.ExecSQL;

         wRc := commit_work(wQuery);
      end;
   finally
      wQuery.Close;
      wQuery.Free;
   end;
end;


procedure TGA5710S.DispPerInfo;
begin
   edtWorkMM.Text    := fWorkMM;
   edtID1.Text       := Trim(AdvColumnGrid2.Cells[0, AdvColumnGrid2.Row]);
   edtNM.Text        := Trim(AdvColumnGrid2.Cells[1, AdvColumnGrid2.Row]);

   if StrToIntDef(fMMGubn,0) in  [0,2] then
      edtDay.Text    := '20일'
   else
      edtDay.Text    := '05일';

   nedtHourAMt.Value := StrToIntDef(Trim(AdvColumnGrid2.Cells[2, AdvColumnGrid2.Row]),0);
   nedtMin30.Value   := StrToIntDef(Trim(AdvColumnGrid2.Cells[3, AdvColumnGrid2.Row]),0);

   if (nedtHourAMt.Value = 0 ) then
      if MessageDlg(Format('%s(%s) 사원의 시간급이 0원으로 설정되어있습니다.'    + #13#10 +
                        '일별 작업시 급여및 세금이 해당금액으로 계산되어집니다.' + #13#10 +
                        '금액을 다시 설정하신 후 작업하시겠습니까? ', [edtNM.Text, edtID1.Text]),
                    mtConfirmation, [mbYes, mbNo], 0) = mrYes then
         exit;

   InitDayofMonth(StrToDate2(fWorkMM+'01'));
   SetQryPerInfo(adoQry, Trim(edtID1.Text), fWorkMM, fMMGubn);
   DispWorkinDay(adoQry, AdvColumnGrid1);

   if AdvColumnGrid1.CanFocus then
      AdvColumnGrid1.SetFocus;

   BitBtn1.Enabled := AnsiCompareText(Trim(AdvColumnGrid2.Cells[9, AdvColumnGrid2.Row]), 'Y') <> 0;
   BitBtn3.Enabled := AnsiCompareText(Trim(AdvColumnGrid2.Cells[9, AdvColumnGrid2.Row]), 'Y') <> 0;
   BitBtn2.Enabled := AnsiCompareText(Trim(AdvColumnGrid2.Cells[9, AdvColumnGrid2.Row]), 'Y') <> 0;

   PageControl1.ActivePageIndex := 1;
end;

procedure TGA5710S.SaveEmpList(ID, Month, Gubn, JobTypeCD, DeptCd: String; PTMPY, PMMPY: Integer);
begin
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      Sql.Add('  IF NOT EXISTS (                                                       ');
      Sql.Add('     SELECT ID                                                          ');
      Sql.Add('       FROM GAHRWRKT                                                    ');
      Sql.Add('      WHERE ID     = ''' + Trim(ID)    + '''                            ');
      Sql.Add('        AND YR_MON = ''' + Trim(Month) + '''                            ');
      Sql.Add('        AND MONGBN = ''' + Trim(Gubn)  + ''' )                          ');
      Sql.Add('  BEGIN                                                                 ');
      Sql.Add('     INSERT INTO GAHRWRKT (ID, YR_MON, MONGBN, PTMPY, PMMPY, JOBTYPE_CD, DEPT_CD, EDIT_DTE, EDIT_ID, APPR_YN) ');
      Sql.Add('                   VALUES (''' + Trim(ID) + ''',                        ');
      Sql.Add('                           ''' + Trim(Month) + ''',                     ');
      Sql.Add('                           ''' + Trim(Gubn)  + ''',                     ');
      Sql.Add('                           '   + IntToStr(PTMPY) + ',                   ');
      Sql.Add('                           '   + IntToStr(PMMPY) + ',                   ');
      Sql.Add('                           ''' + Trim(JobTypeCD) + ''',                 ');
      Sql.Add('                           ''' + Trim(DeptCd)    + ''',                 ');
      Sql.Add('                                 CONVERT(CHAR(8),GETDATE(),112),        ');
      Sql.Add('                           ''' + Trim(s_UserID) + ''',                  ');
      Sql.Add('                           ''N'')                                       ');
      Sql.Add('     RETURN                                                             ');
      Sql.Add('  END                                                                   ');
      Sql.Add('  ELSE BEGIN                                                            ');
      Sql.Add('     UPDATE GAHRWRKT SET                                                ');
      Sql.Add('        PTMPY     = '   + IntToStr(PTMPY) + ','                          );
      Sql.Add('        PMMPY     = '   + IntToStr(PMMPY) + ','                          );
      Sql.Add('        MONGBN    = ''' + Trim(Gubn)      + ''','                        );
      Sql.Add('        EDIT_DTE  = CONVERT(CHAR(8),GETDATE(),112),                     ');
      Sql.Add('        EDIT_ID   = ''' + Trim(s_UserID) + ''''                          );
      Sql.Add('     WHERE ID     = ''' + ID    + ''''                                   );
      Sql.Add('       AND YR_MON = ''' + Month + ''''                                   );
      Sql.Add('       AND MONGBN = ''' + Trim(Gubn)  + '''                             ');
      Sql.Add('     RETURN                                                             ');
      Sql.Add('  END                                                                   ');

      Execsql;

   end;
end;

function TGA5710S.CalcTime(STime, ETime: String): String;
begin
   Result := FormatDateTime('hh:mm', StrToTime(ETime) - StrToTime(STime));
   if Copy(Result,4,2) >= '30' then
      Result := Copy(Result,1,3) + '30'
   else
      Result := Copy(Result,1,3) + '00';
end;

function TGA5710S.CalcAmt(WTime: String):  Integer;
var
  tmpTime: Integer;
begin
   Result  := 0;
   tmpTime := StrToIntDef(StringReplace(WTime, ':', '', [rfReplaceAll]),0);

   if fJobType = '61' then
   begin
      if tmpTime >= 100 then
      begin
         Result  := Trunc(nedtHourAmt.Value);
         tmpTime := tmpTime - 30;
      end;

      if tmpTime < 30 then exit;

      Result  := Result + ((Trunc(tmpTime / 100) * 2) * Trunc(nedtMin30.Value));

      tmpTime := tmpTime - (Trunc(tmpTime / 100) * 100);

      if tmpTime >= 30 then
         Result := Result + Trunc(nedtMin30.Value);
   end
   else begin
      if tmpTime >= 100 then
         tmpTime := Trunc(tmpTime / 100);

      Result  := tmpTime * Trunc(nedtHourAmt.Value);
   end;

end;

function TGA5710S.CalcGTax(WAmt: Integer): Integer;
const
  GAMT  = 100000;
  GRATE = 0.036; //3.6%
begin
// ("일당" - 100,000 )* 3.6%
// 갑근세, 주민세의 경우 산출된 금액이 1000원 미만일 경우 '소액부징수' 개념을 적용하여 납부하지 않게
   Result := 0;

   if WAmt < 100000 then
      exit;

   Result := Trunc(((WAmt - GAMT) * 0.036) * 0.1) * 10;

   if Result < 1000 then
      Result := 0;
end;

function TGA5710S.CalcJTax(GAmt: Integer): Integer;
const
  JRATE = 0.1; // 갑근세의 10%
begin
   Result := 0;

   if GAmt < 0 then
      exit;

   Result := Trunc((GAmt * JRATE) * 0.1) * 10;
end;

function RepStr(aDest, aFind, aRepStr: String): String;
begin
   Result := StringReplace(aDest, aFind, aRepStr, [rfReplaceAll ]);
end;

procedure TGA5710S.SearchPartTimeEmpList(JobType: String);
begin
   if Trim(JobType) = '' then exit;
   InitGrid(AdvColumnGrid3);
   SetQryPartTimeEmpList(AdoQry, JobType);
   DispPartTimeEmpList(AdoQry, AdvColumnGrid3);
end;

procedure TGA5710S.SetQryPartTimeEmpList(aQry: TAdoQuery; JobType: String);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT ID, NM                 ');
      Sql.Add('   FROM GAINSAMT               ');
      Sql.Add('  WHERE JOBTYPE_CD = :JOBTYPE  ');
      Sql.Add('    AND RTRIM(RET_DTE) IS NULL ');

      Parameters.ParamByName('JOBTYPE').Value := JobType;

      Open;
   end;
end;

procedure TGA5710S.DispPartTimeEmpList(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then exit;

   aGrid.RowCount := aQry.RecordCount + 1;

   aQry.First;
   for i:=0 to aQry.RecordCount-1 do
   begin
      aGrid.Cells[0, i+1] := aQry.FieldByName('ID').AsString;
      aGrid.Cells[1, i+1] := aQry.FieldByName('NM').AsString;
      aQry.Next;
   end;
end;

function TGA5710S.CanEdit(ID: String): Boolean;
begin
   Result := True;

   with AdoQry do
   begin
      Close;
      Sql.Clear;

      Sql.Add('SELECT ID, APPR_YN      ');
      Sql.Add('  FROM GAHRWRKT         ');
      Sql.Add(' WHERE ID     = :ID     ');
      Sql.Add('   AND YR_MON = :YR_MON ');
      Sql.Add('   AND MONGBN = :MONGBN ');

      Parameters.ParamByName('ID').Value     := ID;
      Parameters.ParamByName('YR_MON').Value := fWorkMM;
      Parameters.ParamByName('MONGBN').Value := fMMGubn;

      Open;

      if RecordCount < 1 then exit;

      if Trim(FieldByName('APPR_YN').AsString) = 'Y' then
         Result := False;

   end;
end;

procedure  TGA5710S.SetCombo_JobType(aCombo: TColumnComboBox);
var
  i: Integer;
begin
   aCombo.Clear;
   with AdoQry do
   begin
      Close;
      Sql.Clear;

      Sql.Add(' SELECT CCD, CODNAME           ');
      Sql.Add('   FROM CCCODEST               ');
      Sql.Add('  WHERE CODEGUBN = ''005''     ');
      Sql.Add('    AND CCD IN (''61'',''62'') ');
      Sql.Add('    AND YN = ''Y''             ');
      Open;

      if RecordCount < 1 then exit;

      First;
      for i:=0 to RecordCount-1 do
      begin
         with aCombo.ComboItems.Add do
         begin
            Strings.Add(FieldByName('CODNAME').AsString);
            Strings.Add(FieldByName('CCD').AsString);
         end;
         Next;
      end;
      aCombo.ItemIndex := 0;
   end;
end;

procedure TGA5710S.SaveWorkPerInfo(ID, Date, STime, ETime, ATime: String; Amt, GAmt, JAmt: Integer);
begin
   with AdoQry do
   begin
      Close;
      Sql.Clear;

      Sql.Add('  IF NOT EXISTS (                                                       ');
      Sql.Add('     SELECT ID                                                          ');
      Sql.Add('       FROM GAHRWRKTS                                                   ');
      Sql.Add('      WHERE ID     = ''' + Trim(ID)    + '''                            ');
      Sql.Add('        AND WKDAY  = ''' + Trim(Date)  + ''' )                          ');
      Sql.Add('  BEGIN                                                                 ');
      Sql.Add('     INSERT INTO GAHRWRKTS (ID,                                         ');
      Sql.Add('                            WKDAY,                                      ');
      Sql.Add('                            STIME,                                      ');
      Sql.Add('                            ETIME,                                      ');
      Sql.Add('                            WKTIME,                                     ');
      Sql.Add('                            AMT,                                        ');
      Sql.Add('                            GTAX,                                       ');
      Sql.Add('                            JTAX,                                       ');
      Sql.Add('                            EDIT_DT,                                    ');
      Sql.Add('                            EDIT_ID,                                    ');
      Sql.Add('                            YR_MON,                                     ');
      Sql.Add('                            MONGBN                  )                   ');
      Sql.Add('                    VALUES (''' + Trim(ID)       + ''',                 ');
      Sql.Add('                            ''' + Trim(Date)     + ''',                 ');
      Sql.Add('                            ''' + STime          + ''',                 ');
      Sql.Add('                            ''' + ETime          + ''',                 ');
      Sql.Add('                            ''' + ATime          + ''',                 ');
      Sql.Add('                            '   + IntToStr(Amt)  + ',                   ');
      Sql.Add('                            '   + IntToStr(GAmt) + ',                   ');
      Sql.Add('                            '   + IntToStr(JAmt) + ',                   ');
      Sql.Add('                                  CONVERT(CHAR(8),GETDATE(),112),       ');
      Sql.Add('                            ''' + Trim(s_UserID) + ''',                 ');
      Sql.Add('                            ''' + Trim(fWorkMM)   + ''',                 ');
      Sql.Add('                            ''' + Trim(fMMGubn)   + ''')                 ');
      Sql.Add('     RETURN                                                             ');
      Sql.Add('  END                                                                   ');
      Sql.Add('  ELSE BEGIN                                                            ');
      Sql.Add('     UPDATE GAHRWRKTS SET                                               ');
      Sql.Add('        STIME    = ''' + STime          + ''',                          ');
      Sql.Add('        ETIME    = ''' + ETime          + ''',                          ');
      Sql.Add('        WKTIME   = ''' + ATime          + ''',                          ');
      Sql.Add('        AMT      = '   + IntToStr(Amt)  + ',                            ');
      Sql.Add('        GTAX     = '   + IntToStr(GAmt) + ',                            ');
      Sql.Add('        JTAX     = '   + IntToStr(JAmt) + ',                            ');
      Sql.Add('        EDIT_DT  = CONVERT(CHAR(8),GETDATE(),112),                      ');
      Sql.Add('        EDIT_ID  = ''' + Trim(s_UserID) + ''''                           );
      Sql.Add('     WHERE ID     = ''' + Trim(ID)       + ''''                          );
      Sql.Add('       AND WKDAY  = ''' + Trim(Date)     + ''''                          );
      Sql.Add('       AND YR_MON = ''' + Trim(fWorkMM)  + ''''                          );
      Sql.Add('       AND MONGBN = ''' + Trim(fMMGubn)  + ''''                          );
      Sql.Add('     RETURN                                                             ');
      Sql.Add('  END                                                                   ');

      Execsql;
   end;

end;


procedure TGA5710S.SaveEmpInfo(ID: String);
var
  WKTime: double;
  WKAmt: Integer;
begin
   WKTime := 0; WKAmt:= 0;
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT A.ID,                                                      ');
      SQL.Add('        A.HH + CONVERT(NUMERIC(12,1), (A.MM / 60)) WKTIME,         ');
      SQL.Add('        A.AMT                                                      ');
      SQL.Add('   FROM (                                                          ');
      SQL.Add(' 		 SELECT ID,                                                   ');
      SQL.Add('         		SUM(CONVERT(NUMERIC,SUBSTRING(WKTIME,1,2))) HH,       ');
      SQL.Add('    	    		SUM(CONVERT(NUMERIC,SUBSTRING(WKTIME,3,2))) MM,       ');
      SQL.Add('   				SUM(AMT) AMT                                            ');
      SQL.Add(' 		   FROM GAHRWRKTS                                             ');
      SQL.Add('          		  WHERE YR_MON  = :WKDAY                              ');
      SQL.Add('          		    AND MONGBN  = :MONGBN                             ');
      SQL.Add('          		    AND ID = :ID                                      ');
      SQL.Add('          		GROUP BY ID                                           ');
      SQL.Add('         ) A                                                       ');
      Parameters.ParamByName('ID').Value     := ID;
      Parameters.ParamByName('WKDAY').Value  := fWorkMM;
      Parameters.ParamByName('MONGBN').Value := fMMGubn;

      Open;

      if RecordCount > 0 then
      begin
         WKTime := FieldByName('WKTIME').AsFloat;
         WKAmt  := FieldByName('AMT').AsInteger;
      end;

      Close;
      SQL.Clear;

      SQL.Add(' UPDATE GAHRWRKT SET        ');
      SQL.Add('    NORMAL  = :NORMAL,      ');
      SQL.Add('    SUMMARY = :SUMMARY,     ');
      SQL.Add('    SUPPAMT = :SUPPAMT      ');
      SQL.Add('  WHERE ID = :ID          ');
      SQL.Add('    AND YR_MON = :YR_MON  ');
      SQL.Add('    AND MONGBN = :MONGBN  ');

      Parameters.ParamByName('NORMAL').Value  := WKTime;
      Parameters.ParamByName('SUMMARY').Value := WKTime;
      Parameters.ParamByName('SUPPAMT').Value := WKAmt;
      Parameters.ParamByName('ID').Value      := ID;
      Parameters.ParamByName('YR_MON').Value  := fWorkMM;
      Parameters.ParamByName('MONGBN').Value  := fMMGubn;

      ExecSql;
   end;
end;

procedure TGA5710S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA5710S := nil;
   Action  := caFree;
end;

procedure TGA5710S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA5710S.bbt_findClick(Sender: TObject);
begin
   InitGrid(AdvColumnGrid2);
   SetQryEmpList(Trim(ccbJobType.ColumnItems[ccbJobType.ItemIndex, 1]));
   DispEmpList(AdoQry, AdvColumnGrid2);
end;

procedure TGA5710S.bbt_AddClick(Sender: TObject);
const
  TMPLEN = 7;
var
  ID, dtMM: String;
begin
   if Trim(AdvColumnGrid3.Cells[0, AdvColumnGrid3.Row]) = '' then
      exit;

   ID   := Trim(AdvColumnGrid3.Cells[0, AdvColumnGrid3.Row]);
   dtMM := fWorkMM;

   if IsExist(ID, dtMM, fMMGubn) then
   begin
      MessageDlg('해당월에 추가하시고자 하는 사원 정보가 존재합니다. 확인하시기 바랍니다',
                 mtInformation, [mbOK], 0);
      exit;
   end;

   AddID(ID);
end;

procedure TGA5710S.bbt_delClick(Sender: TObject);
begin
   if Trim(advColumnGrid2.Cells[0, AdvColumnGrid2.Row]) = '' then exit;

   if MessageDlg(Format('해당월(%s)에 %s(%s)사원 정보를 삭제하시겠습니까?', [fWorkMM,
                                                                             advColumnGrid2.Cells[1, AdvColumnGrid2.Row],
                                                                             advColumnGrid2.Cells[0, AdvColumnGrid2.Row]]),
                 mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;

   if not CanEdit(Trim(advColumnGrid2.Cells[0, AdvColumnGrid2.Row])) then
   begin
      MessageDlg('결재 완료된 항목은 삭제할 수 없습니다.', mtInformation, [mbOk], 0);
      exit;
   end;


   if AnsiCompareText(Trim(advColumnGrid2.Cells[10, AdvColumnGrid2.Row]), 'I') = 0 then
   begin
      if (AdvColumnGrid2.Row = 1) and (AdvColumnGrid2.RowCount = 2)then
         advColumnGrid2.ClearRows(AdvColumnGrid2.Row, 1)
      else
         advColumnGrid2.RemoveRows(AdvColumnGrid2.Row, 1);
   end
   else begin
      DelID(Trim(AdvColumnGrid2.Cells[0, AdvColumnGrid2.Row]), fWorkMM, fMMGubn);
      MessageDlg('삭제되었습니다.', mtInformation, [mbOk], 0);
      bbt_findClick(nil);
   end;

end;

procedure TGA5710S.bbt_SaveClick(Sender: TObject);
var
  i: Integer;
  iSavedCnt: Integer;
begin
   if not CanEdit(Trim(AdvColumnGrid2.Cells[0, AdvColumnGrid2.Row])) then
   begin
      MessageDlg('결재 완료된 항목은 수정할 수 없습니다.', mtInformation, [mbOk], 0);
      exit;
   end;


   iSavedCnt := 0;
   for i:=0 to AdvColumnGrid2.RowCount-1 do
   begin
      if Trim(AdvColumnGrid2.Cells[0, i+1]) = ''  then Continue;
      if (AnsiCompareText(Trim(AdvColumnGrid2.Cells[9, i+1]), 'Y') <> 0) and
         (Trim(AdvColumnGrid2.Cells[10, i+1]) <> '') then
      begin
         SaveEmpList(Trim(AdvColumnGrid2.Cells[0, i+1]),
                     fWorkMM,
                     fMMGubn,
                     Trim(AdvColumnGrid2.Cells[11, i+1]),
                     Trim(AdvColumnGrid2.Cells[12, i+1]),
                     StrToIntDef(Trim(AdvColumnGrid2.Cells[2, i+1]),0),
                     StrToIntDef(Trim(AdvColumnGrid2.Cells[3, i+1]),0));
         Inc(iSavedCnt);
      end;
   end;
   if iSavedCnt > 0 then
   begin
      MessageDlg(IntToStr(iSavedCnt) + '건의 데이터가 저장 되었습니다.', mtInformation, [mbOK], 0);
      bbt_findClick(nil);
   end;
end;

procedure TGA5710S.AdvColumnGrid2CellsChanged(Sender: TObject; R: TRect);
begin
   if Trim(AdvColumnGrid2.Cells[0, AdvColumnGrid2.Row]) = ''  then exit;
   if AnsiCompareText(Trim(AdvColumnGrid2.Cells[10, AdvColumnGrid2.Row]), 'I') <> 0 then
      AdvColumnGrid2.Cells[10, AdvColumnGrid2.Row] := 'U';
end;

procedure TGA5710S.AdvColumnGrid2DblClick(Sender: TObject);
begin
   if AdvColumnGrid2.Row = 0 then exit;
   if Trim(AdvColumnGrid2.Cells[10, AdvColumnGrid2.Row]) <> '' then
   begin
      MessageDlg('근무내역을 입력하시려는 사원의 정보가 변경 되었습니다.'+#13#10+
                 '"저장"하신 후 작업하시기 바랍니다. ', mtInformation, [mbOK], 0);
      exit;
   end;

   DispPerInfo;

end;

procedure TGA5710S.dt_YearChange(Sender: TObject);
begin
   fWorkMM := dt_Year.Text + FormatFloat('00', StrToIntDef(Trim(dt_Month.Text),0));
   bbt_findClick(nil);
end;

procedure TGA5710S.BitBtn6Click(Sender: TObject);
var
  i: Integer;
begin
   for i:=0 to AdvColumnGrid1.RowCount-1 do
   begin
      if Trim(AdvColumnGrid1.Cells[8, i+1]) <> '' then
         if MessageDlg('변경된 데이터중 저장되지 않은 데이터가 있습니다.' + #13#10 +
                       '계속 종료를 진행할까요? ', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
            exit;
   end;
   PageControl1.ActivePageIndex := 0;
   bbt_findClick(nil);
end;

procedure TGA5710S.BitBtn3Click(Sender: TObject);
begin
   if not CanEdit(Trim(edtID1.Text)) then
   begin
      MessageDlg('결재 완료된 항목은 삭제할 수 없습니다.', mtInformation, [mbOk], 0);
      exit;
   end;

   if MessageDlg('해당월의 근무내역을 삭제하시겠습니까? .', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;

   with AdoQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('DELETE FROM GAHRWRKTS                               ');
      Sql.Add(' WHERE ID=:ID                                       ');
      Sql.Add('   AND YR_MON = :WKDAY                ');
      Sql.Add('   AND MONGBN = :MOGBN                ');

      Parameters.ParamByName('ID').Value    := Trim(edtID1.Text);
      Parameters.ParamByName('WKDAY').Value := fWorkMM;
      Parameters.ParamByName('MOGBN').Value := fMMGubn;
      ExecSQl;

      SaveEmpInfo(Trim(edtID1.Text));

      MessageDlg('삭제되었습니다', mtInformation, [mbOK], 0);

      InitDayofMonth(StrToDate2(fWorkMM+'01'));
   end;
end;

procedure TGA5710S.AdvColumnGrid1CellsChanged(Sender: TObject; R: TRect);
begin
   if Trim(AdvColumnGrid1.Cells[0, AdvColumnGrid1.Row]) = ''  then exit;
   AdvColumnGrid1.Cells[8, AdvColumnGrid1.Row] := 'Y';
end;

procedure TGA5710S.AdvColumnGrid1EditCellDone(Sender: TObject; ACol,
  ARow: Integer);
var
   tmpAmt, tmpGTax, tmpJTax: Integer;
begin
     if not(ACol in [1,2,3,4]) then
        exit;

     if ACol in [1,2,3] then begin
        if (ACol = 1) and (Trim(AdvColumnGrid1.Cells[2,ARow]) <> '') then begin    // 시작시간
           // 산정시간 계산
           AdvColumnGrid1.Cells[3, ARow] := CalcTime(AdvColumnGrid1.Cells[1,ARow], AdvColumnGrid1.Cells[2,ARow]);
        end;

        if (ACol = 2) and (Trim(AdvColumnGrid1.Cells[1, ARow]) <> '') then begin    // 종료시간
           // 산정시간 계산
           AdvColumnGrid1.Cells[3, ARow] := CalcTime(AdvColumnGrid1.Cells[1,ARow], AdvColumnGrid1.Cells[2,ARow]);
        end;

        if (Trim(AdvColumnGrid1.Cells[2,ARow]) = '') or (Trim(AdvColumnGrid1.Cells[1,ARow]) = '') then
           AdvColumnGrid1.Cells[3,ARow] := '';

        if (Trim(AdvColumnGrid1.Cells[3,ARow]) = '') then begin
           AdvColumnGrid1.Cells[4, ARow] := '';
           AdvColumnGrid1.Cells[5, ARow] := '';
           AdvColumnGrid1.Cells[6, ARow] := '';
           AdvColumnGrid1.Cells[7, ARow] := '';

           Exit;
        end;

        tmpAmt  := CalcAmt(AdvColumnGrid1.Cells[3, ARow]);
        tmpGTax := CalcGTax(tmpAmt);
        tmpJTax := CalcJTax(tmpGTax);

        AdvColumnGrid1.Cells[4, ARow] := IntToStr(tmpAmt);
        AdvColumnGrid1.Cells[5, ARow] := IntToStr(tmpGTax);
        AdvColumnGrid1.Cells[6, ARow] := IntToStr(tmpJTax);
        AdvColumnGrid1.Cells[7, ARow] := IntToStr(tmpAmt - tmpGTax - tmpJTax);
     end

     else begin
          tmpAmt  := RemoveComma(AdvColumnGrid1.Cells[4, ARow]);
          tmpGTax := CalcGTax(tmpAmt);
          tmpJTax := CalcJTax(tmpGTax);

          AdvColumnGrid1.Cells[5, ARow] := IntToStr(tmpGTax);
          AdvColumnGrid1.Cells[6, ARow] := IntToStr(tmpJTax);
          AdvColumnGrid1.Cells[7, ARow] := IntToStr(tmpAmt - tmpGTax - tmpJTax);
     end;
end;

procedure TGA5710S.BitBtn1Click(Sender: TObject);
var
  i: Integer;
  iSaved: Integer;
begin
   if not CanEdit(Trim(edtID1.Text)) then
   begin
      MessageDlg('결재 완료된 항목은 수정할 수 없습니다.', mtInformation, [mbOk], 0);
      exit;
   end;

   iSaved := 0;
   for i:=0 to AdvColumnGrid1.RowCount-1 do
   begin
      if AdvColumnGrid1.Cells[8, i+1] <> '' then
      begin
         SaveWorkPerInfo(Trim(edtID1.Text),                   // 아이디
                         RepStr(Trim(AdvColumnGrid1.Cells[0, i+1]),'-',''),  // 일자
                         RepStr(Trim(AdvColumnGrid1.Cells[1, i+1]),':',''),  // 시작시간
                         RepStr(Trim(AdvColumnGrid1.Cells[2, i+1]),':',''),  // 종료시간
                         RepStr(Trim(AdvColumnGrid1.Cells[3, i+1]),':',''),  // 산정시간
                         StrToIntDef(Trim(AdvColumnGrid1.Cells[4, i+1]),0),  // 금액
                         StrToIntDef(Trim(AdvColumnGrid1.Cells[5, i+1]),0),  // 갑근세
                         StrToIntDef(Trim(AdvColumnGrid1.Cells[6, i+1]),0));  // 주민세
         Inc(iSaved);
      end;
   end;

   SaveEmpInfo(Trim(edtID1.Text));
   if iSaved > 0 then
   begin
      MessageDlg(Format('%d건의 데이터가 저장되었습니다.', [iSaved]), mtInformation, [mbOk], 0);
      SetQryPerInfo(adoQry, Trim(edtID1.Text), fWorkMM, fMMGubn);
      DispWorkinDay(adoQry, AdvColumnGrid1);
   end;
end;

procedure TGA5710S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGA5710S.edtIDEnter(Sender: TObject);
begin
   if Trim(edtID.Text) <> '' then
      bbt_AddClick(nil);
end;

procedure TGA5710S.AdvColumnGrid3DblClick(Sender: TObject);
begin
   if (Sender as TAdvColumnGrid).Row <= 0 then exit;
   if Trim((Sender as TAdvColumnGrid).Cells[0, (Sender as TAdvColumnGrid).Row]) = '' then exit;
   bbt_AddClick(nil);
end;

procedure TGA5710S.rcbSalDayChange(Sender: TObject);
begin
   fMMGubn := IntToStr(rcbSalDay.ItemIndex + 1);
   bbt_findClick(nil);
end;

procedure TGA5710S.AdvColumnGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = VK_DELETE then
   begin
      BitBtn2Click(nil);
   end;
end;

procedure TGA5710S.BitBtn2Click(Sender: TObject);
var
  i: Integer;
begin
   if AdvColumnGrid1.Row < 1 then exit;

   if MessageDlg(Format('%s의 근무내역을 삭제하시겠습니까? .',[AdvColumnGrid1.Cells[0, AdvColumnGrid1.Row]]),
                  mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;

   with AdoQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT *                                ');
      Sql.Add('  FROM GAHRWRKTS                        ');
      Sql.Add(' WHERE ID = :ID                         ');
      Sql.Add('   AND YR_MON = :iMonth                 ');
      Sql.Add('   AND MONGBN = :iMongbn                ');
      Sql.Add('   AND WKDAY  = :Day                    ');

      Parameters.ParamByName('ID').Value      := Trim(edtID1.Text);
      Parameters.ParamByName('iMonth').Value  := fWorkMM;
      Parameters.ParamByName('iMongbn').Value := fMMGubn;
      Parameters.ParamByName('Day').Value     := StringReplace(Trim(AdvColumnGrid1.Cells[0, AdvColumnGrid1.Row]), '-', '', [rfReplaceAll]);
      Open;

      if RecordCount > 0 then
      begin
         Close;
         Sql.Clear;
         Sql.Add('DELETE                        ');
         Sql.Add('  FROM GAHRWRKTS              ');
         Sql.Add(' WHERE ID = :ID               ');
         Sql.Add('   AND YR_MON = :iMonth       ');
         Sql.Add('   AND MONGBN = :iMongbn      ');
         Sql.Add('   AND WKDAY  = :WKDAY        ');

         Parameters.ParamByName('ID').Value      := Trim(edtID1.Text);
         Parameters.ParamByName('iMonth').Value  := fWorkMM;
         Parameters.ParamByName('iMongbn').Value := fMMGubn;
         Parameters.ParamByName('WKDAY').Value   := StringReplace(Trim(AdvColumnGrid1.Cells[0, AdvColumnGrid1.Row]), '-', '', [rfReplaceAll]);
         ExecSql;

         SaveEmpInfo(Trim(edtID1.Text));
      end;

      for i:=1 to AdvColumnGrid1.ColCount -1 do
      begin
         AdvColumnGrid1.Cells[i, AdvColumnGrid1.Row] := '';
      end;
   end;
   AdvColumnGrid1.Col := 1;
end;

procedure TGA5710S.BitBtn4Click(Sender: TObject);
begin
   if AdvColumnGrid2.Row = 0 then exit;
   if Trim(AdvColumnGrid2.Cells[10, AdvColumnGrid2.Row]) <> '' then
   begin
      MessageDlg('근무내역을 입력하시려는 사원의 정보가 변경 되었습니다.'+#13#10+
                 '"저장"하신 후 작업하시기 바랍니다. ', mtInformation, [mbOK], 0);
      exit;
   end;

   DispPerInfo;
end;

procedure TGA5710S.ccbJobTypeChange(Sender: TObject);
begin
   fJobType := Trim(ccbJobType.ColumnItems[ccbJobType.ItemIndex, 1]);
   rcbSalDay.Visible    := Trim(ccbJobType.ColumnItems[ccbJobType.ItemIndex, 1]) = '61';
   Panel13.Visible      := Trim(ccbJobType.ColumnItems[ccbJobType.ItemIndex, 1]) = '61';
   SearchPartTimeEmpList(Trim(ccbJobType.ColumnItems[ccbJobType.ItemIndex, 1])); // 왼쪽 목록 변경
   if Trim(ccbJobType.ColumnItems[ccbJobType.ItemIndex, 1]) <> '61' then
      fMMGubn := '0'
   else
      fMMGubn := IntToStr(rcbSalDay.ItemIndex + 1);
   bbt_findClick(nil);
end;

end.


