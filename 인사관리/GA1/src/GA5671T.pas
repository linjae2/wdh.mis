// 프로그램명 : 월별 초과근무 현황(GA5671S)
unit GA5671T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ComCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid,
  ExtCtrls, DB, ADODB;

type
  TGA5671S = class(TForm)
    Panel3: TPanel;
    AdvCGrid: TAdvColumnGrid;
    sbFName: TStatusBar;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label1: TLabel;
    dtMonth: TDateTimePicker;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    Panel4: TPanel;
    Label3: TLabel;
    AdoQry: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure AdvCGridDblClick(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
  private
    { Private declarations }
    procedure InitControl;
    procedure InitGrid(aGrid: TAdvColumnGrid; aMonth: TDateTime);
    function  IsDayOfHoliday(aDate: TDate): Boolean;
    function  SearchData(aDate: TDate; aQry: TADOQuery): Integer;
    procedure FillData(aQry: TADOQuery; aGrid: TAdvcolumnGrid);
    function  GetColNo(aDay: Integer): Integer;
  public
    { Public declarations }
    procedure SearchDataInMonth(aDate: TDate=0);
  end;

var
  GA5671S: TGA5671S;

implementation

uses GADMCOT, mUtils, DateUtils, Math, GA5672T;

{$R *.dfm}

procedure TGA5671S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA5671S := nil;
   Action  := caFree;
end;

procedure TGA5671S.InitControl;
begin
   dtMonth.Date := StrToDate(Get_SYS_DATE);
   BitBtn5Click(nil);
end;

procedure TGA5671S.FormShow(Sender: TObject);
begin
   InitControl;
end;

function TGA5671S.IsDayOfHoliday(aDate: TDate): Boolean;
begin
   Result := False;
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := 'SELECT * FROM jocs..coholymt WHERE holiday = :holiday';
      Parameters.ParamByName('holiday').Value := FormatDateTime('YYYY-MM-DD', aDate);
      Open;

      if RecordCount >= 1 then Result := True;
   end;
end;


procedure TGA5671S.InitGrid(aGrid: TAdvColumnGrid; aMonth: TDateTime);
const
//  bSDay = 21;
//  cEDAy = 20;

// 2010.02.10 기준일 변경
  bSDay = 16;
  cEDAy = 15;
var
  ARow, aDay, TheDay: Integer;
  atmpDate: String;
  bMonth, bDayofMonth, TheMonth: TDateTime;
begin
   aGrid.Clear;
   bMonth      := IncMonth(aMonth, -1);   // 전달
   bDayofMonth := EndOfTheMonth(bMonth);  // 전달의 마지막날
   aDay := (DayOf(bDayofMonth) - cEDay) + cEDay;
   aGrid.ColCount := aDay + 2;

   aGrid.Cells[0, 0] := '사번';
   aGrid.Cells[1, 0] := '이름';

   aGrid.ReadOnly[0, 0]   := True;
   aGrid.ReadOnly[1, 0]   := True;

   aGrid.FontColors[0, 0] := clBlack;
   aGrid.FontColors[1, 0] := clBlack;
   aGrid.FontStyles[0, 0] := [fsBold];
   aGrid.FontStyles[1, 0] := [fsBold];

   for ARow := 2 to aDay+1 do
   begin
      aGrid.FontStyles[ARow, 0] := [fsBold];

      // 전달 16일 부터 적용달 15일까지

      if (DayOf(bDayofMonth) - cEDay) >= ARow-1 then
      begin
      // 전 달
         TheDay   := bSDay + ARow - 2;
         TheMonth := bMonth;
      end
      else begin
         TheDay := (ARow-1) - (DayOf(bDayofMonth) - cEDay);
         TheMonth := aMonth;
      end;


      aGrid.Cells[ARow, 0] := FormatFloat('00', TheDay);
      atmpDate := FormatDateTime('YYYY-MM-', TheMonth) + FormatFloat('00', TheDay);


      aGrid.ReadOnly[ARow, 0] := True;
      aGrid.ReadOnly[ARow, 0] := True;
      aGrid.ColWidths[ARow] := 40;

      if DayOfWeek(StrToDate(atmpDate)) = 7 then
         aGrid.FontColors[ARow, 0] := clBlue
      else if (DayOfWeek(StrToDate(atmpDate)) = 1) or IsDayOfHoliday(StrToDate(atmpDate)) then
         aGrid.FontColors[ARow, 0] := clRed
      else
         aGrid.FontColors[ARow, 0] := clBlack;
   end;
   aGrid.Flat := False;
end;

function TGA5671S.SearchData(aDate: TDate; aQry: TADOQuery): Integer;
begin
   Result := -1;
   with aQry do
   begin
      Close;
      SQL.Clear;

      SQL.Text := ' SELECT a.ID,                             ' + #13#10
                + '        b.NM,                             ' + #13#10
                + '        substring(a.DTE, 7, 2) DTE,       ' + #13#10
//                + '        a.DTE,                            ' + #13#10
                + '        a.OT_AMT                          ' + #13#10
                + '   FROM GASPWRKTJ a, GAINSAMT b           ' + #13#10
                + '  WHERE a.ID = b.ID                       ' + #13#10
                + '    AND a.DESTMM = :DTE                   ' + #13#10
                + 'ORDER BY a.ID, CASE WHEN SUBSTRING(a.DTE,7,2) > ''15'' THEN ''1'' ELSE ''2'' END, a.DTE' ;


      Parameters.ParamByName('DTE').Value := FormatDateTime('YYYYMM', aDate);
      Open;

      Result := RecordCount;
      if RecordCount > 0 then First;
   end;
end;

procedure TGA5671S.FillData(aQry: TADOQuery; aGrid: TAdvcolumnGrid);
var
  i:       Integer;
  ARow,
  ACol:    Integer;
  aDay:    Integer;
  compID:  String;
  IsFirst: Boolean;
begin
   if aQry.RecordCount < 1 then exit;

   IsFirst := True;
   aGrid.RowCount := 2;
   ARow   := 0;
   compID := '';
   aQry.First;
   for i:=0 to aQry.RecordCount-1 do
   begin
      if AnsiCompareText(compID, Trim(aQry.FieldByName('ID').AsString)) <> 0 then
      begin
         if not IsFirst then
            aGrid.RowCount := aGrid.RowCount + 1
         else
            IsFirst := False;

         Inc(ARow);

         aGrid.Cells[0, ARow]  := Trim(aQry.FieldByName('ID').AsString);
         aGrid.Cells[1, ARow]  := Trim(aQry.FieldByName('NM').AsString);
         compID := Trim(aQry.FieldByName('ID').AsString);
      end;
      if not TryStrToInt(Trim(aQry.FieldByName('DTE').AsString), aDay) then
         Continue;

//      aGrid.Cells[aDay+1, ARow] := Trim(aQry.FieldByName('OT_AMT').AsString);
      ACol := GetColNo(aDay);
      if aDay = -1 then
      begin
         ShowMessage('zzz');
         Continue;
      end;
      aGrid.Cells[ACol, ARow] := Trim(aQry.FieldByName('OT_AMT').AsString);
      aQry.Next;
   end;

end;

function  TGA5671S.GetColNo(aDay: Integer): Integer;
var
  i: Integer;
begin
   Result := -1;

   for i:= 2 to AdvCGrid.ColCount do
   begin
      if StrToIntDef(Trim(AdvCGrid.Cells[i, 0]),-1) = aDay then
      begin
         Result := i;
         exit;
      end;
   end;
end;

procedure TGA5671S.SearchDataInMonth(aDate: TDate=0);
begin
   try
      Screen.Cursor := crHourGlass;
      if aDate <> 0 then
         dtMonth.Date := aDate;
      InitGrid(AdvCGrid, dtMonth.Date);
      if SearchData(dtMonth.Date, AdoQry) > 0 then
         FillData(AdoQry, AdvCGrid);

      AdvCGrid.Row := 1;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5671S.BitBtn5Click(Sender: TObject);
begin
   SearchDataInMonth;
end;

procedure TGA5671S.AdvCGridDblClick(Sender: TObject);
begin
   if Trim(AdvCGrid.Cells[0, AdvCGrid.Row]) = '' then exit;

   if GA5672S = nil then
      GA5672S := TGA5672S.Create(Application)
   else
      GA5672S.WindowState := wsNormal;

   GA5672S.SearchDataInMonth(dtMonth.Date, Trim(AdvCGrid.Cells[0, AdvCGrid.Row]));
   GA5672S.Show;

end;
procedure TGA5671S.BitBtn6Click(Sender: TObject);
begin
   Close;
end;

end.;


