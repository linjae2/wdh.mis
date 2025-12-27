unit GA9870T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, AdvPageControl, ComCtrls, StdCtrls, Buttons, ExtCtrls, Grids,
  BaseGrid, AdvGrid, AdvCGrid, AdvCombo, ColCombo, DB, ADODB;

type
  TGA9870S = class(TForm)
    Panel1: TPanel;
    AdvPageControl1: TAdvPageControl;
    AdvTabSheet1: TAdvTabSheet;
    AdvTabSheet2: TAdvTabSheet;
    bbt_close: TBitBtn;
    AdvColumnGrid1: TAdvColumnGrid;
    AdvColumnGrid2: TAdvColumnGrid;
    bbt_find: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    dtFDate: TDateTimePicker;
    dtTDate: TDateTimePicker;
    Label3: TLabel;
    cb_deptcd: TColumnComboBox;
    Label4: TLabel;
    AdoQry: TADOQuery;
    Button1: TButton;
    SaveDialog1: TSaveDialog;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure AdvPageControl1Change(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
    procedure InitControl;
    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure InitCombo(aCombo: TColumnComboBox);

    procedure SetQryIn(aQry: TAdoQuery);
    procedure SetQryRet(aQry: TAdoQuery);

    procedure DispInGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
    procedure DispRetGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

    procedure SearchType(iType: Integer);

    function  GetComboCD(aCombo: TColumnComboBox): String;

  public
    { Public declarations }
  end;

var
  GA9870S: TGA9870S;

implementation

uses GADMCOT, mUtils, DateUtils;

{$R *.dfm}

procedure TGA9870S.InitControl;
begin
   InitGrid(AdvColumnGrid1);
   InitGrid(AdvColumnGrid2);

   InitCombo(cb_deptcd);

   dtFDate.Date := StrToDate(Get_SYS_DATE);
   dtTDate.Date := StrToDate(Get_SYS_DATE);

   AdvPageControl1.ActivePageIndex := 0;
end;

procedure TGA9870S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row := 1;
   aGrid.RowCount := 2;
end;

procedure TGA9870S.InitCombo(aCombo: TColumnComboBox);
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

procedure TGA9870S.SetQryIn(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add( 'SELECT a.ID,                                                  ');
      SQL.Add( '       a.NM,                                                  ');
      SQL.Add( '       SUBSTRING(a.SSN,1,6)||''-''||SUBSTRING(a.SSN,7,7) SSN, ');
      SQL.Add( '       a.IN_DTE,                                              ');
      SQL.Add( '       d.DEPT_NM,                                             ');
      SQL.Add( '       b.CODNAME  POSRKNM,                                    ');
      SQL.Add( '       c.CODNAME  JOBTYPENM                                   ');
      SQL.Add( '  FROM GAINSAMT a,                                            ');
      SQL.Add( '       CCCODEST b,                                            ');
      SQL.Add( '       CCCODEST c,                                            ');
      SQL.Add( '       CCDEPART d                                             ');
      SQL.Add( ' WHERE b.CODEGUBN = ''005''                                   ');
      SQL.Add( '   AND c.CODEGUBN = ''007''                                   ');
      SQL.Add( '   AND a.JOBTYPE_CD = b.CCD                                   ');
      SQL.Add( '   AND a.POSRK_CD   = c.CCD                                   ');
      SQL.Add( '   AND a.DEPT_CD    = d.DEPT_CD                               ');

      if cb_deptcd.ItemIndex > 0 then
      begin
         SQL.Add( '   AND a.DEPT_CD = :DEPTCD                            ');
         Parameters.ParamByName('DEPTCD').Value := GetComboCD(cb_deptcd);
      end;
      SQL.Add( '   AND a.IN_DTE BETWEEN :FDATE AND :TDATE                 ' );
      SQL.Add( ' ORDER BY a.IN_DTE, a.ID                                  ' );

      Parameters.ParamByName('FDATE').Value := DateToStr2(dtFDate.Date);
      Parameters.ParamByName('TDATE').Value := DateToStr2(dtTDate.Date);
      Open;

   end;
end;

procedure TGA9870S.SetQryRet(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add( 'SELECT a.ID,                                                                                                  ');
      SQL.Add( '       a.NM,                                                                                                  ');
      SQL.Add( '       SUBSTRING(a.SSN,1,6)||''-''||SUBSTRING(a.SSN,7,7)    SSN,                                              ');
      SQL.Add( '       a.IN_DTE,                                                                                              ');
      SQL.Add( '       a.RET_DTE,                                                                                             ');
      SQL.Add( '       CASE WHEN SUBSTRING(a.RET_DTE,5,2) >= SUBSTRING(a.IN_DTE,5,2)                                          ');
      SQL.Add( '            THEN CONVERT(INT,SUBSTRING(a.RET_DTE,1,4)) - CONVERT(INT,SUBSTRING(a.IN_DTE,1,4))                 ');
      SQL.Add( '            ELSE CONVERT(INT,SUBSTRING(a.RET_DTE,1,4)) - CONVERT(INT,SUBSTRING(a.IN_DTE,1,4))-1 END YCNT,     ');
      SQL.Add( '       CASE WHEN SUBSTRING(a.RET_DTE,5,2) >= SUBSTRING(a.IN_DTE,5,2)                                          ');
      SQL.Add( '            THEN CONVERT(INT,SUBSTRING(a.RET_DTE,5,2)) - CONVERT(INT,SUBSTRING(a.IN_DTE,5,2))                 ');
      SQL.Add( '            ELSE CONVERT(INT,SUBSTRING(a.RET_DTE,5,2)) +( 12- CONVERT(INT,SUBSTRING(a.IN_DTE,5,2))) END MCNT, ');
      SQL.Add( '       d.DEPT_NM,                                                                                             ');
      SQL.Add( '       b.CODNAME  POSRKNM,                                                                                    ');
      SQL.Add( '       c.CODNAME  JOBTYPENM                                                                                   ');
      SQL.Add( '  FROM GAINSAMT a,                                                                                            ');
      SQL.Add( '       CCCODEST b,                                                                                            ');
      SQL.Add( '       CCCODEST c,                                                                                            ');
      SQL.Add( '       CCDEPART d                                                                                             ');
      SQL.Add( ' WHERE b.CODEGUBN = ''005''                                                                                   ');
      SQL.Add( '   AND c.CODEGUBN = ''007''                                                                                   ');
      SQL.Add( '   AND a.JOBTYPE_CD = b.CCD                                                                                   ');
      SQL.Add( '   AND a.POSRK_CD   = c.CCD                                                                                   ');
      SQL.Add( '   AND a.DEPT_CD    = d.DEPT_CD                                                                               ');

      if cb_deptcd.ItemIndex > 0 then
      begin
         SQL.Add( '   AND a.DEPT_CD = :DEPTCD                             ');
         Parameters.ParamByName('DEPTCD').Value := GetComboCD(cb_deptcd);
      end;
      SQL.Add( '   AND RTRIM(a.RET_DTE) IS NOT NULL                       ' );
      SQL.Add( '   AND a.RET_DTE BETWEEN :FDATE AND :TDATE                ' );
      SQL.Add( ' ORDER BY a.RET_DTE, a.IN_DTE, a.ID                       ' );

      Parameters.ParamByName('FDATE').Value := DateToStr2(dtFDate.Date);
      Parameters.ParamByName('TDATE').Value := DateToStr2(dtTDate.Date);
      Open;
   end;
end;

function DateToStrF(aDte: String): String;
begin
   Result := '';

   if Trim(aDte) = '' then exit;
   Result := Copy(aDte, 1,4) + '-' + Copy(aDte,5,2) + '-' +Copy(aDte,7,2);
end;

procedure TGA9870S.DispInGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then
   begin
      MessageDlg('해당조건으로 조회된 데이터가 없습니다.', mtInformation, [mbOK], 0);
      exit;
   end;

   aGrid.RowCount := aQry.RecordCount + 1;

   aQry.First;
   for i:=0 to aQry.RecordCount-1 do
   begin
      aGrid.Cells[0, i+1] := Trim(aQry.FieldByName('ID').AsString);
      aGrid.Cells[1, i+1] := Trim(aQry.FieldByName('NM').AsString);
      aGrid.Cells[2, i+1] := Trim(aQry.FieldByName('SSN').AsString);
      aGrid.Cells[3, i+1] := DateToStrF(Trim(aQry.FieldByName('IN_DTE').AsString));
      aGrid.Cells[4, i+1] := Trim(aQry.FieldByName('DEPT_NM').AsString);
      aGrid.Cells[5, i+1] := Trim(aQry.FieldByName('POSRKNM').AsString);
      aGrid.Cells[6, i+1] := Trim(aQry.FieldByName('JOBTYPENM').AsString);

      aQry.Next;
   end;

end;

procedure TGA9870S.DispRetGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then
   begin
      MessageDlg('해당조건으로 조회된 데이터가 없습니다.', mtInformation, [mbOK], 0);
      exit;
   end;

   aGrid.RowCount := aQry.RecordCount + 1;

   aQry.First;
   for i:=0 to aQry.RecordCount-1 do
   begin
      aGrid.Cells[0, i+1] := Trim(aQry.FieldByName('ID').AsString);
      aGrid.Cells[1, i+1] := Trim(aQry.FieldByName('NM').AsString);
      aGrid.Cells[2, i+1] := Trim(aQry.FieldByName('SSN').AsString);
      aGrid.Cells[3, i+1] := DateToStrF(Trim(aQry.FieldByName('IN_DTE').AsString));
      aGrid.Cells[4, i+1] := DateToStrF(Trim(aQry.FieldByName('RET_DTE').AsString));
      aGrid.Cells[5, i+1] := Format('%d년%d개월', [aQry.FieldByName('YCNT').AsInteger,
                                                   aQry.FieldByName('MCNT').AsInteger ]);
      aGrid.Cells[6, i+1] := Trim(aQry.FieldByName('DEPT_NM').AsString);
      aGrid.Cells[7, i+1] := Trim(aQry.FieldByName('POSRKNM').AsString);
      aGrid.Cells[8, i+1] := Trim(aQry.FieldByName('JOBTYPENM').AsString);

      aQry.Next;
   end;

end;

function  TGA9870S.GetComboCD(aCombo: TColumnComboBox): String;
begin
   Result := '';
   if aCombo.ItemIndex < 1 then exit;
   Result := Trim(aCombo.ColumnItems[aCombo.ItemIndex, 1]);
end;

procedure TGA9870S.SearchType(iType: Integer);
begin
   if iType = 0 then
   begin
      InitGrid(AdvColumnGrid2);
      SetQryIn(AdoQry);
      DispInGrid(AdoQry, AdvColumnGrid2);
   end
   else begin
      InitGrid(AdvColumnGrid1);
      SetQryRet(AdoQry);
      DispRetGrid(AdoQry, AdvColumnGrid1);
   end;
end;

procedure TGA9870S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GA9870S := nil;
end;

procedure TGA9870S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA9870S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGA9870S.AdvPageControl1Change(Sender: TObject);
begin
   SearchType(AdvPageControl1.ActivePageIndex);
end;

procedure TGA9870S.bbt_findClick(Sender: TObject);
begin
   SearchType(AdvPageControl1.ActivePageIndex);
end;

procedure TGA9870S.Button1Click(Sender: TObject);
begin
  if SaveDialog1.Execute then begin
    if (AdvPageControl1.ActivePageIndex = 0) then
    AdvColumnGrid2.SaveToCSV(SaveDialog1.FileName + '.csv') else
    AdvColumnGrid1.SaveToCSV(SaveDialog1.FileName + '.csv');
  end;
end;

end.
