unit GA5674T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, AdvCombo, ColCombo, ComCtrls, ExtCtrls,
  Grids, BaseGrid, AdvGrid, AdvCGrid, DB, ADODB;

type
  TGA5674S = class(TForm)
    Panel2: TPanel;
    AdvColumnGrid1: TAdvColumnGrid;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    dtFDate: TDateTimePicker;
    dtTDate: TDateTimePicker;
    cb_deptcd: TColumnComboBox;
    bbt_find: TBitBtn;
    bbt_close: TBitBtn;
    BitBtn1: TBitBtn;
    AdoQry: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    procedure InitControl;
    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure InitCombo(aCombo: TColumnComboBox);

    function  GetComboCD(aCombo: TColumnComboBox): String;

    procedure SetQry(aQry: TAdoQuery);
    procedure DispGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
  public
    { Public declarations }
  end;

var
  GA5674S: TGA5674S;

implementation

uses GADMCOT, mUtils, Math;

{$R *.dfm}

procedure TGA5674S.InitCombo(aCombo: TColumnComboBox);
var
  i: Integer;
begin
   aCombo.ItemIndex := -1;

   aCombo.ComboItems.Clear;

   with aCombo.ComboItems.Add do
   begin
      Strings.Add('- 전체 -');
      Strings.Add('00');
   end;

   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT DEPT_CD, DEPT_NM           '
                + '   FROM CCDEPART                   '
                + '  WHERE GA_YN IS NOT NULL          '
                + '  ORDER BY CONVERT(INT,GA_YN),SEQ1 ';
      Open;

      if RecordCount < 1 then exit;

      First;
      for i:=0 to RecordCount-1 do
      begin
         with aCombo.ComboItems.Add do
         begin
            Strings.Add(FieldByName('DEPT_NM').AsString);
            Strings.Add(FieldByName('DEPT_CD').AsString);
         end;
         Next;
      end;
   end;
   aCombo.ItemIndex := 0;
end;

procedure TGA5674S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row := 1;
   aGrid.RowCount := 2;
end;

procedure TGA5674S.InitControl;
begin
   InitGrid(AdvColumnGrid1);

   InitCombo(cb_deptcd);
   dtFDate.Date := StrToDate(Get_SYS_DATE);
   dtTDate.Date := StrToDate(Get_SYS_DATE);
end;

function  TGA5674S.GetComboCD(aCombo: TColumnComboBox): String;
begin
   Result := '';
   if aCombo.ItemIndex < 1 then exit;
   Result := Trim(aCombo.ColumnItems[aCombo.ItemIndex, 1]);
end;

