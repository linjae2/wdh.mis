unit GB7060T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, AdvCGrid, ExtCtrls, StdCtrls, Buttons,
  DB, ADODB;

type
  TGB7060S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    Bevel1: TBevel;
    bbt_ToExcel: TBitBtn;
    AdvColumnGrid1: TAdvColumnGrid;
    AdoQry: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn6Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
      ACol: Integer; var CanEdit: Boolean);
    procedure AdvColumnGrid1CellsChanged(Sender: TObject; R: TRect);
    procedure bbt_ToExcelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure IniGrid(aGrid: TAdvColumnGrid);
    procedure SetQry(aQry: TAdoQuery);
    procedure DispGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

    procedure SaveGBSINTAX(aQry: TAdoQuery; aGrid: TAdvColumnGrid; iRow: Integer);
  public
    { Public declarations }
  end;

var
  GB7060S: TGB7060S;

implementation

uses GBDMT;

{$R *.dfm}


procedure TGB7060S.IniGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
end;

procedure TGB7060S.SetQry(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT A.IN_CLS,                  ');
      Sql.Add('        B.KOR_NM    IN_CLS_NM,     ');
      Sql.Add('        A.MIN_SAL,                 ');
      Sql.Add('        A.MAX_SAL,                 ');
      Sql.Add('        A.E_RATE,                  ');
      Sql.Add('        A.C_RATE                   ');
      Sql.Add('   FROM GBSINTAX A,                ');
      Sql.Add('        (SELECT SMAGRP_CD, KOR_NM  ');
      Sql.Add('           FROM GBCCODET           ');
      Sql.Add('         WHERE LARGRP_CD = ''EC''  ');
      Sql.Add('           AND USE_YN = ''Y'') B   ');
      Sql.Add('  WHERE A.IN_CLS = B.SMAGRP_CD     ');

      Open;

   end;
end;

procedure TGB7060S.DispGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then
      exit;

   aQry.First;

   for i:=0 to aQry.RecordCount-1 do
   begin
      aGrid.Cells[0, i+1] := Trim(aQry.FieldByName('IN_CLS_NM').AsString);
      aGrid.Cells[1, i+1] := IntToStr(aQry.FieldByName('MIN_SAL').AsInteger);
      aGrid.Cells[2, i+1] := IntToStr(aQry.FieldByName('MAX_SAL').AsInteger);
      aGrid.Cells[3, i+1] := FloatToStr(aQry.FieldByName('E_RATE').AsFloat);
      aGrid.Cells[4, i+1] := FloatToStr(aQry.FieldByName('C_RATE').AsFloat);
      aGrid.Cells[5, i+1] := Trim(aQry.FieldByName('IN_CLS').AsString);
      aGrid.Cells[6, i+1] := '';

      aQry.Next;
   end;
end;

procedure TGB7060S.SaveGBSINTAX(aQry: TAdoQuery; aGrid: TAdvColumnGrid; iRow: Integer);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;

      Sql.Add(' UPDATE GBSINTAX SET                         ');
      Sql.Add('   MIN_SAL = :MIN_SAL,                       ');
      Sql.Add('   MAX_SAL = :MAX_SAL,                       ');
      Sql.Add('   E_RATE  = :E_RATE,                        ');
      Sql.Add('   C_RATE  = :C_RATE,                        ');
      Sql.Add('   EDIT_DT = CONVERT(CHAR(8),GETDATE(),112), ');
      Sql.Add('   EDIT_ID = :EDIT_ID                        ');
      Sql.Add(' WHERE IN_CLS = :IN_CLS                      ');

      Parameters.ParamByName('MIN_SAL').Value := StrToIntDef(Trim(aGrid.Cells[1,iRow]),0);
      Parameters.ParamByName('MAX_SAL').Value := StrToIntDef(Trim(aGrid.Cells[2,iRow]),0);
      Parameters.ParamByName('E_RATE').Value  := StrToFloatDef(Trim(aGrid.Cells[3,iRow]),0);
      Parameters.ParamByName('C_RATE').Value  := StrToFloatDef(Trim(aGrid.Cells[4,iRow]),0);
      Parameters.ParamByName('EDIT_ID').Value := s_UserId;
      Parameters.ParamByName('IN_CLS').Value  := Trim(aGrid.Cells[5,iRow]);

      ExecSQL;
   end;
end;

procedure TGB7060S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB7060S := nil;
   Action := caFree
end;

procedure TGB7060S.BitBtn6Click(Sender: TObject);
begin
   Close;
end;

procedure TGB7060S.BitBtn5Click(Sender: TObject);
begin
   IniGrid(AdvColumnGrid1);
   SetQry(AdoQry);
   DispGrid(AdoQry, AdvColumnGrid1);
end;

procedure TGB7060S.AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;

   if not (ACol in [1..4]) then
      exit;

   if (ACol in [1..2]) and
      not (StrToIntDef(Trim(AdvColumnGrid1.Cells[5, ARow]),0) in [1..2]) then
      exit;

   CanEdit := True;
end;

procedure TGB7060S.AdvColumnGrid1CellsChanged(Sender: TObject; R: TRect);
begin
   with AdvColumnGrid1 do
   begin
      if Trim(Cells[6, Row]) = '' then
         Cells[6, Row] := 'U';
   end;
end;

procedure TGB7060S.bbt_ToExcelClick(Sender: TObject);
var
  i: Integer;
  nCnt: Integer;
begin
   nCnt := 0;
   with AdvColumnGrid1 do
   begin
      for i:=0 to RowCount-1 do
      begin
         if AnsiCompareText(Trim(Cells[6, i+1]), 'U') <> 0 then
            Continue;
         try
            SaveGBSINTAX(AdoQry, AdvColumnGrid1, i+1);
         except
            on E: Exception do
               Continue;
         end;
         Inc(nCnt);
      end;
   end;

   MessageDlg(Format('%d 건의 데이터가 저장되었습니다', [nCnt]), mtInformation, [mbOk], 0);

end;

procedure TGB7060S.FormShow(Sender: TObject);
begin
   BitBtn5Click(nil);
end;

end.
