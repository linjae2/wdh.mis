unit GEUTIL01;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   Grids,
   ExtCtrls,
   DB,
   ADODB,
   StdCtrls,
   Buttons,
   ComCtrls,
   DateUtils;

type
   TGEUTIL01F = class(TForm)
      Panel1: TPanel;
      sg: TStringGrid;
      Panel2: TPanel;
      Panel3: TPanel;
      BitBtn1: TBitBtn;
      BitBtn2: TBitBtn;
      Panel4: TPanel;
      SpeedButton1: TSpeedButton;
      SpeedButton2: TSpeedButton;
      SpeedButton3: TSpeedButton;
      SpeedButton4: TSpeedButton;
      SpeedButton5: TSpeedButton;
      SpeedButton6: TSpeedButton;
      SpeedButton7: TSpeedButton;
      SpeedButton8: TSpeedButton;
      SpeedButton9: TSpeedButton;
      SpeedButton10: TSpeedButton;
      DateTimePicker1: TDateTimePicker;
      SpeedButton11: TSpeedButton;
      cbx_include: TCheckBox;
      SpeedButton12: TSpeedButton;
      SpeedButton13: TSpeedButton;
      SpeedButton14: TSpeedButton;
      SpeedButton15: TSpeedButton;
      SpeedButton16: TSpeedButton;
      SpeedButton17: TSpeedButton;
      SpeedButton18: TSpeedButton;
      SpeedButton19: TSpeedButton;
      SpeedButton20: TSpeedButton;
      SpeedButton21: TSpeedButton;
      SpeedButton22: TSpeedButton;
      SpeedButton23: TSpeedButton;
      SpeedButton24: TSpeedButton;
      procedure FormCreate(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormDestroy(Sender: TObject);
      procedure sgDblClick(Sender: TObject);
      procedure sgKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SelectDate(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
      FFromObj, FToObj: TDateTimePicker;
   end;

var
   GEUTIL01F: TGEUTIL01F;

implementation
uses
   GECommon;

{$R *.dfm}

procedure TGEUTIL01F.FormCreate(Sender: TObject);
var
   col, row: integer;
begin
   try
      DateTimePicker1.DateTime := now;

      ClearStringGrid(sg, sg.RowCount);
      col := 0;
      row := 0;
      try

         sg.Cells[1, row] := '당 일';
         sg.Cells[2, row] := FormatDateTime('yyyy-MM-dd [ddd]  ∼ ', now);
         sg.Cells[3, row] := FormatDateTime('yyyy-MM-dd [ddd]', now);
         inc(row);

         sg.Cells[1, row] := '1  일';
         sg.Cells[2, row] := FormatDateTime('yyyy-MM-dd [ddd]  ∼ ', incDay(now, -1));
         sg.Cells[3, row] := FormatDateTime('yyyy-MM-dd [ddd]', now);
         inc(row);

         sg.Cells[1, row] := '1주일';
         sg.Cells[2, row] := FormatDateTime('yyyy-MM-dd [ddd]  ∼ ', incWeek(now, -1));
         sg.Cells[3, row] := FormatDateTime('yyyy-MM-dd [ddd]', now);
         inc(row);

         sg.Cells[1, row] := '2주일';
         sg.Cells[2, row] := FormatDateTime('yyyy-MM-dd [ddd]  ∼ ', incWeek(now, -2));
         sg.Cells[3, row] := FormatDateTime('yyyy-MM-dd [ddd]', now);
         inc(row);

         sg.Cells[1, row] := '3주일';
         sg.Cells[2, row] := FormatDateTime('yyyy-MM-dd [ddd]  ∼ ', incWeek(now, -3));
         sg.Cells[3, row] := FormatDateTime('yyyy-MM-dd [ddd]', now);
         inc(row);

         sg.Cells[1, row] := '1개월';
         sg.Cells[2, row] := FormatDateTime('yyyy-MM-dd [ddd]  ∼ ', incMonth(now, -1));
         sg.Cells[3, row] := FormatDateTime('yyyy-MM-dd [ddd]', now);
         inc(row);

         sg.Cells[1, row] := '2개월';
         sg.Cells[2, row] := FormatDateTime('yyyy-MM-dd [ddd]  ∼ ', incMonth(now, -2));
         sg.Cells[3, row] := FormatDateTime('yyyy-MM-dd [ddd]', now);
         inc(row);

         sg.Cells[1, row] := '1분기';
         sg.Cells[2, row] := FormatDateTime('yyyy-MM-dd [ddd]  ∼ ', incMonth(now, -3));
         sg.Cells[3, row] := FormatDateTime('yyyy-MM-dd [ddd]', now);
         inc(row);

         sg.Cells[1, row] := '반 기';
         sg.Cells[2, row] := FormatDateTime('yyyy-MM-dd [ddd]  ∼ ', incMonth(now, -6));
         sg.Cells[3, row] := FormatDateTime('yyyy-MM-dd [ddd]', now);
         inc(row);

         sg.Cells[1, row] := '1  년';
         sg.Cells[2, row] := FormatDateTime('yyyy-MM-dd [ddd]  ∼ ', incYear(now, -1));
         sg.Cells[3, row] := FormatDateTime('yyyy-MM-dd [ddd]', now);

         sg.RowCount := row;
      except
      end;
   finally

      self.Left := Mouse.CursorPos.X - self.Width + 50;
      self.Top := Mouse.CursorPos.Y - 15;

   end;
end;

procedure TGEUTIL01F.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGEUTIL01F.FormDestroy(Sender: TObject);
begin
   GEUTIL01F := nil;
end;

procedure TGEUTIL01F.sgDblClick(Sender: TObject);
var
   FromDate, ToDate: TDateTime;
begin

   FromDate := now;
   ToDate := now;

   if sg.Row >= 0 then
   begin
      tryStrToDateTime(Copy(sg.Cells[2, sg.Row], 1, 10), FromDate);
      tryStrToDateTime(Copy(sg.Cells[3, sg.Row], 1, 10), ToDate);

      FFromObj.DateTime := FromDate;
      FToObj.DateTime := ToDate;

      ModalResult := mrOk;
   end;

end;

procedure TGEUTIL01F.sgKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
      self.sgDblClick(self.sg);
end;

procedure TGEUTIL01F.SelectDate(Sender: TObject);
var
   FirstDay: TDateTime;
   incWeekValue, decWeekValue: integer;
   Year, Month, Day: word;
begin
   FirstDay := StartOfTheMonth(now);

   if cbx_include.Checked then
   begin
      FirstDay := StartOfTheMonth(now) - (7 - DayOfWeek(FirstDay));
      decWeekValue := 0;
   end
   else
   begin
      if TSpeedButton(Sender).Tag > 0 then
         decWeekValue := DayOfWeek(incWeek(FirstDay, TSpeedButton(Sender).Tag)) - 1
      else
         decWeekValue := DayOfWeek(FirstDay) - 6;
   end;

   case TSpeedButton(Sender).Tag of
      0..5:
         begin
            FFromObj.DateTime := incWeek(FirstDay, TSpeedButton(Sender).Tag) - decWeekValue;

            incWeekValue := 7 - DayOfWeek(FFromObj.DateTime);

            FToObj.DateTime := FFromObj.DateTime + incWeekValue;

            if cbx_include.Checked then
               if FToObj.DateTime - StartOfTheMonth(FToObj.DateTime) < 7 then
                  FFromObj.DateTime := FToObj.DateTime - 6
               else
                  FToObj.DateTime := FFromObj.DateTime + incWeekValue
            else
               if FToObj.DateTime > endOfTheMonth(FFromObj.DateTime) then
               FToObj.DateTime := endOfTheMonth(FFromObj.DateTime);

         end;
      6:
         begin
            FFromObj.DateTime := StartOfTheYear(now);
            FToObj.DateTime := incMonth(FFromObj.DateTime, 3) - 1;
         end;
      7:
         begin
            FFromObj.DateTime := incMonth(StartOfTheYear(now), 3);
            FToObj.DateTime := incMonth(FFromObj.DateTime, 3) - 1;
         end;
      8:
         begin
            FFromObj.DateTime := incMonth(StartOfTheYear(now), 6);
            FToObj.DateTime := incMonth(FFromObj.DateTime, 3) - 1;
         end;
      9:
         begin
            FFromObj.DateTime := incMonth(StartOfTheYear(now), 9);
            FToObj.DateTime := incMonth(FFromObj.DateTime, 3) - 1;
         end;
      10:
         begin
            FFromObj.DateTime := StartOfTheYear(now);
            FToObj.DateTime := incMonth(FFromObj.DateTime, 6) - 1;
         end;
      11:
         begin
            FFromObj.DateTime := incMonth(StartOfTheYear(now), 6);
            FToObj.DateTime := EndOfTheYear(now);
         end;
      12..23:
         begin
            DecodeDate(now, year, month, day);
            month := TSpeedButton(Sender).Tag - 11;
            day := DaysInAMonth(Year, month);
            FToObj.DateTime := EncodeDate(year, month, day);
            FFromObj.DateTime := StartOfTheMonth(FToObj.DateTime);
         end;
   end;

   self.ModalResult := mrOk;
end;

end.