procedure TGA5674S.SetQry(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('   SELECT a.ID,                                                             ');
      Sql.Add('          b.NM,                                                             ');
      Sql.Add('          d.DEPT_NM,                                                        ');
      Sql.Add('          SUM(CASE WHEN (RTRIM(c.holiday) IS NOT NULL)                OR    ');
      Sql.Add('                        (datepart(weekday, CONVERT(DATE, a.DTE)) = 1) OR    ');
      Sql.Add('                        (datepart(weekday, CONVERT(DATE, a.DTE)) = 7)       ');
      Sql.Add('                   THEN CONVERT(NUMERIC(4),OT_AMT)                          ');
      Sql.Add('                   ELSE 0 END)  OT_AMT_HO_T,                                ');
      Sql.Add('          SUM(CASE WHEN (RTRIM(c.holiday) IS NOT NULL)                OR    ');
      Sql.Add('                        (datepart(weekday, CONVERT(DATE, a.DTE)) = 1) OR    ');
      Sql.Add('                        (datepart(weekday, CONVERT(DATE, a.DTE)) = 7)       ');
      Sql.Add('                   THEN 0                                                   ');
      Sql.Add('                   ELSE CONVERT(NUMERIC(4),OT_AMT) END)  OT_AMT_WK_T,       ');
      Sql.Add('          SUM(CASE WHEN ((RTRIM(c.holiday) IS NOT NULL)                 OR  ');
      Sql.Add('                         (datepart(weekday, CONVERT(DATE, a.DTE)) = 1)  OR  ');
      Sql.Add('                         (datepart(weekday, CONVERT(DATE, a.DTE)) = 7)) AND ');
      Sql.Add('                         (CONVERT(NUMERIC(4),OT_AMT) > 0)                   ');
      Sql.Add('                   THEN 1                                                   ');
      Sql.Add('                   ELSE 0 END) OT_AMT_HO_D,                                 ');
      Sql.Add('          SUM(CASE WHEN (RTRIM(c.holiday) IS NOT NULL)                OR    ');
      Sql.Add('                        (datepart(weekday, CONVERT(DATE, a.DTE)) = 1) OR    ');
      Sql.Add('                        (datepart(weekday, CONVERT(DATE, a.DTE)) = 7)       ');
      Sql.Add('                   THEN 0                                                   ');
      Sql.Add('                   ELSE (CASE WHEN CONVERT(NUMERIC(4),OT_AMT) > 0           ');
      Sql.Add('                         THEN 1                                             ');
      Sql.Add('                         ELSE 0 END) END) OT_AMT_WK_D                       ');
      Sql.Add('     FROM GASPWRKTJ a,                                                      ');
      Sql.Add('          GAINSAMT  b,                                                      ');
      Sql.Add('          jocs..coholymt c,                                              ');
      Sql.Add('          CCDEPART d                                                        ');
      Sql.Add('    WHERE a.ID = b.ID                                                       ');
      Sql.Add('      AND a.DTE  *= CONVERT(VARCHAR(8), c.holiday, 112)                     ');
      Sql.Add('      AND b.COST_UNT_CD = d.DEPT_CD                                         ');
      Sql.Add('      AND b.COST_UNT_CD = ISNULL(RTRIM(:DEPT_CD), b.COST_UNT_CD)            ');
      Sql.Add('      AND a.DTE BETWEEN :SDTE AND :EDTE                                     ');
      Sql.Add(' GROUP BY a.ID, b.NM, d.DEPT_NM                                             ');

      Parameters.ParamByName('SDTE').Value    :=  DateToStr2(dtFDate.Date);
      Parameters.ParamByName('EDTE').Value    :=  DateToStr2(dtTDate.Date);
      Parameters.ParamByName('DEPT_CD').Value :=  GetComboCD(cb_deptcd);

      Open;
   end;
end;

procedure TGA5674S.DispGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then
   begin
      MessageDlg('조회하신 날짜에 초과 및 휴일근무 내역이 없습니다.', mtInformation, [mbOk], 0);
      exit;
   end;

   with aQry do
   begin
      aGrid.RowCount := aQry.RecordCount + 1;
      First;
      for i:=0 to RecordCount-1 do
      begin
         aGrid.Cells[0, i+1] := Trim(FieldByName('ID').AsString);       // 개인번호
         aGrid.Cells[1, i+1] := Trim(FieldByName('NM').AsString);       // 이름
         aGrid.Cells[2, i+1] := Trim(FieldByName('DEPT_NM').AsString);  // 부서
         aGrid.Cells[3, i+1] := IntToStr(FieldByName('OT_AMT_WK_D').AsInteger);   // 초과근무일수
         aGrid.Cells[4, i+1] := IntToStr(FieldByName('OT_AMT_HO_D').AsInteger);   // 휴일근무일수
         aGrid.Cells[5, i+1] := IntToStr(FieldByName('OT_AMT_WK_T').AsInteger);   // 초과근무시간
         aGrid.Cells[6, i+1] := IntToStr(FieldByName('OT_AMT_HO_T').AsInteger);   // 휴일근무시간
         Next;
      end;
   end;
end;

procedure TGA5674S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA5674S := nil;
   Action := caFree;
end;

procedure TGA5674S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGA5674S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA5674S.bbt_findClick(Sender: TObject);
begin
   InitGrid(AdvColumnGrid1);
   SetQry(AdoQry);
   DispGrid(AdoQry, AdvColumnGrid1);
end;

procedure TGA5674S.BitBtn1Click(Sender: TObject);
begin
   if (AdvColumnGrid1.RowCount = 2 ) and (Trim(AdvColumnGrid1.Cells[0,1]) = '') then
   begin
      MessageDlg('변환할 데이터가 없습니다.', mtWarning, [mbOK], 0);
      exit;
   end;

   GridToExcel1(AdvColumnGrid1);
end;

end.
