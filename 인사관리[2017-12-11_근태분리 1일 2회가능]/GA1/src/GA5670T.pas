// 프로그램명 : 초과근무입력(캡스정보)(GA5670S)
unit GA5670T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, Gauges, StdCtrls, Buttons, AdvCombo,
  ColCombo, ExtCtrls, ComCtrls, AdvCGrid, DB, ADODB;

type
  TGA5670S = class(TForm)
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    dtMonth: TDateTimePicker;
    GroupBox2: TGroupBox;
    Gauge1: TGauge;
    BitBtn2: TBitBtn;
    Panel4: TPanel;
    Panel1: TPanel;
    Panel3: TPanel;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    Label1: TLabel;
    AdvCGrid: TAdvColumnGrid;
    OpenDialog1: TOpenDialog;
    sbFName: TStatusBar;
    AdoQry: TADOQuery;
    tmpQry: TADOQuery;
    BitBtn1: TBitBtn;
    Label3: TLabel;
    CheckBox1: TCheckBox;
    Button1: TButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn5Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
    procedure InitControl;

    function  IsExistGASPWRKTJ(aId, aDay: String): Integer;
    function  IsRetire(aId, aDestMonth: String): Boolean;
    procedure InsertQry(aQry: TADOQuery);
    procedure UpdateQry(aQry: TADOQuery);
    function  Isdayofholiday(aDate: TDate): Boolean;
    function  CalcWorkTime(aDay, sTime, eTime: String; IsDestWorkingAtSat: Boolean=False): Integer;
    function  ChkDestWorkingAtSat(aID: String): Boolean;
    procedure DeleteDataOfMonth(aMonth: String);
    function  GetCountOfMonth(aMonth: String): Integer;
  public
    { Public declarations }
  end;

var
  GA5670S: TGA5670S;

implementation

uses GADMCOT, mUtils, Math, GA5671T;

{$R *.dfm}

procedure TGA5670S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA5670S := nil;
   Action  := caFree;
end;

procedure TGA5670S.BitBtn5Click(Sender: TObject);
var
  ARow: Integer;
begin
   if OpenDialog1.Execute then
   begin
      try
         Screen.Cursor := crHourGlass;
         AdvCGrid.Clear;
         sbFName.Panels.Items[0].Text := OpenDialog1.FileName;
         Self.Update;
         AdvCGrid.LoadFromXLS(OpenDialog1.FileName);
         For ARow := 0 to AdvCGrid.ColCount - 1 do
         begin
            AutoSizeGridColumnSync(AdvCGrid, ARow);
         end;
      finally
         Screen.Cursor := crDefault;
      end;
   end;
end;

procedure TGA5670S.InitControl;
begin
   dtMonth.Date := StrToDate(Get_SYS_DATE);
end;

procedure TGA5670S.FormShow(Sender: TObject);
begin
   InitControl;
end;

function ExtractStr(var aDestStr: String; aStartStr: String; aEndStr: String): String;
begin
   if (Trim(aDestStr) = '') or (Trim(aEndStr) = '') then
   begin
      Result := '';
      exit;
   end;

   if Trim(aStartStr)  <> '' then
      Delete(aDestStr, 1, Pos(Trim(aStartStr), Trim(aDestStr)));

   Result := Trim(Copy(Trim(aDestStr), 0, Pos(Trim(aEndStr), Trim(aDestStr))-1));
   Delete(aDestStr, 1, Pos(Trim(aEndStr), Trim(aDestStr)));

end;

procedure TGA5670S.BitBtn2Click(Sender: TObject);
const
  ID_NLEN = 6;

//  bSDay = 21;
//  cEDAy = 20;

// 2010.02.01 기준일변경
  bSDay = 16;
  cEDAy = 15;
var
  iRow, jCol, aDay, iSuccessed, iReq : Integer;
  aID, aName, tmpStr: String;
  tmpsDay           : String;
  tmpDateTime       : TDateTime;
  AllChange         : Boolean;
  IsDestWorkingAtSat: Boolean;
