unit GB3920T;

interface

uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, ExtCtrls, ComCtrls, StdCtrls, Buttons, Grids, BaseGrid, AdvGrid,
   SERPCOMM, DB, ADODB, ComObj, Gauges, DBTables, CheckLst, Spin, AdvObj;

type
   TGB3920S = class(TForm)
      StatusBar1: TStatusBar;
      Panel1: TPanel;
      Panel2: TPanel;
      bbt_close: TBitBtn;
      bbt_save: TBitBtn;
      bbt_clear: TBitBtn;
      BitBtn1: TBitBtn;
      AdvStringGrid1: TAdvStringGrid;
      ADOQuery1: TADOQuery;
      OpenDialog1: TOpenDialog;
      Gauge1: TGauge;
      ADOTable1: TADOTable;
      Memo1: TMemo;
      Label1: TLabel;
      sped_Year: TSpinEdit;
      sped_Mon: TSpinEdit;
      BitBtn2: TBitBtn;
      procedure bbt_closeClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure bbt_clearClick(Sender: TObject);
      procedure AdvStringGrid1GetAlignment(Sender: TObject; ARow,
         ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
      procedure BitBtn1Click(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure BitBtn2Click(Sender: TObject);
   private
      { Private declarations }
      procedure ClearStringGride;
      procedure StringGrid_Title_Setting;
      procedure bbtInsertData;
   public
      { Public declarations }
   end;

var
   GB3920S: TGB3920S;

implementation

uses mutils, GBDMT;

{$R *.dfm}

procedure TGB3920S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGB3920S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB3920S := nil;
   Action := caFree;
end;

procedure TGB3920S.ClearStringGride;
var
   i, j: Integer;
begin

   for i := 0 to AdvStringGrid1.ColCount - 1 do
   begin
      for j := 0 to AdvStringGrid1.RowCount - 1 do
      begin
         AdvStringGrid1.Cells[i, j] := '';
      end;
   end;
end;

procedure TGB3920S.StringGrid_Title_Setting;
var
   i: Integer;
begin

   ClearStringGride;
   AdvStringGrid1.FixedRows := 1;
   AdvStringGrid1.ColCount := 14;
   AdvStringGrid1.RowCount := 5;
   AdvStringGrid1.Cells[1, 0] := '적 용 월';
   AdvStringGrid1.Cells[2, 0] := '개인번호';
   AdvStringGrid1.Cells[3, 0] := '진료수당';
   AdvStringGrid1.Cells[4, 0] := '감정수당';
   AdvStringGrid1.Cells[5, 0] := '학비보조';
   AdvStringGrid1.Cells[6, 0] := '선택진료';
   AdvStringGrid1.Cells[7, 0] := '선택진료연구보조';
   AdvStringGrid1.Cells[8, 0] := '성과급';
   AdvStringGrid1.Cells[9, 0] := '차액보전금';
   AdvStringGrid1.Cells[10, 0] := '봉급조정수당';
   AdvStringGrid1.Cells[11, 0] := '기타지급1';
   AdvStringGrid1.Cells[12, 0] := '진료관련연구비';
   AdvStringGrid1.Cells[13, 0] := '기타공제1';
   for i := 0 to AdvStringGrid1.ColCount - 1 do
   begin
      AutoSizeGridColumnSync(AdvStringGrid1, i);
   end;
   AdvStringGrid1.ColWidths[0] := 15;
end;

procedure TGB3920S.FormShow(Sender: TObject);
begin
   GBDMS.CDSet_Sysdate.Active := True;
   sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString);
   sped_Mon.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString);
   GBDMS.CDSet_Sysdate.Active := False;
   ClearStringGride;
   //StringGrid_Title_Setting;
end;

procedure TGB3920S.bbt_clearClick(Sender: TObject);
begin
   ClearStringGride;
   StringGrid_Title_Setting;
   exit;
   if OpenDialog1.Execute then
   begin
      AdvStringGrid1.LoadFromCSV(OpenDialog1.FileName);
   end;

end;

