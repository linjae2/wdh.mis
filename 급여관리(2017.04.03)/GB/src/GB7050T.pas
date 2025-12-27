unit GB7050T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, RzTabs, ExtCtrls, RzPanel, Grids, BaseGrid, AdvGrid, AdvCGrid,
  RzButton, RzRadChk, StdCtrls, Buttons, DB, ADODB;

type
  TGB7050S = class(TForm)
    RzPageControl1: TRzPageControl;
    RzPanel1: TRzPanel;
    TabSheet1: TRzTabSheet;
    TabSheet2: TRzTabSheet;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    rchk_IncludeRet: TRzCheckBox;
    RzPanel2: TRzPanel;
    AdvColumnGrid2: TAdvColumnGrid;
    RzPanel3: TRzPanel;
    AdvColumnGrid1: TAdvColumnGrid;
    CdSet1: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn6Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RzPageControl1Change(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
  private
    { Private declarations }
    procedure SearchNPEN;
    procedure SearchHEALTH;

    procedure SetQryNPEN(aQry: TAdoQuery);
    procedure SetQryHEALTH(aQry: TAdoQuery);

    procedure DispNPEN(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
    procedure DispHEALTH(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

    procedure InitGrid(aGrid: TAdvColumnGrid);

    procedure InitControl;
  public
    { Public declarations }
  end;

var
  GB7050S: TGB7050S;

implementation

{$R *.dfm}

procedure TGB7050S.SearchNPEN;
begin
   InitGrid(AdvColumnGrid1);
   SetQryNPEN(CdSet1);
   DispNPEN(CdSet1, AdvColumnGrid1);
end;

procedure TGB7050S.SearchHEALTH;
begin
   InitGrid(AdvColumnGrid2);
   SetQryHEALTH(CdSet1);
   DispHEALTH(CdSet1, AdvColumnGrid2);
end;

procedure TGB7050S.SetQryNPEN(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT ID,                                                ');
      SQL.Add('        NM,                                                ');
      SQL.Add('        SUBSTRING(SSN,1,6)||''-''||SUBSTRING(SSN,7,7) SSN, ');
      SQL.Add('        NPEN_MONY                                          ');
      SQL.Add('   FROM GBSALBCT                                           ');

      if rchk_IncludeRet.Checked then
         SQL.Add('  WHERE RTRIM(RET_DT) IS NULL                           ');

      SQL.Add('  ORDER BY ID                                              ');
      Open;
   end;
end;

procedure TGB7050S.SetQryHEALTH(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT ID,                                                ');
      SQL.Add('        NM,                                                ');
      SQL.Add('        SUBSTRING(SSN,1,6)||''-''||SUBSTRING(SSN,7,7) SSN, ');
      SQL.Add('        SPARE_1,                                           ');
      SQL.Add('        SPARE_2                                            ');
      SQL.Add('   FROM GBSALBCT                                           ');

      if rchk_IncludeRet.Checked then
         SQL.Add('  WHERE RTRIM(RET_DT) IS NULL                           ');

      SQL.Add('  ORDER BY ID                                              ');
      Open;
   end;

end;

procedure TGB7050S.DispNPEN(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then exit;

   aGrid.RowCount := aQry.RecordCount + 1;

   aQry.First;

   for i:=0 to aQry.RecordCount-1 do
   begin
      aGrid.Cells[0, i+1] := Trim(aQry.FieldByName('ID').AsString);
      aGrid.Cells[1, i+1] := Trim(aQry.FieldByName('NM').AsString);
      aGrid.Cells[2, i+1] := Trim(aQry.FieldByName('SSN').AsString);
      aGrid.Cells[3, i+1] := FormatFloat('#,##0', aQry.FieldByName('NPEN_MONY').AsInteger);

      aQry.Next;
   end;
end;

procedure TGB7050S.DispHEALTH(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then exit;

   aGrid.RowCount := aQry.RecordCount + 1;

   aQry.First;

   for i:=0 to aQry.RecordCount-1 do
   begin
      aGrid.Cells[0, i+1] := Trim(aQry.FieldByName('ID').AsString);
      aGrid.Cells[1, i+1] := Trim(aQry.FieldByName('NM').AsString);
      aGrid.Cells[2, i+1] := Trim(aQry.FieldByName('SSN').AsString);
      aGrid.Cells[3, i+1] := FormatFloat('#,##0', aQry.FieldByName('SPARE_2').AsInteger);
      aGrid.Cells[4, i+1] := FormatFloat('#,##0', aQry.FieldByName('SPARE_1').AsInteger);      
      aQry.Next;
      Next;
   end;
end;

procedure TGB7050S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row      := 1;
   aGrid.RowCount := 2;
end;

procedure TGB7050S.InitControl;
begin
   RzPageControl1.ActivePageIndex := 0;
   RzPageControl1Change(RzPageControl1);
end;

procedure TGB7050S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB7050S := nil;
   Action := caFree;
end;

procedure TGB7050S.BitBtn6Click(Sender: TObject);
begin
   Close;
end;

procedure TGB7050S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGB7050S.RzPageControl1Change(Sender: TObject);
begin
   if (Sender as TRzPageControl).ActivePageIndex = 0 then
      SearchNPEN
   else
      SearchHEALTH;
end;

procedure TGB7050S.BitBtn5Click(Sender: TObject);
begin
   RzPageControl1Change(RzPageControl1);
end;

end.