begin
   if (Trim(AdvCGrid.Cells[0,1]) = '')          or
      (Trim(sbFName.Panels.Items[0].Text) = '') then
   begin
      MessageDlg('저장할 데이터가 없습니다', mtInformation, [mbOK], 0);
      exit;
   end;
   Gauge1.MaxValue := AdvCGrid.RowCount-1;
   Gauge1.MinValue := 0;
   iSuccessed := 0;
   AllChange := False;
   iRow := 1;

   While(AdvCGrid.RowCount > iRow) do
   begin
      Gauge1.Progress := iRow;
      tmpStr := Trim(AdvCGrid.Cells[0, iRow]);
      aID    := ExtractStr(tmpStr, '[', ']');
      if Length(Trim(aID)) = ID_NLEN then
         aID := Copy(Trim(aID), 1, 4) + FormatFloat('000', StrToIntDef(Copy(Trim(aID), 5, 2), 0));

      aName  := ExtractStr(tmpStr, '', '(');
      if Trim(aID) = '' then
      begin
         Inc(iRow);
         Continue;
      end;

      if IsRetire(aID, FormatDateTime('YYYYMM', dtMonth.Date)) then
      begin
         Inc(iRow, 2);
         Continue;
      end;

      IsDestWorkingAtSat := ChkDestWorkingAtSat(aID);

      for jCol:=2 to AdvCGrid.ColCount-1 do
      begin
         tmpStr := Trim(AdvCGrid.Cells[jCol, 0]);

         if not TryStrToInt(ExtractStr(tmpStr, '', '일'), aDay) then   Continue;

         if (bSDay <= aDay) then
            tmpsDay := FormatDateTime('YYYY-MM-', IncMonth(dtMonth.Date,-1)) + FormatFloat('00', aDay)   // 일자
         else
            tmpsDay := FormatDateTime('YYYY-MM-', dtMonth.Date) + FormatFloat('00', aDay);   // 일자

         if not TryStrToDate(tmpsDay, tmpDateTime) then
         begin
            Inc(iRow, 2);
            Continue;
         end;

         tmpsDay := StringReplace(tmpsDay, '-', '', [rfReplaceAll]);

         try
             if IsExistGASPWRKTJ(aID, tmpsDay) <= 0 then
                InsertQry(AdoQry)
             else begin
                if not AllChange then
                   iReq := MessageDlg(Format('%s[%s] 사원의 %s에 초과근무 내역이 존재합니다. ', [aID, aName, tmpsDay])
                                            + #13#10 + '변경하시겠습니까', mtConfirmation, [mbYes, mbNo, mbYesToAll, mbNoToAll], 0);
                   if iReq = mrYesToAll then
                      AllChange := True
                   else if iReq = mrNo then
                      Continue
                   else if iReq = mrNoToAll then
                      exit;


                UpdateQry(AdoQry);
             end;

             AdoQry.Parameters.ParamByName('ID').Value     := aID;
             AdoQry.Parameters.ParamByName('DTE').Value    := tmpsDay;
             AdoQry.Parameters.ParamByName('OT_STM').Value := Trim(AdvCGrid.Cells[jCol, iRow]);     // 출근시간
             AdoQry.Parameters.ParamByName('OT_ETM').Value := Trim(AdvCGrid.Cells[jCol, iRow+1]);   // 퇴근시간
             AdoQry.Parameters.ParamByName('OT_AMT').Value := IntToStr(CalcWorkTime(tmpsDay, Trim(AdvCGrid.Cells[jCol, iRow]),
                                                                                             Trim(AdvCGrid.Cells[jCol, iRow+1]),
                                                                                             IsDestWorkingAtSat));
             AdoQry.Parameters.ParamByName('DESTMM').Value := FormatDateTime('YYYYMM', dtMonth.Date);

             AdoQry.ExecSQL;
         except
            on E: Exception do MessageDlg(E.Message, mtError, [mbOK], 0);
         end;
         Inc(iSuccessed);
      end;
      Inc(iRow, 2);
   end;
   Gauge1.Progress := Gauge1.MaxValue;

   if MessageDlg(FormatDateTime('YYYY-MM', dtMonth.Date)+
                 Format('월 초과근무사항이 %d 건 저장되었습니다. ' + #13#10 +
                 '해당월 초과근무 사항을 확인하시겠습니까? '
                 , [iSuccessed]), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      if GA5671S = nil then
         GA5671S := TGA5671S.Create(Application)
      else
         GA5671S.WindowState := wsNormal;

      GA5671S.SearchDataInMonth(dtMonth.Date);
      GA5671S.Show;

   end;
end;

function TGA5670S.Isdayofholiday(aDate: TDate): Boolean;
begin
   Result := False;
   with tmpQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM jocs..coholymt WHERE holiday = :holiday');
      Parameters.ParamByName('holiday').Value := FormatDateTime('YYYY-MM-DD', aDate);
      Open;

      if RecordCount >= 1 then Result := True;
   end;
end;


// 1. 시간외 근무시간: 최대 4시간 ( 19:00부터 산정 )
// 2. 토요근무 산정: 08:30-12:30 ( 4시간인정 ) - 보건팀, 진료부, 원무데스크 1명
//                                             - 12:30분이 넘으면 1시간을 뺌(근무내역이 없으면 인정안함)
// 3. 휴일근무산정: 점심 12:00-13:00은 무조건 뺌.

function TGA5670S.CalcWorkTime(aDay, sTime, eTime: String; IsDestWorkingAtSat: Boolean=False): Integer;
const
   _MaxOfDay = 4;
   _MaxOfHoliday  = 8;
   _SOverTime     = 1900;

   _STimeOfLunch  = 1200; // '12:00'
   _ETimeOfLunch  = 1300; // '13:00'

   _EndTimeOfDay  = 2400; // '24:00'

   _SSatWorkTime  = 0400;
   _STimeOfSSat   = 0830; // '08:30'
   _ETimeOfSSat   = 1230; // '12:30'
var
   isTime, ieTime: Integer;
   iWorkTime: Integer;
begin
   if (Trim(aDay) = '') or (Trim(sTime) = '-') or (Trim(eTime) = '-') then
   begin
      Result := 0;
      exit;
   end;

   aDay := Copy(aDay,1,4) + '-' + Copy(aDay,5,2) + '-' + Copy(aDay,7,2);

   iWorkTime := 0;

   isTime := StrToInt(StringReplace(sTime, ':', '', [rfReplaceAll]));

   if Pos('일', eTime) > 0 then  // 퇴근시간이 24:00 넘은 경우 다음날로 찍힘 '16일 00:12:05'
   begin
      eTime  :=  Trim(Copy(eTime, Pos('일', eTime)+2, 5));                                // 일자 뒤에 시간을 추출함
      ieTime := _EndTimeOfDay + StrToInt(StringReplace(eTime, ':', '', [rfReplaceAll]));  // 24:00PM을 더함
   end
   else
      ieTime := StrToInt(StringReplace(eTime, ':', '', [rfReplaceAll]));

   if (Isdayofholiday(StrToDate(aDay)) or (DayOfWeek(StrToDate(aDay)) = 1)) then// 공휴일 or 일요일
   begin
      if (isTime >= _STimeOfLunch) and (isTime <= _ETimeOfLunch) then           // 점심시간 사이에 출근하면 시작 시간을 무조건 점심시간이 끝나는 13:00 지정함
         isTime := _ETimeOfLunch;

      if (ieTime >= _STimeOfLunch) and  (ieTime <= _ETimeOfLunch) then          // 종료시간이 점심시간 사이이면 시간이 시작하는 시점을 종료시점으로 지정
         ieTime := _STimeOfLunch;

      iWorkTime := ieTime - isTime;

      if (isTime < _STimeOfLunch) and (ieTime > _ETimeOfLunch) then             // 시작시간이 점심시간 이전이고 종료시간이 점심시간 이후이면 점심시간을 뺀다
         iWorkTime := iWorkTime - 100; // 점심시간을 뺀다.

      iWorkTime := Trunc(iWorkTime / 100);

      if iWorkTime > _MaxOfHoliday then                                         // 휴일 근무시간 MAX 8시간 평일은 4시간
         iWorkTime := _MaxOfHoliday;

   end
   else if (DayOfWeek(StrToDate(aDay)) = 7) then  // 토요일
   begin
      //08:30 에 출근하면 12:30까지 4시간 인정
      if IsDestWorkingAtSat and ((isTime <= _STimeOfSSat) and (ieTime >= _ETimeOfSSat)) then
      begin
         iWorkTime := _SSatWorkTime;   // 4시간 인정

         isTime := _ETimeOfSSat;

         if (ieTime >= _ETimeOfSSat + 100) then                                 // 12:30 분이 넘으면 전체 시간에서 무조건 한시간을 뺀다
            iWorkTime := iWorkTime + (ieTime - isTime - 100);
      end
      else begin
         if (isTime >= _STimeOfLunch)  and (isTime <= _ETimeOfLunch) then
            isTime := _ETimeOfLunch;

         if (ieTime >= _STimeOfLunch)  and  (ieTime <= _ETimeOfLunch) then
            ieTime := _STimeOfLunch;

         iWorkTime := ieTime - isTime;

         if (isTime < _STimeOfLunch)  and (ieTime > _ETimeOfLunch) then
            iWorkTime := iWorkTime - 100; // 점심시간을 뺀다.
      end;

      iWorkTime := Trunc(iWorkTime / 100);

      if iWorkTime > _MaxOfHoliday then
         iWorkTime := _MaxOfHoliday;

   end
   else begin // 평일 최대 4시간
      iWorkTime := Trunc((ieTime - _SOverTime) / 100);
      if iWorkTime > _MaxOfDay then
         iWorkTime := _MaxOfDay;
   end;
   if iWorkTime < 0 then
      iWorkTime := 0;
   Result := iWorkTime;
end;

function TGA5670S.ChkDestWorkingAtSat(aID: String): Boolean;
begin
   Result := False;

   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT DEPT_CD, JOB_CD FROM GAINSAMT  ' + #13#10
                + '  WHERE ID  = :ID                      ' ;

      Parameters.ParamByName('ID').Value  := aID;
      Open;

      if AdoQry.RecordCount <= 0 then
         Exit;

      Result := (Trim(FieldByName('DEPT_CD').AsString) = '11AA') or // 진료1과
                (Trim(FieldByName('DEPT_CD').AsString) = '11AB') or // 진료2과
                (Trim(FieldByName('DEPT_CD').AsString) = '13AA') or // 보건팀
               ((Trim(FieldByName('DEPT_CD').AsString) = '22BB')and (Trim(FieldByName('JOB_CD').AsString) = '25')); // 원무과에 수납및 데스크
   end;
end;

procedure  TGA5670S.DeleteDataOfMonth(aMonth: String);
begin
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' DELETE FROM GASPWRKTJ                        ' + #13#10
                + '  WHERE DESTMM = :DTE                         ' ;

      Parameters.ParamByName('DTE').Value := aMonth;
      ExecSQL;
   end;

end;

function  TGA5670S.GetCountOfMonth(aMonth: String): Integer;
begin
   Result := 0;
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT COUNT(*) CNT FROM GASPWRKTJ       ' + #13#10
                + '  WHERE DESTMM = :DTE                     ' ;

      Parameters.ParamByName('DTE').Value := aMonth;
      Open;

      if RecordCount <= 0 then
         exit;
      Result := FieldByName('CNT').AsInteger;
   end;
end;



function TGA5670S.IsExistGASPWRKTJ(aId, aDay: String): Integer;
begin
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT * FROM GASPWRKTJ ' + #13#10
                + '  WHERE ID  = :ID       ' + #13#10
                + '    AND DTE = :DTE      ' ;
      Parameters.ParamByName('ID').Value  := aID;
      Parameters.ParamByName('DTE').Value := aDay;
      Open;

      Result := AdoQry.RecordCount;
   end;
end;


procedure TGA5670S.InsertQry(aQry: TADOQuery);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := 'INSERT INTO GASPWRKTJ (ID,   DTE, OT_AMT, OT_STM, OT_ETM, REM,                   ' + #13#10
                + '                       EDIT_DTE, EDIT_ID, IN_FLAG, DESTMM)                       ' + #13#10
                + '               VALUES (:ID, :DTE, :OT_AMT, :OT_STM, :OT_ETM, NULL,               ' + #13#10
                + '                       CONVERT(VARCHAR(10), GETDATE(), 112), ''AUTO'', NULL, :DESTMM ) ' ;
   end;
end;


procedure TGA5670S.UpdateQry(aQry: TADOQuery);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := 'UPDATE GASPWRKTJ SET                                      ' + #13#10
                + '        OT_AMT    = :OT_AMT,                              ' + #13#10
                + '        OT_STM    = :OT_STM,                              ' + #13#10
                + '        OT_ETM    = :OT_ETM,                              ' + #13#10
                + '        REM       = NULL,                                 ' + #13#10
                + '        EDIT_DTE  = CONVERT(VARCHAR(10), GETDATE(), 112), ' + #13#10
                + '        EDIT_ID   = ''AUTO'',                             ' + #13#10
                + '        IN_FLAG   = NULL,                                 ' + #13#10
                + '        DESTMM    = :DESTMM                               ' + #13#10
                + ' WHERE ID  = :ID                                          ' + #13#10
                + '   AND DTE = :DTE                                         '

   end;
end;

function TGA5670S.IsRetire(aId, aDestMonth: String): Boolean;
begin
   Result := True;
   with AdoQry do
   begin
      Close;
      SQL.Clear;      
      SQL.Text := ' SELECT * FROM GAINSAMT  ' + #13#10
                + '  WHERE ID  = :ID       ' ;

      Parameters.ParamByName('ID').Value  := aID;
      Open;

      if AdoQry.RecordCount <= 0 then
         Exit;
      AdoQry.First;
      if (AdoQry.FieldByName('RET_DTE').AsString = NULL)    or
         (Trim(AdoQry.FieldByName('RET_DTE').AsString) = '') then
      begin
         Result := False;
         exit;
      end;
      if Copy(Trim(AdoQry.FieldByName('RET_DTE').AsString), 1, 6) >= aDestMonth then
         Result := False;
   end;
end;

procedure TGA5670S.BitBtn6Click(Sender: TObject);
begin
   Close;
end;

procedure TGA5670S.BitBtn1Click(Sender: TObject);
var
  DCnt: Integer;
begin
   DCnt := GetCountOfMonth(FormatDateTime('YYYYMM', dtMonth.Date));
   if DCnt <= 0 then
      MessageDlg('삭제할 데이터가 없습니다.', mtInformation, [mbOK], 0)
   else
      if MessageDlg(Format('해당월(%s)에 %d 건의 데이터가 있습니다. ' + #13#10 +
                           '삭제하시겠습니까?', [FormatDateTime('YYYY-MM', dtMonth.Date),
                                                 DCnt]),
                 mtInformation, [mbYes, mbNo], 0) = mrYes then
      begin
         DeleteDataOfMonth(FormatDateTime('YYYYMM', dtMonth.Date));
         MessageDlg('저장된 데이터가 삭제되었습니다', mtInformation, [mbOK], 0);
      end;
end;

procedure TGA5670S.Button1Click(Sender: TObject);
const
  ID_NLEN = 6;

//  bSDay = 21;
//  cEDAy = 20;
// 2010.02.01 기준일변경
  bSDay = 16;
  cEDAy = 15;
var
  iRow, jCol, aDay, iSuccessed, iReq : Integer;
  aID, aName, tmpStr: String;
  tmpsDay: String;
  tmpDateTime: TDateTime;
  AllChange: Boolean;
  IsDestWorkingAtSat: Boolean;
begin
   if (Trim(AdvCGrid.Cells[0,1]) = '') or
      (Trim(sbFName.Panels.Items[0].Text) = '') then
   begin
      MessageDlg('저장할 데이터가 없습니다', mtInformation, [mbOK], 0);
      exit;
   end;
   Gauge1.MaxValue := AdvCGrid.RowCount-1;
   Gauge1.MinValue := 0;
   iSuccessed := 0;
   AllChange := False;
   iRow := 1;

   While(AdvCGrid.RowCount > iRow) do
   begin
      Gauge1.Progress := iRow;
      tmpStr := Trim(AdvCGrid.Cells[0, iRow]);
      aID    := ExtractStr(tmpStr, '[', ']');
      if Length(Trim(aID)) = ID_NLEN then
         aID := Copy(Trim(aID), 1, 4) + FormatFloat('000', StrToIntDef(Copy(Trim(aID), 5, 2), 0));

      aName  := ExtractStr(tmpStr, '', '(');
      if Trim(aID) = '' then
      begin
         Inc(iRow);
         Continue;
      end;

      if IsRetire(aID, FormatDateTime('YYYYMM', dtMonth.Date)) then
      begin
         Inc(iRow, 2);
         Continue;
      end;

      IsDestWorkingAtSat := ChkDestWorkingAtSat(aID);

      for jCol:=2 to AdvCGrid.ColCount-1 do
      begin
         tmpStr := Trim(AdvCGrid.Cells[jCol, 0]);
         if not TryStrToInt(ExtractStr(tmpStr, '', '일'), aDay) then
            Continue;

///// 추가 /////////////
         if CheckBox1.Checked then
         begin
            if (aDay < bSDay) then
               Continue
         end
         else begin
            if (aDay > cEDAy) then
               Continue
         end;

///////////////////////

         if (bSDay <= aDay) then
            tmpsDay := FormatDateTime('YYYY-MM-', IncMonth(dtMonth.Date,-1)) + FormatFloat('00', aDay)   // 일자
         else
            tmpsDay := FormatDateTime('YYYY-MM-', dtMonth.Date) + FormatFloat('00', aDay);   // 일자

         if not TryStrToDate(tmpsDay, tmpDateTime) then
         begin
            Inc(iRow, 2);
            Continue;
         end;

         tmpsDay := StringReplace(tmpsDay, '-', '', [rfReplaceAll]);

         try
             if IsExistGASPWRKTJ(aID, tmpsDay) <= 0 then
                InsertQry(AdoQry)
             else begin
                if not AllChange then
                   iReq := MessageDlg(Format('%s[%s] 사원의 %s에 초과근무 내역이 존재합니다. ', [aID, aName, tmpsDay])
                                            + #13#10 + '변경하시겠습니까', mtConfirmation, [mbYes, mbNo, mbYesToAll, mbNoToAll], 0);
                   if iReq = mrYesToAll then
                      AllChange := True
                   else if iReq = mrNo then
                      Continue
                   else if iReq = mrNoToAll then
                      exit;


                UpdateQry(AdoQry);
             end;

             AdoQry.Parameters.ParamByName('ID').Value     := aID;
             AdoQry.Parameters.ParamByName('DTE').Value    := tmpsDay;
             AdoQry.Parameters.ParamByName('OT_STM').Value := Trim(AdvCGrid.Cells[jCol, iRow]);     // 출근시간
             AdoQry.Parameters.ParamByName('OT_ETM').Value := Trim(AdvCGrid.Cells[jCol, iRow+1]);   // 퇴근시간
             AdoQry.Parameters.ParamByName('OT_AMT').Value := IntToStr(CalcWorkTime(tmpsDay, Trim(AdvCGrid.Cells[jCol, iRow]),
                                                                                             Trim(AdvCGrid.Cells[jCol, iRow+1]),
                                                                                             IsDestWorkingAtSat));
             AdoQry.Parameters.ParamByName('DESTMM').Value := FormatDateTime('YYYYMM', dtMonth.Date);

             AdoQry.ExecSQL;
         except
            on E: Exception do MessageDlg(E.Message, mtError, [mbOK], 0);
         end;
         Inc(iSuccessed);
      end;
      Inc(iRow, 2);
   end;
   Gauge1.Progress := Gauge1.MaxValue;

   if MessageDlg(FormatDateTime('YYYY-MM', dtMonth.Date)+
                 Format('월 초과근무사항이 %d 건 저장되었습니다. ' + #13#10 +
                 '해당월 초과근무 사항을 확인하시겠습니까? '
                 , [iSuccessed]), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      if GA5671S = nil then
         GA5671S := TGA5671S.Create(Application)
      else
         GA5671S.WindowState := wsNormal;

      GA5671S.SearchDataInMonth(dtMonth.Date);
      GA5671S.Show;

   end;

end;

end.