procedure TGB3920S.AdvStringGrid1GetAlignment(Sender: TObject; ARow,
   ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
   if ARow = 0 then
      HAlign := taCenter;
end;

procedure TGB3920S.BitBtn1Click(Sender: TObject);
var
   i: integer;
begin
   ClearStringGride;
   AdvStringGrid1.ColCount := 15;
   if OpenDialog1.Execute then
   begin
      if Pos('.XLS', UpperCase(OpenDialog1.FileName)) > 0 then
         AdvStringGrid1.LoadFromXLS(OpenDialog1.FileName)
      else if Pos('.CSV', UpperCase(OpenDialog1.FileName)) > 0 then
         AdvStringGrid1.LoadFromCSV(OpenDialog1.FileName);
   end;
   for i := 0 to AdvStringGrid1.ColCount - 1 do
   begin
      AutoSizeGridColumnSync(AdvStringGrid1, i);

      if i > 11 then
         AdvStringGrid1.ColWidths[i] := 0;
   end;
end;

//Panel1.Height := 70;
//Panel1.Height := 45;

procedure TGB3920S.bbt_saveClick(Sender: TObject);
var
   i, aCol, aRow, j, aIndex: integer;
   s_TableName, FileToFind, sFileName, index_String, Lockup_string, s_YM, gJobtype: string;
   Chekc_Bool: Boolean;
begin
   aIndex := 0;
   s_TableName := '';
   s_YM := YmToYmm(sped_Year.Text, sped_Mon.Text);

   try
      ADOQuery1.Close;
      ADOQuery1.SQL.Clear;
      ADOQuery1.SQL.Add(' DELETE  FROM GBTEACH_PAY ');
      ADOQuery1.SQL.Add(' WHERE PROC_DT = ' + '''' + Trim(s_YM) + ''' ');
      //ADOQuery1.SQL.Add( '   AND PROC_DT = ' + '''' + Trim(gJobtype) + ''' ');
      ADOQuery1.ExecSQL;

      bbtInsertData;
      (*
               for aRow := 1 to  AdvStringGrid1.RowCount - 1 do
               begin
                    AdvStringGrid1.Row    := aRow;
                    AdvStringGrid1.TopRow := aRow;
                    Try
                       bbtInsertData;
                    Except
                         on E: Exception  do
                         begin
                              //Break;
                         end;
                    end;
                    Gauge1.Progress := aRow;
               end;
               Gauge1.Progress := 0;
               Gauge1.Repaint;
      *)
   except
      on E: Exception do
      begin
         //Table1.Close;
         //Exit;
      end;
   end;
   Showmessage('완료...');
end;

procedure TGB3920S.bbtInsertData;
var
   liInx, nliInx: Integer;
   aCol: Integer;
   sFieldName, sFieldType, sValue, sComma, s_YM: string;
begin
   s_YM := YmToYmm(sped_Year.Text, sped_Mon.Text);
   Gauge1.MinValue := 0;
   Gauge1.MaxValue := AdvStringGrid1.RowCount - 1;
   AdvStringGrid1.ColCount := 12;

   for nliInx := 1 to AdvStringGrid1.RowCount - 1 do
   begin
      ADOQuery1.SQL.Clear;
      ADOQuery1.SQL.Add(' INSERT INTO  GBTEACH_PAY');
      ADOQuery1.SQL.Add(' ( LND_DT,PROC_DT,               ');
      for liInx := 0 to AdvStringGrid1.ColCount - 1 do
      begin
         if Trim(AdvStringGrid1.Cells[liInx, 0]) <> '' then
         begin
            sFieldName := Trim(AdvStringGrid1.Cells[liInx, 0]);
            ADOQuery1.SQL.Add(sFieldName + ',');
         end;
      end;
      ADOQuery1.SQL.Add('EDIT_DT,EDIT_ID)');
      ADOQuery1.SQL.Add(' VALUES (                      ');

      ADOQuery1.SQL.Add('CONVERT(CHAR(8),GETDATE(),112), ');
      ADOQuery1.SQL.Add(' ' + '''' + Trim(s_YM) + ''', ');
      for liInx := 0 to AdvStringGrid1.ColCount - 1 do
      begin

         sFieldName := Trim(AdvStringGrid1.Cells[liInx, nliInx]);
         if sFieldName <> '' then
         begin
            if liInx <= 0 then
            begin
               ADOQuery1.SQL.Add(' ' + '''' + Trim(sFieldName) + ''' ,')
            end
            else
            begin
               if Trim(AdvStringGrid1.Cells[liInx, 0]) <> '' then
                  ADOQuery1.SQL.Add(sFieldName + ',')
               else
                  ADOQuery1.SQL.Add(' 0 ,');
            end;
         end
         else
         begin
            ADOQuery1.SQL.Add(' 0 ,');
         end;
      end;
      ADOQuery1.SQL.Add(' CONVERT(CHAR(8),GETDATE(),112),' + '''' + Trim(s_UserID) + ''' )');
      Memo1.Lines.Text := ADOQuery1.SQL.Text;
      ADOQuery1.ExecSQL;

      Gauge1.Progress := nliInx;
   end;
end;

procedure TGB3920S.BitBtn2Click(Sender: TObject);
var
   nCol, nRow: Integer;
   gJobtype, s_YM: string;
begin
   StringGrid_Title_Setting;
   s_YM := YmToYmm(sped_Year.Text, sped_Mon.Text);

   with ADOQuery1 do
   begin
      Sql.Clear;
      Sql.Add('SELECT PROC_DT,ID,PAY_01,PAY_02,PAY_03,PAY_04,PAY_05,PAY_06,PAY_07,PAY_08,PAY_09,PAY_10,PAY_G01 FROM GBTEACH_PAY ');
      SQL.Add(' WHERE PROC_DT = ' + '''' + Trim(s_YM) + ''' ');
      //SQL.Add( '   AND JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + ''' ');
      Open;
      First;
      nRow := 1;
      while not Eof do
      begin
         for nCol := 1 to AdvStringGrid1.ColCount - 1 do
         begin
            AdvStringGrid1.Cells[nCol, nRow] := Fields[nCol - 1].AsString;
         end;
         INC(nRow);
         AdvStringGrid1.RowCount := nRow;
         Next;
      end;
   end;

   for nCol := 0 to AdvStringGrid1.ColCount - 1 do
   begin
      AutoSizeGridColumnSync(AdvStringGrid1, nCol);
   end;

end;

end.

